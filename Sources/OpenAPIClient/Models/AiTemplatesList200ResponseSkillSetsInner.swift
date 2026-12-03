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

/** A skill set or a knowledge base of the catalog. */
public struct AiTemplatesList200ResponseSkillSetsInner: Sendable, Codable, Hashable {

    public enum Kind: String, Sendable, Codable, CaseIterable {
        case skillset = "skillSet"
        case knowledgebase = "knowledgeBase"
    }
    /** The template's id: its path in the catalog. */
    public var id: String
    public var kind: Kind
    public var name: String
    public var description: String
    /** The category the template is listed under. */
    public var category: String
    /** The colour the room is drawn in, six hexadecimal digits without `#`, as `POST api/2.0/files/rooms` takes it. */
    public var color: String?
    /** The id of the built-in room cover drawn on the room, one of `GET api/2.0/files/rooms/covers`. */
    public var cover: String?
    /** The names of the files the template holds, in the order they are uploaded. */
    public var files: [String]

    public init(id: String, kind: Kind, name: String, description: String, category: String, color: String? = nil, cover: String? = nil, files: [String]) {
        self.id = id
        self.kind = kind
        self.name = name
        self.description = description
        self.category = category
        self.color = color
        self.cover = cover
        self.files = files
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case kind
        case name
        case description
        case category
        case color
        case cover
        case files
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(kind, forKey: .kind)
        try container.encode(name, forKey: .name)
        try container.encode(description, forKey: .description)
        try container.encode(category, forKey: .category)
        try container.encodeIfPresent(color, forKey: .color)
        try container.encodeIfPresent(cover, forKey: .cover)
        try container.encode(files, forKey: .files)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiTemplatesList200ResponseSkillSetsInner: Identifiable {}
