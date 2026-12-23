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

/** The request parameters for checking domain names. */
public struct DomainModel: Sendable, Codable, Hashable {

    public static let hostNameRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    /** The host name. */
    public var hostName: String?

    public init(hostName: String? = nil) {
        self.hostName = hostName
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case hostName
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(hostName, forKey: .hostName)
    }
}

