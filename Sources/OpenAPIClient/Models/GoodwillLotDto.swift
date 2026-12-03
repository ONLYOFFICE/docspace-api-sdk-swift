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

/** One bonus credit of the portal not spent in full: how much was credited, how much is left, and until when. */
public struct GoodwillLotDto: Sendable, Codable, Hashable {

    /** The ID of the accounting operation that credited the bonus; it tells apart two credits of the same amount and  date. */
    public var operationId: Int64?
    /** The amount credited, in `currency`. It does not fall as the bonus is spent; `remaining` does. */
    public var amount: Double?
    /** The part of `amount` that is left to spend, in `currency`. */
    public var remaining: Double?
    /** The three-character ISO 4217 currency symbol of `amount` and `remaining`. */
    public var currency: String?
    /** The date and time the bonus was credited. It carries its own offset. */
    public var date: ApiDateTime?
    /** The date and time after which whatever is left of the bonus can no longer be spent. It carries its own offset.  Null for a bonus that never expires. */
    public var expiresAt: ApiDateTime?

    public init(operationId: Int64? = nil, amount: Double? = nil, remaining: Double? = nil, currency: String? = nil, date: ApiDateTime? = nil, expiresAt: ApiDateTime? = nil) {
        self.operationId = operationId
        self.amount = amount
        self.remaining = remaining
        self.currency = currency
        self.date = date
        self.expiresAt = expiresAt
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case operationId
        case amount
        case remaining
        case currency
        case date
        case expiresAt
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(operationId, forKey: .operationId)
        try container.encodeIfPresent(amount, forKey: .amount)
        try container.encodeIfPresent(remaining, forKey: .remaining)
        try container.encodeIfPresent(currency, forKey: .currency)
        try container.encodeIfPresent(date, forKey: .date)
        try container.encodeIfPresent(expiresAt, forKey: .expiresAt)
    }
}

