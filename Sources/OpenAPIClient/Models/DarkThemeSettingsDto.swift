//
//  Copyright (c) Ascensio System SIA 2026
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
import Foundation

/** The interface theme the calling account has chosen. */
public struct DarkThemeSettingsDto: Sendable, Codable, Hashable {

    /** The theme type. */
    public var theme: DarkThemeSettingsType?
    /** The plugin theme drawn over `theme`, as the web client writes it: the plugin name and the key of one of its  themes joined by a colon. Null when the account uses `theme` alone. */
    public var pluginTheme: String?
    /** The last modified date. */
    public var lastModified: Date?

    public init(theme: DarkThemeSettingsType? = nil, pluginTheme: String? = nil, lastModified: Date? = nil) {
        self.theme = theme
        self.pluginTheme = pluginTheme
        self.lastModified = lastModified
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case theme
        case pluginTheme
        case lastModified
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(theme, forKey: .theme)
        try container.encodeIfPresent(pluginTheme, forKey: .pluginTheme)
        try container.encodeIfPresent(lastModified, forKey: .lastModified)
    }
}

