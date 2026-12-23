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

/** The chat model chosen for an AI project. */
public struct AiSummaryModelDto: Sendable, Codable, Hashable {

    /** ID of the AI profile of the model, the one `GET api/2.0/files/rooms/{id}/model` reports for the project. */
    public var profileId: UUID?
    /** The display name of the model. Null when the list of available models could not be read, because of an error  or no answer within the wait; the profile ID is reported all the same. */
    public var name: String?

    public init(profileId: UUID? = nil, name: String? = nil) {
        self.profileId = profileId
        self.name = name
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case profileId
        case name
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(profileId, forKey: .profileId)
        try container.encodeIfPresent(name, forKey: .name)
    }
}

