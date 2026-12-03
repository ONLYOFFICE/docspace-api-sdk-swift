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

/** A field whose key the user changed in the editor. */
public struct FormFieldKeyChangeRequest: Sendable, Codable, Hashable {

    public static let oldKeyRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let newKeyRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    /** The key the field had when the editor opened the form. */
    public var oldKey: String
    /** The key the field has now. */
    public var newKey: String

    public init(oldKey: String, newKey: String) {
        self.oldKey = oldKey
        self.newKey = newKey
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case oldKey
        case newKey
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(oldKey, forKey: .oldKey)
        try container.encode(newKey, forKey: .newKey)
    }
}

