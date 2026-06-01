package com.karaokando.data.license

import kotlinx.serialization.Serializable

enum class LicenseType {
    UNKNOWN,
    CC_BY,
    CC_BY_SA,
    CC_BY_NC,
    CC_BY_NC_SA,
    CC0,
    PROPRIETARY,
    GPL,
    MIT,
    OPEN_SOURCE
}

enum class SourceType {
    LOCAL,
    GENIUS,
    SPOTIFY,
    YOUTUBE,
    JAMENDO,
    MUSICBRAINZ,
    ARCHIVE_ORG,
    CCMIXTER,
    OTHER
}

@Serializable
data class LicenseInfo(
    val licenseType: String,
    val licenseUrl: String? = null,
    val licenseAbbreviation: String? = null,
    val description: String = "",
    val attributionRequired: Boolean = false,
    val attributionText: String? = null,
    val commercialUseAllowed: Boolean = false,
    val derivativeWorksAllowed: Boolean = false,
    val derivativesSameTerms: Boolean = false
)

data class SongAttribution(
    val title: String,
    val artist: String,
    val source: SourceType,
    val sourceUrl: String? = null,
    val license: LicenseInfo,
    val copyrightNotice: String? = null
)

class LicenseManager {
    private val licenseDatabase = mapOf(
        LicenseType.CC_BY to LicenseInfo(
            licenseType = "Creative Commons Attribution",
            licenseUrl = "https://creativecommons.org/licenses/by/4.0/",
            licenseAbbreviation = "CC BY 4.0",
            description = "Attribuzione obbligatoria",
            attributionRequired = true,
            commercialUseAllowed = true,
            derivativeWorksAllowed = true,
            derivativesSameTerms = false
        ),
        LicenseType.CC_BY_SA to LicenseInfo(
            licenseType = "Creative Commons Attribution-ShareAlike",
            licenseUrl = "https://creativecommons.org/licenses/by-sa/4.0/",
            licenseAbbreviation = "CC BY-SA 4.0",
            description = "Attribuzione + Condivisione allo stesso modo",
            attributionRequired = true,
            commercialUseAllowed = true,
            derivativeWorksAllowed = true,
            derivativesSameTerms = true
        ),
        LicenseType.CC_BY_NC to LicenseInfo(
            licenseType = "Creative Commons Attribution-NonCommercial",
            licenseUrl = "https://creativecommons.org/licenses/by-nc/4.0/",
            licenseAbbreviation = "CC BY-NC 4.0",
            description = "Attribuzione + Non commerciale",
            attributionRequired = true,
            commercialUseAllowed = false,
            derivativeWorksAllowed = true,
            derivativesSameTerms = false
        ),
        LicenseType.CC_BY_NC_SA to LicenseInfo(
            licenseType = "Creative Commons Attribution-NonCommercial-ShareAlike",
            licenseUrl = "https://creativecommons.org/licenses/by-nc-sa/4.0/",
            licenseAbbreviation = "CC BY-NC-SA 4.0",
            description = "Attribuzione + Non commerciale + Condivisione allo stesso modo",
            attributionRequired = true,
            commercialUseAllowed = false,
            derivativeWorksAllowed = true,
            derivativesSameTerms = true
        ),
        LicenseType.CC0 to LicenseInfo(
            licenseType = "Creative Commons Zero",
            licenseUrl = "https://creativecommons.org/publicdomain/zero/1.0/",
            licenseAbbreviation = "CC0 1.0",
            description = "Pubblico dominio",
            attributionRequired = false,
            commercialUseAllowed = true,
            derivativeWorksAllowed = true,
            derivativesSameTerms = false
        )
    )

    fun getLicenseInfo(licenseType: LicenseType): LicenseInfo {
        return licenseDatabase[licenseType] ?: LicenseInfo(
            licenseType = "Unknown",
            description = "Tipo di licenza sconosciuto",
            attributionRequired = true
        )
    }

    fun generateAttributionText(songAttribution: SongAttribution): String {
        val lines = mutableListOf<String>()
        lines.add("\"${songAttribution.title}\" di ${songAttribution.artist}")
        
        if (songAttribution.license.attributionRequired && songAttribution.sourceUrl != null) {
            lines.add("Disponibile su: ${songAttribution.sourceUrl}")
        }
        
        lines.add("Licenza: ${songAttribution.license.licenseAbbreviation}")
        lines.add("${songAttribution.license.licenseUrl}")
        
        if (songAttribution.copyrightNotice != null) {
            lines.add("Copyright: ${songAttribution.copyrightNotice}")
        }
        
        return lines.joinToString("\n")
    }

    fun isCommercialUseAllowed(licenseType: LicenseType): Boolean {
        return getLicenseInfo(licenseType).commercialUseAllowed
    }

    fun isDerivativeWorksAllowed(licenseType: LicenseType): Boolean {
        return getLicenseInfo(licenseType).derivativeWorksAllowed
    }
}
