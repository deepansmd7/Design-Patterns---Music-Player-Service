import Foundation
import Combine

class MusicPlayerViewModel: ObservableObject {
    @Published var playlist: [Song] = []
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var progress: Double = 0

    private let playerManager = MusicPlayerManager.shared
    private var cancellables = Set<AnyCancellable>()

    init() {
        bind()
    }

    func bind() {
        playerManager.$currentSong.assign(to: &$currentSong)
        playerManager.$playerState.assign(to: &$playerState)
        playerManager.$progress.assign(to: &$progress)
    }

    func load(source: MusicSource) {
        source.loadSongs()
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { _ in },
                  receiveValue: { self.playlist = $0 })
            .store(in: &cancellables)
    }

    func play(song: Song) {
        playerManager.play(song: song)
    }

    func play() {
        playerManager.play()
    }

    func pause() {
        playerManager.pause()
    }

    func stop() {
        playerManager.stop()
    }
}
