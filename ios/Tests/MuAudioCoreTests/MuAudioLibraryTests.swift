import XCTest
@testable import MuAudioCore

final class MuAudioLibraryTests: XCTestCase {
    func testSupportedAudioFormatsAreExplicit() {
        XCTAssertEqual(MuAudioLibrary.supportedExtensions, ["wav", "m4a", "mp3", "aiff"])
    }

    func testUnsupportedFileIsRejectedBeforePlayback() {
        let library = MuAudioLibrary()
        let unsupported = URL(fileURLWithPath: "/tmp/not-audio.flac")

        XCTAssertThrowsError(try library.play(unsupported)) { error in
            XCTAssertTrue(error is MuAudioError)
        }
        XCTAssertNil(library.currentTrackURL)
    }

    func testTransportControlsAreSafeWithoutLoadedTrack() {
        let library = MuAudioLibrary()

        XCTAssertFalse(library.isPlaying)
        library.pause()
        library.resume()
        library.stop()
        XCTAssertFalse(library.isPlaying)
        XCTAssertNil(library.currentTrackURL)
    }
}
