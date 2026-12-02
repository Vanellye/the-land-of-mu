# The Land of MŬ — iOS app work rounds

1. Audio core — file discovery and playback interface using AVFoundation.
2. Player UI — SwiftUI library browser, now-playing view, transport controls, and queue.
3. Rights and provenance — show creator, source digest, and release permission before public distribution.
4. Device tests — validate WAV/MIDI library behavior, background audio, interruptions, and headphone routing.
5. TestFlight — create app target, confirm bundle ID and metadata, sign and upload only after human release approval.

Current status: audio-core package scaffold only. No complete iOS app target, signing setup, or TestFlight upload exists. Existing release metadata's human approval remains required.
