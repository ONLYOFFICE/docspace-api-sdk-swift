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

public struct AiTemplatesInstall400ResponseAnyOf: Sendable, Codable, Hashable {

    public enum Warning: String, Sendable, Codable, CaseIterable {
        case installincomplete = "installIncomplete"
    }
    /** The reason phrase of the step that failed, as a plain refusal carries it. */
    public var error: String
    /** The Instructions rooms made before the failure, for skill sets. */
    public var skillSets: [AiTemplatesInstall400ResponseAnyOfSkillSetsInner]
    /** The Knowledge rooms made before the failure, for knowledge bases. */
    public var knowledgeBases: [AiTemplatesInstall400ResponseAnyOfSkillSetsInner]
    public var agent: AiTemplatesInstall400ResponseAnyOfAgent?
    public var unconfirmed: AiTemplatesInstall400ResponseAnyOfUnconfirmed?
    /** `installIncomplete`: the rooms listed exist and were not undone, and the `unconfirmed` room may exist. */
    public var warning: Warning

    public init(error: String, skillSets: [AiTemplatesInstall400ResponseAnyOfSkillSetsInner], knowledgeBases: [AiTemplatesInstall400ResponseAnyOfSkillSetsInner], agent: AiTemplatesInstall400ResponseAnyOfAgent? = nil, unconfirmed: AiTemplatesInstall400ResponseAnyOfUnconfirmed? = nil, warning: Warning) {
        self.error = error
        self.skillSets = skillSets
        self.knowledgeBases = knowledgeBases
        self.agent = agent
        self.unconfirmed = unconfirmed
        self.warning = warning
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case error
        case skillSets
        case knowledgeBases
        case agent
        case unconfirmed
        case warning
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(error, forKey: .error)
        try container.encode(skillSets, forKey: .skillSets)
        try container.encode(knowledgeBases, forKey: .knowledgeBases)
        try container.encodeIfPresent(agent, forKey: .agent)
        try container.encodeIfPresent(unconfirmed, forKey: .unconfirmed)
        try container.encode(warning, forKey: .warning)
    }
}

