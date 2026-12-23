# PortalPaymentApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**applyPromoCode**](PortalPaymentApi.md#applypromocode) | **POST** /api/2.0/portal/payment/promocode | Redeem a promo code
[**calculateWalletPayment**](PortalPaymentApi.md#calculatewalletpayment) | **PUT** /api/2.0/portal/payment/calculatewallet | Calculate the wallet payment amount
[**changeTenantWalletServiceState**](PortalPaymentApi.md#changetenantwalletservicestate) | **POST** /api/2.0/portal/payment/servicestate | Switch a wallet service
[**createCustomerMonthlyUsageReport**](PortalPaymentApi.md#createcustomermonthlyusagereport) | **POST** /api/2.0/portal/payment/customer/usage/monthly/report | Start the monthly usage report
[**createCustomerOperationsReport**](PortalPaymentApi.md#createcustomeroperationsreport) | **POST** /api/2.0/portal/payment/customer/operationsreport | Start the operations report
[**createCustomerServiceUsageReport**](PortalPaymentApi.md#createcustomerserviceusagereport) | **POST** /api/2.0/portal/payment/customer/usage/report | Start the service usage report
[**createServiceLimit**](PortalPaymentApi.md#createservicelimit) | **POST** /api/2.0/portal/payment/servicelimit | Create a service limit
[**deleteServiceLimit**](PortalPaymentApi.md#deleteservicelimit) | **DELETE** /api/2.0/portal/payment/servicelimit/{id} | Delete a service limit
[**disableParticipantServiceLimits**](PortalPaymentApi.md#disableparticipantservicelimits) | **PUT** /api/2.0/portal/payment/servicelimit/participants/disable | Disable the user service limits
[**getAccountingServicePrices**](PortalPaymentApi.md#getaccountingserviceprices) | **GET** /api/2.0/portal/payment/accounting/prices/{serviceName} | Get the service prices from the accounting service
[**getActiveServices**](PortalPaymentApi.md#getactiveservices) | **GET** /api/2.0/portal/payment/activeservices | Get the active wallet services
[**getAiPrices**](PortalPaymentApi.md#getaiprices) | **GET** /api/2.0/portal/payment/ai-prices | Get AI model prices
[**getCheckoutSetupUrl**](PortalPaymentApi.md#getcheckoutsetupurl) | **GET** /api/2.0/portal/payment/checkoutsetupurl | Get the checkout setup page URL
[**getCustomerBalance**](PortalPaymentApi.md#getcustomerbalance) | **GET** /api/2.0/portal/payment/customer/balance | Get the customer balance
[**getCustomerDeposits**](PortalPaymentApi.md#getcustomerdeposits) | **GET** /api/2.0/portal/payment/customer/deposits | Get the wallet top-ups
[**getCustomerGoodwill**](PortalPaymentApi.md#getcustomergoodwill) | **GET** /api/2.0/portal/payment/customer/goodwill | Get the bonus balance
[**getCustomerInfo**](PortalPaymentApi.md#getcustomerinfo) | **GET** /api/2.0/portal/payment/customerinfo | Get the customer information
[**getCustomerMonthlyUsage**](PortalPaymentApi.md#getcustomermonthlyusage) | **GET** /api/2.0/portal/payment/customer/usage/monthly | Get the customer monthly usage
[**getCustomerMonthlyUsageReport**](PortalPaymentApi.md#getcustomermonthlyusagereport) | **GET** /api/2.0/portal/payment/customer/usage/monthly/report | Get the monthly usage report status
[**getCustomerOperations**](PortalPaymentApi.md#getcustomeroperations) | **GET** /api/2.0/portal/payment/customer/operations | Get the wallet operations
[**getCustomerOperationsReport**](PortalPaymentApi.md#getcustomeroperationsreport) | **GET** /api/2.0/portal/payment/customer/operationsreport | Get the operations report status
[**getCustomerServiceUsage**](PortalPaymentApi.md#getcustomerserviceusage) | **GET** /api/2.0/portal/payment/customer/usage | Get the customer service usage
[**getCustomerServiceUsageReport**](PortalPaymentApi.md#getcustomerserviceusagereport) | **GET** /api/2.0/portal/payment/customer/usage/report | Get the service usage report status
[**getDepositInvoice**](PortalPaymentApi.md#getdepositinvoice) | **GET** /api/2.0/portal/payment/customer/deposits/{id}/invoice | Get the top-up invoice
[**getGlobalServiceLimit**](PortalPaymentApi.md#getglobalservicelimit) | **GET** /api/2.0/portal/payment/servicelimit/global | Get the global service limit
[**getOpenDeposit**](PortalPaymentApi.md#getopendeposit) | **GET** /api/2.0/portal/payment/deposit/open | Get the open top-up status
[**getParticipantServiceLimits**](PortalPaymentApi.md#getparticipantservicelimits) | **GET** /api/2.0/portal/payment/servicelimit/participants | Get the user service limits
[**getPaymentAccount**](PortalPaymentApi.md#getpaymentaccount) | **GET** /api/2.0/portal/payment/account | Get the billing account page
[**getPaymentCurrencies**](PortalPaymentApi.md#getpaymentcurrencies) | **GET** /api/2.0/portal/payment/currencies | Get the billing currencies
[**getPaymentQuotas**](PortalPaymentApi.md#getpaymentquotas) | **GET** /api/2.0/portal/payment/quotas | Get the purchasable quotas
[**getPaymentUrl**](PortalPaymentApi.md#getpaymenturl) | **PUT** /api/2.0/portal/payment/url | Get the payment page URL
[**getPortalPrices**](PortalPaymentApi.md#getportalprices) | **GET** /api/2.0/portal/payment/prices | Get the product prices
[**getQuotaPaymentInformation**](PortalPaymentApi.md#getquotapaymentinformation) | **GET** /api/2.0/portal/payment/quota | Get the current plan and limits
[**getRestrictedAiModels**](PortalPaymentApi.md#getrestrictedaimodels) | **GET** /api/2.0/portal/payment/ai-model/restrictions | Get restricted AI models
[**getServiceLimit**](PortalPaymentApi.md#getservicelimit) | **GET** /api/2.0/portal/payment/servicelimit/{id} | Get a service limit
[**getSubscriptionBalanceInfo**](PortalPaymentApi.md#getsubscriptionbalanceinfo) | **GET** /api/2.0/portal/payment/subscription/balance | Get the subscription balance information
[**getTenantWalletServiceSettings**](PortalPaymentApi.md#gettenantwalletservicesettings) | **GET** /api/2.0/portal/payment/servicessettings | Get the wallet service settings
[**getTenantWalletSettings**](PortalPaymentApi.md#gettenantwalletsettings) | **GET** /api/2.0/portal/payment/topupsettings | Get the auto top-up settings
[**getTotalServiceLimit**](PortalPaymentApi.md#gettotalservicelimit) | **GET** /api/2.0/portal/payment/servicelimit/total | Get the portal service limit
[**getWalletService**](PortalPaymentApi.md#getwalletservice) | **GET** /api/2.0/portal/payment/walletservice | Get a wallet service
[**getWalletServices**](PortalPaymentApi.md#getwalletservices) | **GET** /api/2.0/portal/payment/walletservices | Get wallet services
[**moveSubscriptionToWallet**](PortalPaymentApi.md#movesubscriptiontowallet) | **POST** /api/2.0/portal/payment/subscription/movetowallet | Move the subscription to the wallet
[**sendPaymentRequest**](PortalPaymentApi.md#sendpaymentrequest) | **POST** /api/2.0/portal/payment/request | Contact the sales team
[**setParticipantServiceLimits**](PortalPaymentApi.md#setparticipantservicelimits) | **PUT** /api/2.0/portal/payment/servicelimit/participants | Set the user service limits
[**setRestrictedAiModels**](PortalPaymentApi.md#setrestrictedaimodels) | **PUT** /api/2.0/portal/payment/ai-model/restrictions | Set restricted AI models
[**setTenantWalletSettings**](PortalPaymentApi.md#settenantwalletsettings) | **POST** /api/2.0/portal/payment/topupsettings | Set the auto top-up settings
[**terminateCustomerMonthlyUsageReport**](PortalPaymentApi.md#terminatecustomermonthlyusagereport) | **DELETE** /api/2.0/portal/payment/customer/usage/monthly/report | Terminate the monthly usage report
[**terminateCustomerOperationsReport**](PortalPaymentApi.md#terminatecustomeroperationsreport) | **DELETE** /api/2.0/portal/payment/customer/operationsreport | Terminate the operations report
[**terminateCustomerServiceUsageReport**](PortalPaymentApi.md#terminatecustomerserviceusagereport) | **DELETE** /api/2.0/portal/payment/customer/usage/report | Terminate the service usage report
[**topUpDeposit**](PortalPaymentApi.md#topupdeposit) | **POST** /api/2.0/portal/payment/deposit | Top up the wallet
[**updatePayment**](PortalPaymentApi.md#updatepayment) | **PUT** /api/2.0/portal/payment/update | Change the subscription quantity
[**updateServiceLimit**](PortalPaymentApi.md#updateservicelimit) | **PUT** /api/2.0/portal/payment/servicelimit | Update a service limit
[**updateWalletPayment**](PortalPaymentApi.md#updatewalletpayment) | **PUT** /api/2.0/portal/payment/updatewallet | Change a wallet service quantity


# **applyPromoCode**
```swift
    open class func applyPromoCode(applyPromoCodeRequestDto: ApplyPromoCodeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PromoCodeWrapper
```

Redeems a promo code for the portal and credits its bonus money to the bonus balance. Requires the payer of the  portal, whatever the payer's role. The payer is the portal user whose email is the email of the billing customer.  Other callers get 403, including the owner and DocSpace admins who do not pay. The call also returns 403 if the  installation has no billing service. The call returns 404 if billing does not know the portal as a customer or  does not answer. The billing customer needs a payment method set that has not expired.  Without one, the call returns 402 with the message `payment_method_required`. To attach one, use `GET  api/2.0/portal/payment/checkoutsetupurl`. The call changes data. A repeated call returns 400 if the billing  service does not accept the same code twice. If the billing service refuses the code, the call returns 400 and  credits nothing. The error message is then the billing reason code, such as `promo_not_found` or `promo_expired`.  The call removes spaces around `promoCode`, then returns 400 if it is empty or too long. The answer says whether  the bonus is credited already (`status` Completed) or later (Pending). To see the bonus, use `GET  api/2.0/portal/payment/customer/goodwill`. A pending bonus appears there later. If the billing service cannot be  reached or fails while it redeems the code, the call returns 402. After 402 or another server error, the bonus  may be credited all the same. So read the bonus balance before you try the same code again. By default, the limit  is 10 calls a minute per user. More calls return 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/apply-promo-code/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **applyPromoCodeRequestDto** | [**ApplyPromoCodeRequestDto**](ApplyPromoCodeRequestDto.md) |  | [optional] 

### Return type

[**PromoCodeWrapper**](PromoCodeWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let applyPromoCodeRequestDto = ApplyPromoCodeRequestDto(promoCode: "promoCode_example") // ApplyPromoCodeRequestDto |  (optional)

// Redeem a promo code
do {
    let response = try await PortalPaymentApi.applyPromoCode(applyPromoCodeRequestDto: applyPromoCodeRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **calculateWalletPayment**
```swift
    open class func calculateWalletPayment(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PaymentCalculationWrapper
```

Returns the price of a wallet service purchase without making it. Use it to show the amount before the user  confirms the purchase. The call returns 400 if `productQuantityType` is not `Add` or the quantity is not above  zero. It also returns 400 if the product is not a wallet service. The call returns 404 without a billing  customer. The call needs a wallet sub-account or a bonus in the accounting currency. A bonus counts only until it  ends. Without either, the call returns 404. If the bonus cannot be read, the call goes on. If the wallet  balance cannot be read, the call returns 404, also for up to 10 minutes after that. Requires a DocSpace  admin. Other callers get 403. The call also returns 403 if the installation has no billing service. The call is read-only and buys  nothing, so you can repeat it. To make the purchase, use `PUT api/2.0/portal/payment/updatewallet`. The price  is for the moment of the call and is not reserved. So it can change before the purchase. If the billing  service fails, the call returns 200 with an empty body.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/calculate-wallet-payment/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **walletQuantityRequestDto** | [**WalletQuantityRequestDto**](WalletQuantityRequestDto.md) |  | [optional] 

### Return type

[**PaymentCalculationWrapper**](PaymentCalculationWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let walletQuantityRequestDto = WalletQuantityRequestDto(quantity: "TODO", productQuantityType: ProductQuantityType()) // WalletQuantityRequestDto |  (optional)

// Calculate the wallet payment amount
do {
    let response = try await PortalPaymentApi.calculateWalletPayment(walletQuantityRequestDto: walletQuantityRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeTenantWalletServiceState**
```swift
    open class func changeTenantWalletServiceState(changeWalletServiceStateRequestDto: ChangeWalletServiceStateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletServiceSettingsWrapper
```

Turns one wallet service on or off for the portal. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. AI tools must be on before you turn on AI search. If it is not, the call returns 403. Turning  off AI tools also turns off AI search. If AI is turned off for the portal, turning on an AI service  returns 403. The call changes data, and you can repeat it with the same body. The call returns all wallet services  that are on after the change. If `service` is not a wallet service, the call returns 400. Turning a service on  does not buy it. To buy units, use `PUT api/2.0/portal/payment/updatewallet`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-tenant-wallet-service-state/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **changeWalletServiceStateRequestDto** | [**ChangeWalletServiceStateRequestDto**](ChangeWalletServiceStateRequestDto.md) |  | [optional] 

### Return type

[**TenantWalletServiceSettingsWrapper**](TenantWalletServiceSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let changeWalletServiceStateRequestDto = ChangeWalletServiceStateRequestDto(service: TenantWalletService(), enabled: true) // ChangeWalletServiceStateRequestDto |  (optional)

// Switch a wallet service
do {
    let response = try await PortalPaymentApi.changeTenantWalletServiceState(changeWalletServiceStateRequestDto: changeWalletServiceStateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCustomerMonthlyUsageReport**
```swift
    open class func createCustomerMonthlyUsageReport(customerMonthlyUsageReportRequestDto: CustomerMonthlyUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Starts a job that builds the wallet spending per calendar month as an `xlsx` file. If the portal has no  billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The call queues the job and returns it. The file is  not ready when the response arrives. The body takes only the period, `startDate` and `endDate`. An empty body  covers the time from the creation of the portal until now. The call cuts the months in the portal time zone,  as `GET api/2.0/portal/payment/customer/usage/monthly` does. Repeat  `GET api/2.0/portal/payment/customer/usage/monthly/report` until `isCompleted` is true. Then take the file  from `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller.  The file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/usage/monthly/report`.  If the build fails, the job ends with `error` filled in. The body has no service filter. For a report per  service, use `POST api/2.0/portal/payment/customer/usage/report`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-monthly-usage-report/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **customerMonthlyUsageReportRequestDto** | [**CustomerMonthlyUsageReportRequestDto**](CustomerMonthlyUsageReportRequestDto.md) |  | [optional] 

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let customerMonthlyUsageReportRequestDto = CustomerMonthlyUsageReportRequestDto(startDate: Date(), endDate: Date()) // CustomerMonthlyUsageReportRequestDto |  (optional)

// Start the monthly usage report
do {
    let response = try await PortalPaymentApi.createCustomerMonthlyUsageReport(customerMonthlyUsageReportRequestDto: customerMonthlyUsageReportRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCustomerOperationsReport**
```swift
    open class func createCustomerOperationsReport(customerOperationsReportRequestDto: CustomerOperationsReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Starts a job that builds the history of the wallet movements as an `xlsx` file. If the portal has no billing  customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call queues the job and returns it. The file is not ready when  the response arrives. The body takes the filters of `GET api/2.0/portal/payment/customer/operations`. An empty  body covers the time from the creation of the portal until now. If `serviceName` has a name that the  installation does not sell, the call returns 404. The file marks the AI services paid with the portal's own  provider keys, `ai-tools-byok` and `ai-search-byok`, as BYOK. A file built with a name in `serviceName` has  the debit columns and no credit columns. Top-ups and bonus credits are not movements of a service. To see  them, build the file without `serviceName`. Repeat  `GET api/2.0/portal/payment/customer/operationsreport` until `isCompleted` is true. Then take the file from  `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller. The  file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/operationsreport`. If the  build fails, the job ends with `error` filled in.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-operations-report/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **customerOperationsReportRequestDto** | [**CustomerOperationsReportRequestDto**](CustomerOperationsReportRequestDto.md) |  | [optional] 

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let customerOperationsReportRequestDto = CustomerOperationsReportRequestDto(serviceName: ["serviceName_example"], startDate: Date(), endDate: Date(), participantName: "participantName_example", credit: true, debit: false, type: OperationType(), status: OperationStatus(), orderBy: "orderBy_example", orderType: OperationOrderType()) // CustomerOperationsReportRequestDto |  (optional)

// Start the operations report
do {
    let response = try await PortalPaymentApi.createCustomerOperationsReport(customerOperationsReportRequestDto: customerOperationsReportRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createCustomerServiceUsageReport**
```swift
    open class func createCustomerServiceUsageReport(customerServiceUsageReportRequestDto: CustomerServiceUsageReportRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Starts a job that builds the usage of the wallet services as an `xlsx` file. If the portal has no billing  customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call queues the job and returns it. The file is not ready when  the response arrives. The body takes the filters of `GET api/2.0/portal/payment/customer/usage`, except  `mergeByok`. An empty body covers the time from the creation of the portal until now. If `serviceName` has a  name that the installation does not sell, the call returns 404. In the file, `ai-tools-byok` and  `ai-search-byok`, paid with the portal's own provider keys, stay separate totals marked BYOK. Repeat  `GET api/2.0/portal/payment/customer/usage/report` until `isCompleted` is true. Then take the file from  `resultFileUrl` or `resultFileId`. The portal saves the file in the My documents section of the caller. The  file counts against the portal storage. Each user has one report of this kind at a time. While it runs, a  repeated call returns the running job. After `isCompleted` becomes true, a repeated call starts a new job that  builds a new file. To stop a running job, use `DELETE api/2.0/portal/payment/customer/usage/report`. If the  build fails, the job ends with `error` filled in. This report does not affect the operations report. To get  the history of the movements, use `POST api/2.0/portal/payment/customer/operationsreport`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-customer-service-usage-report/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **customerServiceUsageReportRequestDto** | [**CustomerServiceUsageReportRequestDto**](CustomerServiceUsageReportRequestDto.md) |  | [optional] 

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let customerServiceUsageReportRequestDto = CustomerServiceUsageReportRequestDto(serviceName: ["serviceName_example"], startDate: Date(), endDate: Date(), participantName: "participantName_example", status: OperationStatus(), metadata: "TODO", orderBy: "orderBy_example", orderType: OperationOrderType()) // CustomerServiceUsageReportRequestDto |  (optional)

// Start the service usage report
do {
    let response = try await PortalPaymentApi.createCustomerServiceUsageReport(customerServiceUsageReportRequestDto: customerServiceUsageReportRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createServiceLimit**
```swift
    open class func createServiceLimit(createServiceLimitRequestDto: CreateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper
```

Creates a spending limit on the AI services, which are AI tools and AI search together. The `scope` field sets  whom the limit applies to. The scope `Total` is for the portal as a whole, and `Global` is for every user  separately. The scope `Custom` is for the user in `userId`. Only `Custom` takes `userId`, and other cases return  400. A personal limit applies to its user instead of the limit for every user. The AI services also check the  limit of the portal. If the portal has no billing customer, the call returns 404. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The call changes  data. The call returns 400 if neither `amountValue` nor `quantityValue` is set. With both, the AI services stop  when either is reached. The accounting service can also reject a threshold with 400. An example is a quantity  for services with different units. If the user does not exist, the call returns 404. A second limit of the same  scope or for the same user returns 409. So a repeated call returns 409. To change a limit, use `PUT  api/2.0/portal/payment/servicelimit`. The update call cannot change the scope, the user, or the period later.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-service-limit/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createServiceLimitRequestDto** | [**CreateServiceLimitRequestDto**](CreateServiceLimitRequestDto.md) |  | [optional] 

### Return type

[**ServiceLimitWrapper**](ServiceLimitWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let createServiceLimitRequestDto = CreateServiceLimitRequestDto(scope: ServiceLimitScope(), userId: 123, amountValue: 123, quantityValue: 123, period: ServiceLimitPeriod()) // CreateServiceLimitRequestDto |  (optional)

// Create a service limit
do {
    let response = try await PortalPaymentApi.createServiceLimit(createServiceLimitRequestDto: createServiceLimitRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteServiceLimit**
```swift
    open class func deleteServiceLimit(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes one spending limit on the AI services. This can be the limit of the portal, the limit for every user,  or a personal limit. If the portal has no billing customer, the call returns 404. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The call cannot  be undone. To keep the settings of a limit, turn it off with `PUT api/2.0/portal/payment/servicelimit`  instead. To get a deleted limit back, create a new one with `POST api/2.0/portal/payment/servicelimit`. After  a personal limit is deleted, the limit for every user applies to that user. The call returns 404 if the portal  has no AI service limit with this ID. A repeated call returns 404. The response has no body. If `id` is zero  or negative, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-service-limit/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits.

// Delete a service limit
do {
    try await PortalPaymentApi.deleteServiceLimit(id: id)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **disableParticipantServiceLimits**
```swift
    open class func disableParticipantServiceLimits(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper
```

Turns off every personal spending limit on the AI services. Each user then falls back to the limit for every  user, if it is set. The limit of the portal and the limit for every user do not change. If the portal has no  billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The turned-off limits stop restricting their users  immediately. The portal keeps them, so you can turn each one back on with  `PUT api/2.0/portal/payment/servicelimit`. The call changes data, and a repeated call turns off nothing more.  The call returns the number of limits that it turned off, or 0 if none was in force. To turn off the limit of  one user, use `PUT api/2.0/portal/payment/servicelimit` with `enabled` set to false.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/disable-participant-service-limits/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**Int32Wrapper**](Int32Wrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Disable the user service limits
do {
    let response = try await PortalPaymentApi.disableParticipantServiceLimits()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountingServicePrices**
```swift
    open class func getAccountingServicePrices(serviceName: String, active: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServicePriceArrayWrapper
```

Returns the price list of one wallet service as the accounting service keeps it. Requires a DocSpace admin.  Other callers get 403. It also returns 403 if the installation has no billing or accounting service. The call  is read-only. By default, the list also has retired prices and prices that have not started yet. With  `active=true`, the list has only the prices in force now. A service without prices returns an empty list. The  amounts are in the currency of the service, which the records do not name. The installation caches the list  for all portals for up to an hour. So a change in the accounting service can take an hour to appear. To read  the current prices that the customer sees, use `GET api/2.0/portal/payment/quotas`. If `serviceName` is too  long, the call returns 400. If the accounting service knows no service with this name, the call returns 404. If  it does not answer or fails, the call returns 502.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounting-service-prices/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **serviceName** | **String** | The service whose price list is read, named the way the billing catalogue names it, such as `ai-tools` or  `backup`. Take the value from the `serviceName` field of `GET api/2.0/portal/payment/walletservices`. | 
 **active** | **Bool** | Whether the answer is narrowed to the prices in force at the moment of the call. Leaving it false also  returns the retired and the not yet started ones, which is what pricing a movement recorded in the past  needs. | [optional] 

### Return type

[**ServicePriceArrayWrapper**](ServicePriceArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let serviceName = "serviceName_example" // String | The service whose price list is read, named the way the billing catalogue names it, such as `ai-tools` or  `backup`. Take the value from the `serviceName` field of `GET api/2.0/portal/payment/walletservices`.
let active = false // Bool | Whether the answer is narrowed to the prices in force at the moment of the call. Leaving it false also  returns the retired and the not yet started ones, which is what pricing a movement recorded in the past  needs. (optional)

// Get the service prices from the accounting service
do {
    let response = try await PortalPaymentApi.getAccountingServicePrices(serviceName: serviceName, active: active)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getActiveServices**
```swift
    open class func getActiveServices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ActiveServiceArrayWrapper
```

Returns the wallet services that run on the portal now. The list has the active add-ons of the plan and the  services that an admin turned on by hand. It also has the Docs Connect trial, which the wallet does not pay  for. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The portal does not need a billing customer. The call is read-only. A subscription service  can have its limit and its usage. For Docs Connect, these are the editor seats and the active editors. For  disk storage, these are the bought units and the used units. An item without a limit is a service whose usage  is not counted this way. The call returns 400 if the Docs Connect service does not know the active Docs  Connect subscription. To read all services that the portal can buy, use  `GET api/2.0/portal/payment/walletservices`. To turn a service on or off, use  `POST api/2.0/portal/payment/servicestate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-active-services/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ActiveServiceArrayWrapper**](ActiveServiceArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the active wallet services
do {
    let response = try await PortalPaymentApi.getActiveServices()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAiPrices**
```swift
    open class func getAiPrices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiPricesWrapper
```

Returns the prices of the AI features that the portal pays for from its wallet. The list covers chat models,  embedding models, image models, and web search providers. Requires a DocSpace admin. Other callers get 403. It  also returns 403 if the installation has no billing service or no AI gateway. The call is read-only. Token  prices are per million tokens, and all prices are in the `currency` of the answer. Each entry has the model ID  that the AI operations take. The list does not show what the portal spent. To read the spending, use  `GET api/2.0/portal/payment/customer/usage`. To read the models that the portal bars, use  `GET api/2.0/portal/payment/ai-model/restrictions`. If the billing service has no customer for the portal or  does not answer, the call returns 402. If the AI gateway does not answer or fails, the call returns 502.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-ai-prices/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AiPricesWrapper**](AiPricesWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get AI model prices
do {
    let response = try await PortalPaymentApi.getAiPrices()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCheckoutSetupUrl**
```swift
    open class func getCheckoutSetupUrl(backUrl: String, successUrl: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the URL of the hosted page that attaches a payment method to the billing account of the portal. Use it  before a wallet top-up or an automatic top-up. Requires a DocSpace admin. Other callers get 403. The call also  returns 403 if the installation has no billing service. The payer is the portal user whose email is the email  of the billing customer. If the portal has a billing customer with an email, only the payer can call it. Other  admins get 403. If the portal already has a payment method, the call returns an empty result. The call is  read-only. The payment provider stores the payment method when the user completes the page. After this,  `GET api/2.0/portal/payment/customerinfo` reports the method as set. The URL carries the email of the caller  and the language of the request. It also carries a currency that the call picks from the IP address of the  caller. The page redirects to `successUrl` or `backUrl` when the user finishes or cancels. If `backUrl` or  `successUrl` is missing, invalid, or too long, the call returns 400. The page buys nothing. To buy a plan, use  `PUT api/2.0/portal/payment/url`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-checkout-setup-url/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **backUrl** | **String** | The absolute address the setup page sends the user back to when attaching a payment method is abandoned. It  has to be a well-formed URL and must be reachable by that user rather than by the portal. | 
 **successUrl** | **String** | The absolute address the setup page sends the user to once the payment provider has stored the payment  method. Reaching it means a method is now on file, which `GET api/2.0/portal/payment/customerinfo` confirms;  nothing has been charged. | 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let backUrl = "backUrl_example" // String | The absolute address the setup page sends the user back to when attaching a payment method is abandoned. It  has to be a well-formed URL and must be reachable by that user rather than by the portal.
let successUrl = "successUrl_example" // String | The absolute address the setup page sends the user to once the payment provider has stored the payment  method. Reaching it means a method is now on file, which `GET api/2.0/portal/payment/customerinfo` confirms;  nothing has been charged.

// Get the checkout setup page URL
do {
    let response = try await PortalPaymentApi.getCheckoutSetupUrl(backUrl: backUrl, successUrl: successUrl)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerBalance**
```swift
    open class func getCustomerBalance(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BalanceWrapper
```

Returns the money in the portal wallet as the accounting service has it. The answer has a sub-account with its  amount for each currency and the last credit movement. Requires a DocSpace admin. Other callers get 403. The  call also returns 403 if the installation has no billing service. If the portal has no billing customer, the  call returns an empty result. The call is read-only. The wallet services spend this balance, and `POST  api/2.0/portal/payment/deposit` adds to it. The bonus money is not in this balance: to read it, use `GET  api/2.0/portal/payment/customer/goodwill`. To list the movements, use `GET  api/2.0/portal/payment/customer/operations`. Each call reads the balance from the accounting service, so it is  current right after a top-up too. Only a failed read is cached. A read fails if the service cannot be reached,  answers with an error, or does not know the portal. Then the call returns an empty result for 10 minutes. Use  `refresh=true` to read it again immediately.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-balance/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refresh** | **Bool** | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. | [optional] 

### Return type

[**BalanceWrapper**](BalanceWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let refresh = true // Bool | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)

// Get the customer balance
do {
    let response = try await PortalPaymentApi.getCustomerBalance(refresh: refresh)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerDeposits**
```swift
    open class func getCustomerDeposits(startDate: Date? = nil, endDate: Date? = nil, status: OperationStatus? = nil, initiator: DepositInitiator? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DepositReportWrapper
```

Returns a page of the top-ups of the portal wallet. Requires a DocSpace admin. Other callers get 403. The call  also returns 403 if the installation has no billing service. The caller does not have to be the payer. The  call is read-only. The call returns an empty result if the portal has no billing customer or no wallet yet. The  result is also empty if the billing service did not answer when the customer was read. The  filters `status`, `initiator`, and `metadata` are optional. A top-up must match all of them and the period.  The call skips a `metadata` pair whose value is empty or blank. If nothing matches, `collection` is empty. By  default, `offset` is 0 and `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and  `currentPage`. The call returns 400 if `offset` or `limit` is out of range. If the accounting service rejects  the request or does not answer, the call returns 402. If its answer cannot be read, the call returns 500. A later  retry may succeed. A top-up with `hasInvoice`  true has an invoice. To open it, use `GET api/2.0/portal/payment/customer/deposits/{id}/invoice`. To get the  full history with charges and refunds, use `GET api/2.0/portal/payment/customer/operations`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-deposits/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startDate** | **Date** | The beginning of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is  read in the portal time zone, not in the caller's; defaults to the portal creation date. | [optional] 
 **endDate** | **Date** | The end of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is read in  the portal time zone, not in the caller's; defaults to the moment the call is made. | [optional] 
 **status** | [**OperationStatus**](.md) | The outcome to keep. A top-up that is still being settled is reported as pending and may change later, while  the other outcomes are final; every outcome is reported when this is omitted. | [optional] 
 **initiator** | [**DepositInitiator**](.md) | Who started the top-ups to keep: a portal user, or the portal itself, by the automatic top-up or to renew a  subscription. Top-ups of both kinds are reported when this is omitted. | [optional] 
 **metadata** | [**[String: String?]**](String.md) | The metadata pairs a top-up must all carry to be reported, passed as `metadata[key]=value`. A top-up the portal  made on its own carries the key `details`. Its value is a display text that can change, so a filter by it may  stop matching. To find the portal's own top-ups, use `initiator`. An omitted map keeps every top-up. | [optional] 
 **offset** | **Int** | The number of top-ups to skip before the first one returned, for walking through a long history page by page.  Counted after the filters are applied, and starts at 0 when omitted. | [optional] 
 **limit** | **Int** | The maximum number of top-ups returned in one page. Defaults to 25 when omitted; the answer echoes the window  back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed without  counting the items. | [optional] 

### Return type

[**DepositReportWrapper**](DepositReportWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startDate = Date() // Date | The beginning of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is  read in the portal time zone, not in the caller's; defaults to the portal creation date. (optional)
let endDate = Date() // Date | The end of the period, inclusive, as an ISO 8601 timestamp. A value with neither `Z` nor an offset is read in  the portal time zone, not in the caller's; defaults to the moment the call is made. (optional)
let status = OperationStatus() // OperationStatus | The outcome to keep. A top-up that is still being settled is reported as pending and may change later, while  the other outcomes are final; every outcome is reported when this is omitted. (optional)
let initiator = DepositInitiator() // DepositInitiator | Who started the top-ups to keep: a portal user, or the portal itself, by the automatic top-up or to renew a  subscription. Top-ups of both kinds are reported when this is omitted. (optional)
let metadata = "TODO" // [String: String?] | The metadata pairs a top-up must all carry to be reported, passed as `metadata[key]=value`. A top-up the portal  made on its own carries the key `details`. Its value is a display text that can change, so a filter by it may  stop matching. To find the portal's own top-ups, use `initiator`. An omitted map keeps every top-up. (optional)
let offset = 987 // Int | The number of top-ups to skip before the first one returned, for walking through a long history page by page.  Counted after the filters are applied, and starts at 0 when omitted. (optional)
let limit = 987 // Int | The maximum number of top-ups returned in one page. Defaults to 25 when omitted; the answer echoes the window  back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed without  counting the items. (optional)

// Get the wallet top-ups
do {
    let response = try await PortalPaymentApi.getCustomerDeposits(startDate: startDate, endDate: endDate, status: status, initiator: initiator, metadata: metadata, offset: offset, limit: limit)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerGoodwill**
```swift
    open class func getCustomerGoodwill(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> GoodwillBalanceWrapper
```

Returns the bonus balance of the portal, which the accounting service keeps apart from the wallet. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service. The  call is read-only. Each call reads the balance from the accounting service, so a new bonus shows up immediately.  The account part has a sub-account with its amount for each currency. That amount may still include a credit  that has ended, until the accounting service writes it off. A purchase counts only the rest of the credits in  `lots` that have not ended, up to that amount. If the portal has no billing customer, the  call returns an empty result. It also returns an empty result if the accounting service cannot be read. So treat  an empty result as nothing to show, not as zero. To read the money paid into the wallet, use `GET api/2.0/portal/payment/customer/balance`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-goodwill/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**GoodwillBalanceWrapper**](GoodwillBalanceWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the bonus balance
do {
    let response = try await PortalPaymentApi.getCustomerGoodwill()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerInfo**
```swift
    open class func getCustomerInfo(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerInfoWrapper
```

Returns the billing customer of the portal. It has the billing email, whether a payment method is stored, and  the payer. The payer is the portal user whose email is the billing email. Requires a DocSpace admin. Other  callers get 403. The call is read-only. The call returns an empty result if the installation has no billing  service. It also returns an empty result if the portal has no billing customer. If no portal user has the  billing email, `payer` is empty. Then nobody can call the operations that only the payer can call. By default,  the call reads the customer from the cache. With `refresh=true`, it reads the customer from the billing  provider. Use it right after a payment method is attached.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-info/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refresh** | **Bool** | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. | [optional] 

### Return type

[**CustomerInfoWrapper**](CustomerInfoWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let refresh = true // Bool | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)

// Get the customer information
do {
    let response = try await PortalPaymentApi.getCustomerInfo(refresh: refresh)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerMonthlyUsage**
```swift
    open class func getCustomerMonthlyUsage(startDate: Date? = nil, endDate: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerMonthlyUsageArrayWrapper
```

Returns the spending of the portal wallet, added up per calendar month. Use it to draw a spending chart.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. If the portal has no billing customer, the call returns an empty result. The call is read-only. The  call cuts the months in the portal time zone. Months without spending are not listed. To list the movements of  a month, use `GET api/2.0/portal/payment/customer/operations`. To get the same figures as a file, use  `POST api/2.0/portal/payment/customer/usage/monthly/report`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startDate** | **Date** | The beginning of the reported period, inclusive. The months are cut in the portal time zone rather than in  UTC, so spending at the turn of a month falls where the portal sees it; defaults to the portal creation date. | [optional] 
 **endDate** | **Date** | The end of the reported period, inclusive. Cut in the portal time zone in the same way as `startDate`, and  defaults to the moment the call is made. | [optional] 

### Return type

[**CustomerMonthlyUsageArrayWrapper**](CustomerMonthlyUsageArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startDate = Date() // Date | The beginning of the reported period, inclusive. The months are cut in the portal time zone rather than in  UTC, so spending at the turn of a month falls where the portal sees it; defaults to the portal creation date. (optional)
let endDate = Date() // Date | The end of the reported period, inclusive. Cut in the portal time zone in the same way as `startDate`, and  defaults to the moment the call is made. (optional)

// Get the customer monthly usage
do {
    let response = try await PortalPaymentApi.getCustomerMonthlyUsage(startDate: startDate, endDate: endDate)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerMonthlyUsageReport**
```swift
    open class func getCustomerMonthlyUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Returns the state of the `xlsx` monthly usage report that the caller started with  `POST api/2.0/portal/payment/customer/usage/monthly/report`. This is the call to poll. Repeat it until  `isCompleted` is true. While the build runs, `percentage` shows its progress. When the file is ready,  `resultFileId`, `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of  the caller. If the build fails, `error` is filled in. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. It returns only the monthly usage report of the caller, not the  operations or service usage reports. An empty result means that the caller has no monthly usage report. Either  none was started, or the job was stopped or removed. Starting a new report removes the completed job. So read  the file link from the first answer with `isCompleted` true.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-monthly-usage-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the monthly usage report status
do {
    let response = try await PortalPaymentApi.getCustomerMonthlyUsageReport()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerOperations**
```swift
    open class func getCustomerOperations(offset: Int? = nil, limit: Int? = nil, serviceName: [String]? = nil, startDate: Date? = nil, endDate: Date? = nil, participantName: String? = nil, credit: Bool? = nil, debit: Bool? = nil, type: OperationType? = nil, status: OperationStatus? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ReportWrapper
```

Returns a page of the money movements of the portal wallet and its bonus balance. The movements are top-ups,  service charges, refunds, corrections, bonus credits, and bonus expirations. A movement keeps its whole amount  in `credit` or `debit`, and `sources` gives the part on the bonus. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. If the portal has no billing customer, the call returns an empty result.  The call is read-only. All filters are optional. If `serviceName` has a name that the installation does not  sell, the call returns 404. If neither `credit` nor `debit` is set, the list has both directions. AI usage  paid with the portal's own provider keys has the service names `ai-tools-byok` and `ai-search-byok`. The  `serviceName` filter accepts them. Such a movement looks like its AI service, with `byok` set. By default,  `offset` is 0 and `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and  `currentPage`. To get the same data as a file, use `POST api/2.0/portal/payment/customer/operationsreport`. To  get the totals per service, use `GET api/2.0/portal/payment/customer/usage`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **offset** | **Int** | The number of movements to skip before the first one returned, for walking through a long history page by  page. Counted after the filters and the ordering are applied, and starts at 0 when omitted. | [optional] 
 **limit** | **Int** | The maximum number of movements returned in one page. Defaults to 25 when omitted; the answer echoes the  window back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed  without counting the items. | [optional] 
 **serviceName** | [**[String]**](String.md) | The wallet services whose movements are kept, named the way the billing catalogue names them - `backup`,  `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field of  `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not sell  fails the call with 404, and an omitted list keeps every service. A bare string is accepted in place of an  array for backward compatibility. | [optional] 
 **startDate** | **Date** | The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, so a  movement at the edge of the period falls where the portal sees it; defaults to the portal creation date. | [optional] 
 **endDate** | **Date** | The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. | [optional] 
 **participantName** | **String** | The participant whose movements are kept - the account the accounting service records as the cause of a  movement. A movement caused by a portal user carries that user ID here, and one caused by the portal itself  carries the customer name; surrounding whitespace is trimmed, and an omitted value keeps every participant. | [optional] 
 **credit** | **Bool** | Whether movements that add money to the wallet - top-ups, bonus credits and corrections in the portal's  favour - are kept. Both directions are reported when neither this nor `debit` is given. | [optional] 
 **debit** | **Bool** | Whether movements that take money out of the wallet - the charges of the wallet services, expired bonuses and  refunds of wallet money to the customer - are kept. Both directions are reported when neither this nor  `credit` is given. | [optional] 
 **type** | [**OperationType**](.md) | The kind of movement to keep, which says what caused the money to move rather than how it ended. Every kind  is reported when it is omitted. | [optional] 
 **status** | [**OperationStatus**](.md) | The outcome to keep. A movement that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is reported when this is omitted. | [optional] 
 **orderBy** | **String** | The name of the field the movements are sorted by, spelled as the accounting service names it, such as  `StartDate` or `ServiceName`. Surrounding whitespace is trimmed, and the accounting service applies its own  ordering when this is omitted. | [optional] 
 **orderType** | [**OperationOrderType**](.md) | The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. | [optional] 

### Return type

[**ReportWrapper**](ReportWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let offset = 987 // Int | The number of movements to skip before the first one returned, for walking through a long history page by  page. Counted after the filters and the ordering are applied, and starts at 0 when omitted. (optional)
let limit = 987 // Int | The maximum number of movements returned in one page. Defaults to 25 when omitted; the answer echoes the  window back next to `totalQuantity`, `totalPage` and `currentPage`, so the next `offset` can be computed  without counting the items. (optional)
let serviceName = ["inner_example"] // [String] | The wallet services whose movements are kept, named the way the billing catalogue names them - `backup`,  `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field of  `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not sell  fails the call with 404, and an omitted list keeps every service. A bare string is accepted in place of an  array for backward compatibility. (optional)
let startDate = Date() // Date | The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, so a  movement at the edge of the period falls where the portal sees it; defaults to the portal creation date. (optional)
let endDate = Date() // Date | The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)
let participantName = "participantName_example" // String | The participant whose movements are kept - the account the accounting service records as the cause of a  movement. A movement caused by a portal user carries that user ID here, and one caused by the portal itself  carries the customer name; surrounding whitespace is trimmed, and an omitted value keeps every participant. (optional)
let credit = true // Bool | Whether movements that add money to the wallet - top-ups, bonus credits and corrections in the portal's  favour - are kept. Both directions are reported when neither this nor `debit` is given. (optional)
let debit = false // Bool | Whether movements that take money out of the wallet - the charges of the wallet services, expired bonuses and  refunds of wallet money to the customer - are kept. Both directions are reported when neither this nor  `credit` is given. (optional)
let type = OperationType() // OperationType | The kind of movement to keep, which says what caused the money to move rather than how it ended. Every kind  is reported when it is omitted. (optional)
let status = OperationStatus() // OperationStatus | The outcome to keep. A movement that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is reported when this is omitted. (optional)
let orderBy = "orderBy_example" // String | The name of the field the movements are sorted by, spelled as the accounting service names it, such as  `StartDate` or `ServiceName`. Surrounding whitespace is trimmed, and the accounting service applies its own  ordering when this is omitted. (optional)
let orderType = OperationOrderType() // OperationOrderType | The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)

// Get the wallet operations
do {
    let response = try await PortalPaymentApi.getCustomerOperations(offset: offset, limit: limit, serviceName: serviceName, startDate: startDate, endDate: endDate, participantName: participantName, credit: credit, debit: debit, type: type, status: status, orderBy: orderBy, orderType: orderType)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerOperationsReport**
```swift
    open class func getCustomerOperationsReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Returns the state of the `xlsx` operations report that the caller started with  `POST api/2.0/portal/payment/customer/operationsreport`. This is the call to poll. Repeat it until  `isCompleted` is true. While the build runs, `percentage` shows its progress. When the file is ready,  `resultFileId`, `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of  the caller. If the build fails, `error` is filled in. If the portal has no billing customer, the call  returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. It returns only the operations report of the caller, not the service  usage or monthly usage reports. An empty result means that the caller has no operations report. Either none  was started, or the job was stopped or removed. Starting a new report removes the completed job. So read the  file link from the first answer with `isCompleted` true.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-operations-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the operations report status
do {
    let response = try await PortalPaymentApi.getCustomerOperationsReport()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerServiceUsage**
```swift
    open class func getCustomerServiceUsage(serviceName: [String]? = nil, participantName: String? = nil, status: OperationStatus? = nil, startDate: Date? = nil, endDate: Date? = nil, metadata: [String: String?]? = nil, offset: Int? = nil, limit: Int? = nil, orderBy: String? = nil, orderType: OperationOrderType? = nil, mergeByok: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomerServiceUsageReportWrapper
```

Returns the consumption and the cost of each wallet service of the portal, added up per service. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service.  If the portal has no billing customer, the call returns an empty result. The call is read-only. All filters  are optional. The call skips a `metadata` pair whose value is empty or blank. If `serviceName` has a name that  the installation does not sell, the call returns 404. The amounts use the unit of each service. For AI tools,  the unit is tokens, not AI credits. AI usage paid with the  portal's own provider keys has totals of its own, `ai-tools-byok` and `ai-search-byok`. They have the title of  their AI service and `byok` set, and `serviceName` accepts these names. With `mergeByok=true`, the call adds  them to the totals of their AI services. To list the charges behind the totals, use  `GET api/2.0/portal/payment/customer/operations`. To get the same figures as a file, use  `POST api/2.0/portal/payment/customer/usage/report`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **serviceName** | [**[String]**](String.md) | The wallet services whose consumption is added up, named the way the billing catalogue names them -  `backup`, `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field  of `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not  sell fails the call with 404, and an omitted list covers every service. | [optional] 
 **participantName** | **String** | The participant whose consumption is added up - the account the accounting service records as the consumer.  Consumption caused by a portal user carries that user ID here; surrounding whitespace is trimmed, and an  omitted value covers every participant. | [optional] 
 **status** | [**OperationStatus**](.md) | The outcome to keep. Consumption that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is counted when this is omitted. | [optional] 
 **startDate** | **Date** | The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, and  defaults to the portal creation date. | [optional] 
 **endDate** | **Date** | The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. | [optional] 
 **metadata** | [**[String: String?]**](String.md) | The usage annotations a wallet service records alongside its consumption, as the key and value pairs that  must all match for a record to be counted, passed as `metadata[key]=value`. The keys are chosen by the service  that writes them, so read them off the `metadata` of the records already returned rather than guessing; an  omitted map counts every record. | [optional] 
 **offset** | **Int** | The number of per-service totals to skip before the first one returned. Counted after the filters and the  ordering are applied, and starts at 0 when omitted. | [optional] 
 **limit** | **Int** | The maximum number of per-service totals returned in one page. Defaults to 25 when omitted; the answer echoes  the window back with its paging information, so the next `offset` can be computed without counting the items. | [optional] 
 **orderBy** | **String** | The name of the field the per-service totals are sorted by, spelled as the accounting service names it, such  as `ServiceName` or `StartDate`. Surrounding whitespace is trimmed, and the accounting service applies its  own ordering when this is omitted. | [optional] 
 **orderType** | [**OperationOrderType**](.md) | The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. | [optional] 
 **mergeByok** | **Bool** | Whether the AI consumption paid with the portal's own provider keys - `ai-tools-byok`, `ai-search-byok` - is  added into the total of its AI service instead of being a total of its own. | [optional] 

### Return type

[**CustomerServiceUsageReportWrapper**](CustomerServiceUsageReportWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let serviceName = ["inner_example"] // [String] | The wallet services whose consumption is added up, named the way the billing catalogue names them -  `backup`, `ai-tools`, `ai-search`, `disk-storage`, `docscloud`. Take the values from the `serviceName` field  of `GET api/2.0/portal/payment/walletservices`; the match ignores case, a name this installation does not  sell fails the call with 404, and an omitted list covers every service. (optional)
let participantName = "participantName_example" // String | The participant whose consumption is added up - the account the accounting service records as the consumer.  Consumption caused by a portal user carries that user ID here; surrounding whitespace is trimmed, and an  omitted value covers every participant. (optional)
let status = OperationStatus() // OperationStatus | The outcome to keep. Consumption that is still being settled is reported as pending and may change later,  while the other outcomes are final; every outcome is counted when this is omitted. (optional)
let startDate = Date() // Date | The beginning of the reported period, inclusive. Read in the portal time zone rather than in UTC, and  defaults to the portal creation date. (optional)
let endDate = Date() // Date | The end of the reported period, inclusive. Read in the portal time zone rather than in UTC, and defaults to  the moment the call is made. (optional)
let metadata = "TODO" // [String: String?] | The usage annotations a wallet service records alongside its consumption, as the key and value pairs that  must all match for a record to be counted, passed as `metadata[key]=value`. The keys are chosen by the service  that writes them, so read them off the `metadata` of the records already returned rather than guessing; an  omitted map counts every record. (optional)
let offset = 987 // Int | The number of per-service totals to skip before the first one returned. Counted after the filters and the  ordering are applied, and starts at 0 when omitted. (optional)
let limit = 987 // Int | The maximum number of per-service totals returned in one page. Defaults to 25 when omitted; the answer echoes  the window back with its paging information, so the next `offset` can be computed without counting the items. (optional)
let orderBy = "orderBy_example" // String | The name of the field the per-service totals are sorted by, spelled as the accounting service names it, such  as `ServiceName` or `StartDate`. Surrounding whitespace is trimmed, and the accounting service applies its  own ordering when this is omitted. (optional)
let orderType = OperationOrderType() // OperationOrderType | The direction the field named in `orderBy` is sorted in. Newest or largest first is what the accounting  service does by default, so leaving this out sorts the same way as asking for descending explicitly. (optional)
let mergeByok = true // Bool | Whether the AI consumption paid with the portal's own provider keys - `ai-tools-byok`, `ai-search-byok` - is  added into the total of its AI service instead of being a total of its own. (optional)

// Get the customer service usage
do {
    let response = try await PortalPaymentApi.getCustomerServiceUsage(serviceName: serviceName, participantName: participantName, status: status, startDate: startDate, endDate: endDate, metadata: metadata, offset: offset, limit: limit, orderBy: orderBy, orderType: orderType, mergeByok: mergeByok)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCustomerServiceUsageReport**
```swift
    open class func getCustomerServiceUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper
```

Returns the state of the `xlsx` service usage report that the caller started with  `POST api/2.0/portal/payment/customer/usage/report`. This is the call to poll. Repeat it until `isCompleted`  is true. While the build runs, `percentage` shows its progress. When the file is ready, `resultFileId`,  `resultFileName`, and `resultFileUrl` point to it. The file is in the My documents section of the caller. If  the build fails, `error` is filled in. If the portal has no billing customer, the call returns 404. Requires a  DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing service.  The call is read-only. It returns only the service usage report of the caller, not the operations or monthly  usage reports. An empty result means that the caller has no service usage report. Either none was started, or  the job was stopped or removed. Starting a new report removes the completed job. So read the file link from  the first answer with `isCompleted` true.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-customer-service-usage-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DocumentBuilderTaskWrapper**](DocumentBuilderTaskWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the service usage report status
do {
    let response = try await PortalPaymentApi.getCustomerServiceUsageReport()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDepositInvoice**
```swift
    open class func getDepositInvoice(id: Int64, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the address of the invoice page for one top-up of the portal wallet. The address is absolute and leads  to the billing provider. A top-up has an invoice only if `hasInvoice` is true. Requires a DocSpace admin.  Other callers get 403. The call also returns 403 if the installation has no billing service. The caller does  not have to be the payer. The call is read-only. Do not store the address. Request it right before the user  opens the invoice. The call returns 404 for an unknown top-up, a top-up without an invoice, or no billing  customer. If the billing or accounting service rejects the request or does not answer, the call returns 402. A  later retry may succeed.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deposit-invoice/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int64** | The ID of the top-up, taken from the `id` field of `GET api/2.0/portal/payment/customer/deposits`. | 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int64 | The ID of the top-up, taken from the `id` field of `GET api/2.0/portal/payment/customer/deposits`.

// Get the top-up invoice
do {
    let response = try await PortalPaymentApi.getDepositInvoice(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getGlobalServiceLimit**
```swift
    open class func getGlobalServiceLimit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper
```

Returns the spending limit on the AI services for every user. It applies to each user separately, if the user  has no personal limit in force. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if  the installation has no billing service. The call is read-only. The answer has no spending, since each user has  their own. To read the spending of each user, use `GET api/2.0/portal/payment/servicelimit/participants`. The  `periodEnd` field shows when the current period ends for everyone, and is null for a lifetime limit. If the  limit is not set or was deleted, the call returns 200 with a null `response`. To create it, use `POST  api/2.0/portal/payment/servicelimit` with the scope `Global`. A turned-off limit is returned with `enabled`  false. If the portal has no billing customer, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-global-service-limit/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServiceLimitWrapper**](ServiceLimitWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the global service limit
do {
    let response = try await PortalPaymentApi.getGlobalServiceLimit()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getOpenDeposit**
```swift
    open class func getOpenDeposit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> OpenDepositWrapper
```

Returns whether the portal wallet has a top-up that is not finished yet. Call it before the payer tops up the  wallet, to warn about an earlier top-up. It returns those top-ups in `deposits`, oldest first, each with its  amount before tax. The list is empty when no top-up is open. Only the payer can call it. Other callers get 403.  The payer is the portal user whose email is the email of the billing customer. The call also returns 403 if the  installation has no billing service. The call is read-only. It asks the billing service on every call, so the  answer is current. The call blocks nothing. A top-up with `POST api/2.0/portal/payment/deposit` works whatever this call returns. The call  returns 404 if the portal has no billing customer. It also returns 404 if the billing service did not answer  when the customer was read. If the billing service cannot check the top-ups, the call returns 402. It also  returns 402 for a top-up status this version does not know. A later retry may succeed. By default, the limit is  10 calls a minute per user. More calls return 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-open-deposit/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**OpenDepositWrapper**](OpenDepositWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the open top-up status
do {
    let response = try await PortalPaymentApi.getOpenDeposit()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getParticipantServiceLimits**
```swift
    open class func getParticipantServiceLimits(offset: Int? = nil, limit: Int? = nil, orderBy: ServiceLimitOrderBy? = nil, orderType: OperationOrderType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitReportWrapper
```

Returns a page of the spending limits on the AI services that apply to the portal users. Each item has what  the user spent in the current period and what is left. Requires a DocSpace admin. Other callers get 403. The  call also returns 403 if the installation has no billing service. If the portal has no billing customer, the  call returns 404. The call is read-only. If the portal has no limits, the page is empty. A personal limit wins  over the limit for every user. An item with the scope `Custom` is a personal limit. An item with the scope  `Global` is the limit for every user. Its ID repeats for each user that it applies to. The list has no  turned-off limits. A user who has not used the AI services yet can be missing. By default, `offset` is 0 and  `limit` is 25. The answer repeats them next to `totalQuantity`, `totalPage`, and `currentPage`. By default,  the newest limits come first. The call returns 400 if `offset`, `limit`, `orderBy`, or `orderType` is out of  range.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-participant-service-limits/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **offset** | **Int** | The number of limits to skip before the first one returned, counted in the sort order of the list. | [optional] 
 **limit** | **Int** | The largest number of limits one page holds. | [optional] 
 **orderBy** | [**ServiceLimitOrderBy**](.md) | The field the list is sorted by: the user a limit applies to, or the moment it was created. | [optional] 
 **orderType** | [**OperationOrderType**](.md) | The direction the field named in `orderBy` is sorted in. | [optional] 

### Return type

[**ServiceLimitReportWrapper**](ServiceLimitReportWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let offset = 987 // Int | The number of limits to skip before the first one returned, counted in the sort order of the list. (optional)
let limit = 987 // Int | The largest number of limits one page holds. (optional)
let orderBy = ServiceLimitOrderBy() // ServiceLimitOrderBy | The field the list is sorted by: the user a limit applies to, or the moment it was created. (optional)
let orderType = OperationOrderType() // OperationOrderType | The direction the field named in `orderBy` is sorted in. (optional)

// Get the user service limits
do {
    let response = try await PortalPaymentApi.getParticipantServiceLimits(offset: offset, limit: limit, orderBy: orderBy, orderType: orderType)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPaymentAccount**
```swift
    open class func getPaymentAccount(backUrl: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the address of the portal page where the payer manages the billing account. The page shows the payment  method, the invoices, and the receipts. The address is relative to the portal root. The call adds `backUrl` to  the address as a query parameter. If the portal has no billing customer, the call returns an empty result to  any caller. The payer is the portal user whose email is the email of the billing customer. Otherwise, only the  payer or the portal owner can call it. Other callers get 403. The call also returns 403 if the installation  has no billing service. The call is read-only. If `backUrl` is not a valid URL or is too long, the call  returns 400. The page buys nothing. To buy a plan, use `PUT api/2.0/portal/payment/url`. To attach a payment  method, use `GET api/2.0/portal/payment/checkoutsetupurl`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-account/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **backUrl** | **String** | The absolute address the billing account page should offer as its way back. It is appended to the returned  portal-relative address as a query parameter rather than followed here, and omitting it yields the bare  address of the page. | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let backUrl = "backUrl_example" // String | The absolute address the billing account page should offer as its way back. It is appended to the returned  portal-relative address as a query parameter rather than followed here, and omitting it yields the bare  address of the page. (optional)

// Get the billing account page
do {
    let response = try await PortalPaymentApi.getPaymentAccount(backUrl: backUrl)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPaymentCurrencies**
```swift
    open class func getPaymentCurrencies(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CurrenciesArrayWrapper
```

Returns the currencies of the plan prices for the portal. The first item is always the default currency, USD.  The second item, if any, is the currency of the region of the request. The call finds that region from the IP  address of the caller or the language of the portal owner. If no product has a price in the currency of that  region, the list has only the first item. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. The call is read-only. The wallet uses other currencies, the  accounting currencies. To read them with the balance, use `GET api/2.0/portal/payment/customer/balance`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-currencies/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**CurrenciesArrayWrapper**](CurrenciesArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the billing currencies
do {
    let response = try await PortalPaymentApi.getPaymentCurrencies()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPaymentQuotas**
```swift
    open class func getPaymentQuotas(wallet: Bool? = nil, additional: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> QuotaArrayWrapper
```

Returns the quotas that the portal can buy: the paid plans and the wallet services. Each quota has its price,  features, and limits, so you can build a pricing page from the list. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The  list has only the visible quotas, the newest first. The filters `wallet` and `additional` narrow the list, and  an omitted filter keeps both kinds. If the portal is on a non-profit quota, `additional=false` returns only  that quota. The list does not mark the current quota of the portal. To read it, use  `GET api/2.0/portal/payment/quota`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-quotas/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wallet** | **Bool** | Which side of the catalogue is listed: `true` keeps the services paid out of the portal wallet, `false` keeps  the subscription plans, and omitting it keeps both. | [optional] 
 **additional** | **Bool** | Which layer of the catalogue is listed: `true` keeps the add-ons that extend a plan, `false` keeps the plans  themselves, and omitting it keeps both. | [optional] 

### Return type

[**QuotaArrayWrapper**](QuotaArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let wallet = true // Bool | Which side of the catalogue is listed: `true` keeps the services paid out of the portal wallet, `false` keeps  the subscription plans, and omitting it keeps both. (optional)
let additional = true // Bool | Which layer of the catalogue is listed: `true` keeps the add-ons that extend a plan, `false` keeps the plans  themselves, and omitting it keeps both. (optional)

// Get the purchasable quotas
do {
    let response = try await PortalPaymentApi.getPaymentQuotas(wallet: wallet, additional: additional)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPaymentUrl**
```swift
    open class func getPaymentUrl(paymentUrlRequestDto: PaymentUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Starts the purchase of a monthly paid plan for the portal and returns the URL of the hosted checkout page.  Nothing is bought until the buyer completes that page. The plan becomes active after the payment provider  confirms the payment. Requires a DocSpace admin. Other callers get 403. It also returns 403 if the  installation has no billing service. The call itself is read-only, so you can repeat it. If the portal already  has a paid plan, the call returns an empty result. If the billing service fails, the call also returns an empty  result. Repeated calls then return it for up to 10 minutes. To change a paid plan, use  `PUT api/2.0/portal/payment/update`. The URL carries the email of the caller and the language of the request.  It also carries a currency that the call picks from the IP address of the caller. The page redirects to  `successUrl` or `backUrl` when the buyer finishes or cancels. Take a monthly plan for `quantity` from  `GET api/2.0/portal/payment/quotas`. The call returns 400 if `quantity` holds more than one product or a  quantity of zero or less. It also returns 400 for a yearly plan or a wallet service. To buy wallet services,  use `PUT api/2.0/portal/payment/updatewallet`. The call returns 402 if the portal already exceeds a limit of  the requested plan. These limits cover admins, users, rooms, AI agents, and storage.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-url/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **paymentUrlRequestDto** | [**PaymentUrlRequestDto**](PaymentUrlRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let paymentUrlRequestDto = PaymentUrlRequestDto(backUrl: "backUrl_example", successUrl: "successUrl_example", quantity: "TODO") // PaymentUrlRequestDto |  (optional)

// Get the payment page URL
do {
    let response = try await PortalPaymentApi.getPaymentUrl(paymentUrlRequestDto: paymentUrlRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalPrices**
```swift
    open class func getPortalPrices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> GetPortalPrices200Response
```

Returns the price of one unit of each product that the portal can buy. The keys are the product names that  `quantity` takes in the purchase operations. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. The call is read-only. All prices are in one currency,  which the call picks from the IP address of the caller. If no product has a price in that currency, the call  uses EUR in Europe and USD elsewhere. A product without a price in the chosen currency has the price 0. So 0  means that the product has no price, not that it is free. To read the currencies of the portal, use  `GET api/2.0/portal/payment/currencies`. To read the current plan with its limits and usage, use  `GET api/2.0/portal/payment/quota`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-prices/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**GetPortalPrices200Response**](GetPortalPrices200Response.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the product prices
do {
    let response = try await PortalPaymentApi.getPortalPrices()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getQuotaPaymentInformation**
```swift
    open class func getQuotaPaymentInformation(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> QuotaWrapper
```

Returns the quota of the portal, paid or free, with the limits of its features and their usage. Any signed-in  user can call it, except a guest. A guest gets 403. The call is read-only. By default, the call reads the plan  from the cache. With `refresh=true`, it reads the plan from the billing service, so use it right after a  purchase. The answer depends on the user type of the caller. A DocSpace admin or the portal owner gets the  price, the due date, and all features. A room admin gets only the `manager`, `room`, `total_size`, and  `statistic` features. A user gets only the `total_size` feature. For a room admin and a user, `price` is an  empty object and `dueDate` is missing. If the plan has the `statistic` feature or the installation is  standalone, every caller gets `usersQuota`, `roomsQuota`, `aiAgentsQuota`, and `tenantCustomQuota`. To read the  quotas that the portal can buy, use `GET api/2.0/portal/payment/quotas`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-quota-payment-information/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **refresh** | **Bool** | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. | [optional] 

### Return type

[**QuotaWrapper**](QuotaWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let refresh = true // Bool | Whether the answer is fetched from the billing service instead of the portal cache. The cached copy is what a  start-up needs and costs nothing; asking for a fresh one makes a remote call, so use it right after a  purchase or a top-up and not on every read. (optional)

// Get the current plan and limits
do {
    let response = try await PortalPaymentApi.getQuotaPaymentInformation(refresh: refresh)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getRestrictedAiModels**
```swift
    open class func getRestrictedAiModels(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RestrictedAiModelsWrapper
```

Returns the AI chat models that no user of the portal can pick. Requires a DocSpace admin. Other callers  get 403. The call is read-only. If the installation has no billing service or AI tools is off, the call returns an  empty set. That answer looks the same as a portal without restrictions. An empty `models` means that every  model of `GET api/2.0/portal/payment/ai-prices` is allowed. The call returns 402 if AI tools is on but the  billing service has no customer or fails. To replace the set, use  `PUT api/2.0/portal/payment/ai-model/restrictions`. If the AI gateway does not answer or fails, the call returns  502.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restricted-ai-models/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**RestrictedAiModelsWrapper**](RestrictedAiModelsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get restricted AI models
do {
    let response = try await PortalPaymentApi.getRestrictedAiModels()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getServiceLimit**
```swift
    open class func getServiceLimit(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper
```

Returns one spending limit on the AI services of the portal by its ID. A limit applies to the portal as a  whole, to every user, or to one user. Requires a DocSpace admin. Other callers get 403. The call also returns  403 if the installation has no billing service. The call is read-only. The answer has the scope, thresholds,  period, and state of the limit, but no spending. To read the spending of the portal, use  `GET api/2.0/portal/payment/servicelimit/total`. To read the spending of each user, use  `GET api/2.0/portal/payment/servicelimit/participants`. The call returns 404 if the portal has no billing  customer or no AI service limit with this ID. If `id` is zero or negative, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-service-limit/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits. | 

### Return type

[**ServiceLimitWrapper**](ServiceLimitWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the service limit, as returned in `id` by the operation that created it or by the reads of limits.

// Get a service limit
do {
    let response = try await PortalPaymentApi.getServiceLimit(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSubscriptionBalanceInfo**
```swift
    open class func getSubscriptionBalanceInfo(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SubscriptionBalanceWrapper
```

Returns the unused part of the current paid subscription period of the portal, in money. This is the credit  that `POST api/2.0/portal/payment/subscription/movetowallet` moves to the wallet. If the portal has no billing  customer, the call returns 404. The payer is the portal user whose email is the email of the billing customer.  Only the payer can call it. Other callers get 403. The call also returns 403 if the installation has no  billing service. The call is read-only. If the plan is a trial, the call returns 402. It also returns 402 if  the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. It also returns 402 if  the billing service fails or cannot be reached. If the paid plan has no subscription, the call returns 404. If  the paid plan is a wallet product or has no product ID, the call returns 400. The figures are for the moment  of the call, so they change between calls.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-subscription-balance-info/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**SubscriptionBalanceWrapper**](SubscriptionBalanceWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the subscription balance information
do {
    let response = try await PortalPaymentApi.getSubscriptionBalanceInfo()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTenantWalletServiceSettings**
```swift
    open class func getTenantWalletServiceSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletServiceSettingsWrapper
```

Returns the wallet services that an admin turned on for the portal by hand. The services that the plan pays  for are not listed. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. The portal does not need a billing customer. The call is read-only. If no  service was turned on, `enabledServices` is empty. To read the services that run on the portal, use  `GET api/2.0/portal/payment/activeservices`. To change one entry, use  `POST api/2.0/portal/payment/servicestate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-service-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantWalletServiceSettingsWrapper**](TenantWalletServiceSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the wallet service settings
do {
    let response = try await PortalPaymentApi.getTenantWalletServiceSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTenantWalletSettings**
```swift
    open class func getTenantWalletSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletSettingsWrapper
```

Returns the automatic top-up settings of the portal wallet. Requires a DocSpace admin. Other callers get 403.  The portal does not need a billing customer or a billing service. The call is read-only. If the portal never set  up the top-up, the call returns the defaults. Then `enabled` is false, `currency` is null, and `minBalance` and  `upToBalance` are 0. These zeros are out of range for `POST api/2.0/portal/payment/topupsettings`. So send real  values instead of the defaults. Until the portal first saves the settings, `lastModified` is  `0001-01-01T00:00:00`. The portal sets `lowBalanceThreshold` and `lowBalanceNotified`. You cannot set them. A  save with `enabled` true clears `lowBalanceNotified`, and one with false resets `lowBalanceThreshold`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-wallet-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantWalletSettingsWrapper**](TenantWalletSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the auto top-up settings
do {
    let response = try await PortalPaymentApi.getTenantWalletSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTotalServiceLimit**
```swift
    open class func getTotalServiceLimit(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper
```

Returns the spending limit on the AI services for the portal as a whole. The spending of all users counts  towards this limit. The answer also has the spending in the current period and what is left. What is left  already subtracts the expected cost of AI operations that still run. Requires a DocSpace admin. Other callers  get 403. The call also returns 403 if the installation has no billing service. The call is read-only. The AI  services check this limit together with the limits of the users. So a user can reach it before their own limit.  If the limit is not set or was deleted, the call returns 200 with a null `response`. To create it, use `POST  api/2.0/portal/payment/servicelimit` with the scope `Total`. A turned-off limit is returned with `enabled`  false. If the portal has no billing customer, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-total-service-limit/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ServiceLimitWrapper**](ServiceLimitWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the portal service limit
do {
    let response = try await PortalPaymentApi.getTotalServiceLimit()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWalletService**
```swift
    open class func getWalletService(service: TenantWalletService, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WalletServiceWrapper
```

Returns one wallet service by its name. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. The call returns 404 if the installation  does not sell the service. It also returns 404 for AI tools and AI search while AI is turned off for the  portal. If `service` is empty or is not a wallet service, the call returns 400. The item has the fields of an  item of `GET api/2.0/portal/payment/walletservices`. Unlike that list, it does not group the variants of a  service in `innerServices`. The price is in the currency of the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-service/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **service** | [**TenantWalletService**](.md) | The service to look up, given by its catalogue name. A service this installation does not sell answers 404,  and the whole catalogue is `GET api/2.0/portal/payment/walletservices`. | 

### Return type

[**WalletServiceWrapper**](WalletServiceWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let service = TenantWalletService() // TenantWalletService | The service to look up, given by its catalogue name. A service this installation does not sell answers 404,  and the whole catalogue is `GET api/2.0/portal/payment/walletservices`.

// Get a wallet service
do {
    let response = try await PortalPaymentApi.getWalletService(service: service)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWalletServices**
```swift
    open class func getWalletServices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WalletServiceArrayWrapper
```

Returns every service that the portal can pay for from its wallet. The services are extra admins, disk  storage, backup, AI tools, AI search, and Docs Connect. Each item has the price of a unit, the unit, and  whether the service is turned on. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. Variants of one service form a group. The  visible variant holds the others in `innerServices`. If AI is turned off for the portal, the list has no AI  services. To read the services that run on the portal, use `GET api/2.0/portal/payment/activeservices`. To  read one service, use `GET api/2.0/portal/payment/walletservice`. To turn a service on or off, use  `POST api/2.0/portal/payment/servicestate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-wallet-services/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**WalletServiceArrayWrapper**](WalletServiceArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get wallet services
do {
    let response = try await PortalPaymentApi.getWalletServices()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **moveSubscriptionToWallet**
```swift
    open class func moveSubscriptionToWallet(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Ends the paid subscription of the portal and moves the portal to the wallet. First, the call adds the unused  balance of the period to the wallet. If the wallet and the bonus balance fall short, it tops up the wallet from  the payment method. Then it buys the requested admins as a wallet service and spends the bonus first. To read  the credit beforehand, use `GET api/2.0/portal/payment/subscription/balance`. The payer is the user with the  email of the billing customer. Only the payer can call it. Other callers get 403. The call spends money and  cannot be undone. Do not repeat it. It returns `true` if it bought the admins. If the purchase fails, it returns  `false` with 200. The portal then stays on the wallet with the moved money. To buy the admins after that, use  `Add` in `PUT api/2.0/portal/payment/updatewallet`. With a delayed payment method, the wallet and the bonus must  already cover the price. By default, the limit is 10 calls a minute per user. More calls return 429. The call  returns 403 if the installation has no billing service or the customer has no payment method. It returns 404 if  the portal has no billing customer or its paid plan has no subscription. The call returns 400 if `quantity`  names a product other than `adminwallet` or `adminwalletyear`. These are the monthly and the yearly admins  plans. A monthly subscription moves to `adminwallet` only, and a yearly one to `adminwalletyear` only. If  the plan does not have the period of the subscription, the call returns 400. The call also returns 400 for  zero admins or fewer than the portal already has. It also returns 400 if the paid plan is a wallet product.  The call returns 402 if the plan  is a trial or the balance cannot be moved. It also returns 402 if the tariff is restricted, as `restricted` of  `GET api/2.0/portal/tariff` shows. Two errors come after the subscription has ended. If the wallet and  the bonus still fall short after the top-up, the call returns 402. If the wallet balance cannot be read, the  call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/move-subscription-to-wallet/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **quantityRequestDto** | [**QuantityRequestDto**](QuantityRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let quantityRequestDto = QuantityRequestDto(quantity: "TODO") // QuantityRequestDto |  (optional)

// Move the subscription to the wallet
do {
    let response = try await PortalPaymentApi.moveSubscriptionToWallet(quantityRequestDto: quantityRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendPaymentRequest**
```swift
    open class func sendPaymentRequest(salesRequestDto: SalesRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Sends a message from the portal to the ONLYOFFICE sales team. Use it to ask for a quote, an invoice, or a plan  that cannot be bought online. The team sends the answer to `email`. Requires a DocSpace admin. Other callers  get 403. The call queues an email and changes no plan, quota, or payment. Do not repeat it. Each call sends  the message again. The response has no body. The call returns 400 if `email` is not a valid address or a field  is empty. By default, the limit is 10 calls a minute per user. More calls return 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-payment-request/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **salesRequestDto** | [**SalesRequestDto**](SalesRequestDto.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let salesRequestDto = SalesRequestDto(userName: "userName_example", email: "email_example", message: "message_example") // SalesRequestDto |  (optional)

// Contact the sales team
do {
    try await PortalPaymentApi.sendPaymentRequest(salesRequestDto: salesRequestDto)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setParticipantServiceLimits**
```swift
    open class func setParticipantServiceLimits(setParticipantServiceLimitsRequestDto: SetParticipantServiceLimitsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper
```

Sets the same personal spending limit on the AI services for each listed portal user. It replaces the personal  limit that a user already has and turns it on. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call returns 400 if neither `amountValue` nor `quantityValue` is set. If a user in `userIds` does  not exist, the call returns 404. The call changes data. A user listed twice gets one limit. The call returns  400 for an empty list or more than 1000 users. So split a larger group into several calls. Unlike  `PUT api/2.0/portal/payment/servicelimit`, this call sets the whole limit. So a threshold that you leave out  is removed. The period can change. A lifetime limit that stays lifetime keeps its count. Each personal limit  applies instead of the limit for every user. The AI services also check the limit of the portal. You can  repeat the call with the same body. The accounting service can reject a threshold with 400. The call returns  the number of personal limits that it set. To list them, use  `GET api/2.0/portal/payment/servicelimit/participants`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-participant-service-limits/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **setParticipantServiceLimitsRequestDto** | [**SetParticipantServiceLimitsRequestDto**](SetParticipantServiceLimitsRequestDto.md) |  | [optional] 

### Return type

[**Int32Wrapper**](Int32Wrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let setParticipantServiceLimitsRequestDto = SetParticipantServiceLimitsRequestDto(userIds: [123], amountValue: 123, quantityValue: 123, period: ServiceLimitPeriod()) // SetParticipantServiceLimitsRequestDto |  (optional)

// Set the user service limits
do {
    let response = try await PortalPaymentApi.setParticipantServiceLimits(setParticipantServiceLimitsRequestDto: setParticipantServiceLimitsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setRestrictedAiModels**
```swift
    open class func setRestrictedAiModels(setRestrictedAiModelsRequestDto: SetRestrictedAiModelsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RestrictedAiModelsWrapper
```

Replaces the whole set of AI chat models that are barred on the portal. To bar one more model, send it together  with the models already barred. To lift a restriction, leave the model out. An empty set lifts all restrictions.  First, read the current set from `GET api/2.0/portal/payment/ai-model/restrictions`. Take the model IDs from  `GET api/2.0/portal/payment/ai-prices`. If the portal has no billing customer, the call returns 404. AI tools  must be on, and you turn it on with `POST api/2.0/portal/payment/servicestate`. While AI tools is off, the call  returns 403. Requires a DocSpace admin. Other callers get 403. It also returns 403 if the installation has no  billing service or no AI gateway. The call changes data, and you can repeat it with the same body. The set  applies from the next AI request. The AI gateway applies the new set from the next AI request, also in open  conversations. The call returns the stored set. If `models` is missing or has a null entry, the call returns  400. If the billing service does not answer, the call returns 402. If the AI gateway does not answer or fails,  the call returns 502.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-restricted-ai-models/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **setRestrictedAiModelsRequestDto** | [**SetRestrictedAiModelsRequestDto**](SetRestrictedAiModelsRequestDto.md) |  | [optional] 

### Return type

[**RestrictedAiModelsWrapper**](RestrictedAiModelsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let setRestrictedAiModelsRequestDto = SetRestrictedAiModelsRequestDto(models: ["models_example"]) // SetRestrictedAiModelsRequestDto |  (optional)

// Set restricted AI models
do {
    let response = try await PortalPaymentApi.setRestrictedAiModels(setRestrictedAiModelsRequestDto: setRestrictedAiModelsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setTenantWalletSettings**
```swift
    open class func setTenantWalletSettings(tenantWalletSettingsRequestDto: TenantWalletSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWalletSettingsWrapper
```

Turns the automatic top-up of the portal wallet on or off and sets its thresholds. While it is on, the portal  charges the payment method when the balance falls below `minBalance`. The charge brings the balance up to  `upToBalance` in `currency`. If the portal has no billing customer or no wallet balance, the call returns 404.  To create the balance, top up the wallet once with `POST api/2.0/portal/payment/deposit`. The payer is the  portal user whose email is the email of the billing customer. Only the payer can call it. Other callers  get 403. The call also returns 403 if the installation has no billing service. The body replaces all stored  settings, and an omitted body resets them to the defaults. The call returns 400 if `minBalance` or  `upToBalance` is missing or out of range. It also returns 400 if `upToBalance` is not greater than  `minBalance`. If the wallet has no sub-account in `currency`, the call returns 400 and keeps the stored  settings. The call accepts `lowBalanceThreshold`, `lowBalanceNotified`, and `lastModified` but ignores  them. The call changes data but charges nothing. You can repeat it with the same body. Turning the top-up on  also resets the low-balance warning. The call returns the settings as the portal saved them.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-wallet-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantWalletSettingsRequestDto** | [**TenantWalletSettingsRequestDto**](TenantWalletSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantWalletSettingsWrapper**](TenantWalletSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantWalletSettingsRequestDto = TenantWalletSettingsRequestDto(settings: SetWalletTopUpSettingsRequest(enabled: true, minBalance: 123, upToBalance: 123, currency: "currency_example", lowBalanceThreshold: 123, lowBalanceNotified: false, lastModified: Date())) // TenantWalletSettingsRequestDto |  (optional)

// Set the auto top-up settings
do {
    let response = try await PortalPaymentApi.setTenantWalletSettings(tenantWalletSettingsRequestDto: tenantWalletSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateCustomerMonthlyUsageReport**
```swift
    open class func terminateCustomerMonthlyUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Stops the `xlsx` monthly usage report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/usage/monthly/report` can still return the job for a short time. You can repeat  the call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the operations  or service usage reports. A finished report keeps its file in My documents.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-monthly-usage-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Terminate the monthly usage report
do {
    try await PortalPaymentApi.terminateCustomerMonthlyUsageReport()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateCustomerOperationsReport**
```swift
    open class func terminateCustomerOperationsReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Stops the `xlsx` operations report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/operationsreport` can still return the job for a short time. You can repeat the  call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the service  usage or monthly usage reports. A finished report keeps its file in My documents.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-operations-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Terminate the operations report
do {
    try await PortalPaymentApi.terminateCustomerOperationsReport()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateCustomerServiceUsageReport**
```swift
    open class func terminateCustomerServiceUsageReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Stops the `xlsx` service usage report that the caller has running and removes its job. Use it for a report with  wrong filters or a report that is no longer needed. If the portal has no billing customer, the call returns 404.  Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the installation has no billing  service. The call queues a stop request for the worker that builds the file. So `GET  api/2.0/portal/payment/customer/usage/report` can still return the job for a short time. You can repeat the  call. It also deletes a finished report job. Without a job, it does nothing. The response has no body. A 200  response means that the stop was requested, not that a report was stopped. The call does not stop the operations  or monthly usage reports. A finished report keeps its file in My documents.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-customer-service-usage-report/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Terminate the service usage report
do {
    try await PortalPaymentApi.terminateCustomerServiceUsageReport()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **topUpDeposit**
```swift
    open class func topUpDeposit(topUpDepositRequestDto: TopUpDepositRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Charges the payment method of the portal and adds the amount to the portal wallet. The wallet services are  paid from this balance. If the portal has no billing customer, the call returns 404. It also returns 404 if the  billing service did not answer when the customer was read. Nothing is charged then. If the customer has no  payment method, the call returns 403. To attach one, use `GET api/2.0/portal/payment/checkoutsetupurl`. The  payer is the portal user whose email is the email of the billing customer. Only the payer can call it. Other  callers get 403. The call also returns 403 if the installation has no billing service. The call spends money.  Do not repeat it. Each call charges the payment method again. The call returns `true` if the payment provider  accepted the charge, and `false` if it declined it. If the billing service rejects the request, fails, or does not  answer, the call returns 402. If the answer cannot be read, the call returns 500. Then the charge may still have  gone through. After a 402, a 500, or a timeout, check the balance before you repeat the call. With a delayed  payment method, the balance shows the money only after the transfer settles. To find a top-up that is still  open, use `GET api/2.0/portal/payment/deposit/open`. The call returns 400 if `currency`  is not a supported accounting currency or `amount` is out of range. To read the new balance, use  `GET api/2.0/portal/payment/customer/balance`. By default, the limit is 10 calls a minute per user. More calls  return 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/top-up-deposit/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **topUpDepositRequestDto** | [**TopUpDepositRequestDto**](TopUpDepositRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let topUpDepositRequestDto = TopUpDepositRequestDto(amount: 123, currency: "currency_example") // TopUpDepositRequestDto |  (optional)

// Top up the wallet
do {
    let response = try await PortalPaymentApi.topUpDeposit(topUpDepositRequestDto: topUpDepositRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePayment**
```swift
    open class func updatePayment(quantityRequestDto: QuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes the number of admins that the paid plan of the portal covers. The payment provider bills the  difference to the payment method on file. The portal needs a plan bought with  `PUT api/2.0/portal/payment/url`. If the portal has no billing customer, the call returns 404. The payer is  the portal user whose email is the email of the billing customer. Only the payer can call it. Other callers  get 403. The call also returns 403 if the installation has no billing service. The call spends money. If the  provider accepted the change, a repeated call with the same quantity returns 400. The call returns `true` if  the provider accepted the change. It returns `false` if the provider declined it, or if the call failed or  timed out. After a failure the change may still be applied, so check the plan before you repeat the call. On  a priced plan, `quantity` must name the current plan from `GET api/2.0/portal/payment/quota`. The call  returns 400 for more than one product, another plan, or a wallet service. It returns 402 if the portal  already exceeds a limit of the plan in the new quantity. By default, the limit is 10 calls a minute per user.  More calls return 429. To buy wallet services, use `PUT api/2.0/portal/payment/updatewallet`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-payment/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **quantityRequestDto** | [**QuantityRequestDto**](QuantityRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let quantityRequestDto = QuantityRequestDto(quantity: "TODO") // QuantityRequestDto |  (optional)

// Change the subscription quantity
do {
    let response = try await PortalPaymentApi.updatePayment(quantityRequestDto: quantityRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateServiceLimit**
```swift
    open class func updateServiceLimit(updateServiceLimitRequestDto: UpdateServiceLimitRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ServiceLimitWrapper
```

Changes the thresholds of a spending limit on the AI services, or turns it off and on with `enabled`. If the  portal has no billing customer, the call returns 404. Requires a DocSpace admin. Other callers get 403. The call  also returns 403 if the installation has no billing service. The call changes data, but only in the fields that  you send. An omitted threshold keeps its value, so you cannot remove a threshold here. To remove one, delete the  limit with `DELETE api/2.0/portal/payment/servicelimit/{id}`. Then create it again with `POST  api/2.0/portal/payment/servicelimit`. This is also the way to change the scope or the user. `PUT  api/2.0/portal/payment/servicelimit/participants` can change the period of a personal limit. A turned-off limit  stops restricting the AI services immediately. A new threshold applies from the next AI operation. If it is  below the spending, the AI services stop until the period ends. You can repeat the call with the same body. The  call returns 404 if the portal has no AI service limit with this ID. The accounting service can reject a  threshold with 400. An example is a quantity for services with different units.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-service-limit/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateServiceLimitRequestDto** | [**UpdateServiceLimitRequestDto**](UpdateServiceLimitRequestDto.md) |  | [optional] 

### Return type

[**ServiceLimitWrapper**](ServiceLimitWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateServiceLimitRequestDto = UpdateServiceLimitRequestDto(id: 123, amountValue: 123, quantityValue: 123, enabled: true) // UpdateServiceLimitRequestDto |  (optional)

// Update a service limit
do {
    let response = try await PortalPaymentApi.updateServiceLimit(updateServiceLimitRequestDto: updateServiceLimitRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWalletPayment**
```swift
    open class func updateWalletPayment(walletQuantityRequestDto: WalletQuantityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Buys units of a wallet service, or schedules the quantity of the service for the next period. The mode comes  from `productQuantityType`. With `Add`, the call buys the units immediately and pays for them from the portal  wallet. With `Set`, the call charges nothing and changes the quantity from the next period. With `Set`, an  empty quantity cancels a change that was scheduled earlier. With a zero quantity, the portal does not renew the  service at the next period. The call returns 400 for `Renew` and `Sub`. If the portal has no billing customer,  the call returns 404. Requires a DocSpace admin. Other callers get 403. The call also returns 403 if the  installation has no billing service. An `Add` call spends money. Do not repeat an `Add` call. Each call buys  the units again. You can repeat a `Set` call with the same body. With `Add`, the call needs a wallet  sub-account or a bonus in the accounting currency. A bonus counts only until it ends. Without either, the call  returns 404. A wallet that was never topped up has no sub-account. If the bonus cannot be read, the call goes  on. If the wallet balance cannot be read, the call returns 404. The wallet money and the bonus balance together must cover the price. The bonus is spent first. If the  billing service declines the purchase, fails, or cannot be reached, the call returns 402. The call returns 402  for an add-on if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows.  A trial plan passes this check. The call returns 400  if the quantity is below the minimum of the service. By default, the minimum is 100 units for disk storage and  10 for Docs Connect Dev Pack. With `Add`, the minimum for admins is the number  of admins the portal already has. With `Add`, the call checks the minimum only while the portal does not have  the service yet. With `Add`, an empty or zero quantity also returns 400. The admins plan has two products,  the monthly `adminwallet` and the yearly `adminwalletyear`. With `Add`, a request for one returns 400 while  the portal has the other. A plan whose period has ended does not count. For this check, the call asks the  billing service for the current plans. If the billing service answers that request with an error or cannot  be reached, the call returns 402. The call buys nothing then. If  another purchase of an admins plan is still running for the portal, the call returns 409. It buys nothing  then, so you can repeat it. While Docs Connect is active, a  request for Docs Connect Dev Pack returns 400. To move to Docs Connect Dev Pack, use  `POST api/2.0/settings/docscloud/switchtodevpack`. While Docs Connect Dev Pack is active, `Set` with Docs  Connect schedules the return to it. The return happens at the next period and needs a quantity above zero. In  this case, `Add` with Docs Connect returns 400. With `Add`, the call returns `true`. With `Set`, it returns  `true`, or `false` if the portal does not have the service or cannot save the change. By default, the limit  is 10 calls a minute per user. More calls return 429. To get the price first, use  `PUT api/2.0/portal/payment/calculatewallet`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-wallet-payment/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **walletQuantityRequestDto** | [**WalletQuantityRequestDto**](WalletQuantityRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let walletQuantityRequestDto = WalletQuantityRequestDto(quantity: "TODO", productQuantityType: ProductQuantityType()) // WalletQuantityRequestDto |  (optional)

// Change a wallet service quantity
do {
    let response = try await PortalPaymentApi.updateWalletPayment(walletQuantityRequestDto: walletQuantityRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

