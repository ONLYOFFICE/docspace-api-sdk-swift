# APISystemPortalApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**changeStatus**](APISystemPortalApi.md#changestatus) | **PUT** /apisystem/portal/status | Change a portal status
[**checkExistingNamePortal**](APISystemPortalApi.md#checkexistingnameportal) | **POST** /apisystem/portal/validateportalname | Validate the portal name
[**createDocumentServerLicenseQuotaReport**](APISystemPortalApi.md#createdocumentserverlicensequotareport) | **POST** /apisystem/portal/licensequota/report | Generate the Document Server license quota report
[**getDocumentServerLicenseQuota**](APISystemPortalApi.md#getdocumentserverlicensequota) | **GET** /apisystem/portal/licensequota | Get an Document Server license quota
[**getPortals**](APISystemPortalApi.md#getportals) | **GET** /apisystem/portal/get | Get portals
[**provision**](APISystemPortalApi.md#provision) | **POST** /apisystem/portal/provision | Provision a portal with an OAuth provider
[**register**](APISystemPortalApi.md#register) | **POST** /apisystem/portal/register | Register a portal
[**registerByEmail**](APISystemPortalApi.md#registerbyemail) | **POST** /apisystem/portal/registerbyemail | Register a portal by email
[**registerByOAuth**](APISystemPortalApi.md#registerbyoauth) | **POST** /apisystem/portal/registerbyoauth | Register a portal by OAuth
[**remove**](APISystemPortalApi.md#remove) | **DELETE** /apisystem/portal/remove | Remove a portal
[**signInToPortal**](APISystemPortalApi.md#signintoportal) | **POST** /apisystem/portal/signin | Sign in to the portal


# **changeStatus**
```swift
    open class func changeStatus(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalStatusResponseDto
```

Changes a portal activation status with a value specified in the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-status/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalStatusResponseDto**](PortalStatusResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Change a portal status
do {
    let response = try await APISystemPortalApi.changeStatus(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **checkExistingNamePortal**
```swift
    open class func checkExistingNamePortal(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalNameValidationResponseDto
```

Checks if the specified name is available to create a portal.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/check-existing-name-portal/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalNameValidationResponseDto**](PortalNameValidationResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Validate the portal name
do {
    let response = try await APISystemPortalApi.checkExistingNamePortal(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createDocumentServerLicenseQuotaReport**
```swift
    open class func createDocumentServerLicenseQuotaReport(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicenseQuotaReportResponseDto
```

Generates the Document Server license quota report.  Raises the `file.created` webhook for the report file it saves into the caller's personal section, unless there is no license quota data to report.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-document-server-license-quota-report/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **useCache** | **Bool** |  | [optional] [default to true]

### Return type

[**LicenseQuotaReportResponseDto**](LicenseQuotaReportResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let useCache = true // Bool |  (optional) (default to true)

// Generate the Document Server license quota report
do {
    let response = try await APISystemPortalApi.createDocumentServerLicenseQuotaReport(useCache: useCache)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDocumentServerLicenseQuota**
```swift
    open class func getDocumentServerLicenseQuota(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicenseQuotaResponseDto
```

Returns an Document Server license quota.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-document-server-license-quota/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **useCache** | **Bool** |  | [optional] [default to true]

### Return type

[**LicenseQuotaResponseDto**](LicenseQuotaResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let useCache = true // Bool |  (optional) (default to true)

// Get an Document Server license quota
do {
    let response = try await APISystemPortalApi.getDocumentServerLicenseQuota(useCache: useCache)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortals**
```swift
    open class func getPortals(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, statistics: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalListResponseDto
```

Returns a list of all the portals registered for the user with the email address specified in the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portals/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **portalName** | **String** | The portal name. | [optional] 
 **tenantId** | **Int** | The tenant ID. | [optional] 
 **affiliateId** | **String** | The affiliate ID. | [optional] 
 **partnerId** | **String** | The partner ID. | [optional] 
 **campaign** | **String** | The portal campaign. | [optional] 
 **firstName** | **String** | The first name of the portal owner. | [optional] 
 **email** | **String** | The email address of the portal owner. | [optional] 
 **industry** | **Int** | The tenant industry. | [optional] 
 **language** | **String** | The portal language. | [optional] 
 **lastName** | **String** | The last name of the portal owner. | [optional] 
 **module** | **String** | The name for the storage module to be configured. | [optional] 
 **password** | **String** | The password of the portal owner. | [optional] 
 **passwordHash** | **String** | The password hash. | [optional] 
 **phone** | **String** | The phone numberr of the portal owner. | [optional] 
 **recaptchaResponse** | **String** | The user's response to the CAPTCHA challenge. | [optional] 
 **recaptchaType** | [**RecaptchaType**](.md) | The type of CAPTCHA validation used. | [optional] 
 **region** | **String** | The portal region. | [optional] 
 **awsRegion** | **String** | The portal AWS region. | [optional] 
 **status** | [**TenantStatus**](.md) | The tenant status. | [optional] 
 **skipWelcome** | **Bool** | Specifies whether to send the welcome email to the user or not. | [optional] 
 **timeZoneName** | **String** | The portal time zone name. | [optional] 
 **spam** | **Bool** | Specifies if the ONLYOFFICE newsletter is allowed or not. | [optional] 
 **calls** | **Bool** | Specifies if the calls are available for the current tenant or not. | [optional] 
 **appKey** | **String** | The application key. | [optional] 
 **limitedAccessSpace** | **Bool** | Specifies whether the access to the space management is limited or not. | [optional] 
 **thirdPartyProfile** | **String** | The serialized third party profile. | [optional] 
 **provider** | **String** | The type of authentication provider (e.g., internal, Google, Azure). | [optional] 
 **accessToken** | **String** | The access token used for authentication with external providers. | [optional] 
 **codeOAuth** | **String** | The authorization code used for obtaining OAuth tokens. | [optional] 
 **statistics** | **Bool** |  | [optional] 

### Return type

[**PortalListResponseDto**](PortalListResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let portalName = "portalName_example" // String | The portal name. (optional)
let tenantId = 987 // Int | The tenant ID. (optional)
let affiliateId = "affiliateId_example" // String | The affiliate ID. (optional)
let partnerId = "partnerId_example" // String | The partner ID. (optional)
let campaign = "campaign_example" // String | The portal campaign. (optional)
let firstName = "firstName_example" // String | The first name of the portal owner. (optional)
let email = "email_example" // String | The email address of the portal owner. (optional)
let industry = 987 // Int | The tenant industry. (optional)
let language = "language_example" // String | The portal language. (optional)
let lastName = "lastName_example" // String | The last name of the portal owner. (optional)
let module = "module_example" // String | The name for the storage module to be configured. (optional)
let password = "password_example" // String | The password of the portal owner. (optional)
let passwordHash = "passwordHash_example" // String | The password hash. (optional)
let phone = "phone_example" // String | The phone numberr of the portal owner. (optional)
let recaptchaResponse = "recaptchaResponse_example" // String | The user's response to the CAPTCHA challenge. (optional)
let recaptchaType = RecaptchaType() // RecaptchaType | The type of CAPTCHA validation used. (optional)
let region = "region_example" // String | The portal region. (optional)
let awsRegion = "awsRegion_example" // String | The portal AWS region. (optional)
let status = TenantStatus() // TenantStatus | The tenant status. (optional)
let skipWelcome = false // Bool | Specifies whether to send the welcome email to the user or not. (optional)
let timeZoneName = "timeZoneName_example" // String | The portal time zone name. (optional)
let spam = true // Bool | Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)
let calls = true // Bool | Specifies if the calls are available for the current tenant or not. (optional)
let appKey = "appKey_example" // String | The application key. (optional)
let limitedAccessSpace = false // Bool | Specifies whether the access to the space management is limited or not. (optional)
let thirdPartyProfile = "thirdPartyProfile_example" // String | The serialized third party profile. (optional)
let provider = "provider_example" // String | The type of authentication provider (e.g., internal, Google, Azure). (optional)
let accessToken = "accessToken_example" // String | The access token used for authentication with external providers. (optional)
let codeOAuth = "codeOAuth_example" // String | The authorization code used for obtaining OAuth tokens. (optional)
let statistics = true // Bool |  (optional)

// Get portals
do {
    let response = try await APISystemPortalApi.getPortals(portalName: portalName, tenantId: tenantId, affiliateId: affiliateId, partnerId: partnerId, campaign: campaign, firstName: firstName, email: email, industry: industry, language: language, lastName: lastName, module: module, password: password, passwordHash: passwordHash, phone: phone, recaptchaResponse: recaptchaResponse, recaptchaType: recaptchaType, region: region, awsRegion: awsRegion, status: status, skipWelcome: skipWelcome, timeZoneName: timeZoneName, spam: spam, calls: calls, appKey: appKey, limitedAccessSpace: limitedAccessSpace, thirdPartyProfile: thirdPartyProfile, provider: provider, accessToken: accessToken, codeOAuth: codeOAuth, statistics: statistics)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **provision**
```swift
    open class func provision(provisionPortalRequestDto: ProvisionPortalRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto
```

Registers a new portal and immediately configures the specified OAuth provider, so the owner can sign in  without a password. Supports any provider registered in the system.  Provider keys are matched to the consumer's managed keys by conventional suffix (clientId, clientSecret,  baseUrl, redirectUrl/redirectUri).

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/provision/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **provisionPortalRequestDto** | [**ProvisionPortalRequestDto**](ProvisionPortalRequestDto.md) |  | [optional] 

### Return type

[**PortalRegistrationResponseDto**](PortalRegistrationResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let provisionPortalRequestDto = ProvisionPortalRequestDto(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example", provisionProvider: ProvisionProviderDto(name: "name_example", clientId: "clientId_example", clientSecret: "clientSecret_example", baseUrl: "baseUrl_example", redirectUri: "redirectUri_example", cspDomain: "cspDomain_example")) // ProvisionPortalRequestDto |  (optional)

// Provision a portal with an OAuth provider
do {
    let response = try await APISystemPortalApi.provision(provisionPortalRequestDto: provisionPortalRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **register**
```swift
    open class func register(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto
```

Creates a portal with its owner account from the request body. The answer has a sign-in link for the owner in  `reference` and the new portal in `tenant`. The call changes data. Do not repeat it. A repeated call with the  same `portalName` returns 400. The call returns 400 if a field is invalid or too long. A password that breaks  the password policy also returns 400. It also returns 400 for a taken portal name or a wrong reCAPTCHA  response. Too many registrations from one network address also return 400. If the server fails while saving  the portal or after it, the call returns 500. A portal saved before that failure stays registered.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/register/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalRegistrationResponseDto**](PortalRegistrationResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Register a portal
do {
    let response = try await APISystemPortalApi.register(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **registerByEmail**
```swift
    open class func registerByEmail(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto
```

Registers a new portal by email with the parameters specified in the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-email/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalRegistrationResponseDto**](PortalRegistrationResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Register a portal by email
do {
    let response = try await APISystemPortalApi.registerByEmail(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **registerByOAuth**
```swift
    open class func registerByOAuth(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto
```

Registers a new portal by OAuth with the parameters specified in the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-oauth/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalRegistrationResponseDto**](PortalRegistrationResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Register a portal by OAuth
do {
    let response = try await APISystemPortalApi.registerByOAuth(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **remove**
```swift
    open class func remove(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRemovalResponseDto
```

Deletes a portal with a name specified in the request.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/remove/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **portalName** | **String** | The portal name. | [optional] 
 **tenantId** | **Int** | The tenant ID. | [optional] 
 **affiliateId** | **String** | The affiliate ID. | [optional] 
 **partnerId** | **String** | The partner ID. | [optional] 
 **campaign** | **String** | The portal campaign. | [optional] 
 **firstName** | **String** | The first name of the portal owner. | [optional] 
 **email** | **String** | The email address of the portal owner. | [optional] 
 **industry** | **Int** | The tenant industry. | [optional] 
 **language** | **String** | The portal language. | [optional] 
 **lastName** | **String** | The last name of the portal owner. | [optional] 
 **module** | **String** | The name for the storage module to be configured. | [optional] 
 **password** | **String** | The password of the portal owner. | [optional] 
 **passwordHash** | **String** | The password hash. | [optional] 
 **phone** | **String** | The phone numberr of the portal owner. | [optional] 
 **recaptchaResponse** | **String** | The user's response to the CAPTCHA challenge. | [optional] 
 **recaptchaType** | [**RecaptchaType**](.md) | The type of CAPTCHA validation used. | [optional] 
 **region** | **String** | The portal region. | [optional] 
 **awsRegion** | **String** | The portal AWS region. | [optional] 
 **status** | [**TenantStatus**](.md) | The tenant status. | [optional] 
 **skipWelcome** | **Bool** | Specifies whether to send the welcome email to the user or not. | [optional] 
 **timeZoneName** | **String** | The portal time zone name. | [optional] 
 **spam** | **Bool** | Specifies if the ONLYOFFICE newsletter is allowed or not. | [optional] 
 **calls** | **Bool** | Specifies if the calls are available for the current tenant or not. | [optional] 
 **appKey** | **String** | The application key. | [optional] 
 **limitedAccessSpace** | **Bool** | Specifies whether the access to the space management is limited or not. | [optional] 
 **thirdPartyProfile** | **String** | The serialized third party profile. | [optional] 
 **provider** | **String** | The type of authentication provider (e.g., internal, Google, Azure). | [optional] 
 **accessToken** | **String** | The access token used for authentication with external providers. | [optional] 
 **codeOAuth** | **String** | The authorization code used for obtaining OAuth tokens. | [optional] 

### Return type

[**PortalRemovalResponseDto**](PortalRemovalResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let portalName = "portalName_example" // String | The portal name. (optional)
let tenantId = 987 // Int | The tenant ID. (optional)
let affiliateId = "affiliateId_example" // String | The affiliate ID. (optional)
let partnerId = "partnerId_example" // String | The partner ID. (optional)
let campaign = "campaign_example" // String | The portal campaign. (optional)
let firstName = "firstName_example" // String | The first name of the portal owner. (optional)
let email = "email_example" // String | The email address of the portal owner. (optional)
let industry = 987 // Int | The tenant industry. (optional)
let language = "language_example" // String | The portal language. (optional)
let lastName = "lastName_example" // String | The last name of the portal owner. (optional)
let module = "module_example" // String | The name for the storage module to be configured. (optional)
let password = "password_example" // String | The password of the portal owner. (optional)
let passwordHash = "passwordHash_example" // String | The password hash. (optional)
let phone = "phone_example" // String | The phone numberr of the portal owner. (optional)
let recaptchaResponse = "recaptchaResponse_example" // String | The user's response to the CAPTCHA challenge. (optional)
let recaptchaType = RecaptchaType() // RecaptchaType | The type of CAPTCHA validation used. (optional)
let region = "region_example" // String | The portal region. (optional)
let awsRegion = "awsRegion_example" // String | The portal AWS region. (optional)
let status = TenantStatus() // TenantStatus | The tenant status. (optional)
let skipWelcome = false // Bool | Specifies whether to send the welcome email to the user or not. (optional)
let timeZoneName = "timeZoneName_example" // String | The portal time zone name. (optional)
let spam = true // Bool | Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)
let calls = true // Bool | Specifies if the calls are available for the current tenant or not. (optional)
let appKey = "appKey_example" // String | The application key. (optional)
let limitedAccessSpace = false // Bool | Specifies whether the access to the space management is limited or not. (optional)
let thirdPartyProfile = "thirdPartyProfile_example" // String | The serialized third party profile. (optional)
let provider = "provider_example" // String | The type of authentication provider (e.g., internal, Google, Azure). (optional)
let accessToken = "accessToken_example" // String | The access token used for authentication with external providers. (optional)
let codeOAuth = "codeOAuth_example" // String | The authorization code used for obtaining OAuth tokens. (optional)

// Remove a portal
do {
    let response = try await APISystemPortalApi.remove(portalName: portalName, tenantId: tenantId, affiliateId: affiliateId, partnerId: partnerId, campaign: campaign, firstName: firstName, email: email, industry: industry, language: language, lastName: lastName, module: module, password: password, passwordHash: passwordHash, phone: phone, recaptchaResponse: recaptchaResponse, recaptchaType: recaptchaType, region: region, awsRegion: awsRegion, status: status, skipWelcome: skipWelcome, timeZoneName: timeZoneName, spam: spam, calls: calls, appKey: appKey, limitedAccessSpace: limitedAccessSpace, thirdPartyProfile: thirdPartyProfile, provider: provider, accessToken: accessToken, codeOAuth: codeOAuth)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **signInToPortal**
```swift
    open class func signInToPortal(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSignInResponseDto
```

Returns the portals of the installation where an account has the email address and password hash of the body.  Each item has a sign-in link for that portal. With a third-party profile in the body, the call lists the portals  of that profile instead. Anyone can call it without signing in. The call changes no data and does not sign the  caller in. It counts each call as an attempt of the network address. After too many attempts, the call needs a  reCAPTCHA response. Without  one, the call returns 403. With a wrong one, it returns 401. If no portal has an account with these  credentials, the call returns 401. If `email` or `passwordHash` is empty, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/sign-in-to-portal/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantModel** | [**TenantModel**](TenantModel.md) |  | [optional] 

### Return type

[**PortalSignInResponseDto**](PortalSignInResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantModel = TenantModel(portalName: "portalName_example", tenantId: 123, affiliateId: "affiliateId_example", partnerId: "partnerId_example", campaign: "campaign_example", firstName: "firstName_example", email: "email_example", industry: 123, language: "language_example", lastName: "lastName_example", module: "module_example", password: "password_example", passwordHash: "passwordHash_example", phone: "phone_example", recaptchaResponse: "recaptchaResponse_example", recaptchaType: RecaptchaType(), region: "region_example", awsRegion: "awsRegion_example", status: TenantStatus(), skipWelcome: false, timeZoneName: "timeZoneName_example", spam: true, calls: true, appKey: "appKey_example", limitedAccessSpace: false, thirdPartyProfile: "thirdPartyProfile_example", provider: "provider_example", accessToken: "accessToken_example", codeOAuth: "codeOAuth_example") // TenantModel |  (optional)

// Sign in to the portal
do {
    let response = try await APISystemPortalApi.signInToPortal(tenantModel: tenantModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

