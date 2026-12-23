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

/** The OAuth provider configuration for portal provisioning. */
public struct ProvisionProviderDto: Sendable, Codable, Hashable {

    public static let nameRule = StringRule(minLength: 0, maxLength: 64, pattern: nil)
    public static let clientIdRule = StringRule(minLength: 1, maxLength: nil, pattern: nil)
    public static let clientSecretRule = StringRule(minLength: 1, maxLength: nil, pattern: nil)
    /** The provider name. */
    public var name: String
    /** The OAuth client ID. */
    public var clientId: String
    /** The OAuth client secret. */
    public var clientSecret: String
    /** The base URL of the provider instance. */
    public var baseUrl: String?
    /** The OAuth redirect URI registered on the provider side. */
    public var redirectUri: String?
    /** The domain to add to the portal's Content Security Policy whitelist. */
    public var cspDomain: String?

    public init(name: String, clientId: String, clientSecret: String, baseUrl: String? = nil, redirectUri: String? = nil, cspDomain: String? = nil) {
        self.name = name
        self.clientId = clientId
        self.clientSecret = clientSecret
        self.baseUrl = baseUrl
        self.redirectUri = redirectUri
        self.cspDomain = cspDomain
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case clientId
        case clientSecret
        case baseUrl
        case redirectUri
        case cspDomain
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(clientId, forKey: .clientId)
        try container.encode(clientSecret, forKey: .clientSecret)
        try container.encodeIfPresent(baseUrl, forKey: .baseUrl)
        try container.encodeIfPresent(redirectUri, forKey: .redirectUri)
        try container.encodeIfPresent(cspDomain, forKey: .cspDomain)
    }
}

