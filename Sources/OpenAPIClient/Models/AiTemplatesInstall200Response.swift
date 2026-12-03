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

public struct AiTemplatesInstall200Response: Sendable, Codable, Hashable {

    public enum Kind: String, Sendable, Codable, CaseIterable {
        case agent = "agent"
        case skillset = "skillSet"
        case knowledgebase = "knowledgeBase"
    }
    public var kind: Kind
    /** The Instructions rooms made for an agent's skill sets; empty for the other kinds. */
    public var skillSets: [AiTemplatesInstall200ResponseSkillSetsInner]
    /** The Knowledge rooms made for an agent's knowledge bases; empty for the other kinds. */
    public var knowledgeBases: [AiTemplatesInstall200ResponseSkillSetsInner]
    /** What was skipped: `modelNotSaved` when the agent could not be given the portal's chat model, `modelUnconfirmed` when the write of that model got no usable answer (a timeout, a dropped connection, a 5xx) and the model may be stored, `instructionsNotSaved` for every agent, as its instructions are not installed yet. */
    public var warnings: [String]
    /** The id of the template the room was made from. */
    public var templateId: String
    /** The ID of the new room. */
    public var id: String
    /** The title the room was created with. */
    public var title: String

    public init(kind: Kind, skillSets: [AiTemplatesInstall200ResponseSkillSetsInner], knowledgeBases: [AiTemplatesInstall200ResponseSkillSetsInner], warnings: [String], templateId: String, id: String, title: String) {
        self.kind = kind
        self.skillSets = skillSets
        self.knowledgeBases = knowledgeBases
        self.warnings = warnings
        self.templateId = templateId
        self.id = id
        self.title = title
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case kind
        case skillSets
        case knowledgeBases
        case warnings
        case templateId
        case id
        case title
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(kind, forKey: .kind)
        try container.encode(skillSets, forKey: .skillSets)
        try container.encode(knowledgeBases, forKey: .knowledgeBases)
        try container.encode(warnings, forKey: .warnings)
        try container.encode(templateId, forKey: .templateId)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiTemplatesInstall200Response: Identifiable {}
