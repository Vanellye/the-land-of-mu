import XCTest
@testable import MuAudioCore

final class MuAudioLibraryTests: XCTestCase {
    func testSupportedAudioFormatsAreExplicit() {
        XCTAssertEqual(MuAudioLibrary.supportedExtensions, ["wav", "m4a", "mp3", "aiff"])
    }
}
