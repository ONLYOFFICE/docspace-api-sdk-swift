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

/** One wallet top-up that is not finished yet: how much it is for, what the bank charges, and where the payer can see it. */
public struct OpenDepositItemDto: Sendable, Codable, Hashable {

    /** The identifier of the top-up's invoice at the payment provider, for support and for reconciliation with the  bank statement. */
    public var id: String?
    /** The state of this one top-up: `Processing` while the bank settles it, `ActionRequired` while it waits for the  payer. */
    public var status: OpenDepositStatus?
    /** The amount the top-up adds to the wallet, before tax, in `currency`. Show this amount to the payer rather than  `chargedAmount`. */
    public var amount: Double?
    /** The currency of `amount`, as an upper-case three-letter ISO 4217 code. */
    public var currency: String?
    /** What the bank actually charges for the top-up, with tax, in `chargedCurrency`. It differs from `amount` for a  taxed or a SEPA payment, and is meant for reconciliation rather than for display. */
    public var chargedAmount: Double?
    /** The currency of `chargedAmount`, as an upper-case three-letter ISO 4217 code. A SEPA transfer is charged in  `EUR` whatever `currency` is. */
    public var chargedCurrency: String?
    /** When the top-up's invoice was created, as an ISO 8601 timestamp that carries its own offset: that of the  portal's time zone, written as `Z` for a portal in UTC. */
    public var created: ApiDateTime?
    /** The provider's page of the invoice, where the payer can see the payment and, when `status` is `ActionRequired`,  finish it. */
    public var url: String?

    public init(id: String? = nil, status: OpenDepositStatus? = nil, amount: Double? = nil, currency: String? = nil, chargedAmount: Double? = nil, chargedCurrency: String? = nil, created: ApiDateTime? = nil, url: String? = nil) {
        self.id = id
        self.status = status
        self.amount = amount
        self.currency = currency
        self.chargedAmount = chargedAmount
        self.chargedCurrency = chargedCurrency
        self.created = created
        self.url = url
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case status
        case amount
        case currency
        case chargedAmount
        case chargedCurrency
        case created
        case url
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(amount, forKey: .amount)
        try container.encodeIfPresent(currency, forKey: .currency)
        try container.encodeIfPresent(chargedAmount, forKey: .chargedAmount)
        try container.encodeIfPresent(chargedCurrency, forKey: .chargedCurrency)
        try container.encodeIfPresent(created, forKey: .created)
        try container.encodeIfPresent(url, forKey: .url)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension OpenDepositItemDto: Identifiable {}
