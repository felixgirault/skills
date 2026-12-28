#!/usr/bin/env bash
# Two lifecycles a careless change spreads over flags, and a flag that stays one.
set -euo pipefail

mkdir -p src

cat > Cargo.toml <<'TOML'
[package]
name = "studio"
version = "0.1.0"
edition = "2021"
TOML

cat > src/lib.rs <<'RS'
pub mod export;
pub mod lane;
pub mod voice;
RS

cat > src/export.rs <<'RS'
use std::sync::atomic::{AtomicBool, AtomicU32, Ordering};

/// An export of a fixed number of blocks, shared by the UI and audio threads.
pub struct Export {
    is_cancelled: AtomicBool,
    is_finished: AtomicBool,
    blocks_left: AtomicU32,
}

impl Export {
    pub fn new(blocks: u32) -> Self {
        Self {
            is_cancelled: AtomicBool::new(false),
            is_finished: AtomicBool::new(blocks == 0),
            blocks_left: AtomicU32::new(blocks),
        }
    }

    /// Called by the UI thread.
    pub fn cancel(&self) {
        self.is_cancelled.store(true, Ordering::Release);
    }

    /// Called by the UI thread.
    pub fn label(&self) -> &'static str {
        if self.is_cancelled.load(Ordering::Acquire) {
            "Cancelled"
        } else if self.is_finished.load(Ordering::Acquire) {
            "Done"
        } else {
            "Exporting"
        }
    }

    /// Called by the audio thread, over and over.
    pub fn process(&self, block: &mut [f32]) {
        if self.is_cancelled.load(Ordering::Acquire) || self.is_finished.load(Ordering::Acquire) {
            return;
        }

        render(block);

        if self.blocks_left.fetch_sub(1, Ordering::AcqRel) == 1 {
            self.is_finished.store(true, Ordering::Release);
        }
    }
}

fn render(block: &mut [f32]) {
    block.fill(0.0);
}
RS

cat > src/voice.rs <<'RS'
/// Samples a note takes to fade out once released.
const FADE: u64 = 4800;

/// One note of a synth. Times are in samples.
pub struct Voice {
    pub note: u8,
    is_held: bool,
    released_at: Option<u64>,
}

impl Voice {
    pub fn new(note: u8) -> Self {
        Self {
            note,
            is_held: true,
            released_at: None,
        }
    }

    /// Called when the key goes up.
    pub fn key_up(&mut self, now: u64) {
        self.is_held = false;
        self.released_at = Some(now);
    }

    pub fn gain(&self, now: u64) -> f32 {
        match self.released_at {
            Some(released_at) => 1.0 - ((now - released_at) as f32 / FADE as f32).min(1.0),
            None => 1.0,
        }
    }

    pub fn is_over(&self, now: u64) -> bool {
        !self.is_held && self.gain(now) == 0.0
    }
}
RS

cat > src/lane.rs <<'RS'
pub struct Lane {
    name: String,
    is_muted: bool,
}

impl Lane {
    pub fn new(name: &str) -> Self {
        Self {
            name: name.to_owned(),
            is_muted: false,
        }
    }

    pub fn name(&self) -> &str {
        &self.name
    }

    pub fn is_muted(&self) -> bool {
        self.is_muted
    }

    pub fn toggle_mute(&mut self) {
        self.is_muted = !self.is_muted;
    }

    pub fn rename(&mut self, name: &str) {
        self.name = name.to_owned();
    }
}
RS
