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

/** The theme settings request parameters. */
public struct DarkThemeSettingsRequestDto: Sendable, Codable, Hashable {

    public static let pluginThemeRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    /** The portal theme settings type. */
    public var theme: DarkThemeSettingsType
    /** The plugin theme to draw over `theme`, as the web client writes it: the plugin name and the key of one of its  themes joined by a colon. */
    public var pluginTheme: String?

    public init(theme: DarkThemeSettingsType, pluginTheme: String? = nil) {
        self.theme = theme
        self.pluginTheme = pluginTheme
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case theme
        case pluginTheme
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(theme, forKey: .theme)
        try container.encodeIfPresent(pluginTheme, forKey: .pluginTheme)
    }
}

