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

/** The parameters of a knowledge base made from a room. */
public struct CreateKnowledgeBaseFromRoomRequest: Sendable, Codable, Hashable {

    public static let titleRule = StringRule(minLength: 0, maxLength: 170, pattern: nil)
    /** The name of the knowledge base to create. The title of the source room is not reused, so pass it here to keep  it; a blank value is rejected. */
    public var title: String?
    /** Confirms that the knowledge base may be made from a room that protects its content, as `protected` of  `GET api/2.0/files/rooms/{id}/knowledgebase/summary` shows. True starts the job for such a room; false or no  value makes the call refuse it. The value is ignored for a room that is not protected. */
    public var confirmProtected: Bool?

    public init(title: String?, confirmProtected: Bool? = nil) {
        self.title = title
        self.confirmProtected = confirmProtected
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case title
        case confirmProtected
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(title, forKey: .title)
        try container.encodeIfPresent(confirmProtected, forKey: .confirmProtected)
    }
}

