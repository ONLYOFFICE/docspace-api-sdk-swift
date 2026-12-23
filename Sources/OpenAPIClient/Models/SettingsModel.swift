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

/** The request parameters for managing portal settings. */
public struct SettingsModel: Sendable, Codable, Hashable {

    public static let portalNameRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let keyRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    /** The portal name. */
    public var portalName: String?
    /** The tenant ID. */
    public var tenantId: Int?
    /** The settings parameter key. */
    public var key: String?
    /** The settings parameter value. */
    public var value: String?

    public init(portalName: String? = nil, tenantId: Int? = nil, key: String? = nil, value: String? = nil) {
        self.portalName = portalName
        self.tenantId = tenantId
        self.key = key
        self.value = value
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case portalName
        case tenantId
        case key
        case value
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(portalName, forKey: .portalName)
        try container.encodeIfPresent(tenantId, forKey: .tenantId)
        try container.encodeIfPresent(key, forKey: .key)
        try container.encodeIfPresent(value, forKey: .value)
    }
}

