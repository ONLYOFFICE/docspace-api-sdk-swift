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

/** The use of the Document Server license. */
public struct LicenseQuotaResponseDto: Sendable, Codable, Hashable {

    /** The users that take a place in the license: the user ID and the date when the place becomes free, in UTC.  Empty if there are none or the Document Server gave no data. */
    public var userQuota: [String: Date]?
    /** The Document Server license. Missing if the Document Server gave no license data. */
    public var license: DocumentServerLicenseDto?
    /** The number of entries in `userQuota`. */
    public var totalUsers: Int?
    /** The number of `userQuota` entries whose ID is a GUID, as the IDs of portal accounts are. */
    public var portalUsers: Int?
    /** The number of `userQuota` entries with any other ID, such as anonymous users of an external link. */
    public var externalUsers: Int?
    /** True if the license sets a number of users and no number of connections. False in every other case,  also when there is no license data. */
    public var licenseTypeByUsers: Bool?

    public init(userQuota: [String: Date]? = nil, license: DocumentServerLicenseDto? = nil, totalUsers: Int? = nil, portalUsers: Int? = nil, externalUsers: Int? = nil, licenseTypeByUsers: Bool? = nil) {
        self.userQuota = userQuota
        self.license = license
        self.totalUsers = totalUsers
        self.portalUsers = portalUsers
        self.externalUsers = externalUsers
        self.licenseTypeByUsers = licenseTypeByUsers
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case userQuota
        case license
        case totalUsers
        case portalUsers
        case externalUsers
        case licenseTypeByUsers
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(userQuota, forKey: .userQuota)
        try container.encodeIfPresent(license, forKey: .license)
        try container.encodeIfPresent(totalUsers, forKey: .totalUsers)
        try container.encodeIfPresent(portalUsers, forKey: .portalUsers)
        try container.encodeIfPresent(externalUsers, forKey: .externalUsers)
        try container.encodeIfPresent(licenseTypeByUsers, forKey: .licenseTypeByUsers)
    }
}

