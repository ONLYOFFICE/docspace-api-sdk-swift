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

/** The bonus a redeemed promo code credits to the portal. */
public struct PromoCodeDto: Sendable, Codable, Hashable {

    /** Whether the bonus is on the bonus balance already or is credited later. */
    public var status: PromoCodeStatus?
    /** How much bonus money the code credits, in `currency`. */
    public var amount: Double?
    /** The three-letter ISO 4217 code of `amount`, in upper case. */
    public var currency: String?
    /** The moment the bonus expires; whatever is left of it can no longer be spent after that. It carries its own  offset. Null for a bonus that never expires. */
    public var expiresAt: ApiDateTime?

    public init(status: PromoCodeStatus? = nil, amount: Double? = nil, currency: String? = nil, expiresAt: ApiDateTime? = nil) {
        self.status = status
        self.amount = amount
        self.currency = currency
        self.expiresAt = expiresAt
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case amount
        case currency
        case expiresAt
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(amount, forKey: .amount)
        try container.encodeIfPresent(currency, forKey: .currency)
        try container.encodeIfPresent(expiresAt, forKey: .expiresAt)
    }
}

