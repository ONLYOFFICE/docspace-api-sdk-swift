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

public struct AiQueueMessagesRequest: Sendable, Codable, Hashable {

    public static let queueIdRule = StringRule(minLength: nil, maxLength: nil, pattern: "^[A-Za-z0-9_-]{1,64}$")
    public static let messagesRule = ArrayRule(minItems: 1, maxItems: 20, uniqueItems: false)
    /** The `queueId` of the running round's request: `send-with-stream`, `approve-tool-call` or `deny-tool-call`. */
    public var queueId: String
    /** The messages queued since the round's request left, oldest first. Each is a user message with text or an attachment, at most 5 file and 5 image parts. */
    public var messages: [AiQueueMessagesRequestMessagesInner]

    public init(queueId: String, messages: [AiQueueMessagesRequestMessagesInner]) {
        self.queueId = queueId
        self.messages = messages
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case queueId
        case messages
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(queueId, forKey: .queueId)
        try container.encode(messages, forKey: .messages)
    }
}

