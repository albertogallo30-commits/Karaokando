package com.karaokando.data.model

import androidx.room.Entity
import androidx.room.PrimaryKey
import kotlinx.serialization.Serializable

@Entity(tableName = "songs")
@Serializable
data class Song(
    @PrimaryKey
    val id: String,
    val title: String,
    val artist: String,
    val filePath: String,
    val duration: Long,
    val lyricsPath: String? = null,
    val coverArtPath: String? = null,
    val licenseType: String = "UNKNOWN",
    val licenseUrl: String? = null,
    val attributionRequired: Boolean = false,
    val source: String = "LOCAL"
)

@Serializable
data class LyricLine(
    val startTime: Long,
    val endTime: Long,
    val text: String
)

@Entity(tableName = "lyric_lines")
data class LyricLineEntity(
    @PrimaryKey(autoGenerate = true)
    val id: Int = 0,
    val songId: String,
    val startTime: Long,
    val endTime: Long,
    val text: String
)

@Entity(tableName = "lyric_sources")
data class LyricSourceEntity(
    @PrimaryKey
    val id: String = java.util.UUID.randomUUID().toString(),
    val songId: String,
    val sourceType: String,
    val sourceUrl: String? = null,
    val attribution: String? = null,
    val timestamp: Long = System.currentTimeMillis()
)

@Serializable
data class GeniusLyricResponse(
    val response: GeniusResponse
)

@Serializable
data class GeniusResponse(
    val hits: List<GeniusHit>
)

@Serializable
data class GeniusHit(
    val result: GeniusResult
)

@Serializable
data class GeniusResult(
    val id: Int,
    val title: String,
    val primary_artist: GeniusArtist,
    val url: String,
    val lyrics_owner_id: Int? = null,
    val lyrics_state: String = "unknown"
)

@Serializable
data class GeniusArtist(
    val id: Int,
    val name: String
)
