import SwiftUI

struct MusicPlayerView: View {
    @StateObject private var viewModel = MusicPlayerViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("🎵 Music Player").font(.title)

            if let song = viewModel.currentSong {
                VStack {
                    Text("Now Playing: \(song.title)")
                    ProgressView(value: viewModel.progress)
                        .padding(.horizontal)
                }
            }

            HStack {
                Button("Play") { viewModel.play() }
                Button("Pause") { viewModel.pause() }
                Button("Stop") { viewModel.stop() }
            }

            List(viewModel.playlist) { song in
                Button(action: { viewModel.play(song: song) }) {
                    VStack(alignment: .leading) {
                        Text(song.title).bold()
                        Text(song.artist).font(.subheadline).foregroundColor(.gray)
                    }
                }
            }

            HStack {
                Button("Load Local") {
                    viewModel.load(source: LocalMusicSource())
                }
                Button("Load Mock Spotify") {
                    viewModel.load(source: SpotifyMockSource())
                }
            }
        }
        .padding()
    }
}
