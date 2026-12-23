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

public struct AiQueueMessagesRequestMessagesInner: Sendable, Codable, Hashable {

    public static let idRule = StringRule(minLength: nil, maxLength: nil, pattern: "^[A-Za-z0-9_-]{1,64}$")
    /** The client id of the message: a message is taken once per id, and its `user-message-stored` event carries it as `clientMessageId`. */
    public var id: String
    public var content: JSONValue?

    public init(id: String, content: JSONValue?) {
        self.id = id
        self.content = content
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case content
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(content, forKey: .content)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiQueueMessagesRequestMessagesInner: Identifiable {}
