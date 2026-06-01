package com.karaokando.data.repository

import android.content.Context
import android.media.MediaMetadataRetriever
import com.karaokando.data.database.SongDao
import com.karaokando.data.database.LyricLineDao
import com.karaokando.data.model.Song
import com.karaokando.data.model.LyricLineEntity
import com.karaokando.data.parser.LyricParserFactory
import dagger.hilt.android.qualifiers.ApplicationContext
import javax.inject.Inject
import java.io.File

class SongRepository @Inject constructor(
    @ApplicationContext private val context: Context,
    private val songDao: SongDao,
    private val lyricLineDao: LyricLineDao
) {

    suspend fun getAllSongs(): List<Song> {
        return songDao.getAllSongs()
    }

    suspend fun getSongById(id: String): Song? {
        return songDao.getSongById(id)
    }

    suspend fun scanMusicDirectory() {
        val musicDir = context.getExternalFilesDir("Music")
        if (musicDir != null && musicDir.exists()) {
            val songs = mutableListOf<Song>()
            val supportedFormats = listOf("mp3", "flac", "wav", "ogg", "m4a")

            musicDir.walkTopDown().forEach { file ->
                if (file.isFile && supportedFormats.contains(file.extension.lowercase())) {
                    val song = createSongFromFile(file)
                    songs.add(song)

                    val lyricsFile = findLyricsFile(file)
                    if (lyricsFile != null) {
                        loadLyricsFromFile(song.id, lyricsFile)
                    }
                }
            }

            songDao.insertSongs(songs)
        }
    }

    private fun createSongFromFile(file: File): Song {
        val retriever = MediaMetadataRetriever()
        var duration = 0L
        var title = file.nameWithoutExtension
        var artist = "Sconosciuto"

        try {
            retriever.setDataSource(file.absolutePath)
            duration = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLong() ?: 0L
            title = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_TITLE) ?: title
            artist = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_ARTIST) ?: artist
        } catch (e: Exception) {
            e.printStackTrace()
        } finally {
            retriever.release()
        }

        return Song(
            id = file.absolutePath.hashCode().toString(),
            title = title,
            artist = artist,
            filePath = file.absolutePath,
            duration = duration,
            licenseType = "UNKNOWN",
            source = "LOCAL"
        )
    }

    private fun findLyricsFile(audioFile: File): File? {
        val supportedLyricFormats = listOf("lrc", "srt", "vtt")
        val directory = audioFile.parentFile ?: return null
        val baseName = audioFile.nameWithoutExtension

        for (format in supportedLyricFormats) {
            val lyricsFile = File(directory, "$baseName.$format")
            if (lyricsFile.exists()) {
                return lyricsFile
            }
        }
        return null
    }

    private suspend fun loadLyricsFromFile(songId: String, lyricsFile: File) {
        val content = lyricsFile.readText()
        val parser = LyricParserFactory().getParserByContent(content) ?: return
        
        val lyricLines = parser.parse(content).map { lyric ->
            LyricLineEntity(
                songId = songId,
                startTime = lyric.startTime,
                endTime = lyric.endTime,
                text = lyric.text
            )
        }

        if (lyricLines.isNotEmpty()) {
            lyricLineDao.insertLyricLines(lyricLines)
        }
    }
}
