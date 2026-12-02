import SwiftUI
import UniformTypeIdentifiers
import MuAudioCore

@main
struct TheLandOfMuApp: App {
    var body: some Scene {
        WindowGroup {
            MuPlayerView()
        }
    }
}

struct MuPlayerView: View {
    @State private var library = MuAudioLibrary()
    @State private var tracks: [URL] = []
    @State private var selectedTrack: URL?
    @State private var isImporting = false
    @State private var status = "Import WAV, M4A, MP3 or AIFF files to begin."

    private var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HStack {
                    Image(systemName: "waveform")
                        .font(.largeTitle)
                    VStack(alignment: .leading) {
                        Text("The Land of MŬ").font(.title2.bold())
                        Text("Local Listening Room").font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(.horizontal)

                Button {
                    isImporting = true
                } label: {
                    Label("Import audio", systemImage: "square.and.arrow.down")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)

                List(tracks, id: \.self) { track in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(track.deletingPathExtension().lastPathComponent)
                            Text(track.pathExtension.uppercased())
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Button {
                            play(track)
                        } label: {
                            Image(systemName: selectedTrack == track ? "waveform" : "play.fill")
                        }
                        .accessibilityLabel("Play \(track.lastPathComponent)")
                    }
                }
                .overlay {
                    if tracks.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "music.note.list").font(.largeTitle)
                            Text("No local tracks").font(.headline)
                            Text("Import an audio file to add it to this device's library.")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }

                VStack(spacing: 10) {
                    Text(selectedTrack?.lastPathComponent ?? "Nothing playing")
                        .font(.headline)
                        .lineLimit(1)
                    HStack(spacing: 28) {
                        Button { library.pause(); status = "Paused" } label: {
                            Image(systemName: "pause.fill")
                        }
                        .disabled(selectedTrack == nil)
                        Button { library.resume(); status = "Playing" } label: {
                            Image(systemName: "play.fill")
                        }
                        .disabled(selectedTrack == nil)
                        Button {
                            library.stop()
                            selectedTrack = nil
                            status = "Stopped"
                        } label: {
                            Image(systemName: "stop.fill")
                        }
                        .disabled(selectedTrack == nil)
                    }
                    .font(.title2)
                    Text(status).font(.caption).foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationBarHidden(true)
            .fileImporter(isPresented: $isImporting,
                          allowedContentTypes: [.audio],
                          allowsMultipleSelection: true,
                          onCompletion: importFiles)
            .onAppear(perform: refreshLibrary)
        }
    }

    private func refreshLibrary() {
        do {
            tracks = try library.tracks(in: documentsDirectory)
        } catch {
            status = "Could not read local library: \(error.localizedDescription)"
        }
    }

    private func importFiles(_ result: Result<[URL], Error>) {
        do {
            let urls = try result.get()
            for source in urls {
                let hasAccess = source.startAccessingSecurityScopedResource()
                defer { if hasAccess { source.stopAccessingSecurityScopedResource() } }
                let ext = source.pathExtension.lowercased()
                guard MuAudioLibrary.supportedExtensions.contains(ext) else { continue }
                let destination = documentsDirectory.appendingPathComponent("\(UUID().uuidString)-\(source.lastPathComponent)")
                try FileManager.default.copyItem(at: source, to: destination)
            }
            refreshLibrary()
            status = "Import complete. Files stay in this app's local Documents storage."
        } catch {
            status = "Import failed: \(error.localizedDescription)"
        }
    }

    private func play(_ track: URL) {
        do {
            try library.play(track)
            selectedTrack = track
            status = "Playing locally"
        } catch {
            status = "Playback failed: \(error.localizedDescription)"
        }
    }
}
