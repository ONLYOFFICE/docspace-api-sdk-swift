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

public struct AiSkillsGenerateRequest: Sendable, Codable, Hashable {

    public var destId: AiSkillsGenerateRequestDestId
    /** The skill's title, at most 64 characters; its kebab-case form is the skill's name. Optional: the model titles the skill when it is absent or empty. */
    public var title: String?
    /** What the skill should do, at most 2000 characters; a specification for the model. */
    public var description: String

    public init(destId: AiSkillsGenerateRequestDestId, title: String? = nil, description: String) {
        self.destId = destId
        self.title = title
        self.description = description
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case destId
        case title
        case description
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(destId, forKey: .destId)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encode(description, forKey: .description)
    }
}

