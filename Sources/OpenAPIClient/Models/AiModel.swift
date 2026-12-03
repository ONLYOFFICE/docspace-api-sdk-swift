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

/** AI model metadata. Describes a single model available from a provider. */
public struct AiModel: Sendable, Codable, Hashable {

    /** Model identifier as used by the provider API (e.g. `gpt-4o`, `claude-sonnet-4-20250514`). */
    public var id: String
    /** Human-readable model name for display in the UI. */
    public var name: String
    /** Provider that offers this model. */
    public var provider: AiProviderType
    /** Whether this model supports extended thinking / chain-of-thought reasoning. */
    public var reasoning: Bool?
    /** What the model can do with extended thinking, when the provider's catalogue reports it (OpenRouter and the ONLYOFFICE route do). Copied onto the profile when it is saved; when absent, the abilities are taken from the model ID. */
    public var reasoningSupport: AiReasoningSupport?
    /** Bitmask of model capabilities (Chat, Image, Vision, Tools, etc.). Used to filter models per `ActionType`. */
    public var capabilities: Double?
    /** Size of the model's context window in tokens, when the provider's catalogue reports one (OpenRouter and the ONLYOFFICE route carry `context_length`). Copied onto the profile at save time; absent, the widget falls back to the id-based table in `core/providers/context-window`. */
    public var contextWindow: Double?
    /** Release date as a Unix timestamp in **seconds**, when the provider's catalogue reports one (OpenAI-shaped `/models` responses and OpenRouter carry `created`; Anthropic carries an ISO `created_at`). The model picker sorts on it so the newest releases come first; entries without it fall back to alphabetical order. */
    public var created: Double?

    public init(id: String, name: String, provider: AiProviderType, reasoning: Bool? = nil, reasoningSupport: AiReasoningSupport? = nil, capabilities: Double? = nil, contextWindow: Double? = nil, created: Double? = nil) {
        self.id = id
        self.name = name
        self.provider = provider
        self.reasoning = reasoning
        self.reasoningSupport = reasoningSupport
        self.capabilities = capabilities
        self.contextWindow = contextWindow
        self.created = created
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case provider
        case reasoning
        case reasoningSupport
        case capabilities
        case contextWindow
        case created
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(provider, forKey: .provider)
        try container.encodeIfPresent(reasoning, forKey: .reasoning)
        try container.encodeIfPresent(reasoningSupport, forKey: .reasoningSupport)
        try container.encodeIfPresent(capabilities, forKey: .capabilities)
        try container.encodeIfPresent(contextWindow, forKey: .contextWindow)
        try container.encodeIfPresent(created, forKey: .created)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiModel: Identifiable {}
