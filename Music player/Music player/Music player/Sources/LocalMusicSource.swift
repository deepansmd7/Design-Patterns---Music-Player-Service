import Foundation
import Combine
import AVFoundation

class LocalMusicSource: MusicSource {
    func loadSongs() -> AnyPublisher<[Song], Error> {
        guard let url = Bundle.main.url(forResource: "sample", withExtension: "mp3") else {
            return Fail(error: NSError(domain: "File not found", code: 0)).eraseToAnyPublisher()
        }

        let song = Song(id: UUID().uuidString, title: "Local Sample", artist: "Demo Artist", duration: 180, url: url)
        return Just([song])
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
