package com.app.orsozoxi.audio

import android.content.Context
import android.media.MediaPlayer

/** Loopable sound player for the audio files copied from the APK's res/raw/. */
object SoundPlayer {
    private var player: MediaPlayer? = null

    fun play(context: Context, asset: String) {
        stop()
        try {
            val fd = context.assets.openFd("audio/$asset")
            val mp = MediaPlayer()
            try {
                mp.setDataSource(fd.fileDescriptor, fd.startOffset, fd.length)
                mp.isLooping = true
                mp.setVolume(0.7f, 0.7f)
                mp.setOnPreparedListener { it.start() }
                mp.setOnErrorListener { _, _, _ -> true }
                mp.prepareAsync() // never prepare on the main thread (no ANR)
                player = mp
            } finally {
                fd.close()
            }
        } catch (_: Exception) {
            player?.release()
            player = null
        }
    }

    fun stop() {
        player?.let {
            try { if (it.isPlaying) it.stop() } catch (_: Exception) {}
            try { it.release() } catch (_: Exception) {}
        }
        player = null
    }
}
