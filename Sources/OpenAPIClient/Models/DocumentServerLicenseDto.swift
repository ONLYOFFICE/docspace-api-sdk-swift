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

/** The license of the Document Server. */
public struct DocumentServerLicenseDto: Sendable, Codable, Hashable {

    /** The text of the license file. Missing if only the license fields are known. */
    public var originalLicense: String?
    /** Whether the license allows branding. */
    public var branding: Bool?
    /** Whether the license allows customization. */
    public var customization: Bool?
    /** The `timelimited` flag of the license. It can be false for a license that has an end date, such as a trial. */
    public var timeLimited: Bool?
    /** The date when the license starts, in UTC. */
    public var startDate: Date?
    /** The date when the license ends, in UTC. */
    public var endDate: Date?
    /** Whether the license is a trial. */
    public var trial: Bool?
    /** The ID of the customer that owns the license. */
    public var customerId: String?
    /** The key that identifies the license. */
    public var resourceKey: String?
    /** The number of users the license allows. 0 if the license does not count users. */
    public var usersCount: Int?
    /** The number of days after which a user frees the place in the license. */
    public var usersExpire: Int?
    /** The number of simultaneous connections the license allows. 0 if the license does not count them. */
    public var connections: Int?
    /** The signature of the license. */
    public var signature: String?
    /** The `docspace_dev` flag of the license. False if the license has no such flag, which can be the case for  a Docs Developer license too. */
    public var docspaceDev: Bool?
    /** Whether the license allows the Automation API. */
    public var advancedApi: Bool?

    public init(originalLicense: String? = nil, branding: Bool? = nil, customization: Bool? = nil, timeLimited: Bool? = nil, startDate: Date? = nil, endDate: Date? = nil, trial: Bool? = nil, customerId: String? = nil, resourceKey: String? = nil, usersCount: Int? = nil, usersExpire: Int? = nil, connections: Int? = nil, signature: String? = nil, docspaceDev: Bool? = nil, advancedApi: Bool? = nil) {
        self.originalLicense = originalLicense
        self.branding = branding
        self.customization = customization
        self.timeLimited = timeLimited
        self.startDate = startDate
        self.endDate = endDate
        self.trial = trial
        self.customerId = customerId
        self.resourceKey = resourceKey
        self.usersCount = usersCount
        self.usersExpire = usersExpire
        self.connections = connections
        self.signature = signature
        self.docspaceDev = docspaceDev
        self.advancedApi = advancedApi
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case originalLicense
        case branding
        case customization
        case timeLimited
        case startDate = "start_date"
        case endDate = "end_date"
        case trial
        case customerId = "customer_id"
        case resourceKey = "resource_key"
        case usersCount = "users_count"
        case usersExpire = "users_expire"
        case connections
        case signature
        case docspaceDev = "docspace_dev"
        case advancedApi = "advanced_api"
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(originalLicense, forKey: .originalLicense)
        try container.encodeIfPresent(branding, forKey: .branding)
        try container.encodeIfPresent(customization, forKey: .customization)
        try container.encodeIfPresent(timeLimited, forKey: .timeLimited)
        try container.encodeIfPresent(startDate, forKey: .startDate)
        try container.encodeIfPresent(endDate, forKey: .endDate)
        try container.encodeIfPresent(trial, forKey: .trial)
        try container.encodeIfPresent(customerId, forKey: .customerId)
        try container.encodeIfPresent(resourceKey, forKey: .resourceKey)
        try container.encodeIfPresent(usersCount, forKey: .usersCount)
        try container.encodeIfPresent(usersExpire, forKey: .usersExpire)
        try container.encodeIfPresent(connections, forKey: .connections)
        try container.encodeIfPresent(signature, forKey: .signature)
        try container.encodeIfPresent(docspaceDev, forKey: .docspaceDev)
        try container.encodeIfPresent(advancedApi, forKey: .advancedApi)
    }
}

