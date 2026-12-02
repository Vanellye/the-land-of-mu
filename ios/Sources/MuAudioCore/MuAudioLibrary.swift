import AVFoundation
import Foundation

public enum MuAudioError: Error {
    case unsupportedFile
}

public final class MuAudioLibrary {
    private let player: AVAudioPlayer?
    public private(set) var currentTrackURL: URL?

    public init() {}

    public func tracks(in directory: URL) throws -> [URL] {
        let urls = try FileManager.default.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey],
            options: [.skipsHiddenFiles]
        )
        return urls.filter { ["wav", "m4a", "mp3", "aiff"].contains($0.pathExtension.lowercased()) }
            .sorted { $0.lastPathComponent.localizedStandardCompare($1.lastPathComponent) == .orderedAscending }
    }

    public func play(_ url: URL) throws {
        guard ["wav", "m4a", "mp3", "aiff"].contains(url.pathExtension.lowercased()) else {
            throw MuAudioError.unsupportedFile
        }
        let next = try AVAudioPlayer(contentsOf: url)
        next.prepareToPlay()
        next.play()
        currentTrackURL = url
        // AVAudioPlayer is retained by the owning player session in the app layer.
    }
}
