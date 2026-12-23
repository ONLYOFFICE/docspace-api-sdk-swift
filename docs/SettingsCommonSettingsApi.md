# SettingsCommonSettingsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**closeAdminHelper**](SettingsCommonSettingsApi.md#closeadminhelper) | **PUT** /api/2.0/settings/closeadminhelper | Close the admin helper
[**completeWizard**](SettingsCommonSettingsApi.md#completewizard) | **PUT** /api/2.0/settings/wizard/complete | Complete the Wizard settings
[**configureDeepLink**](SettingsCommonSettingsApi.md#configuredeeplink) | **POST** /api/2.0/settings/deeplink | Configure the deep link settings
[**deletePortalColorTheme**](SettingsCommonSettingsApi.md#deleteportalcolortheme) | **DELETE** /api/2.0/settings/colortheme | Delete a color theme
[**getDeepLinkSettings**](SettingsCommonSettingsApi.md#getdeeplinksettings) | **GET** /api/2.0/settings/deeplink | Get the deep link settings
[**getPaymentSettings**](SettingsCommonSettingsApi.md#getpaymentsettings) | **GET** /api/2.0/settings/payment | Get the payment settings
[**getPortalColorTheme**](SettingsCommonSettingsApi.md#getportalcolortheme) | **GET** /api/2.0/settings/colortheme | Get a color theme
[**getPortalHostname**](SettingsCommonSettingsApi.md#getportalhostname) | **GET** /api/2.0/settings/machine | Get the portal hostname
[**getPortalLogo**](SettingsCommonSettingsApi.md#getportallogo) | **GET** /api/2.0/settings/logo | Get a portal logo
[**getPortalSettings**](SettingsCommonSettingsApi.md#getportalsettings) | **GET** /api/2.0/settings | Get the portal settings
[**getSocketSettings**](SettingsCommonSettingsApi.md#getsocketsettings) | **GET** /api/2.0/settings/socket | Get the socket settings
[**getSupportedCultures**](SettingsCommonSettingsApi.md#getsupportedcultures) | **GET** /api/2.0/settings/cultures | Get supported languages
[**getTenantAiAccessSettings**](SettingsCommonSettingsApi.md#gettenantaiaccesssettings) | **GET** /api/2.0/settings/ai-access | Get the AI access settings
[**getTenantUserInvitationSettings**](SettingsCommonSettingsApi.md#gettenantuserinvitationsettings) | **GET** /api/2.0/settings/invitationsettings | Get the user invitation settings
[**getTimeZones**](SettingsCommonSettingsApi.md#gettimezones) | **GET** /api/2.0/settings/timezones | Get time zones
[**saveDefaultFolder**](SettingsCommonSettingsApi.md#savedefaultfolder) | **PUT** /api/2.0/settings/defaultfolder | Set the default folder
[**saveDnsSettings**](SettingsCommonSettingsApi.md#savednssettings) | **PUT** /api/2.0/settings/dns | Save the DNS settings
[**saveMailDomainSettings**](SettingsCommonSettingsApi.md#savemaildomainsettings) | **POST** /api/2.0/settings/maildomainsettings | Save the mail domain settings
[**savePortalColorTheme**](SettingsCommonSettingsApi.md#saveportalcolortheme) | **PUT** /api/2.0/settings/colortheme | Save a color theme
[**setTenantAiAccessSettings**](SettingsCommonSettingsApi.md#settenantaiaccesssettings) | **POST** /api/2.0/settings/ai-access | Set the AI access settings
[**updateEmailActivationSettings**](SettingsCommonSettingsApi.md#updateemailactivationsettings) | **PUT** /api/2.0/settings/emailactivation | Update the email activation settings
[**updateInvitationSettings**](SettingsCommonSettingsApi.md#updateinvitationsettings) | **PUT** /api/2.0/settings/invitationsettings | Update the user invitation settings


# **closeAdminHelper**
```swift
    open class func closeAdminHelper(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Hides the admin helper tip for the calling account. It does not hide the tip for other admins. Requires a  DocSpace admin on a Standalone installation outside custom mode. In other cases, the call returns 415. The  call changes data, and you can repeat it. It returns no data.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/close-admin-helper/).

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


// Close the admin helper
do {
    try await SettingsCommonSettingsApi.closeAdminHelper()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **completeWizard**
```swift
    open class func completeWizard(wizardRequestDto: WizardRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WizardSettingsWrapper
```

Completes the first setup of the portal. It sets the email and password of the portal owner, the language, and  the time zone. It also applies the license if the installation needs one. An Enterprise installation may have no  license file while its editing service runs a trial. Then the call puts the portal's trial in force instead.  That trial ends by the day the editing service's trial ends. The license then counts as accepted. If the  portal's own trial already ended, a license file is still required. A license file activated later replaces the  trial.  If the editing service does not answer at that moment, the portal keeps its own trial and its end. Then a  license file is still required if that trial is not in force or already ended. It is also required if the  editing service last said it has no trial, or that its trial ended. Without a required file, the call returns 400  and does not complete the wizard. Sign the request with the confirmation token of the setup wizard, whose account  also needs the EditPortalSettings permission. Other callers get 403. Take the token from `wizardToken` of  `GET api/2.0/settings` before setup is complete. The call changes data. A repeated call returns 409. If the  email changes, the owner must confirm the new address. It returns the wizard settings with `completed` set. The  call returns 400 if `email` or `passwordHash` is missing, or the email is malformed. It also returns 400 if the  new password is the owner's current password. A license that is invalid or starts later also returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/complete-wizard/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **wizardRequestDto** | [**WizardRequestDto**](WizardRequestDto.md) |  | [optional] 

### Return type

[**WizardSettingsWrapper**](WizardSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let wizardRequestDto = WizardRequestDto(email: "email_example", passwordHash: "passwordHash_example", lng: "lng_example", timeZone: "timeZone_example", amiId: "amiId_example", subscribeFromSite: true) // WizardRequestDto |  (optional)

// Complete the Wizard settings
do {
    let response = try await SettingsCommonSettingsApi.completeWizard(wizardRequestDto: wizardRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **configureDeepLink**
```swift
    open class func configureDeepLink(deepLinkConfigurationRequestDto: DeepLinkConfigurationRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantDeepLinkSettingsWrapper
```

Sets how mobile devices open portal links: in the browser, in the app, or by asking the user. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. You can repeat it with the same body. It returns the saved settings. To read them without  signing in, use `GET api/2.0/settings/deeplink`. Without `deepLinkSettings` or with an undefined mode, the  call returns 400 and saves nothing.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-deep-link/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **deepLinkConfigurationRequestDto** | [**DeepLinkConfigurationRequestDto**](DeepLinkConfigurationRequestDto.md) |  | [optional] 

### Return type

[**TenantDeepLinkSettingsWrapper**](TenantDeepLinkSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let deepLinkConfigurationRequestDto = DeepLinkConfigurationRequestDto(deepLinkSettings: DeepLinkSettingsRequestDto(handlingMode: DeepLinkHandlingMode(), lastModified: Date())) // DeepLinkConfigurationRequestDto |  (optional)

// Configure the deep link settings
do {
    let response = try await SettingsCommonSettingsApi.configureDeepLink(deepLinkConfigurationRequestDto: deepLinkConfigurationRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deletePortalColorTheme**
```swift
    open class func deletePortalColorTheme(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper
```

Deletes a custom color theme of the portal by its ID. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. The call changes data, and you can repeat it.  For the ID of a built-in or a deleted theme, it changes nothing and returns no error. If the deleted theme was  selected, the portal selects the theme with the lowest remaining ID. It returns all remaining themes and the  selected one.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-portal-color-theme/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The theme to remove, by theme ID. An ID belonging to a built-in theme leaves the list untouched, and so does  one that is already gone - neither is reported as an error. Removing the theme currently in use moves the  portal to the remaining theme with the lowest ID. | 

### Return type

[**CustomColorThemesSettingsWrapper**](CustomColorThemesSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The theme to remove, by theme ID. An ID belonging to a built-in theme leaves the list untouched, and so does  one that is already gone - neither is reported as an error. Removing the theme currently in use moves the  portal to the remaining theme with the lowest ID.

// Delete a color theme
do {
    let response = try await SettingsCommonSettingsApi.deletePortalColorTheme(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDeepLinkSettings**
```swift
    open class func getDeepLinkSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantDeepLinkSettingsWrapper
```

Returns how mobile devices open portal links: in the browser, in the app, or by asking the user. Anyone can  call it without signing in. The call is read-only. It supports `If-Modified-Since` with the `Last-Modified`  value of the last answer. If nothing changed, it returns 304 with an empty body. To change the mode, use  `POST api/2.0/settings/deeplink`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deep-link-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantDeepLinkSettingsWrapper**](TenantDeepLinkSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the deep link settings
do {
    let response = try await SettingsCommonSettingsApi.getDeepLinkSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPaymentSettings**
```swift
    open class func getPaymentSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PaymentSettingsWrapper
```

Returns the payment settings of the portal: sales email, purchase URL, license state, and purchase limit.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. It works even when the portal is unpaid, so the caller can find the link to pay.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**PaymentSettingsWrapper**](PaymentSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the payment settings
do {
    let response = try await SettingsCommonSettingsApi.getPaymentSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalColorTheme**
```swift
    open class func getPortalColorTheme(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper
```

Returns the color themes of the portal, the selected theme, and the limit on their number. Anyone can call it  without signing in, even when the portal is unpaid, suspended, or blocked. The call is read-only. It supports  `If-Modified-Since` with the `Last-Modified` value of the last answer. If nothing changed, it returns 304 with  an empty body.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-color-theme/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**CustomColorThemesSettingsWrapper**](CustomColorThemesSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get a color theme
do {
    let response = try await SettingsCommonSettingsApi.getPortalColorTheme()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalHostname**
```swift
    open class func getPortalHostname(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the host name of the current request, as its `Host` header states it. Sign the request with the  confirmation token of the setup wizard. A signed-in user without the token gets 403, even a DocSpace admin. An  invalid or expired token returns 401. Take the token from `wizardToken` of `GET api/2.0/settings` before setup  is complete. The call is read-only. The value is the name that the caller connected to, such as the public  name of a proxy. It can differ from the alias or the custom domain of the portal.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-hostname/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the portal hostname
do {
    let response = try await SettingsCommonSettingsApi.getPortalHostname()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalLogo**
```swift
    open class func getPortalLogo(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the absolute URL of the current logo of the portal. If the portal has no custom logo, the URL points  to the default DocSpace logo. Any signed-in user can call it, including a guest. The call is read-only. It  supports `If-Modified-Since` with the `Last-Modified` value of the last answer. If nothing changed, it returns  304 with an empty body.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-logo/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get a portal logo
do {
    let response = try await SettingsCommonSettingsApi.getPortalLogo()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalSettings**
```swift
    open class func getPortalSettings(withpassword: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SettingsWrapper
```

Returns the general portal settings: culture, branding, feature flags, and installation type. Anyone can call  it without signing in, even when the portal is unpaid, suspended, or blocked. The call is read-only. The  fields depend on the caller. An anonymous caller gets only public fields, such as culture, branding, and setup  and join hints. A signed-in caller also gets the owner ID, time zone, invitation limit, and feature flags. A  DocSpace admin also gets the low wallet balance flag. Password hashing parameters come back to an anonymous  caller, or if `withPassword` is true. Use them to hash a password for the sign-in operations.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **withpassword** | **Bool** | Whether the answer also carries the salt, iteration count and hash size a client needs to hash a password  before sending it to the authentication operations. They are included for an anonymous caller anyway; for a  signed-in one they are left out unless this is set. | [optional] 

### Return type

[**SettingsWrapper**](SettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let withpassword = true // Bool | Whether the answer also carries the salt, iteration count and hash size a client needs to hash a password  before sending it to the authentication operations. They are included for an anonymous caller anyway; for a  signed-in one they are left out unless this is set. (optional)

// Get the portal settings
do {
    let response = try await SettingsCommonSettingsApi.getPortalSettings(withpassword: withpassword)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSocketSettings**
```swift
    open class func getSocketSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SocketSettingsWrapper
```

Returns the base URL of the real-time notification hub of the portal. Apps connect to it to get live updates.  Any signed-in user can call it, including a guest. The call is read-only. The value comes from the server  configuration, and no API operation changes it. An empty `url` means that the portal has no hub, so do not  connect.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-socket-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**SocketSettingsWrapper**](SocketSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the socket settings
do {
    let response = try await SettingsCommonSettingsApi.getSocketSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSupportedCultures**
```swift
    open class func getSupportedCultures(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper
```

Returns the codes of the languages that the installation supports, such as `en-US`. Anyone can call it without  signing in, even when the portal is unpaid. The call is read-only. It returns the whole list without paging.  It supports `If-None-Match` with the `ETag` of the last answer. If the list did not change, it returns 304  with an empty body.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-supported-cultures/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StringArrayWrapper**](StringArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get supported languages
do {
    let response = try await SettingsCommonSettingsApi.getSupportedCultures()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTenantAiAccessSettings**
```swift
    open class func getTenantAiAccessSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAiAccessSettingsWrapper
```

Returns whether AI features are turned on for the portal: chat, agents, and vectorization. They are on by  default. Any signed-in user can call it, including a guest. The call is read-only. If AI is turned off, all AI  operations and folders are unavailable to every user.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-ai-access-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantAiAccessSettingsWrapper**](TenantAiAccessSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the AI access settings
do {
    let response = try await SettingsCommonSettingsApi.getTenantAiAccessSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTenantUserInvitationSettings**
```swift
    open class func getTenantUserInvitationSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantUserInvitationSettingsWrapper
```

Returns whether the portal allows invitations of new members and of guests. Anyone can call it without signing  in. The call is read-only. It supports `If-Modified-Since` with the `Last-Modified` value of the last answer.  If nothing changed, it returns 304 with an empty body.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-user-invitation-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantUserInvitationSettingsWrapper**](TenantUserInvitationSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the user invitation settings
do {
    let response = try await SettingsCommonSettingsApi.getTenantUserInvitationSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTimeZones**
```swift
    open class func getTimeZones(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TimezoneArrayWrapper
```

Returns the time zones of the server, with the IANA ID and the display name of each. The list always includes  UTC and is sorted by standard UTC offset, without daylight saving time. Requires a DocSpace admin, or the  confirmation token of the setup wizard. Other signed-in users get 403. An invalid or expired token returns 401.  The call is read-only. It returns the whole list without paging. Use the returned `id` values where the portal  asks for a time zone.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-time-zones/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TimezoneArrayWrapper**](TimezoneArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get time zones
do {
    let response = try await SettingsCommonSettingsApi.getTimeZones()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveDefaultFolder**
```swift
    open class func saveDefaultFolder(defaultProductRequestDto: DefaultProductRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StudioDefaultPageSettingsWrapper
```

Sets the section that opens first for the calling user, such as My documents, rooms, or favorites. Any  signed-in user can call it, including a guest. It does not change the setting of other users. The call changes  data. You can repeat it with the same body. It returns the saved setting. The call returns 400 for a missing  or unsupported type, or for My documents chosen by a guest.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-default-folder/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **defaultProductRequestDto** | [**DefaultProductRequestDto**](DefaultProductRequestDto.md) |  | [optional] 

### Return type

[**StudioDefaultPageSettingsWrapper**](StudioDefaultPageSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let defaultProductRequestDto = DefaultProductRequestDto(defaultFolderType: FolderType()) // DefaultProductRequestDto |  (optional)

// Set the default folder
do {
    let response = try await SettingsCommonSettingsApi.saveDefaultFolder(defaultProductRequestDto: defaultProductRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveDnsSettings**
```swift
    open class func saveDnsSettings(dnsSettingsRequestDto: DnsSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Sets a custom domain for the portal on a Standalone installation, or removes it. The portal address then  changes to that domain. If `enable` is false or the name is empty, the call removes the custom domain. On  SaaS, the call returns 415. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call changes data. Do not repeat it with the same domain. You can repeat  a removal. After the change, CSP settings that named the old domain name the new one. The call returns 400 if  `dnsName` is not a valid domain name, or is too short or too long. A reserved name or the name of another  portal also returns 400. If the installation hides this section, the call returns 402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-dns-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dnsSettingsRequestDto** | [**DnsSettingsRequestDto**](DnsSettingsRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dnsSettingsRequestDto = DnsSettingsRequestDto(dnsName: "dnsName_example", enable: true) // DnsSettingsRequestDto |  (optional)

// Save the DNS settings
do {
    let response = try await SettingsCommonSettingsApi.saveDnsSettings(dnsSettingsRequestDto: dnsSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveMailDomainSettings**
```swift
    open class func saveMailDomainSettings(mailDomainSettingsRequestDto: MailDomainSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Changes the trusted mail domains of the portal. People with an email address in these domains can join the  portal without an invitation. The `type` value picks the mode: no trusted domains, the domains of `domains`,  or any domain. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call changes data. You can repeat it with the same body. For the `Custom` mode, the  call trims and lowercases each domain. For other modes, it ignores `domains`. It returns a confirmation text,  not the saved settings. To read them, use `GET api/2.0/settings`. The call returns 400 for a missing field, an  empty `Custom` list, or an empty or malformed domain. In that case, it saves nothing.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-mail-domain-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mailDomainSettingsRequestDto** | [**MailDomainSettingsRequestDto**](MailDomainSettingsRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let mailDomainSettingsRequestDto = MailDomainSettingsRequestDto(type: TenantTrustedDomainsType(), domains: ["domains_example"], inviteUsersAsVisitors: false) // MailDomainSettingsRequestDto |  (optional)

// Save the mail domain settings
do {
    let response = try await SettingsCommonSettingsApi.saveMailDomainSettings(mailDomainSettingsRequestDto: mailDomainSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **savePortalColorTheme**
```swift
    open class func savePortalColorTheme(customColorThemesSettingsRequestDto: CustomColorThemesSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper
```

Adds or changes a custom color theme of the portal, or selects the theme that the portal uses. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. With `theme`, the call changes the theme with the same ID or adds a new one. A repeated  call with a theme ID of 0 adds another theme. A built-in theme ID also adds a new theme and keeps the built-in  one. If the portal already has `limit` themes, the call skips a new theme and returns no error. So compare the  returned `themes` with what you sent. With `selected`, the call applies the theme with that ID. It ignores an  ID that no theme has. It returns all themes and the selected one.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-portal-color-theme/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **customColorThemesSettingsRequestDto** | [**CustomColorThemesSettingsRequestDto**](CustomColorThemesSettingsRequestDto.md) |  | [optional] 

### Return type

[**CustomColorThemesSettingsWrapper**](CustomColorThemesSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let customColorThemesSettingsRequestDto = CustomColorThemesSettingsRequestDto(theme: CustomColorThemeRequestDto(id: 123, name: "name_example", main: ColorThemeColorsRequestDto(accent: "accent_example", buttons: "buttons_example"), text: nil), selected: 123) // CustomColorThemesSettingsRequestDto |  (optional)

// Save a color theme
do {
    let response = try await SettingsCommonSettingsApi.savePortalColorTheme(customColorThemesSettingsRequestDto: customColorThemesSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setTenantAiAccessSettings**
```swift
    open class func setTenantAiAccessSettings(tenantAiAccessSettingsRequestDto: TenantAiAccessSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAiAccessSettingsWrapper
```

Turns AI features on or off for the whole portal: chat, agents, and vectorization. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. You can repeat it with the same body. Turning AI off hides the AI agents and AI rooms  folders from all users. AI rooms and their files then return 403, and AI chat operations stop working. The  call deletes nothing, so turning AI on again restores access. It returns the saved setting.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-ai-access-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantAiAccessSettingsRequestDto** | [**TenantAiAccessSettingsRequestDto**](TenantAiAccessSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantAiAccessSettingsWrapper**](TenantAiAccessSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantAiAccessSettingsRequestDto = TenantAiAccessSettingsRequestDto(enabled: false) // TenantAiAccessSettingsRequestDto |  (optional)

// Set the AI access settings
do {
    let response = try await SettingsCommonSettingsApi.setTenantAiAccessSettings(tenantAiAccessSettingsRequestDto: tenantAiAccessSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateEmailActivationSettings**
```swift
    open class func updateEmailActivationSettings(emailActivationSettingsRequestDto: EmailActivationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmailActivationSettingsWrapper
```

Sets whether the calling user sees the reminder to confirm their email address. Any signed-in user can call  it. It does not change the setting of other users. The call changes data. You can repeat it with the same  body. The call does not check whether the address is already confirmed. It returns the saved setting.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-email-activation-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailActivationSettingsRequestDto** | [**EmailActivationSettingsRequestDto**](EmailActivationSettingsRequestDto.md) |  | [optional] 

### Return type

[**EmailActivationSettingsWrapper**](EmailActivationSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let emailActivationSettingsRequestDto = EmailActivationSettingsRequestDto(show: false, lastModified: Date()) // EmailActivationSettingsRequestDto |  (optional)

// Update the email activation settings
do {
    let response = try await SettingsCommonSettingsApi.updateEmailActivationSettings(emailActivationSettingsRequestDto: emailActivationSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateInvitationSettings**
```swift
    open class func updateInvitationSettings(tenantUserInvitationSettingsRequestDto: TenantUserInvitationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantUserInvitationSettingsWrapper
```

Sets whether the portal allows invitations of new members and of guests. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes data. You  can repeat it with the same body. Turning invitations off blocks only new ones. Links already sent keep  working, and invited people stay. It returns the saved setting.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-invitation-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantUserInvitationSettingsRequestDto** | [**TenantUserInvitationSettingsRequestDto**](TenantUserInvitationSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantUserInvitationSettingsWrapper**](TenantUserInvitationSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantUserInvitationSettingsRequestDto = TenantUserInvitationSettingsRequestDto(allowInvitingMembers: true, allowInvitingGuests: false) // TenantUserInvitationSettingsRequestDto |  (optional)

// Update the user invitation settings
do {
    let response = try await SettingsCommonSettingsApi.updateInvitationSettings(tenantUserInvitationSettingsRequestDto: tenantUserInvitationSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

