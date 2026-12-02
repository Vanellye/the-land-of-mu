import AVFoundation
import Foundation

public enum MuAudioError: Error {
    case unsupportedFile
}

public final class MuAudioLibrary {
    public static let supportedExtensions: Set<String> = ["wav", "m4a", "mp3", "aiff"]
    private var player: AVAudioPlayer?
    public private(set) var currentTrackURL: URL?

    public init() {}

    public var isPlaying: Bool { player?.isPlaying ?? false }

    public func tracks(in directory: URL) throws -> [URL] {
        let urls = try FileManager.default.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey],
            options: [.skipsHiddenFiles]
        )
        return urls.filter { Self.supportedExtensions.contains($0.pathExtension.lowercased()) }
            .sorted { $0.lastPathComponent.localizedStandardCompare($1.lastPathComponent) == .orderedAscending }
    }

    public func play(_ url: URL) throws {
        guard Self.supportedExtensions.contains(url.pathExtension.lowercased()) else {
            throw MuAudioError.unsupportedFile
        }
        let next = try AVAudioPlayer(contentsOf: url)
        next.prepareToPlay()
        next.play()
        player = next
        currentTrackURL = url
    }

    public func pause() {
        player?.pause()
    }

    public func resume() {
        player?.play()
    }

    public func stop() {
        player?.stop()
        player = nil
        currentTrackURL = nil
    }
}
