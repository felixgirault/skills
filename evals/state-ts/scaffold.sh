#!/usr/bin/env bash
# Two lifecycles a careless change spreads over flags, and flags to leave alone.
set -euo pipefail

mkdir -p src

cat > src/videoPlayer.ts <<'TS'
export type Media = {
	play: () => void;
	pause: () => void;
	seek: (seconds: number) => void;
};

/** The controls under a video. */
export class VideoPlayer {
	#media: Media;
	#isPlaying = false;
	#isFullscreen = false;

	constructor(media: Media) {
		this.#media = media;
	}

	get icon(): 'play' | 'pause' {
		return this.#isPlaying ? 'pause' : 'play';
	}

	get isFullscreen(): boolean {
		return this.#isFullscreen;
	}

	toggleFullscreen(): void {
		this.#isFullscreen = !this.#isFullscreen;
	}

	/** Called by the button and the space bar. */
	togglePlay(): void {
		if (this.#isPlaying) {
			this.#media.pause();
		} else {
			this.#media.play();
		}

		this.#isPlaying = !this.#isPlaying;
	}

	/** Called when the video reaches its end. */
	ended(): void {
		this.#isPlaying = false;
	}

	timelinePressed(seconds: number): void {
		this.#media.seek(seconds);
	}

	timelineMoved(seconds: number): void {
		this.#media.seek(seconds);
	}

	timelineReleased(): void {}
}
TS

cat > src/preview.ts <<'TS'
export type Preview = {
	fileId: string;
	text: string;
};

export type State = {
	preview: Preview | null;
};

/** Replaces the given keys, then renders. */
export type Store = {
	get: () => State;
	set: (changes: Partial<State>) => void;
};

export type Api = {
	text: (fileId: string) => string;
	author: (fileId: string) => Promise<string>;
};

/** Called when a file is clicked in the list. */
export const openPreview = (store: Store, api: Api, fileId: string): void => {
	store.set({ preview: { fileId, text: api.text(fileId) } });
};

/** Called on Escape. */
export const closePreview = (store: Store): void => {
	store.set({ preview: null });
};

export const previewLines = (preview: Preview): string[] => [preview.text];
TS

cat > src/memo.ts <<'TS'
/** Records one voice memo. */
export class Memo {
	isRecording = false;
	isPaused = false;
	startedAt: number | null = null;
	gain = 1;

	record(now: number): void {
		this.isRecording = true;
		this.isPaused = false;
		this.startedAt ??= now;
	}

	pause(): void {
		this.isRecording = false;
		this.isPaused = true;
	}

	stop(): void {
		this.isRecording = false;
		this.isPaused = false;
		this.startedAt = null;
	}

	setGain(gain: number): void {
		this.gain = gain;
	}
}
TS
