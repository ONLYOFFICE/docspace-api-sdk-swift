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

/** A form in My documents, a form filling room or a virtual data room, and the values to fill its fields with. */
public struct FillFormRequestDto: Sendable, Codable, Hashable {

    /** The id of the form, as reported by a listing of its folder such as `GET api/2.0/files/{folderId}`. In a form  filling room, the form the room offers or the caller's own draft of it in the In progress folder. */
    public var fileId: Int
    /** Values keyed by the key of each field, as the form author set it. Text as it should appear; a date as  `yyyy-MM-dd` or an ISO 8601 date and time, read in the time zone of the document service when it has no offset; a list item or a radio button by its name; a check box as `true` or  `false`; a field made of several parts as one text per part, as many as it has, joined by dots, with no dot  inside a part, or an empty text for none. */
    public var fields: [String: String?]
    /** True submits the filled form, as the Submit button of the editor does; false only saves the values. */
    public var submit: Bool?

    public init(fileId: Int, fields: [String: String?], submit: Bool? = nil) {
        self.fileId = fileId
        self.fields = fields
        self.submit = submit
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case fileId
        case fields
        case submit
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(fileId, forKey: .fileId)
        try container.encode(fields, forKey: .fields)
        try container.encodeIfPresent(submit, forKey: .submit)
    }
}

