package com.abesti.player

import android.app.Application
import com.abesti.player.audio.AbestiPlaybackController
import com.abesti.player.data.ArtworkLoader
import com.abesti.player.data.LocalStore
import com.abesti.player.data.MusicLibraryRepository

class AbestiApplication : Application() {
    lateinit var localStore: LocalStore
        private set
    lateinit var libraryRepository: MusicLibraryRepository
        private set
    lateinit var artworkLoader: ArtworkLoader
        private set
    lateinit var playbackController: AbestiPlaybackController
        private set

    override fun onCreate() {
        super.onCreate()
        localStore = LocalStore(this)
        libraryRepository = MusicLibraryRepository(this)
        artworkLoader = ArtworkLoader(this)
        playbackController = AbestiPlaybackController(
            context = this,
            store = localStore,
            artworkLoader = artworkLoader
        )
    }
}
