import Foundation
import Combine
import AVFoundation

class MusicPlayerManager: ObservableObject {
    static let shared = MusicPlayerManager()

    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var progress: Double = 0

    private var player: AVAudioPlayer?
    private var timer: Timer?

    private init() {}

    func play(song: Song) {
        stop()
        currentSong = song

        do {
            let data = try Data(contentsOf: song.url)
            player = try AVAudioPlayer(data: data)
            player?.play()
            playerState = .playing
            startProgressTimer()
        } catch {
            print("Playback error: \(error)")
        }
    }

    func play() {
        player?.play()
        playerState = .playing
        startProgressTimer()
    }

    func pause() {
        player?.pause()
        playerState = .paused
        stopProgressTimer()
    }

    func stop() {
        player?.stop()
        player = nil
        playerState = .stopped
        stopProgressTimer()
    }

    private func startProgressTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            guard let player = self.player else { return }
            self.progress = player.currentTime / player.duration
        }
    }

    private func stopProgressTimer() {
        timer?.invalidate()
        timer = nil
    }
}
