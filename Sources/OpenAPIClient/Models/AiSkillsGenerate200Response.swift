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

public struct AiSkillsGenerate200Response: Sendable, Codable, Hashable {

    /** The skill's title: the one given, or the one the model chose. */
    public var title: String
    /** The skill's name as written in the frontmatter; the file is saved as `<name>.md`. */
    public var name: String
    /** The whole Markdown file, frontmatter included. Nothing is saved. */
    public var content: String

    public init(title: String, name: String, content: String) {
        self.title = title
        self.name = name
        self.content = content
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case title
        case name
        case content
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(title, forKey: .title)
        try container.encode(name, forKey: .name)
        try container.encode(content, forKey: .content)
    }
}

