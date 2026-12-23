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

/** The state of the setup wizard of a portal. */
public struct TenantWizardSettingsDto: Sendable, Codable, Hashable {

    /** False while the setup wizard waits for the owner. True if the owner completed it, or the portal was  registered without it. */
    public var completed: Bool?
    /** The date and time when the state was saved, in UTC, while `completed` is false. If `completed` is true, no state  is stored, and this is the time when the server read it, not the time of completion. The first portal of a new  server installation has no saved date until then: 0001-01-01T00:00:00Z. */
    public var lastModified: Date?

    public init(completed: Bool? = nil, lastModified: Date? = nil) {
        self.completed = completed
        self.lastModified = lastModified
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case completed
        case lastModified
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(completed, forKey: .completed)
        try container.encodeIfPresent(lastModified, forKey: .lastModified)
    }
}

