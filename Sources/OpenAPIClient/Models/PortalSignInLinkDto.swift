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

/** A portal with a sign-in link for the account. */
public struct PortalSignInLinkDto: Sendable, Codable, Hashable {

    /** The address of the portal with its scheme, not its short name. */
    public var portalName: String?
    /** The link that signs the account in to this portal. */
    public var portalLink: String?

    public init(portalName: String?, portalLink: String?) {
        self.portalName = portalName
        self.portalLink = portalLink
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case portalName
        case portalLink
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(portalName, forKey: .portalName)
        try container.encode(portalLink, forKey: .portalLink)
    }
}

