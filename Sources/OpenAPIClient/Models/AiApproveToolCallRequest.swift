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

public struct AiApproveToolCallRequest: Sendable, Codable, Hashable {

    public static let queuedMessagesRule = ArrayRule(minItems: nil, maxItems: 20, uniqueItems: false)
    public static let queueIdRule = StringRule(minLength: nil, maxLength: nil, pattern: "^[A-Za-z0-9_-]{1,64}$")
    public var result: JSONValue?
    /** Persist auto-approve for this tool's name. */
    public var allowAlways: Bool?
    /** Thread the assistant message belongs to. */
    public var threadId: String
    /** Storage id of the assistant message holding the tool call. */
    public var messageId: String
    /** Index of the tool-call content part inside `message.content`. */
    public var idx: Double
    /** A copy of the assistant message as it was when the tool call surfaced. Optional and ignored: the round resumes from the stored message. Leave it out - a long conversation's copy can push the body past the size limit. */
    public var message: AiThreadMessageLike?
    /** Per-request options of the round: extra tools, reasoning, a prompt override and the connected context. */
    public var actionArgs: AiActionArgs?
    /** Optional entity (room) scope for profile resolution. */
    public var entityId: String?
    /** The folder or room the user is in. Tools run against it and the model is told it is the user's location; falls back to `entityId` when omitted. */
    public var contextEntityId: String?
    /** Session-level profile override for this request only. */
    public var profileId: String?
    /** The messages the user queued while the reply ran, as they stood when this request left, oldest first. Each is a user message with a client `id` of 1 to 64 letters, digits, `-` or `_`, and text or an attachment within the limit. The round stores them once every tool call of the answer has its result. */
    public var queuedMessages: [AiThreadMessageLike]?
    /** Names the round for `POST api/2.0/ai/ai/queue-messages`, which hands it the messages the user queues while it runs. One that a running round of the caller still holds is refused with 409. */
    public var queueId: String?

    public init(result: JSONValue?, allowAlways: Bool? = nil, threadId: String, messageId: String, idx: Double, message: AiThreadMessageLike? = nil, actionArgs: AiActionArgs? = nil, entityId: String? = nil, contextEntityId: String? = nil, profileId: String? = nil, queuedMessages: [AiThreadMessageLike]? = nil, queueId: String? = nil) {
        self.result = result
        self.allowAlways = allowAlways
        self.threadId = threadId
        self.messageId = messageId
        self.idx = idx
        self.message = message
        self.actionArgs = actionArgs
        self.entityId = entityId
        self.contextEntityId = contextEntityId
        self.profileId = profileId
        self.queuedMessages = queuedMessages
        self.queueId = queueId
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case result
        case allowAlways
        case threadId
        case messageId
        case idx
        case message
        case actionArgs
        case entityId
        case contextEntityId
        case profileId
        case queuedMessages
        case queueId
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(result, forKey: .result)
        try container.encodeIfPresent(allowAlways, forKey: .allowAlways)
        try container.encode(threadId, forKey: .threadId)
        try container.encode(messageId, forKey: .messageId)
        try container.encode(idx, forKey: .idx)
        try container.encodeIfPresent(message, forKey: .message)
        try container.encodeIfPresent(actionArgs, forKey: .actionArgs)
        try container.encodeIfPresent(entityId, forKey: .entityId)
        try container.encodeIfPresent(contextEntityId, forKey: .contextEntityId)
        try container.encodeIfPresent(profileId, forKey: .profileId)
        try container.encodeIfPresent(queuedMessages, forKey: .queuedMessages)
        try container.encodeIfPresent(queueId, forKey: .queueId)
    }
}

