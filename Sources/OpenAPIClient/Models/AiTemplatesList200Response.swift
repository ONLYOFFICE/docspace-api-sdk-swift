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

public struct AiTemplatesList200Response: Sendable, Codable, Hashable {

    public var agents: [AiTemplatesList200ResponseAgentsInner]
    public var skillSets: [AiTemplatesList200ResponseSkillSetsInner]
    public var knowledgeBases: [AiTemplatesList200ResponseSkillSetsInner]

    public init(agents: [AiTemplatesList200ResponseAgentsInner], skillSets: [AiTemplatesList200ResponseSkillSetsInner], knowledgeBases: [AiTemplatesList200ResponseSkillSetsInner]) {
        self.agents = agents
        self.skillSets = skillSets
        self.knowledgeBases = knowledgeBases
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case agents
        case skillSets
        case knowledgeBases
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(agents, forKey: .agents)
        try container.encode(skillSets, forKey: .skillSets)
        try container.encode(knowledgeBases, forKey: .knowledgeBases)
    }
}

