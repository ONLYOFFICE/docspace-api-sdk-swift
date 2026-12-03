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

/** A room the caller can connect to a chat as context. */
public struct AiContextRoom: Sendable, Codable, Hashable {

    /** The room ID. */
    public var id: String
    /** The room title. */
    public var name: String
    /** Where the folder sits, as the host shows it (My documents / Reports): a folder's pill names it in full. */
    public var path: String?
    /** Whether a connected data source is a room or a folder, for a host that tells them apart: the composer draws its icon and words its remove control by it. Optional - an entry without one (saved before the field existed, or from a host that does not say) is drawn as a folder. */
    public var kind: AiContextRoomKind?

    public init(id: String, name: String, path: String? = nil, kind: AiContextRoomKind? = nil) {
        self.id = id
        self.name = name
        self.path = path
        self.kind = kind
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case path
        case kind
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(path, forKey: .path)
        try container.encodeIfPresent(kind, forKey: .kind)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension AiContextRoom: Identifiable {}
