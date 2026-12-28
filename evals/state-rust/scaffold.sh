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
pub mod upload;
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

cat > src/upload.rs <<'RS'
/// One file on its way to the server. Times are in seconds.
#[derive(Default)]
pub struct Upload {
    is_sending: bool,
    is_done: bool,
    error: Option<String>,
}

impl Upload {
    /// Called when the user sends the file, or sends it again.
    pub fn start(&mut self) {
        self.is_sending = true;
        self.is_done = false;
        self.error = None;
    }

    /// Called by the Cancel button.
    pub fn cancel(&mut self) {
        self.is_sending = false;
        self.error = None;
    }

    /// Called when the server has the file.
    pub fn succeeded(&mut self) {
        self.is_sending = false;
        self.is_done = true;
    }

    /// Called when the request fails.
    pub fn failed(&mut self, error: &str) {
        self.is_sending = false;
        self.error = Some(error.to_owned());
    }

    pub fn label(&self) -> String {
        if self.is_sending {
            "Sending".to_owned()
        } else if self.is_done {
            "Sent".to_owned()
        } else if let Some(error) = &self.error {
            format!("Failed: {error}")
        } else {
            "Not sent".to_owned()
        }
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
