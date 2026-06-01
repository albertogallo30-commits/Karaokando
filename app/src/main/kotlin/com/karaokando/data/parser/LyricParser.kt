package com.karaokando.data.parser

import com.karaokando.data.model.LyricLine
import java.io.File

interface LyricParser {
    fun parse(content: String): List<LyricLine>
    fun getFormat(): LyricFormat
}

enum class LyricFormat {
    LRC, SRT, VTT, ASS, JSON
}

class LrcParser : LyricParser {
    private val timePattern = Regex("\\[(\\d{2}):(\\d{2})\\.(\\d{2,3})\\](.*)")

    override fun parse(content: String): List<LyricLine> {
        val lyrics = mutableListOf<LyricLine>()
        val lines = content.split("\n")

        for (i in lines.indices) {
            val line = lines[i].trim()
            if (line.isEmpty()) continue

            val match = timePattern.find(line)
            if (match != null) {
                val (minutes, seconds, centiseconds, text) = match.destructured
                val startTime = (minutes.toInt() * 60 + seconds.toInt()) * 1000L + centiseconds.toInt() * 10L

                val endTime = if (i + 1 < lines.size) {
                    val nextMatch = timePattern.find(lines[i + 1])
                    if (nextMatch != null) {
                        val (nextMin, nextSec, nextCenti) = nextMatch.destructured
                        (nextMin.toInt() * 60 + nextSec.toInt()) * 1000L + nextCenti.toInt() * 10L
                    } else {
                        startTime + 5000
                    }
                } else {
                    startTime + 5000
                }

                if (text.isNotEmpty()) {
                    lyrics.add(
                        LyricLine(
                            startTime = startTime,
                            endTime = endTime,
                            text = text.trim()
                        )
                    )
                }
            }
        }

        return lyrics
    }

    override fun getFormat(): LyricFormat = LyricFormat.LRC
}

class SrtParser : LyricParser {
    private val timePattern = Regex("(\\d{2}):(\\d{2}):(\\d{2}),(\\d{3}) --> (\\d{2}):(\\d{2}):(\\d{2}),(\\d{3})")

    override fun parse(content: String): List<LyricLine> {
        val lyrics = mutableListOf<LyricLine>()
        val blocks = content.split("\n\n")

        for (block in blocks) {
            val lines = block.trim().split("\n")
            if (lines.size < 3) continue

            val timeLine = lines[1]
            val textLines = lines.drop(2).joinToString(" ")

            val match = timePattern.find(timeLine)
            if (match != null) {
                val (startHour, startMin, startSec, startMs,
                    endHour, endMin, endSec, endMs) = match.destructured

                val startTime = (startHour.toInt() * 3600 + startMin.toInt() * 60 + startSec.toInt()) * 1000L + startMs.toInt()
                val endTime = (endHour.toInt() * 3600 + endMin.toInt() * 60 + endSec.toInt()) * 1000L + endMs.toInt()

                lyrics.add(
                    LyricLine(
                        startTime = startTime,
                        endTime = endTime,
                        text = textLines.trim()
                    )
                )
            }
        }

        return lyrics
    }

    override fun getFormat(): LyricFormat = LyricFormat.SRT
}

class VttParser : LyricParser {
    private val timePattern = Regex("(\\d{2}):(\\d{2}):(\\d{2})\\.\\d{3} --> (\\d{2}):(\\d{2}):(\\d{2})\\.\\d{3}")

    override fun parse(content: String): List<LyricLine> {
        val lyrics = mutableListOf<LyricLine>()
        val lines = content.split("\n").filter { it.isNotEmpty() }

        var i = 0
        while (i < lines.size) {
            val line = lines[i].trim()

            if (timePattern.containsMatchIn(line)) {
                val match = timePattern.find(line)
                if (match != null) {
                    val (startHour, startMin, startSec,
                        endHour, endMin, endSec) = match.destructured

                    val startTime = (startHour.toInt() * 3600 + startMin.toInt() * 60 + startSec.toInt()) * 1000L
                    val endTime = (endHour.toInt() * 3600 + endMin.toInt() * 60 + endSec.toInt()) * 1000L

                    val textLines = mutableListOf<String>()
                    i++
                    while (i < lines.size && !timePattern.containsMatchIn(lines[i])) {
                        val textLine = lines[i].trim()
                        if (textLine.isNotEmpty()) {
                            textLines.add(textLine)
                        }
                        i++
                    }
                    i--

                    if (textLines.isNotEmpty()) {
                        lyrics.add(
                            LyricLine(
                                startTime = startTime,
                                endTime = endTime,
                                text = textLines.joinToString(" ")
                            )
                        )
                    }
                }
            }
            i++
        }

        return lyrics
    }

    override fun getFormat(): LyricFormat = LyricFormat.VTT
}

class LyricParserFactory {
    fun getParser(file: File): LyricParser? {
        return when (file.extension.lowercase()) {
            "lrc" -> LrcParser()
            "srt" -> SrtParser()
            "vtt" -> VttParser()
            else -> null
        }
    }

    fun getParserByContent(content: String): LyricParser? {
        return when {
            content.contains(Regex("\\[\\d{2}:\\d{2}\\.")) -> LrcParser()
            content.contains(Regex("\\d{2}:\\d{2}:\\d{2},\\d{3} --> ")) -> SrtParser()
            content.contains("WEBVTT") || content.contains(Regex("\\d{2}:\\d{2}:\\d{2}\\.\\d{3} --> ")) -> VttParser()
            else -> null
        }
    }
}
