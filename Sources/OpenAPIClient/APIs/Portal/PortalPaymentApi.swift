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

open class PortalPaymentApi {

    /**
     Redeem a promo code
     
     See also:
     REST API Reference for applyPromoCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/apply-promo-code/
     - parameter applyPromoCodeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PromoCodeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func applyPromoCode(applyPromoCodeRequestDto: ApplyPromoCodeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PromoCodeWrapper {
        return try await applyPromoCodeWithRequestBuilder(applyPromoCodeRequestDto: applyPromoCodeRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Redeem a promo code
     
     See also:
     REST API Reference for applyPromoCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/apply-promo-code/
     
     - POST /api/2.0/portal/payment/promocode
     - Redeems a promo code for the portal and credits its bonus money to the bonus balance. Requires the payer of the  portal, whatever the payer's role. The payer is the portal user whose email is the email of the billing customer.  Other callers get 403, including the owner and DocSpace admins who do not pay. The call also returns 403 if the  installation has no billing service. The call returns 404 if billing does not know the portal as a customer or  does not answer. The billing customer needs a payment method set that has not expired.  Without one, the call returns 402 with the message `payment_method_required`. To attach one, use `GET  api/2.0/portal/payment/checkoutsetupurl`. The call changes data. A repeated call returns 400 if the billing  service does not accept the same code twice. If the billing service refuses the code, the call returns 400 and  credits nothing. The error message is then the billing reason code, such as `promo_not_found` or `promo_expired`.  The call removes spaces around `promoCode`, then returns 400 if it is empty or too long. The answer says whether  the bonus is credited already (`status` Completed) or later (Pending). To see the bonus, use `GET  api/2.0/portal/payment/customer/goodwill`. A pending bonus appears there later. If the billing service cannot be  reached or fails while it redeems the code, the call returns 402. After 402 or another server error, the bonus  may be credited all the same. So read the bonus balance before you try the same code again. By default, the limit  is 10 calls a minute per user. More calls return 429.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter applyPromoCodeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PromoCodeWrapper> 
     */
    open class func applyPromoCodeWithRequestBuilder(applyPromoCodeRequestDto: ApplyPromoCodeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PromoCodeWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/promocode"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: applyPromoCodeRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PromoCodeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Calculate the wallet payment amount
     
     See also:
     REST API Reference for calculateWalletPayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/calculate-wallet-payment/
     - parameter walletQuantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PaymentCalculationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func calculateWalletPayment(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PaymentCalculationWrapper {
        return try await calculateWalletPaymentWithRequestBuilder(walletQuantityRequestDto: walletQuantityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Calculate the wallet payment amount
     
     See also:
     REST API Reference for calculateWalletPayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/calculate-wallet-payment/
     
     - PUT /api/2.0/portal/payment/calculatewallet
     - Returns the price of a wallet service purchase without making it. Use it to show the amount before the user  confirms the purchase. The call returns 400 if `productQuantityType` is not `Add` or the quantity is not above  zero. It also returns 400 if the product is not a wallet service. The call returns 404 without a billing  customer. The call needs a wallet sub-account or a bonus in the accounting currency. A bonus counts only until it  ends. Without either, the call returns 404. If the bonus cannot be read, the call goes on. If the wallet  balance cannot be read, the call returns 404, also for up to 10 minutes after that. Requires a DocSpace  admin. Other callers get 403. The call also returns 403 if the installation has no billing service. The call is read-only and buys  nothing, so you can repeat it. To make the purchase, use `PUT api/2.0/portal/payment/updatewallet`. The price  is for the moment of the call and is not reserved. So it can change before the purchase. If the billing  service fails, the call returns 200 with an empty body.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter walletQuantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PaymentCalculationWrapper> 
     */
    open class func calculateWalletPaymentWithRequestBuilder(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PaymentCalculationWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/calculatewallet"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: walletQuantityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PaymentCalculationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Switch a wallet service
     
     See also:
     REST API Reference for changeTenantWalletServiceState Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-tenant-wallet-service-state/
     - parameter changeWalletServiceStateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantWalletServiceSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeTenantWalletServiceState(changeWalletServiceStateRequestDto: ChangeWalletServiceStateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletServiceSettingsWrapper {
        return try await changeTenantWalletServiceStateWithRequestBuilder(changeWalletServiceStateRequestDto: changeWalletServiceStateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Switch a wallet service
     
     See also:
     REST API Reference for changeTenantWalletServiceState Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-tenant-wallet-service-state/
     
     - POST /api/2.0/portal/payment/servicestate
     - Turns one wallet service on or off for the portal. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. AI tools must be on before you turn on AI search. If it is not, the call returns 403. Turning  off AI tools also turns off AI search. If AI is turned off for the portal, turning on an AI service  returns 403. The call changes data, and you can repeat it with the same body. The call returns all wallet services  that are on after the change. If `service` is not a wallet service, the call returns 400. Turning a service on  does not buy it. To buy units, use `PUT api/2.0/portal/payment/updatewallet`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter changeWalletServiceStateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantWalletServiceSettingsWrapper> 
     */
    open class func changeTenantWalletServiceStateWithRequestBuilder(changeWalletServiceStateRequestDto: ChangeWalletServiceStateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantWalletServiceSettingsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicestate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: changeWalletServiceStateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantWalletServiceSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the monthly usage report
     
     See also:
     REST API Reference for createCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-monthly-usage-report/
     - parameter customerMonthlyUsageReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createCustomerMonthlyUsageReport(customerMonthlyUsageReportRequestDto: CustomerMonthlyUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createCustomerMonthlyUsageReportWithRequestBuilder(customerMonthlyUsageReportRequestDto: customerMonthlyUsageReportRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the monthly usage report
     
     See also:
     REST API Reference for createCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-monthly-usage-report/
     
     - POST /api/2.0/portal/payment/customer/usage/monthly/report
     - Starts a job that builds the wallet spending per calendar month as an `xlsx` file. If the portal has no  billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The call queues the job and returns it. The file is  not ready when the response arrives. The body takes only the period, `startDate` and `endDate`. An empty body  covers the time from the creation of the portal until now. The call cuts the months in the portal time zone,  as `GET api/2.0/portal/payment/customer/usage/monthly` does. Repeat  `GET api/2.0/portal/payment/customer/usage/monthly/report` until `isCompleted` is true. Then take the file  from `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller.  The file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/usage/monthly/report`.  If the build fails, the job ends with `error` filled in. The body has no service filter. For a report per  service, use `POST api/2.0/portal/payment/customer/usage/report`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter customerMonthlyUsageReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createCustomerMonthlyUsageReportWithRequestBuilder(customerMonthlyUsageReportRequestDto: CustomerMonthlyUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/monthly/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customerMonthlyUsageReportRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the operations report
     
     See also:
     REST API Reference for createCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-operations-report/
     - parameter customerOperationsReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createCustomerOperationsReport(customerOperationsReportRequestDto: CustomerOperationsReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createCustomerOperationsReportWithRequestBuilder(customerOperationsReportRequestDto: customerOperationsReportRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the operations report
     
     See also:
     REST API Reference for createCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-operations-report/
     
     - POST /api/2.0/portal/payment/customer/operationsreport
     - Starts a job that builds the history of the wallet movements as an `xlsx` file. If the portal has no billing  customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call queues the job and returns it. The file is not ready when  the response arrives. The body takes the filters of `GET api/2.0/portal/payment/customer/operations`. An empty  body covers the time from the creation of the portal until now. If `serviceName` has a name that the  installation does not sell, the call returns 404. The file marks the AI services paid with the portal's own  provider keys, `ai-tools-byok` and `ai-search-byok`, as BYOK. A file built with a name in `serviceName` has  the debit columns and no credit columns. Top-ups and bonus credits are not movements of a service. To see  them, build the file without `serviceName`. Repeat  `GET api/2.0/portal/payment/customer/operationsreport` until `isCompleted` is true. Then take the file from  `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller. The  file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/operationsreport`. If the  build fails, the job ends with `error` filled in.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter customerOperationsReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createCustomerOperationsReportWithRequestBuilder(customerOperationsReportRequestDto: CustomerOperationsReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/operationsreport"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customerOperationsReportRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the service usage report
     
     See also:
     REST API Reference for createCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-service-usage-report/
     - parameter customerServiceUsageReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createCustomerServiceUsageReport(customerServiceUsageReportRequestDto: CustomerServiceUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createCustomerServiceUsageReportWithRequestBuilder(customerServiceUsageReportRequestDto: customerServiceUsageReportRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the service usage report
     
     See also:
     REST API Reference for createCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-service-usage-report/
     
     - POST /api/2.0/portal/payment/customer/usage/report
     - Starts a job that builds the usage of the wallet services as an `xlsx` file. If the portal has no billing  customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call queues the job and returns it. The file is not ready when  the response arrives. The body takes the filters of `GET api/2.0/portal/payment/customer/usage`, except  `mergeByok`. An empty body covers the time from the creation of the portal until now. If `serviceName` has a  name that the installation does not sell, the call returns 404. In the file, `ai-tools-byok` and  `ai-search-byok`, paid with the portal's own provider keys, stay separate totals marked BYOK. Repeat  `GET api/2.0/portal/payment/customer/usage/report` until `isCompleted` is true. Then take the file from  `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller. The  file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/usage/report`. If the  build fails, the job ends with `error` filled in. This report does not affect the operations report. To get  the history of the movements, use `POST api/2.0/portal/payment/customer/operationsreport`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter customerServiceUsageReportRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createCustomerServiceUsageReportWithRequestBuilder(customerServiceUsageReportRequestDto: CustomerServiceUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customerServiceUsageReportRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a service limit
     
     See also:
     REST API Reference for createServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-service-limit/
     - parameter createServiceLimitRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createServiceLimit(createServiceLimitRequestDto: CreateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper {
        return try await createServiceLimitWithRequestBuilder(createServiceLimitRequestDto: createServiceLimitRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a service limit
     
     See also:
     REST API Reference for createServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-service-limit/
     
     - POST /api/2.0/portal/payment/servicelimit
     - Creates a spending limit on the AI services, which are AI tools and AI search together. The `scope` field sets  whom the limit applies to. The scope `Total` is for the portal as a whole, and `Global` is for every user  separately. The scope `Custom` is for the user in `userId`. Only `Custom` takes `userId`, and other cases return  400. A personal limit applies to its user instead of the limit for every user. The AI services also check the  limit of the portal. If the portal has no billing customer, the call returns 404. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The call changes  data. The call returns 400 if neither `amountValue` nor `quantityValue` is set. With both, the AI services stop  when either is reached. The accounting service can also reject a threshold with 400. An example is a quantity  for services with different units. If the user does not exist, the call returns 404. A second limit of the same  scope or for the same user returns 409. So a repeated call returns 409. To change a limit, use `PUT  api/2.0/portal/payment/servicelimit`. The update call cannot change the scope, the user, or the period later.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter createServiceLimitRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitWrapper> 
     */
    open class func createServiceLimitWithRequestBuilder(createServiceLimitRequestDto: CreateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createServiceLimitRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a service limit
     
     See also:
     REST API Reference for deleteServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-service-limit/
     - parameter id: (path) The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteServiceLimit(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteServiceLimitWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a service limit
     
     See also:
     REST API Reference for deleteServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-service-limit/
     
     - DELETE /api/2.0/portal/payment/servicelimit/{id}
     - Deletes one spending limit on the AI services. This can be the limit of the portal, the limit for every user,  or a personal limit. If the portal has no billing customer, the call returns 404. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The call cannot  be undone. To keep the settings of a limit, turn it off with `PUT api/2.0/portal/payment/servicelimit`  instead. To get a deleted limit back, create a new one with `POST api/2.0/portal/payment/servicelimit`. After  a personal limit is deleted, the limit for every user applies to that user. The call returns 404 if the portal  has no AI service limit with this ID. A repeated call returns 404. The response has no body. If `id` is zero  or negative, the call returns 400.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter id: (path) The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteServiceLimitWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/portal/payment/servicelimit/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Disable the user service limits
     
     See also:
     REST API Reference for disableParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/disable-participant-service-limits/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Int32Wrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func disableParticipantServiceLimits(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper {
        return try await disableParticipantServiceLimitsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Disable the user service limits
     
     See also:
     REST API Reference for disableParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/disable-participant-service-limits/
     
     - PUT /api/2.0/portal/payment/servicelimit/participants/disable
     - Turns off every personal spending limit on the AI services. Each user then falls back to the limit for every  user, if it is set. The limit of the portal and the limit for every user do not change. If the portal has no  billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The turned-off limits stop restricting their users  immediately. The portal keeps them, so you can turn each one back on with  `PUT api/2.0/portal/payment/servicelimit`. The call changes data, and a repeated call turns off nothing more.  The call returns the number of limits that it turned off, or 0 if none was in force. To turn off the limit of  one user, use `PUT api/2.0/portal/payment/servicelimit` with `enabled` set to false.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Int32Wrapper> 
     */
    open class func disableParticipantServiceLimitsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Int32Wrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit/participants/disable"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Int32Wrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the service prices from the accounting service
     
     See also:
     REST API Reference for getAccountingServicePrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounting-service-prices/
     - parameter serviceName: (path) The service whose price list is read, named the way the billing catalogue names it, such as `ai-tools` or  `backup`. Take the value from the `serviceName` field of `GET api/2.0/portal/payment/walletservices`.      - parameter active: (query) Whether the answer is narrowed to the prices in force at the moment of the call. Leaving it false also  returns the retired and the not yet started ones, which is what pricing a movement recorded in the past  needs. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServicePriceArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAccountingServicePrices(serviceName: String, active: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServicePriceArrayWrapper {
        return try await getAccountingServicePricesWithRequestBuilder(serviceName: serviceName, active: active, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the service prices from the accounting service
     
     See also:
     REST API Reference for getAccountingServicePrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounting-service-prices/
     
     - GET /api/2.0/portal/payment/accounting/prices/{serviceName}
     - Returns the price list of one wallet service as the accounting service keeps it. Requires a DocSpace admin.  Other callers get 403. It also returns 403 if the installation has no billing or accounting service. The call  is read-only. By default, the list also has retired prices and prices that have not started yet. With  `active=true`, the list has only the prices in force now. A service without prices returns an empty list. The  amounts are in the currency of the service, which the records do not name. The installation caches the list  for all portals for up to an hour. So a change in the accounting service can take an hour to appear. To read  the current prices that the customer sees, use `GET api/2.0/portal/payment/quotas`. If `serviceName` is too  long, the call returns 400. If the accounting service knows no service with this name, the call returns 404. If  it does not answer or fails, the call returns 502.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter serviceName: (path) The service whose price list is read, named the way the billing catalogue names it, such as `ai-tools` or  `backup`. Take the value from the `serviceName` field of `GET api/2.0/portal/payment/walletservices`. 
     - parameter active: (query) Whether the answer is narrowed to the prices in force at the moment of the call. Leaving it false also  returns the retired and the not yet started ones, which is what pricing a movement recorded in the past  needs. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServicePriceArrayWrapper> 
     */
    open class func getAccountingServicePricesWithRequestBuilder(serviceName: String, active: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServicePriceArrayWrapper> {
        var localVariablePath = "/api/2.0/portal/payment/accounting/prices/{serviceName}"
        let serviceNamePreEscape = "\(APIHelper.mapValueToPathItem(serviceName))"
        let serviceNamePostEscape = serviceNamePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{serviceName}", with: serviceNamePostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "active": (wrappedValue: active?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServicePriceArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the active wallet services
     
     See also:
     REST API Reference for getActiveServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-active-services/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ActiveServiceArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getActiveServices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ActiveServiceArrayWrapper {
        return try await getActiveServicesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the active wallet services
     
     See also:
     REST API Reference for getActiveServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-active-services/
     
     - GET /api/2.0/portal/payment/activeservices
     - Returns the wallet services that run on the portal now. The list has the active add-ons of the plan and the  services that an admin turned on by hand. It also has the Docs Connect trial, which the wallet does not pay  for. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The portal does not need a billing customer. The call is read-only. A subscription service  can have its limit and its usage. For Docs Connect, these are the editor seats and the active editors. For  disk storage, these are the bought units and the used units. An item without a limit is a service whose usage  is not counted this way. The call returns 400 if the Docs Connect service does not know the active Docs  Connect subscription. To read all services that the portal can buy, use  `GET api/2.0/portal/payment/walletservices`. To turn a service on or off, use  `POST api/2.0/portal/payment/servicestate`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ActiveServiceArrayWrapper> 
     */
    open class func getActiveServicesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ActiveServiceArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/activeservices"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ActiveServiceArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get AI model prices
     
     See also:
     REST API Reference for getAiPrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-ai-prices/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiPricesWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAiPrices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiPricesWrapper {
        return try await getAiPricesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get AI model prices
     
     See also:
     REST API Reference for getAiPrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-ai-prices/
     
     - GET /api/2.0/portal/payment/ai-prices
     - Returns the prices of the AI features that the portal pays for from its wallet. The list covers chat models,  embedding models, image models, and web search providers. Requires a DocSpace admin. Other callers get 403. It  also returns 403 if the installation has no billing service or no AI gateway. The call is read-only. Token  prices are per million tokens, and all prices are in the `currency` of the answer. Each entry has the model ID  that the AI operations take. The list does not show what the portal spent. To read the spending, use  `GET api/2.0/portal/payment/customer/usage`. To read the models that the portal bars, use  `GET api/2.0/portal/payment/ai-model/restrictions`. If the billing service has no customer for the portal or  does not answer, the call returns 402. If the AI gateway does not answer or fails, the call returns 502.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiPricesWrapper> 
     */
    open class func getAiPricesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiPricesWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/ai-prices"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiPricesWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the checkout setup page URL
     
     See also:
     REST API Reference for getCheckoutSetupUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-checkout-setup-url/
     - parameter backUrl: (query) The absolute address the setup page sends the user back to when attaching a payment method is abandoned. It  has to be a well-formed URL and must be reachable by that user rather than by the portal.      - parameter successUrl: (query) The absolute address the setup page sends the user to once the payment provider has stored the payment  method. Reaching it means a method is now on file, which `GET api/2.0/portal/payment/customerinfo` confirms;  nothing has been charged. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCheckoutSetupUrl(backUrl: String, successUrl: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getCheckoutSetupUrlWithRequestBuilder(backUrl: backUrl, successUrl: successUrl, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the checkout setup page URL
     
     See also:
     REST API Reference for getCheckoutSetupUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-checkout-setup-url/
     
     - GET /api/2.0/portal/payment/checkoutsetupurl
     - Returns the URL of the hosted page that attaches a payment method to the billing account of the portal. Use it  before a wallet top-up or an automatic top-up. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The payer is the portal user whose email is the email  of the billing customer. If the portal has a billing customer with an email, only the payer can call it. Other  admins get 403. If the portal already has a payment method, the call returns an empty result. The call is  read-only. The payment provider stores the payment method when the user completes the page. After this,  `GET api/2.0/portal/payment/customerinfo` reports the method as set. The URL carries the email of the caller  and the language of the request. It also carries a currency that the call picks from the IP address of the  caller. The page redirects to `successUrl` or `backUrl` when the user finishes or cancels. If `backUrl` or  `successUrl` is missing, invalid, or too long, the call returns 400. The page buys nothing. To buy a plan, use  `PUT api/2.0/portal/payment/url`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter backUrl: (query) The absolute address the setup page sends the user back to when attaching a payment method is abandoned. It  has to be a well-formed URL and must be reachable by that user rather than by the portal. 
     - parameter successUrl: (query) The absolute address the setup page sends the user to once the payment provider has stored the payment  method. Reaching it means a method is now on file, which `GET api/2.0/portal/payment/customerinfo` confirms;  nothing has been charged. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getCheckoutSetupUrlWithRequestBuilder(backUrl: String, successUrl: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/checkoutsetupurl"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "backUrl": (wrappedValue: backUrl.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "successUrl": (wrappedValue: successUrl.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the customer balance
     
     See also:
     REST API Reference for getCustomerBalance Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-balance/
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BalanceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerBalance(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BalanceWrapper {
        return try await getCustomerBalanceWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the customer balance
     
     See also:
     REST API Reference for getCustomerBalance Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-balance/
     
     - GET /api/2.0/portal/payment/customer/balance
     - Returns the money in the portal wallet as the accounting service has it. The answer has a sub-account with its  amount for each currency and the last credit movement. Requires a DocSpace admin. Other callers get 403. The  call also returns 403 if the installation has no billing service. If the portal has no billing customer, the  call returns an empty result. The call is read-only. The wallet services spend this balance, and `POST  api/2.0/portal/payment/deposit` adds to it. The bonus money is not in this balance: to read it, use `GET  api/2.0/portal/payment/customer/goodwill`. To list the movements, use `GET  api/2.0/portal/payment/customer/operations`. Each call reads the balance from the accounting service, so it is  current right after a top-up too. Only a failed read is cached. A read fails if the service cannot be reached,  answers with an error, or does not know the portal. Then the call returns an empty result for 10 minutes. Use  `refresh=true` to read it again immediately.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BalanceWrapper> 
     */
    open class func getCustomerBalanceWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BalanceWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/balance"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "refresh": (wrappedValue: refresh?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BalanceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the wallet top-ups
     
     See also:
     REST API Reference for getCustomerDeposits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-deposits/
     - parameter startDate: (query) The beginning of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is  read in the portal time zone, not in the caller's; defaults to the portal creation date. (optional)     - parameter endDate: (query) The end of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is read in  the portal time zone, not in the caller's; defaults to the moment the call is made. (optional)     - parameter status: (query) The outcome to keep. A top-up that is still being settled is reported as pending and may change later, while  the other outcomes are final; every outcome is reported when this is omitted. (optional)     - parameter initiator: (query) Who started the top-ups to keep: a portal user, or the portal itself, by the automatic top-up or to renew a  subscription. Top-ups of both kinds are reported when this is omitted. (optional)     - parameter metadata: (query) The metadata pairs a top-up must all carry to be reported, passed as `metadata[key]=value`. A top-up the portal  made on its own carries the key `details`. Its value is a display text that can change, so a filter by it may  stop matching. To find the portal's own top-ups, use `initiator`. An omitted map keeps every top-up. (optional)     - parameter offset: (query) The number of top-ups to skip before the first one returned, for walking through a long history page by page.  Counted after the filters are applied, and starts at 0 when omitted. (optional)     - parameter limit: (query) The maximum number of top-ups returned in one page. Defaults to 25 when omitted; the answer echoes the window  back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed without  counting the items. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DepositReportWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerDeposits(startDate: Date? = nil, endDate: Date? = nil, status: OperationStatus? = nil, initiator: DepositInitiator? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DepositReportWrapper {
        return try await getCustomerDepositsWithRequestBuilder(startDate: startDate, endDate: endDate, status: status, initiator: initiator, metadata: metadata, offset: offset, limit: limit, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the wallet top-ups
     
     See also:
     REST API Reference for getCustomerDeposits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-deposits/
     
     - GET /api/2.0/portal/payment/customer/deposits
     - Returns a page of the top-ups of the portal wallet. Requires a DocSpace admin. Other callers get 403. The call  also returns 403 if the installation has no billing service. The caller does not have to be the payer. The  call is read-only. The call returns an empty result if the portal has no billing customer or no wallet yet. The  result is also empty if the billing service did not answer when the customer was read. The  filters `status`, `initiator`, and `metadata` are optional. A top-up must match all of them and the period.  The call skips a `metadata` pair whose value is empty or blank. If nothing matches, `collection` is empty. By  default, `offset` is 0 and `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and  `currentPage`. The call returns 400 if `offset` or `limit` is out of range. If the accounting service rejects  the request or does not answer, the call returns 402. If its answer cannot be read, the call returns 500. A later  retry may succeed. A top-up with `hasInvoice`  true has an invoice. To open it, use `GET api/2.0/portal/payment/customer/deposits/{id}/invoice`. To get the  full history with charges and refunds, use `GET api/2.0/portal/payment/customer/operations`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter startDate: (query) The beginning of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is  read in the portal time zone, not in the caller's; defaults to the portal creation date. (optional)
     - parameter endDate: (query) The end of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is read in  the portal time zone, not in the caller's; defaults to the moment the call is made. (optional)
     - parameter status: (query) The outcome to keep. A top-up that is still being settled is reported as pending and may change later, while  the other outcomes are final; every outcome is reported when this is omitted. (optional)
     - parameter initiator: (query) Who started the top-ups to keep: a portal user, or the portal itself, by the automatic top-up or to renew a  subscription. Top-ups of both kinds are reported when this is omitted. (optional)
     - parameter metadata: (query) The metadata pairs a top-up must all carry to be reported, passed as `metadata[key]=value`. A top-up the portal  made on its own carries the key `details`. Its value is a display text that can change, so a filter by it may  stop matching. To find the portal's own top-ups, use `initiator`. An omitted map keeps every top-up. (optional)
     - parameter offset: (query) The number of top-ups to skip before the first one returned, for walking through a long history page by page.  Counted after the filters are applied, and starts at 0 when omitted. (optional)
     - parameter limit: (query) The maximum number of top-ups returned in one page. Defaults to 25 when omitted; the answer echoes the window  back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed without  counting the items. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DepositReportWrapper> 
     */
    open class func getCustomerDepositsWithRequestBuilder(startDate: Date? = nil, endDate: Date? = nil, status: OperationStatus? = nil, initiator: DepositInitiator? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DepositReportWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/deposits"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "startDate": (wrappedValue: startDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "endDate": (wrappedValue: endDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "status": (wrappedValue: status?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "initiator": (wrappedValue: initiator?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadata": (wrappedValue: metadata?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: false),
            "offset": (wrappedValue: offset?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limit": (wrappedValue: limit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DepositReportWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the bonus balance
     
     See also:
     REST API Reference for getCustomerGoodwill Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-goodwill/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: GoodwillBalanceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerGoodwill(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> GoodwillBalanceWrapper {
        return try await getCustomerGoodwillWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the bonus balance
     
     See also:
     REST API Reference for getCustomerGoodwill Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-goodwill/
     
     - GET /api/2.0/portal/payment/customer/goodwill
     - Returns the bonus balance of the portal, which the accounting service keeps apart from the wallet. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service. The  call is read-only. Each call reads the balance from the accounting service, so a new bonus shows up immediately.  The account part has a sub-account with its amount for each currency. That amount may still include a credit  that has ended, until the accounting service writes it off. A purchase counts only the rest of the credits in  `lots` that have not ended, up to that amount. If the portal has no billing customer, the  call returns an empty result. It also returns an empty result if the accounting service cannot be read. So treat  an empty result as nothing to show, not as zero. To read the money paid into the wallet, use `GET api/2.0/portal/payment/customer/balance`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<GoodwillBalanceWrapper> 
     */
    open class func getCustomerGoodwillWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<GoodwillBalanceWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/goodwill"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<GoodwillBalanceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the customer information
     
     See also:
     REST API Reference for getCustomerInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-info/
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomerInfoWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerInfo(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerInfoWrapper {
        return try await getCustomerInfoWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the customer information
     
     See also:
     REST API Reference for getCustomerInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-info/
     
     - GET /api/2.0/portal/payment/customerinfo
     - Returns the billing customer of the portal. It has the billing email, whether a payment method is stored, and  the payer. The payer is the portal user whose email is the billing email. Requires a DocSpace admin. Other  callers get 403. The call is read-only. The call returns an empty result if the installation has no billing  service. It also returns an empty result if the portal has no billing customer. If no portal user has the  billing email, `payer` is empty. Then nobody can call the operations that only the payer can call. By default,  the call reads the customer from the cache. With `refresh=true`, it reads the customer from the billing  provider. Use it right after a payment method is attached.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomerInfoWrapper> 
     */
    open class func getCustomerInfoWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomerInfoWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customerinfo"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "refresh": (wrappedValue: refresh?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomerInfoWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the customer monthly usage
     
     See also:
     REST API Reference for getCustomerMonthlyUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage/
     - parameter startDate: (query) The beginning of the reported period, inclusive. The months are cut in the portal time zone rather than in  UTC, so spending at the turn of a month falls where the portal sees it; defaults to the portal creation date. (optional)     - parameter endDate: (query) The end of the reported period, inclusive. Cut in the portal time zone in the same way as `startDate`, and  defaults to the moment the call is made. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomerMonthlyUsageArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerMonthlyUsage(startDate: Date? = nil, endDate: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerMonthlyUsageArrayWrapper {
        return try await getCustomerMonthlyUsageWithRequestBuilder(startDate: startDate, endDate: endDate, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the customer monthly usage
     
     See also:
     REST API Reference for getCustomerMonthlyUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage/
     
     - GET /api/2.0/portal/payment/customer/usage/monthly
     - Returns the spending of the portal wallet, added up per calendar month. Use it to draw a spending chart.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. If the portal has no billing customer, the call returns an empty result. The call is read-only. The  call cuts the months in the portal time zone. Months without spending are not listed. To list the movements of  a month, use `GET api/2.0/portal/payment/customer/operations`. To get the same figures as a file, use  `POST api/2.0/portal/payment/customer/usage/monthly/report`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter startDate: (query) The beginning of the reported period, inclusive. The months are cut in the portal time zone rather than in  UTC, so spending at the turn of a month falls where the portal sees it; defaults to the portal creation date. (optional)
     - parameter endDate: (query) The end of the reported period, inclusive. Cut in the portal time zone in the same way as `startDate`, and  defaults to the moment the call is made. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomerMonthlyUsageArrayWrapper> 
     */
    open class func getCustomerMonthlyUsageWithRequestBuilder(startDate: Date? = nil, endDate: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomerMonthlyUsageArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/monthly"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "startDate": (wrappedValue: startDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "endDate": (wrappedValue: endDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomerMonthlyUsageArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the monthly usage report status
     
     See also:
     REST API Reference for getCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerMonthlyUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getCustomerMonthlyUsageReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the monthly usage report status
     
     See also:
     REST API Reference for getCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage-report/
     
     - GET /api/2.0/portal/payment/customer/usage/monthly/report
     - Returns the state of the `xlsx` monthly usage report that the caller started with  `POST api/2.0/portal/payment/customer/usage/monthly/report`. This is the call to poll. Repeat it until  `isCompleted` is true. While the build runs, `percentage` shows its progress. When the file is ready,  `resultFileId`, `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of  the caller. If the build fails, `error` is filled in. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. It returns only the monthly usage report of the caller, not the  operations or service usage reports. An empty result means that the caller has no monthly usage report. Either  none was started, or the job was stopped or removed. Starting a new report removes the completed job. So read  the file link from the first answer with `isCompleted` true.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getCustomerMonthlyUsageReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/monthly/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the wallet operations
     
     See also:
     REST API Reference for getCustomerOperations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations/
     - parameter offset: (query) The number of movements to skip before the first one returned, for walking through a long history page by  page. Counted after the filters and the ordering are applied, and starts at 0 when omitted. (optional)     - parameter limit: (query) The maximum number of movements returned in one page. Defaults to 25 when omitted; the answer echoes the  window back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed  without counting the items. (optional)     - parameter serviceName: (query) The wallet services whose movements are kept, named the way the billing catalogue names them - `backup`,  `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field of  `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not sell  fails the call with 404, and an omitted list keeps every service. A bare string is accepted in place of an  array for backward compatibility. (optional)     - parameter startDate: (query) The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, so a  movement at the edge of the period falls where the portal sees it; defaults to the portal creation date. (optional)     - parameter endDate: (query) The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)     - parameter participantName: (query) The participant whose movements are kept - the account the accounting service records as the cause of a  movement. A movement caused by a portal user carries that user ID here, and one caused by the portal itself  carries the customer name; surrounding whitespace is trimmed, and an omitted value keeps every participant. (optional)     - parameter credit: (query) Whether movements that add money to the wallet - top-ups, bonus credits and corrections in the portal's  favour - are kept. Both directions are reported when neither this nor `debit` is given. (optional)     - parameter debit: (query) Whether movements that take money out of the wallet - the charges of the wallet services, expired bonuses and  refunds of wallet money to the customer - are kept. Both directions are reported when neither this nor  `credit` is given. (optional)     - parameter type: (query) The kind of movement to keep, which says what caused the money to move rather than how it ended. Every kind  is reported when it is omitted. (optional)     - parameter status: (query) The outcome to keep. A movement that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is reported when this is omitted. (optional)     - parameter orderBy: (query) The name of the field the movements are sorted by, spelled as the accounting service names it, such as  `StartDate` or `ServiceName`. Surrounding whitespace is trimmed, and the accounting service applies its own  ordering when this is omitted. (optional)     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ReportWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerOperations(offset: Int? = nil, limit: Int? = nil, serviceName: [String]? = nil, startDate: Date? = nil, endDate: Date? = nil, participantName: String? = nil, credit: Bool? = nil, debit: Bool? = nil, type: OperationType? = nil, status: OperationStatus? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ReportWrapper {
        return try await getCustomerOperationsWithRequestBuilder(offset: offset, limit: limit, serviceName: serviceName, startDate: startDate, endDate: endDate, participantName: participantName, credit: credit, debit: debit, type: type, status: status, orderBy: orderBy, orderType: orderType, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the wallet operations
     
     See also:
     REST API Reference for getCustomerOperations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations/
     
     - GET /api/2.0/portal/payment/customer/operations
     - Returns a page of the money movements of the portal wallet and its bonus balance. The movements are top-ups,  service charges, refunds, corrections, bonus credits, and bonus expirations. A movement keeps its whole amount  in `credit` or `debit`, and `sources` gives the part on the bonus. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. If the portal has no billing customer, the call returns an empty result.  The call is read-only. All filters are optional. If `serviceName` has a name that the installation does not  sell, the call returns 404. If neither `credit` nor `debit` is set, the list has both directions. AI usage  paid with the portal's own provider keys has the service names `ai-tools-byok` and `ai-search-byok`. The  `serviceName` filter accepts them. Such a movement looks like its AI service, with `byok` set. By default,  `offset` is 0 and `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and  `currentPage`. To get the same data as a file, use `POST api/2.0/portal/payment/customer/operationsreport`. To  get the totals per service, use `GET api/2.0/portal/payment/customer/usage`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter offset: (query) The number of movements to skip before the first one returned, for walking through a long history page by  page. Counted after the filters and the ordering are applied, and starts at 0 when omitted. (optional)
     - parameter limit: (query) The maximum number of movements returned in one page. Defaults to 25 when omitted; the answer echoes the  window back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed  without counting the items. (optional)
     - parameter serviceName: (query) The wallet services whose movements are kept, named the way the billing catalogue names them - `backup`,  `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field of  `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not sell  fails the call with 404, and an omitted list keeps every service. A bare string is accepted in place of an  array for backward compatibility. (optional)
     - parameter startDate: (query) The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, so a  movement at the edge of the period falls where the portal sees it; defaults to the portal creation date. (optional)
     - parameter endDate: (query) The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)
     - parameter participantName: (query) The participant whose movements are kept - the account the accounting service records as the cause of a  movement. A movement caused by a portal user carries that user ID here, and one caused by the portal itself  carries the customer name; surrounding whitespace is trimmed, and an omitted value keeps every participant. (optional)
     - parameter credit: (query) Whether movements that add money to the wallet - top-ups, bonus credits and corrections in the portal's  favour - are kept. Both directions are reported when neither this nor `debit` is given. (optional)
     - parameter debit: (query) Whether movements that take money out of the wallet - the charges of the wallet services, expired bonuses and  refunds of wallet money to the customer - are kept. Both directions are reported when neither this nor  `credit` is given. (optional)
     - parameter type: (query) The kind of movement to keep, which says what caused the money to move rather than how it ended. Every kind  is reported when it is omitted. (optional)
     - parameter status: (query) The outcome to keep. A movement that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is reported when this is omitted. (optional)
     - parameter orderBy: (query) The name of the field the movements are sorted by, spelled as the accounting service names it, such as  `StartDate` or `ServiceName`. Surrounding whitespace is trimmed, and the accounting service applies its own  ordering when this is omitted. (optional)
     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ReportWrapper> 
     */
    open class func getCustomerOperationsWithRequestBuilder(offset: Int? = nil, limit: Int? = nil, serviceName: [String]? = nil, startDate: Date? = nil, endDate: Date? = nil, participantName: String? = nil, credit: Bool? = nil, debit: Bool? = nil, type: OperationType? = nil, status: OperationStatus? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ReportWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/operations"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "offset": (wrappedValue: offset?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limit": (wrappedValue: limit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "serviceName": (wrappedValue: serviceName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startDate": (wrappedValue: startDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "endDate": (wrappedValue: endDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "participantName": (wrappedValue: participantName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "credit": (wrappedValue: credit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "debit": (wrappedValue: debit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "type": (wrappedValue: type?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "status": (wrappedValue: status?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderBy": (wrappedValue: orderBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderType": (wrappedValue: orderType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ReportWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the operations report status
     
     See also:
     REST API Reference for getCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerOperationsReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getCustomerOperationsReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the operations report status
     
     See also:
     REST API Reference for getCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations-report/
     
     - GET /api/2.0/portal/payment/customer/operationsreport
     - Returns the state of the `xlsx` operations report that the caller started with  `POST api/2.0/portal/payment/customer/operationsreport`. This is the call to poll. Repeat it until  `isCompleted` is true. While the build runs, `percentage` shows its progress. When the file is ready,  `resultFileId`, `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of  the caller. If the build fails, `error` is filled in. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. It returns only the operations report of the caller, not the service  usage or monthly usage reports. An empty result means that the caller has no operations report. Either none  was started, or the job was stopped or removed. Starting a new report removes the completed job. So read the  file link from the first answer with `isCompleted` true.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getCustomerOperationsReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/operationsreport"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the customer service usage
     
     See also:
     REST API Reference for getCustomerServiceUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage/
     - parameter serviceName: (query) The wallet services whose consumption is added up, named the way the billing catalogue names them -  `backup`, `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field  of `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not  sell fails the call with 404, and an omitted list covers every service. (optional)     - parameter participantName: (query) The participant whose consumption is added up - the account the accounting service records as the consumer.  Consumption caused by a portal user carries that user ID here; surrounding whitespace is trimmed, and an  omitted value covers every participant. (optional)     - parameter status: (query) The outcome to keep. Consumption that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is counted when this is omitted. (optional)     - parameter startDate: (query) The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, and  defaults to the portal creation date. (optional)     - parameter endDate: (query) The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)     - parameter metadata: (query) The usage annotations a wallet service records alongside its consumption, as the key and value pairs that  must all match for a record to be counted, passed as `metadata[key]=value`. The keys are chosen by the service  that writes them, so read them off the `metadata` of the records already returned rather than guessing; an  omitted map counts every record. (optional)     - parameter offset: (query) The number of per-service totals to skip before the first one returned. Counted after the filters and the  ordering are applied, and starts at 0 when omitted. (optional)     - parameter limit: (query) The maximum number of per-service totals returned in one page. Defaults to 25 when omitted; the answer echoes  the window back with its paging information, so the next `offset` can be computed without counting the items. (optional)     - parameter orderBy: (query) The name of the field the per-service totals are sorted by, spelled as the accounting service names it, such  as `ServiceName` or `StartDate`. Surrounding whitespace is trimmed, and the accounting service applies its  own ordering when this is omitted. (optional)     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)     - parameter mergeByok: (query) Whether the AI consumption paid with the portal's own provider keys - `ai-tools-byok`, `ai-search-byok` - is  added into the total of its AI service instead of being a total of its own. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomerServiceUsageReportWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerServiceUsage(serviceName: [String]? = nil, participantName: String? = nil, status: OperationStatus? = nil, startDate: Date? = nil, endDate: Date? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, mergeByok: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerServiceUsageReportWrapper {
        return try await getCustomerServiceUsageWithRequestBuilder(serviceName: serviceName, participantName: participantName, status: status, startDate: startDate, endDate: endDate, metadata: metadata, offset: offset, limit: limit, orderBy: orderBy, orderType: orderType, mergeByok: mergeByok, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the customer service usage
     
     See also:
     REST API Reference for getCustomerServiceUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage/
     
     - GET /api/2.0/portal/payment/customer/usage
     - Returns the consumption and the cost of each wallet service of the portal, added up per service. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service.  If the portal has no billing customer, the call returns an empty result. The call is read-only. All filters  are optional. The call skips a `metadata` pair whose value is empty or blank. If `serviceName` has a name that  the installation does not sell, the call returns 404. The amounts use the unit of each service. For AI tools,  the unit is tokens, not AI credits. AI usage paid with the  portal's own provider keys has totals of its own, `ai-tools-byok` and `ai-search-byok`. They have the title of  their AI service and `byok` set, and `serviceName` accepts these names. With `mergeByok=true`, the call adds  them to the totals of their AI services. To list the charges behind the totals, use  `GET api/2.0/portal/payment/customer/operations`. To get the same figures as a file, use  `POST api/2.0/portal/payment/customer/usage/report`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter serviceName: (query) The wallet services whose consumption is added up, named the way the billing catalogue names them -  `backup`, `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field  of `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not  sell fails the call with 404, and an omitted list covers every service. (optional)
     - parameter participantName: (query) The participant whose consumption is added up - the account the accounting service records as the consumer.  Consumption caused by a portal user carries that user ID here; surrounding whitespace is trimmed, and an  omitted value covers every participant. (optional)
     - parameter status: (query) The outcome to keep. Consumption that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is counted when this is omitted. (optional)
     - parameter startDate: (query) The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, and  defaults to the portal creation date. (optional)
     - parameter endDate: (query) The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)
     - parameter metadata: (query) The usage annotations a wallet service records alongside its consumption, as the key and value pairs that  must all match for a record to be counted, passed as `metadata[key]=value`. The keys are chosen by the service  that writes them, so read them off the `metadata` of the records already returned rather than guessing; an  omitted map counts every record. (optional)
     - parameter offset: (query) The number of per-service totals to skip before the first one returned. Counted after the filters and the  ordering are applied, and starts at 0 when omitted. (optional)
     - parameter limit: (query) The maximum number of per-service totals returned in one page. Defaults to 25 when omitted; the answer echoes  the window back with its paging information, so the next `offset` can be computed without counting the items. (optional)
     - parameter orderBy: (query) The name of the field the per-service totals are sorted by, spelled as the accounting service names it, such  as `ServiceName` or `StartDate`. Surrounding whitespace is trimmed, and the accounting service applies its  own ordering when this is omitted. (optional)
     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)
     - parameter mergeByok: (query) Whether the AI consumption paid with the portal's own provider keys - `ai-tools-byok`, `ai-search-byok` - is  added into the total of its AI service instead of being a total of its own. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomerServiceUsageReportWrapper> 
     */
    open class func getCustomerServiceUsageWithRequestBuilder(serviceName: [String]? = nil, participantName: String? = nil, status: OperationStatus? = nil, startDate: Date? = nil, endDate: Date? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, mergeByok: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomerServiceUsageReportWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "serviceName": (wrappedValue: serviceName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "participantName": (wrappedValue: participantName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "status": (wrappedValue: status?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startDate": (wrappedValue: startDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "endDate": (wrappedValue: endDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadata": (wrappedValue: metadata?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: false),
            "offset": (wrappedValue: offset?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limit": (wrappedValue: limit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderBy": (wrappedValue: orderBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderType": (wrappedValue: orderType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "mergeByok": (wrappedValue: mergeByok?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomerServiceUsageReportWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the service usage report status
     
     See also:
     REST API Reference for getCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCustomerServiceUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getCustomerServiceUsageReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the service usage report status
     
     See also:
     REST API Reference for getCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage-report/
     
     - GET /api/2.0/portal/payment/customer/usage/report
     - Returns the state of the `xlsx` service usage report that the caller started with  `POST api/2.0/portal/payment/customer/usage/report`. This is the call to poll. Repeat it until `isCompleted`  is true. While the build runs, `percentage` shows its progress. When the file is ready, `resultFileId`,  `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of the caller. If  the build fails, `error` is filled in. If the portal has no billing customer, the call returns 404. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service.  The call is read-only. It returns only the service usage report of the caller, not the operations or monthly  usage reports. An empty result means that the caller has no service usage report. Either none was started, or  the job was stopped or removed. Starting a new report removes the completed job. So read the file link from  the first answer with `isCompleted` true.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getCustomerServiceUsageReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the top-up invoice
     
     See also:
     REST API Reference for getDepositInvoice Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deposit-invoice/
     - parameter id: (path) The ID of the top-up, taken from the `id` field of `GET api/2.0/portal/payment/customer/deposits`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDepositInvoice(id: Int64, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getDepositInvoiceWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the top-up invoice
     
     See also:
     REST API Reference for getDepositInvoice Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deposit-invoice/
     
     - GET /api/2.0/portal/payment/customer/deposits/{id}/invoice
     - Returns the address of the invoice page for one top-up of the portal wallet. The address is absolute and leads  to the billing provider. A top-up has an invoice only if `hasInvoice` is true. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The caller does  not have to be the payer. The call is read-only. Do not store the address. Request it right before the user  opens the invoice. The call returns 404 for an unknown top-up, a top-up without an invoice, or no billing  customer. If the billing or accounting service rejects the request or does not answer, the call returns 402. A  later retry may succeed.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter id: (path) The ID of the top-up, taken from the `id` field of `GET api/2.0/portal/payment/customer/deposits`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getDepositInvoiceWithRequestBuilder(id: Int64, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/portal/payment/customer/deposits/{id}/invoice"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the global service limit
     
     See also:
     REST API Reference for getGlobalServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-global-service-limit/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getGlobalServiceLimit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper {
        return try await getGlobalServiceLimitWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the global service limit
     
     See also:
     REST API Reference for getGlobalServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-global-service-limit/
     
     - GET /api/2.0/portal/payment/servicelimit/global
     - Returns the spending limit on the AI services for every user. It applies to each user separately, if the user  has no personal limit in force. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call is read-only. The answer has no spending, since each user has  their own. To read the spending of each user, use `GET api/2.0/portal/payment/servicelimit/participants`. The  `periodEnd` field shows when the current period ends for everyone, and is null for a lifetime limit. If the  limit is not set or was deleted, the call returns 200 with a null `response`. To create it, use `POST  api/2.0/portal/payment/servicelimit` with the scope `Global`. A turned-off limit is returned with `enabled`  false. If the portal has no billing customer, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitWrapper> 
     */
    open class func getGlobalServiceLimitWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit/global"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the open top-up status
     
     See also:
     REST API Reference for getOpenDeposit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-open-deposit/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: OpenDepositWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getOpenDeposit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> OpenDepositWrapper {
        return try await getOpenDepositWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the open top-up status
     
     See also:
     REST API Reference for getOpenDeposit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-open-deposit/
     
     - GET /api/2.0/portal/payment/deposit/open
     - Returns whether the portal wallet has a top-up that is not finished yet. Call it before the payer tops up the  wallet, to warn about an earlier top-up. It returns those top-ups in `deposits`, oldest first, each with its  amount before tax. The list is empty when no top-up is open. Only the payer can call it. Other callers get 403.  The payer is the portal user whose email is the email of the billing customer. The call also returns 403 if the  installation has no billing service. The call is read-only. It asks the billing service on every call, so the  answer is current. The call blocks nothing. A top-up with `POST api/2.0/portal/payment/deposit` works whatever this call returns. The call  returns 404 if the portal has no billing customer. It also returns 404 if the billing service did not answer  when the customer was read. If the billing service cannot check the top-ups, the call returns 402. It also  returns 402 for a top-up status this version does not know. A later retry may succeed. By default, the limit is  10 calls a minute per user. More calls return 429.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<OpenDepositWrapper> 
     */
    open class func getOpenDepositWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<OpenDepositWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/deposit/open"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<OpenDepositWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the user service limits
     
     See also:
     REST API Reference for getParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-participant-service-limits/
     - parameter offset: (query) The number of limits to skip before the first one returned, counted in the sort order of the list. (optional)     - parameter limit: (query) The largest number of limits one page holds. (optional)     - parameter orderBy: (query) The field the list is sorted by: the user a limit applies to, or the moment it was created. (optional)     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitReportWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getParticipantServiceLimits(offset: Int? = nil, limit: Int? = nil, orderBy: ServiceLimitOrderBy? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitReportWrapper {
        return try await getParticipantServiceLimitsWithRequestBuilder(offset: offset, limit: limit, orderBy: orderBy, orderType: orderType, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the user service limits
     
     See also:
     REST API Reference for getParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-participant-service-limits/
     
     - GET /api/2.0/portal/payment/servicelimit/participants
     - Returns a page of the spending limits on the AI services that apply to the portal users. Each item has what  the user spent in the current period and what is left. Requires a DocSpace admin. Other callers get 403. The  call also returns 403 if the installation has no billing service. If the portal has no billing customer, the  call returns 404. The call is read-only. If the portal has no limits, the page is empty. A personal limit wins  over the limit for every user. An item with the scope `Custom` is a personal limit. An item with the scope  `Global` is the limit for every user. Its ID repeats for each user that it applies to. The list has no  turned-off limits. A user who has not used the AI services yet can be missing. By default, `offset` is 0 and  `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and `currentPage`. By default,  the newest limits come first. The call returns 400 if `offset`, `limit`, `orderBy`, or `orderType` is out of  range.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter offset: (query) The number of limits to skip before the first one returned, counted in the sort order of the list. (optional)
     - parameter limit: (query) The largest number of limits one page holds. (optional)
     - parameter orderBy: (query) The field the list is sorted by: the user a limit applies to, or the moment it was created. (optional)
     - parameter orderType: (query) The direction the field named in `orderBy` is sorted in. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitReportWrapper> 
     */
    open class func getParticipantServiceLimitsWithRequestBuilder(offset: Int? = nil, limit: Int? = nil, orderBy: ServiceLimitOrderBy? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitReportWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit/participants"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "offset": (wrappedValue: offset?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limit": (wrappedValue: limit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderBy": (wrappedValue: orderBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "orderType": (wrappedValue: orderType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitReportWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the billing account page
     
     See also:
     REST API Reference for getPaymentAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-account/
     - parameter backUrl: (query) The absolute address the billing account page should offer as its way back. It is appended to the returned  portal-relative address as a query parameter rather than followed here, and omitting it yields the bare  address of the page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPaymentAccount(backUrl: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPaymentAccountWithRequestBuilder(backUrl: backUrl, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the billing account page
     
     See also:
     REST API Reference for getPaymentAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-account/
     
     - GET /api/2.0/portal/payment/account
     - Returns the address of the portal page where the payer manages the billing account. The page shows the payment  method, the invoices, and the receipts. The address is relative to the portal root. The call adds `backUrl` to  the address as a query parameter. If the portal has no billing customer, the call returns an empty result to  any caller. The payer is the portal user whose email is the email of the billing customer. Otherwise, only the  payer or the portal owner can call it. Other callers get 403. The call also returns 403 if the installation  has no billing service. The call is read-only. If `backUrl` is not a valid URL or is too long, the call  returns 400. The page buys nothing. To buy a plan, use `PUT api/2.0/portal/payment/url`. To attach a payment  method, use `GET api/2.0/portal/payment/checkoutsetupurl`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter backUrl: (query) The absolute address the billing account page should offer as its way back. It is appended to the returned  portal-relative address as a query parameter rather than followed here, and omitting it yields the bare  address of the page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPaymentAccountWithRequestBuilder(backUrl: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/account"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "backUrl": (wrappedValue: backUrl?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the billing currencies
     
     See also:
     REST API Reference for getPaymentCurrencies Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-currencies/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CurrenciesArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPaymentCurrencies(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CurrenciesArrayWrapper {
        return try await getPaymentCurrenciesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the billing currencies
     
     See also:
     REST API Reference for getPaymentCurrencies Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-currencies/
     
     - GET /api/2.0/portal/payment/currencies
     - Returns the currencies of the plan prices for the portal. The first item is always the default currency, USD.  The second item, if any, is the currency of the region of the request. The call finds that region from the IP  address of the caller or the language of the portal owner. If no product has a price in the currency of that  region, the list has only the first item. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. The call is read-only. The wallet uses other currencies, the  accounting currencies. To read them with the balance, use `GET api/2.0/portal/payment/customer/balance`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CurrenciesArrayWrapper> 
     */
    open class func getPaymentCurrenciesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CurrenciesArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/currencies"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CurrenciesArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the purchasable quotas
     
     See also:
     REST API Reference for getPaymentQuotas Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-quotas/
     - parameter wallet: (query) Which side of the catalogue is listed: `true` keeps the services paid out of the portal wallet, `false` keeps  the subscription plans, and omitting it keeps both. (optional)     - parameter additional: (query) Which layer of the catalogue is listed: `true` keeps the add-ons that extend a plan, `false` keeps the plans  themselves, and omitting it keeps both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: QuotaArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPaymentQuotas(wallet: Bool? = nil, additional: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> QuotaArrayWrapper {
        return try await getPaymentQuotasWithRequestBuilder(wallet: wallet, additional: additional, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the purchasable quotas
     
     See also:
     REST API Reference for getPaymentQuotas Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-quotas/
     
     - GET /api/2.0/portal/payment/quotas
     - Returns the quotas that the portal can buy: the paid plans and the wallet services. Each quota has its price,  features, and limits, so you can build a pricing page from the list. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The  list has only the visible quotas, the newest first. The filters `wallet` and `additional` narrow the list, and  an omitted filter keeps both kinds. If the portal is on a non-profit quota, `additional=false` returns only  that quota. The list does not mark the current quota of the portal. To read it, use  `GET api/2.0/portal/payment/quota`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter wallet: (query) Which side of the catalogue is listed: `true` keeps the services paid out of the portal wallet, `false` keeps  the subscription plans, and omitting it keeps both. (optional)
     - parameter additional: (query) Which layer of the catalogue is listed: `true` keeps the add-ons that extend a plan, `false` keeps the plans  themselves, and omitting it keeps both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<QuotaArrayWrapper> 
     */
    open class func getPaymentQuotasWithRequestBuilder(wallet: Bool? = nil, additional: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<QuotaArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/quotas"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "wallet": (wrappedValue: wallet?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "additional": (wrappedValue: additional?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<QuotaArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the payment page URL
     
     See also:
     REST API Reference for getPaymentUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-url/
     - parameter paymentUrlRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPaymentUrl(paymentUrlRequestDto: PaymentUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPaymentUrlWithRequestBuilder(paymentUrlRequestDto: paymentUrlRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the payment page URL
     
     See also:
     REST API Reference for getPaymentUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-url/
     
     - PUT /api/2.0/portal/payment/url
     - Starts the purchase of a monthly paid plan for the portal and returns the URL of the hosted checkout page.  Nothing is bought until the buyer completes that page. The plan becomes active after the payment provider  confirms the payment. Requires a DocSpace admin. Other callers get 403. It also returns 403 if the  installation has no billing service. The call itself is read-only, so you can repeat it. If the portal already  has a paid plan, the call returns an empty result. If the billing service fails, the call also returns an empty  result. Repeated calls then return it for up to 10 minutes. To change a paid plan, use  `PUT api/2.0/portal/payment/update`. The URL carries the email of the caller and the language of the request.  It also carries a currency that the call picks from the IP address of the caller. The page redirects to  `successUrl` or `backUrl` when the buyer finishes or cancels. Take a monthly plan for `quantity` from  `GET api/2.0/portal/payment/quotas`. The call returns 400 if `quantity` holds more than one product or a  quantity of zero or less. It also returns 400 for a yearly plan or a wallet service. To buy wallet services,  use `PUT api/2.0/portal/payment/updatewallet`. The call returns 402 if the portal already exceeds a limit of  the requested plan. These limits cover admins, users, rooms, AI agents, and storage.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter paymentUrlRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPaymentUrlWithRequestBuilder(paymentUrlRequestDto: PaymentUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/url"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: paymentUrlRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the product prices
     
     See also:
     REST API Reference for getPortalPrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-prices/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: GetPortalPrices200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalPrices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> GetPortalPrices200Response {
        return try await getPortalPricesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the product prices
     
     See also:
     REST API Reference for getPortalPrices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-prices/
     
     - GET /api/2.0/portal/payment/prices
     - Returns the price of one unit of each product that the portal can buy. The keys are the product names that  `quantity` takes in the purchase operations. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. The call is read-only. All prices are in one currency,  which the call picks from the IP address of the caller. If no product has a price in that currency, the call  uses EUR in Europe and USD elsewhere. A product without a price in the chosen currency has the price 0. So 0  means that the product has no price, not that it is free. To read the currencies of the portal, use  `GET api/2.0/portal/payment/currencies`. To read the current plan with its limits and usage, use  `GET api/2.0/portal/payment/quota`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<GetPortalPrices200Response> 
     */
    open class func getPortalPricesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<GetPortalPrices200Response> {
        let localVariablePath = "/api/2.0/portal/payment/prices"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<GetPortalPrices200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the current plan and limits
     
     See also:
     REST API Reference for getQuotaPaymentInformation Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-quota-payment-information/
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: QuotaWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getQuotaPaymentInformation(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> QuotaWrapper {
        return try await getQuotaPaymentInformationWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the current plan and limits
     
     See also:
     REST API Reference for getQuotaPaymentInformation Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-quota-payment-information/
     
     - GET /api/2.0/portal/payment/quota
     - Returns the quota of the portal, paid or free, with the limits of its features and their usage. Any signed-in  user can call it, except a guest. A guest gets 403. The call is read-only. By default, the call reads the plan  from the cache. With `refresh=true`, it reads the plan from the billing service, so use it right after a  purchase. The answer depends on the user type of the caller. A DocSpace admin or the portal owner gets the  price, the due date, and all features. A room admin gets only the `manager`, `room`, `total_size`, and  `statistic` features. A user gets only the `total_size` feature. For a room admin and a user, `price` is an  empty object and `dueDate` is missing. If the plan has the `statistic` feature or the installation is  standalone, every caller gets `usersQuota`, `roomsQuota`, `aiAgentsQuota`, and `tenantCustomQuota`. To read the  quotas that the portal can buy, use `GET api/2.0/portal/payment/quotas`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter refresh: (query) Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<QuotaWrapper> 
     */
    open class func getQuotaPaymentInformationWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<QuotaWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/quota"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "refresh": (wrappedValue: refresh?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<QuotaWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get restricted AI models
     
     See also:
     REST API Reference for getRestrictedAiModels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restricted-ai-models/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: RestrictedAiModelsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRestrictedAiModels(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RestrictedAiModelsWrapper {
        return try await getRestrictedAiModelsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get restricted AI models
     
     See also:
     REST API Reference for getRestrictedAiModels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restricted-ai-models/
     
     - GET /api/2.0/portal/payment/ai-model/restrictions
     - Returns the AI chat models that no user of the portal can pick. Requires a DocSpace admin. Other callers  get 403. The call is read-only. If the installation has no billing service or AI tools is off, the call returns an  empty set. That answer looks the same as a portal without restrictions. An empty `models` means that every  model of `GET api/2.0/portal/payment/ai-prices` is allowed. The call returns 402 if AI tools is on but the  billing service has no customer or fails. To replace the set, use  `PUT api/2.0/portal/payment/ai-model/restrictions`. If the AI gateway does not answer or fails, the call returns  502.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RestrictedAiModelsWrapper> 
     */
    open class func getRestrictedAiModelsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RestrictedAiModelsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/ai-model/restrictions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RestrictedAiModelsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a service limit
     
     See also:
     REST API Reference for getServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-service-limit/
     - parameter id: (path) The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getServiceLimit(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper {
        return try await getServiceLimitWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a service limit
     
     See also:
     REST API Reference for getServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-service-limit/
     
     - GET /api/2.0/portal/payment/servicelimit/{id}
     - Returns one spending limit on the AI services of the portal by its ID. A limit applies to the portal as a  whole, to every user, or to one user. Requires a DocSpace admin. Other callers get 403. The call also returns  403 if the installation has no billing service. The call is read-only. The answer has the scope, thresholds,  period, and state of the limit, but no spending. To read the spending of the portal, use  `GET api/2.0/portal/payment/servicelimit/total`. To read the spending of each user, use  `GET api/2.0/portal/payment/servicelimit/participants`. The call returns 404 if the portal has no billing  customer or no AI service limit with this ID. If `id` is zero or negative, the call returns 400.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter id: (path) The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitWrapper> 
     */
    open class func getServiceLimitWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitWrapper> {
        var localVariablePath = "/api/2.0/portal/payment/servicelimit/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the subscription balance information
     
     See also:
     REST API Reference for getSubscriptionBalanceInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-subscription-balance-info/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SubscriptionBalanceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSubscriptionBalanceInfo(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SubscriptionBalanceWrapper {
        return try await getSubscriptionBalanceInfoWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the subscription balance information
     
     See also:
     REST API Reference for getSubscriptionBalanceInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-subscription-balance-info/
     
     - GET /api/2.0/portal/payment/subscription/balance
     - Returns the unused part of the current paid subscription period of the portal, in money. This is the credit  that `POST api/2.0/portal/payment/subscription/movetowallet` moves to the wallet. If the portal has no billing  customer, the call returns 404. The payer is the portal user whose email is the email of the billing customer.  Only the payer can call it. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. If the plan is a trial, the call returns 402. It also returns 402 if  the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. It also returns 402 if  the billing service fails or cannot be reached. If the paid plan has no subscription, the call returns 404. If  the paid plan is a wallet product or has no product ID, the call returns 400. The figures are for the moment  of the call, so they change between calls.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SubscriptionBalanceWrapper> 
     */
    open class func getSubscriptionBalanceInfoWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SubscriptionBalanceWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/subscription/balance"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SubscriptionBalanceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the wallet service settings
     
     See also:
     REST API Reference for getTenantWalletServiceSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-service-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantWalletServiceSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantWalletServiceSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletServiceSettingsWrapper {
        return try await getTenantWalletServiceSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the wallet service settings
     
     See also:
     REST API Reference for getTenantWalletServiceSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-service-settings/
     
     - GET /api/2.0/portal/payment/servicessettings
     - Returns the wallet services that an admin turned on for the portal by hand. The services that the plan pays  for are not listed. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. The portal does not need a billing customer. The call is read-only. If no  service was turned on, `enabledServices` is empty. To read the services that run on the portal, use  `GET api/2.0/portal/payment/activeservices`. To change one entry, use  `POST api/2.0/portal/payment/servicestate`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantWalletServiceSettingsWrapper> 
     */
    open class func getTenantWalletServiceSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantWalletServiceSettingsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicessettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantWalletServiceSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the auto top-up settings
     
     See also:
     REST API Reference for getTenantWalletSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantWalletSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantWalletSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletSettingsWrapper {
        return try await getTenantWalletSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the auto top-up settings
     
     See also:
     REST API Reference for getTenantWalletSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-settings/
     
     - GET /api/2.0/portal/payment/topupsettings
     - Returns the automatic top-up settings of the portal wallet. Requires a DocSpace admin. Other callers get 403.  The portal does not need a billing customer or a billing service. The call is read-only. If the portal never set  up the top-up, the call returns the defaults. Then `enabled` is false, `currency` is null, and `minBalance` and  `upToBalance` are 0. These zeros are out of range for `POST api/2.0/portal/payment/topupsettings`. So send real  values instead of the defaults. Until the portal first saves the settings, `lastModified` is  `0001-01-01T00:00:00`. The portal sets `lowBalanceThreshold` and `lowBalanceNotified`. You cannot set them. A  save with `enabled` true clears `lowBalanceNotified`, and one with false resets `lowBalanceThreshold`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantWalletSettingsWrapper> 
     */
    open class func getTenantWalletSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantWalletSettingsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/topupsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantWalletSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the portal service limit
     
     See also:
     REST API Reference for getTotalServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-total-service-limit/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTotalServiceLimit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper {
        return try await getTotalServiceLimitWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal service limit
     
     See also:
     REST API Reference for getTotalServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-total-service-limit/
     
     - GET /api/2.0/portal/payment/servicelimit/total
     - Returns the spending limit on the AI services for the portal as a whole. The spending of all users counts  towards this limit. The answer also has the spending in the current period and what is left. What is left  already subtracts the expected cost of AI operations that still run. Requires a DocSpace admin. Other callers  get 403. The call also returns 403 if the installation has no billing service. The call is read-only. The AI  services check this limit together with the limits of the users. So a user can reach it before their own limit.  If the limit is not set or was deleted, the call returns 200 with a null `response`. To create it, use `POST  api/2.0/portal/payment/servicelimit` with the scope `Total`. A turned-off limit is returned with `enabled`  false. If the portal has no billing customer, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitWrapper> 
     */
    open class func getTotalServiceLimitWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit/total"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a wallet service
     
     See also:
     REST API Reference for getWalletService Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-service/
     - parameter service: (query) The service to look up, given by its catalogue name. A service this installation does not sell answers 404,  and the whole catalogue is `GET api/2.0/portal/payment/walletservices`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: WalletServiceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWalletService(service: TenantWalletService, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WalletServiceWrapper {
        return try await getWalletServiceWithRequestBuilder(service: service, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a wallet service
     
     See also:
     REST API Reference for getWalletService Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-service/
     
     - GET /api/2.0/portal/payment/walletservice
     - Returns one wallet service by its name. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. The call returns 404 if the installation  does not sell the service. It also returns 404 for AI tools and AI search while AI is turned off for the  portal. If `service` is empty or is not a wallet service, the call returns 400. The item has the fields of an  item of `GET api/2.0/portal/payment/walletservices`. Unlike that list, it does not group the variants of a  service in `innerServices`. The price is in the currency of the request.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter service: (query) The service to look up, given by its catalogue name. A service this installation does not sell answers 404,  and the whole catalogue is `GET api/2.0/portal/payment/walletservices`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<WalletServiceWrapper> 
     */
    open class func getWalletServiceWithRequestBuilder(service: TenantWalletService, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<WalletServiceWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/walletservice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "service": (wrappedValue: service.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<WalletServiceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get wallet services
     
     See also:
     REST API Reference for getWalletServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-services/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: WalletServiceArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWalletServices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WalletServiceArrayWrapper {
        return try await getWalletServicesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get wallet services
     
     See also:
     REST API Reference for getWalletServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-services/
     
     - GET /api/2.0/portal/payment/walletservices
     - Returns every service that the portal can pay for from its wallet. The services are extra admins, disk  storage, backup, AI tools, AI search, and Docs Connect. Each item has the price of a unit, the unit, and  whether the service is turned on. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. Variants of one service form a group. The  visible variant holds the others in `innerServices`. If AI is turned off for the portal, the list has no AI  services. To read the services that run on the portal, use `GET api/2.0/portal/payment/activeservices`. To  read one service, use `GET api/2.0/portal/payment/walletservice`. To turn a service on or off, use  `POST api/2.0/portal/payment/servicestate`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<WalletServiceArrayWrapper> 
     */
    open class func getWalletServicesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<WalletServiceArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/walletservices"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<WalletServiceArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Move the subscription to the wallet
     
     See also:
     REST API Reference for moveSubscriptionToWallet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/move-subscription-to-wallet/
     - parameter quantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func moveSubscriptionToWallet(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await moveSubscriptionToWalletWithRequestBuilder(quantityRequestDto: quantityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Move the subscription to the wallet
     
     See also:
     REST API Reference for moveSubscriptionToWallet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/move-subscription-to-wallet/
     
     - POST /api/2.0/portal/payment/subscription/movetowallet
     - Ends the paid subscription of the portal and moves the portal to the wallet. First, the call adds the unused  balance of the period to the wallet. If the wallet and the bonus balance fall short, it tops up the wallet from  the payment method. Then it buys the requested admins as a wallet service and spends the bonus first. To read  the credit beforehand, use `GET api/2.0/portal/payment/subscription/balance`. The payer is the user with the  email of the billing customer. Only the payer can call it. Other callers get 403. The call spends money and  cannot be undone. Do not repeat it. It returns `true` if it bought the admins. If the purchase fails, it returns  `false` with 200. The portal then stays on the wallet with the moved money. To buy the admins after that, use  `Add` in `PUT api/2.0/portal/payment/updatewallet`. With a delayed payment method, the wallet and the bonus must  already cover the price. By default, the limit is 10 calls a minute per user. More calls return 429. The call  returns 403 if the installation has no billing service or the customer has no payment method. It returns 404 if  the portal has no billing customer or its paid plan has no subscription. The call returns 400 if `quantity`  names a product other than `adminwallet` or `adminwalletyear`. These are the monthly and the yearly admins  plans. A monthly subscription moves to `adminwallet` only, and a yearly one to `adminwalletyear` only. If  the plan does not have the period of the subscription, the call returns 400. The call also returns 400 for  zero admins or fewer than the portal already has. It also returns 400 if the paid plan is a wallet product.  The call returns 402 if the plan  is a trial or the balance cannot be moved. It also returns 402 if the tariff is restricted, as `restricted` of  `GET api/2.0/portal/tariff` shows. Two errors come after the subscription has ended. If the wallet and  the bonus still fall short after the top-up, the call returns 402. If the wallet balance cannot be read, the  call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter quantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func moveSubscriptionToWalletWithRequestBuilder(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/subscription/movetowallet"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: quantityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Contact the sales team
     
     See also:
     REST API Reference for sendPaymentRequest Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-payment-request/
     - parameter salesRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendPaymentRequest(salesRequestDto: SalesRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await sendPaymentRequestWithRequestBuilder(salesRequestDto: salesRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Contact the sales team
     
     See also:
     REST API Reference for sendPaymentRequest Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-payment-request/
     
     - POST /api/2.0/portal/payment/request
     - Sends a message from the portal to the ONLYOFFICE sales team. Use it to ask for a quote, an invoice, or a plan  that cannot be bought online. The team sends the answer to `email`. Requires a DocSpace admin. Other callers  get 403. The call queues an email and changes no plan, quota, or payment. Do not repeat it. Each call sends  the message again. The response has no body. The call returns 400 if `email` is not a valid address or a field  is empty. By default, the limit is 10 calls a minute per user. More calls return 429.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter salesRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func sendPaymentRequestWithRequestBuilder(salesRequestDto: SalesRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/payment/request"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: salesRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the user service limits
     
     See also:
     REST API Reference for setParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-participant-service-limits/
     - parameter setParticipantServiceLimitsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Int32Wrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setParticipantServiceLimits(setParticipantServiceLimitsRequestDto: SetParticipantServiceLimitsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper {
        return try await setParticipantServiceLimitsWithRequestBuilder(setParticipantServiceLimitsRequestDto: setParticipantServiceLimitsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the user service limits
     
     See also:
     REST API Reference for setParticipantServiceLimits Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-participant-service-limits/
     
     - PUT /api/2.0/portal/payment/servicelimit/participants
     - Sets the same personal spending limit on the AI services for each listed portal user. It replaces the personal  limit that a user already has and turns it on. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call returns 400 if neither `amountValue` nor `quantityValue` is set. If a user in `userIds` does  not exist, the call returns 404. The call changes data. A user listed twice gets one limit. The call returns  400 for an empty list or more than 1000 users. So split a larger group into several calls. Unlike  `PUT api/2.0/portal/payment/servicelimit`, this call sets the whole limit. So a threshold that you leave out  is removed. The period can change. A lifetime limit that stays lifetime keeps its count. Each personal limit  applies instead of the limit for every user. The AI services also check the limit of the portal. You can  repeat the call with the same body. The accounting service can reject a threshold with 400. The call returns  the number of personal limits that it set. To list them, use  `GET api/2.0/portal/payment/servicelimit/participants`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter setParticipantServiceLimitsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Int32Wrapper> 
     */
    open class func setParticipantServiceLimitsWithRequestBuilder(setParticipantServiceLimitsRequestDto: SetParticipantServiceLimitsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Int32Wrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit/participants"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setParticipantServiceLimitsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Int32Wrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set restricted AI models
     
     See also:
     REST API Reference for setRestrictedAiModels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-restricted-ai-models/
     - parameter setRestrictedAiModelsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RestrictedAiModelsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRestrictedAiModels(setRestrictedAiModelsRequestDto: SetRestrictedAiModelsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RestrictedAiModelsWrapper {
        return try await setRestrictedAiModelsWithRequestBuilder(setRestrictedAiModelsRequestDto: setRestrictedAiModelsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set restricted AI models
     
     See also:
     REST API Reference for setRestrictedAiModels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-restricted-ai-models/
     
     - PUT /api/2.0/portal/payment/ai-model/restrictions
     - Replaces the whole set of AI chat models that are barred on the portal. To bar one more model, send it together  with the models already barred. To lift a restriction, leave the model out. An empty set lifts all restrictions.  First, read the current set from `GET api/2.0/portal/payment/ai-model/restrictions`. Take the model IDs from  `GET api/2.0/portal/payment/ai-prices`. If the portal has no billing customer, the call returns 404. AI tools  must be on, and you turn it on with `POST api/2.0/portal/payment/servicestate`. While AI tools is off, the call  returns 403. Requires a DocSpace admin. Other callers get 403. It also returns 403 if the installation has no  billing service or no AI gateway. The call changes data, and you can repeat it with the same body. The set  applies from the next AI request. The AI gateway applies the new set from the next AI request, also in open  conversations. The call returns the stored set. If `models` is missing or has a null entry, the call returns  400. If the billing service does not answer, the call returns 402. If the AI gateway does not answer or fails,  the call returns 502.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter setRestrictedAiModelsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RestrictedAiModelsWrapper> 
     */
    open class func setRestrictedAiModelsWithRequestBuilder(setRestrictedAiModelsRequestDto: SetRestrictedAiModelsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RestrictedAiModelsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/ai-model/restrictions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setRestrictedAiModelsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RestrictedAiModelsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the auto top-up settings
     
     See also:
     REST API Reference for setTenantWalletSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-wallet-settings/
     - parameter tenantWalletSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantWalletSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setTenantWalletSettings(tenantWalletSettingsRequestDto: TenantWalletSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletSettingsWrapper {
        return try await setTenantWalletSettingsWithRequestBuilder(tenantWalletSettingsRequestDto: tenantWalletSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the auto top-up settings
     
     See also:
     REST API Reference for setTenantWalletSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-wallet-settings/
     
     - POST /api/2.0/portal/payment/topupsettings
     - Turns the automatic top-up of the portal wallet on or off and sets its thresholds. While it is on, the portal  charges the payment method when the balance falls below `minBalance`. The charge brings the balance up to  `upToBalance` in `currency`. If the portal has no billing customer or no wallet balance, the call returns 404.  To create the balance, top up the wallet once with `POST api/2.0/portal/payment/deposit`. The payer is the  portal user whose email is the email of the billing customer. Only the payer can call it. Other callers  get 403. The call also returns 403 if the installation has no billing service. The body replaces all stored  settings, and an omitted body resets them to the defaults. The call returns 400 if `minBalance` or  `upToBalance` is missing or out of range. It also returns 400 if `upToBalance` is not greater than  `minBalance`. If the wallet has no sub-account in `currency`, the call returns 400 and keeps the stored  settings. The call accepts `lowBalanceThreshold`, `lowBalanceNotified`, and `lastModified` but ignores  them. The call changes data but charges nothing. You can repeat it with the same body. Turning the top-up on  also resets the low-balance warning. The call returns the settings as the portal saved them.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter tenantWalletSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantWalletSettingsWrapper> 
     */
    open class func setTenantWalletSettingsWithRequestBuilder(tenantWalletSettingsRequestDto: TenantWalletSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantWalletSettingsWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/topupsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantWalletSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantWalletSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the monthly usage report
     
     See also:
     REST API Reference for terminateCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-monthly-usage-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateCustomerMonthlyUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateCustomerMonthlyUsageReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the monthly usage report
     
     See also:
     REST API Reference for terminateCustomerMonthlyUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-monthly-usage-report/
     
     - DELETE /api/2.0/portal/payment/customer/usage/monthly/report
     - Stops the `xlsx` monthly usage report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/usage/monthly/report` can still return the job for a short time. You can repeat  the call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the operations  or service usage reports. A finished report keeps its file in My documents.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func terminateCustomerMonthlyUsageReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/monthly/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the operations report
     
     See also:
     REST API Reference for terminateCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-operations-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateCustomerOperationsReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateCustomerOperationsReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the operations report
     
     See also:
     REST API Reference for terminateCustomerOperationsReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-operations-report/
     
     - DELETE /api/2.0/portal/payment/customer/operationsreport
     - Stops the `xlsx` operations report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/operationsreport` can still return the job for a short time. You can repeat the  call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the service  usage or monthly usage reports. A finished report keeps its file in My documents.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func terminateCustomerOperationsReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/payment/customer/operationsreport"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the service usage report
     
     See also:
     REST API Reference for terminateCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-service-usage-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateCustomerServiceUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateCustomerServiceUsageReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the service usage report
     
     See also:
     REST API Reference for terminateCustomerServiceUsageReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-service-usage-report/
     
     - DELETE /api/2.0/portal/payment/customer/usage/report
     - Stops the `xlsx` service usage report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/usage/report` can still return the job for a short time. You can repeat the  call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the operations  or monthly usage reports. A finished report keeps its file in My documents.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func terminateCustomerServiceUsageReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/payment/customer/usage/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Top up the wallet
     
     See also:
     REST API Reference for topUpDeposit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/top-up-deposit/
     - parameter topUpDepositRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func topUpDeposit(topUpDepositRequestDto: TopUpDepositRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await topUpDepositWithRequestBuilder(topUpDepositRequestDto: topUpDepositRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Top up the wallet
     
     See also:
     REST API Reference for topUpDeposit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/top-up-deposit/
     
     - POST /api/2.0/portal/payment/deposit
     - Charges the payment method of the portal and adds the amount to the portal wallet. The wallet services are  paid from this balance. If the portal has no billing customer, the call returns 404. It also returns 404 if the  billing service did not answer when the customer was read. Nothing is charged then. If the customer has no  payment method, the call returns 403. To attach one, use `GET api/2.0/portal/payment/checkoutsetupurl`. The  payer is the portal user whose email is the email of the billing customer. Only the payer can call it. Other  callers get 403. The call also returns 403 if the installation has no billing service. The call spends money.  Do not repeat it. Each call charges the payment method again. The call returns `true` if the payment provider  accepted the charge, and `false` if it declined it. If the billing service rejects the request, fails, or does not  answer, the call returns 402. If the answer cannot be read, the call returns 500. Then the charge may still have  gone through. After a 402, a 500, or a timeout, check the balance before you repeat the call. With a delayed  payment method, the balance shows the money only after the transfer settles. To find a top-up that is still  open, use `GET api/2.0/portal/payment/deposit/open`. The call returns 400 if `currency`  is not a supported accounting currency or `amount` is out of range. To read the new balance, use  `GET api/2.0/portal/payment/customer/balance`. By default, the limit is 10 calls a minute per user. More calls  return 429.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter topUpDepositRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func topUpDepositWithRequestBuilder(topUpDepositRequestDto: TopUpDepositRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/deposit"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: topUpDepositRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the subscription quantity
     
     See also:
     REST API Reference for updatePayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-payment/
     - parameter quantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updatePayment(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await updatePaymentWithRequestBuilder(quantityRequestDto: quantityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the subscription quantity
     
     See also:
     REST API Reference for updatePayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-payment/
     
     - PUT /api/2.0/portal/payment/update
     - Changes the number of admins that the paid plan of the portal covers. The payment provider bills the  difference to the payment method on file. The portal needs a plan bought with  `PUT api/2.0/portal/payment/url`. If the portal has no billing customer, the call returns 404. The payer is  the portal user whose email is the email of the billing customer. Only the payer can call it. Other callers  get 403. The call also returns 403 if the installation has no billing service. The call spends money. If the  provider accepted the change, a repeated call with the same quantity returns 400. The call returns `true` if  the provider accepted the change. It returns `false` if the provider declined it, or if the call failed or  timed out. After a failure the change may still be applied, so check the plan before you repeat the call. On  a priced plan, `quantity` must name the current plan from `GET api/2.0/portal/payment/quota`. The call  returns 400 for more than one product, another plan, or a wallet service. It returns 402 if the portal  already exceeds a limit of the plan in the new quantity. By default, the limit is 10 calls a minute per user.  More calls return 429. To buy wallet services, use `PUT api/2.0/portal/payment/updatewallet`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter quantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func updatePaymentWithRequestBuilder(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/update"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: quantityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a service limit
     
     See also:
     REST API Reference for updateServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-service-limit/
     - parameter updateServiceLimitRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ServiceLimitWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateServiceLimit(updateServiceLimitRequestDto: UpdateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper {
        return try await updateServiceLimitWithRequestBuilder(updateServiceLimitRequestDto: updateServiceLimitRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a service limit
     
     See also:
     REST API Reference for updateServiceLimit Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-service-limit/
     
     - PUT /api/2.0/portal/payment/servicelimit
     - Changes the thresholds of a spending limit on the AI services, or turns it off and on with `enabled`. If the  portal has no billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call  also returns 403 if the installation has no billing service. The call changes data, but only in the fields that  you send. An omitted threshold keeps its value, so you cannot remove a threshold here. To remove one, delete the  limit with `DELETE api/2.0/portal/payment/servicelimit/{id}`. Then create it again with `POST  api/2.0/portal/payment/servicelimit`. This is also the way to change the scope or the user. `PUT  api/2.0/portal/payment/servicelimit/participants` can change the period of a personal limit. A turned-off limit  stops restricting the AI services immediately. A new threshold applies from the next AI operation. If it is  below the spending, the AI services stop until the period ends. You can repeat the call with the same body. The  call returns 404 if the portal has no AI service limit with this ID. The accounting service can reject a  threshold with 400. An example is a quantity for services with different units.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter updateServiceLimitRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ServiceLimitWrapper> 
     */
    open class func updateServiceLimitWithRequestBuilder(updateServiceLimitRequestDto: UpdateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ServiceLimitWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/servicelimit"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateServiceLimitRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ServiceLimitWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change a wallet service quantity
     
     See also:
     REST API Reference for updateWalletPayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-wallet-payment/
     - parameter walletQuantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateWalletPayment(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await updateWalletPaymentWithRequestBuilder(walletQuantityRequestDto: walletQuantityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change a wallet service quantity
     
     See also:
     REST API Reference for updateWalletPayment Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-wallet-payment/
     
     - PUT /api/2.0/portal/payment/updatewallet
     - Buys units of a wallet service, or schedules the quantity of the service for the next period. The mode comes  from `productQuantityType`. With `Add`, the call buys the units immediately and pays for them from the portal  wallet. With `Set`, the call charges nothing and changes the quantity from the next period. With `Set`, an  empty quantity cancels a change that was scheduled earlier. With a zero quantity, the portal does not renew the  service at the next period. The call returns 400 for `Renew` and `Sub`. If the portal has no billing customer,  the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. An `Add` call spends money. Do not repeat an `Add` call. Each call buys  the units again. You can repeat a `Set` call with the same body. With `Add`, the call needs a wallet  sub-account or a bonus in the accounting currency. A bonus counts only until it ends. Without either, the call  returns 404. A wallet that was never topped up has no sub-account. If the bonus cannot be read, the call goes  on. If the wallet balance cannot be read, the call returns 404. The wallet money and the bonus balance together must cover the price. The bonus is spent first. If the  billing service declines the purchase, fails, or cannot be reached, the call returns 402. The call returns 402  for an add-on if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows.  A trial plan passes this check. The call returns 400  if the quantity is below the minimum of the service. By default, the minimum is 100 units for disk storage and  10 for Docs Connect Dev Pack. With `Add`, the minimum for admins is the number  of admins the portal already has. With `Add`, the call checks the minimum only while the portal does not have  the service yet. With `Add`, an empty or zero quantity also returns 400. The admins plan has two products,  the monthly `adminwallet` and the yearly `adminwalletyear`. With `Add`, a request for one returns 400 while  the portal has the other. A plan whose period has ended does not count. For this check, the call asks the  billing service for the current plans. If the billing service answers that request with an error or cannot  be reached, the call returns 402. The call buys nothing then. If  another purchase of an admins plan is still running for the portal, the call returns 409. It buys nothing  then, so you can repeat it. While Docs Connect is active, a  request for Docs Connect Dev Pack returns 400. To move to Docs Connect Dev Pack, use  `POST api/2.0/settings/docscloud/switchtodevpack`. While Docs Connect Dev Pack is active, `Set` with Docs  Connect schedules the return to it. The return happens at the next period and needs a quantity above zero. In  this case, `Add` with Docs Connect returns 400. With `Add`, the call returns `true`. With `Set`, it returns  `true`, or `false` if the portal does not have the service or cannot save the change. By default, the limit  is 10 calls a minute per user. More calls return 429. To get the price first, use  `PUT api/2.0/portal/payment/calculatewallet`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter walletQuantityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func updateWalletPaymentWithRequestBuilder(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/portal/payment/updatewallet"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: walletQuantityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
