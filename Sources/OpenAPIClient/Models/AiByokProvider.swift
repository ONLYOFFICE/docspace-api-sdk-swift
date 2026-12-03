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

public struct AiByokProvider: Sendable, Codable, Hashable {

    /** BYOK provider id, passed as `provider` when setting a BYOK key. */
    public var id: String
    /** Provider display name. */
    public var name: String
    /** SVG markup of the logo of the provider's models' owner. */
    public var image: String?
    /** Models that can be called through this provider with the portal's own key. */
    public var models: [AiByokModel]

    public init(id: String, name: String, image: String? = nil, models: [AiByokModel]) {
        self.id = id
        self.name = name
        self.image = image
        self.models = models
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case image
        case models
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(image, forKey: .image)
        try container.encode(models, forKey: .models)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiByokProvider: Identifiable {}
