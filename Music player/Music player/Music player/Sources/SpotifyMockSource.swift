import Foundation
import Combine

class SpotifyMockSource: MusicSource {
    func loadSongs() -> AnyPublisher<[Song], Error> {
        let mockSong = Song(id: "123", title: "Yellow", artist: "Coldplay", duration: 260,
                            url: URL(string: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3")!)
        return Just([mockSong])
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func play(song: Song) {
        MusicPlayerManager.shared.play(song: song)
    }

    func pause() {
        MusicPlayerManager.shared.pause()
    }

    func stop() {
        MusicPlayerManager.shared.stop()
    }
}
