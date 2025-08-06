import Combine

protocol MusicSource {
    func loadSongs() -> AnyPublisher<[Song], Error>
    func play(song: Song)
    func pause()
    func stop()
}
