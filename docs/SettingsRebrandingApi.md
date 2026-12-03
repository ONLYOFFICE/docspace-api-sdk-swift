# SettingsRebrandingApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**deleteAdditionalWhiteLabelSettings**](SettingsRebrandingApi.md#deleteadditionalwhitelabelsettings) | **DELETE** /api/2.0/settings/rebranding/additional | Delete the additional white label settings
[**deleteCompanyWhiteLabelSettings**](SettingsRebrandingApi.md#deletecompanywhitelabelsettings) | **DELETE** /api/2.0/settings/rebranding/company | Delete the company white label settings
[**getAdditionalWhiteLabelSettings**](SettingsRebrandingApi.md#getadditionalwhitelabelsettings) | **GET** /api/2.0/settings/rebranding/additional | Get the additional white label settings
[**getCompanyWhiteLabelSettings**](SettingsRebrandingApi.md#getcompanywhitelabelsettings) | **GET** /api/2.0/settings/rebranding/company | Get the company white label settings
[**getEnableWhitelabel**](SettingsRebrandingApi.md#getenablewhitelabel) | **GET** /api/2.0/settings/enablewhitelabel | Check the white label availability
[**getIsDefaultWhiteLabelLogoText**](SettingsRebrandingApi.md#getisdefaultwhitelabellogotext) | **GET** /api/2.0/settings/whitelabel/logotext/isdefault | Check the default logo text
[**getIsDefaultWhiteLabelLogos**](SettingsRebrandingApi.md#getisdefaultwhitelabellogos) | **GET** /api/2.0/settings/whitelabel/logos/isdefault | Check the default white label logos
[**getLicensorData**](SettingsRebrandingApi.md#getlicensordata) | **GET** /api/2.0/settings/companywhitelabel | Get the licensor data
[**getWhiteLabelLogoText**](SettingsRebrandingApi.md#getwhitelabellogotext) | **GET** /api/2.0/settings/whitelabel/logotext | Get the white label logo text
[**getWhiteLabelLogos**](SettingsRebrandingApi.md#getwhitelabellogos) | **GET** /api/2.0/settings/whitelabel/logos | Get the white label logos
[**restoreWhiteLabelLogoText**](SettingsRebrandingApi.md#restorewhitelabellogotext) | **PUT** /api/2.0/settings/whitelabel/logotext/restore | Restore the white label logo text
[**restoreWhiteLabelLogos**](SettingsRebrandingApi.md#restorewhitelabellogos) | **PUT** /api/2.0/settings/whitelabel/logos/restore | Restore the white label logos
[**saveAdditionalWhiteLabelSettings**](SettingsRebrandingApi.md#saveadditionalwhitelabelsettings) | **POST** /api/2.0/settings/rebranding/additional | Save the additional white label settings
[**saveCompanyWhiteLabelSettings**](SettingsRebrandingApi.md#savecompanywhitelabelsettings) | **POST** /api/2.0/settings/rebranding/company | Save the company white label settings
[**saveWhiteLabelLogoText**](SettingsRebrandingApi.md#savewhitelabellogotext) | **POST** /api/2.0/settings/whitelabel/logotext/save | Save the white label logo text
[**saveWhiteLabelSettings**](SettingsRebrandingApi.md#savewhitelabelsettings) | **POST** /api/2.0/settings/whitelabel/logos/save | Save the white label logos
[**saveWhiteLabelSettingsFromFiles**](SettingsRebrandingApi.md#savewhitelabelsettingsfromfiles) | **POST** /api/2.0/settings/whitelabel/logos/savefromfiles | Save the logos from files


# **deleteAdditionalWhiteLabelSettings**
```swift
    open class func deleteAdditionalWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AdditionalResourcesWrapper
```

Deletes the stored resource flags of the installation and brings back the built-in set. The interface then  shows the help and community resources as it does by default. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation  without limited space access allows the call. Elsewhere, including a SaaS portal, it returns 403. Unlike the  save call, it works without a plan that includes customization. The call cannot be undone. To get the old  flags back, save them again. You can repeat it. The call returns the built-in flags that are now in effect.  The reset reaches every portal of the installation. To reset the company details, use  `DELETE api/2.0/settings/rebranding/company`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-additional-white-label-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AdditionalResourcesWrapper**](AdditionalResourcesWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Delete the additional white label settings
do {
    let response = try await SettingsRebrandingApi.deleteAdditionalWhiteLabelSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteCompanyWhiteLabelSettings**
```swift
    open class func deleteCompanyWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicensorDetailsWrapper
```

Deletes the stored company details of the installation and brings back the built-in ONLYOFFICE ones. The About  page and letters then show the original vendor. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation without limited space  access allows the call. Elsewhere, including a SaaS portal, it returns 403. Unlike the save call, it works  without a plan that includes customization. The call cannot be undone. To get the old details back, save them  again. You can repeat it. The call returns the built-in details that are now in effect. The reset reaches  every portal of the installation. To reset the help links, use  `DELETE api/2.0/settings/rebranding/additional`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-company-white-label-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**LicensorDetailsWrapper**](LicensorDetailsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Delete the company white label settings
do {
    let response = try await SettingsRebrandingApi.deleteCompanyWhiteLabelSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAdditionalWhiteLabelSettings**
```swift
    open class func getAdditionalWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AdditionalWhiteLabelSettingsWrapper
```

Returns which help and community resources the interface may show. An app hides the entries whose flags are  `false`. Any signed-in user can call it, even when the portal payment has lapsed. The call is read-only. The  flags apply to the whole installation, so all its portals return the same values. They do not depend on the  permissions of the caller. The answer does not include the addresses of the entries. To change the flags, use  `POST api/2.0/settings/rebranding/additional`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-additional-white-label-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AdditionalWhiteLabelSettingsWrapper**](AdditionalWhiteLabelSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the additional white label settings
do {
    let response = try await SettingsRebrandingApi.getAdditionalWhiteLabelSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCompanyWhiteLabelSettings**
```swift
    open class func getCompanyWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CompanyWhiteLabelSettingsWrapper
```

Returns the company details that the About page and letters show as the vendor. This is the form the settings  page edits. Any signed-in user can call it, even when the portal payment has lapsed. The call is read-only.  The details apply to the whole installation, so all its portals return the same values. The answer has a  `Last-Modified` header. Send that value in `If-Modified-Since` to check for changes. If nothing changed, the  call returns 304 with an empty body. To show both a reseller and the original vendor, use  `GET api/2.0/settings/companywhitelabel`. To change the details, use  `POST api/2.0/settings/rebranding/company`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-company-white-label-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**CompanyWhiteLabelSettingsWrapper**](CompanyWhiteLabelSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the company white label settings
do {
    let response = try await SettingsRebrandingApi.getCompanyWhiteLabelSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getEnableWhitelabel**
```swift
    open class func getEnableWhitelabel(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Returns whether the current portal can change its branding. Requires the EditPortalSettings permission, which  the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The answer is `true`  only if the installation does not hide branding and the portal plan includes customization. If it is `false`,  every branding save call returns 402. This includes the logo and logo text saves under  `api/2.0/settings/whitelabel`. It also includes the company and help link saves under  `api/2.0/settings/rebranding`. The restore and delete calls work in both cases. The installation-wide branding  also needs a self-hosted installation, which this answer does not check.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-enable-whitelabel/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Check the white label availability
do {
    let response = try await SettingsRebrandingApi.getEnableWhitelabel()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getIsDefaultWhiteLabelLogoText**
```swift
    open class func getIsDefaultWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IsDefaultWhiteLabelLogosWrapper
```

Returns whether the current portal has no logo text of its own. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The answer has  `name` set to `logotext`. Its `default` is `true` while the portal has no stored text. Saving `ONLYOFFICE`  itself clears the setting, so `default` stays `true`. After `POST api/2.0/settings/whitelabel/logotext/save`  with another text, `default` becomes `false`. After `PUT api/2.0/settings/whitelabel/logotext/restore`, it  becomes `true` again. With `isDefault=true`, the call checks the installation-wide default text instead. To  check the logos, use `GET api/2.0/settings/whitelabel/logos/isdefault`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logo-text/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**IsDefaultWhiteLabelLogosWrapper**](IsDefaultWhiteLabelLogosWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Check the default logo text
do {
    let response = try await SettingsRebrandingApi.getIsDefaultWhiteLabelLogoText(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getIsDefaultWhiteLabelLogos**
```swift
    open class func getIsDefaultWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IsDefaultWhiteLabelLogosArrayWrapper
```

Returns whether each logo slot of the current portal has no image of its own and shows the installation default.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. The call is read-only. The list includes the notification slot 8. So it has one entry more than `GET  api/2.0/settings/whitelabel/logos`. Each entry has the slot name in `name`. Its `default` is `true` until the  portal stores an image for the slot in either theme. Slot 8 always has the same `default` as the login-page slot  2. With `isDefault=true`, the call checks the installation-wide default logos instead. To get the logo URLs, use  `GET api/2.0/settings/whitelabel/logos`. To check the logo text, use `GET  api/2.0/settings/whitelabel/logotext/isdefault`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logos/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**IsDefaultWhiteLabelLogosArrayWrapper**](IsDefaultWhiteLabelLogosArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Check the default white label logos
do {
    let response = try await SettingsRebrandingApi.getIsDefaultWhiteLabelLogos(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLicensorData**
```swift
    open class func getLicensorData(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicensorDetailsArrayWrapper
```

Returns the licensor details that the About page and letters show as the vendor. Any signed-in user can call  it. The call is read-only. The first item holds the details in effect. A reseller can replace them without  marking its details as the licensor. Then a second item holds the built-in ONLYOFFICE details, so the page can  show both. A single item means there is nothing else to show. The details apply to the whole installation, so  all its portals return the same list. To read the details in the form the settings page edits, use  `GET api/2.0/settings/rebranding/company`. To change them, use `POST api/2.0/settings/rebranding/company`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-licensor-data/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**LicensorDetailsArrayWrapper**](LicensorDetailsArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the licensor data
do {
    let response = try await SettingsRebrandingApi.getLicensorData()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWhiteLabelLogoText**
```swift
    open class func getWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the logo text of the current portal. The answer is a string, not an object. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call is read-only. If the portal has no stored text, the call returns `ONLYOFFICE`, even if the installation  default differs. To learn whether a text is stored, use `GET api/2.0/settings/whitelabel/logotext/isdefault`.  With `isDefault=true`, the call returns the installation-wide default text instead. The text is the same for  every user and is not translated. To get public branding without signing in, use  `GET api/2.0/settings/whitelabel/logos`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logo-text/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Get the white label logo text
do {
    let response = try await SettingsRebrandingApi.getWhiteLabelLogoText(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWhiteLabelLogos**
```swift
    open class func getWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WhiteLabelItemArrayWrapper
```

Returns the logo slots of the current portal with the image URLs to show. Anyone can call it without signing in.  The call takes the portal from the request address. The call is read-only. Each item has the slot number in  `type`, its name, its image size, and the URLs in `path`. If `isDark` is `true`, the call fills only `dark`. If  `isDark` is `false`, it fills only `light`. Without `isDark`, the call fills both URLs. Then `dark` is empty for  a slot without a separate dark image. The list leaves out the notification slot 8, which only letters use. With  `isDefault=true`, the call returns the installation-wide default logos instead. To learn which slots have no  image of the portal's own, use `GET api/2.0/settings/whitelabel/logos/isdefault`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logos/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**WhiteLabelItemArrayWrapper**](WhiteLabelItemArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Get the white label logos
do {
    let response = try await SettingsRebrandingApi.getWhiteLabelLogos(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **restoreWhiteLabelLogoText**
```swift
    open class func restoreWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Clears the logo text of the current portal. The portal then shows the built-in `ONLYOFFICE` again. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  Unlike the save call, it works without a plan that includes customization. The call cannot be undone. To get  the old text back, save it again. You can repeat the call, and it returns `true` each time. It does not change  logo images. To reset them, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the  call clears the installation-wide default text instead. Only a self-hosted installation without limited space  access allows this. Elsewhere the call returns 403.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logo-text/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Restore the white label logo text
do {
    let response = try await SettingsRebrandingApi.restoreWhiteLabelLogoText(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **restoreWhiteLabelLogos**
```swift
    open class func restoreWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes all logo images of the current portal and brings back the built-in ones. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. Unlike  the save calls, it works without a plan that includes customization. The call deletes the stored image files,  so it cannot be undone. To get the images back, upload them again with  `POST api/2.0/settings/whitelabel/logos/save`. You can repeat the call, and it returns `true` each time. It  resets all slots together, not one by one. For a portal, it also resets the logo of older letter templates. It  does not change the logo text. To reset the text, use `PUT api/2.0/settings/whitelabel/logotext/restore`. With  `isDefault=true`, the call resets the installation-wide default logos instead. Only a self-hosted installation  without limited space access allows this. Elsewhere the call returns 403.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logos/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Restore the white label logos
do {
    let response = try await SettingsRebrandingApi.restoreWhiteLabelLogos(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveAdditionalWhiteLabelSettings**
```swift
    open class func saveAdditionalWhiteLabelSettings(additionalWhiteLabelSettingsRequestDto: AdditionalWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes which help and community resources the interface shows. The `settings` object replaces the whole set,  so send every flag. The call stores a missing flag as `false`. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation  without limited space access allows the call. Elsewhere, including a SaaS portal, it returns 403. If the plan  has no customization or the installation hides branding, the call returns 402. The flags apply to the whole  installation and reach all its portals. They control only whether entries show, not their addresses. The call  changes data and returns `true`. You can repeat it with the same body. To undo the call, use  `DELETE api/2.0/settings/rebranding/additional`. If `settings` is missing, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-additional-white-label-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **additionalWhiteLabelSettingsRequestDto** | [**AdditionalWhiteLabelSettingsRequestDto**](AdditionalWhiteLabelSettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let additionalWhiteLabelSettingsRequestDto = AdditionalWhiteLabelSettingsRequestDto(settings: SaveAdditionalResourcesRequest(startDocsEnabled: true, helpCenterEnabled: true, feedbackAndSupportEnabled: true, userForumEnabled: true, videoGuidesEnabled: true, licenseAgreementsEnabled: true, lastModified: Date())) // AdditionalWhiteLabelSettingsRequestDto |  (optional)

// Save the additional white label settings
do {
    let response = try await SettingsRebrandingApi.saveAdditionalWhiteLabelSettings(additionalWhiteLabelSettingsRequestDto: additionalWhiteLabelSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveCompanyWhiteLabelSettings**
```swift
    open class func saveCompanyWhiteLabelSettings(companyWhiteLabelSettingsRequestDto: CompanyWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes the company details that the About page and letters show as the vendor. The `settings` object replaces  the whole set, so send every field. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. Only a self-hosted installation without limited space access  allows the call. Elsewhere, including a SaaS portal, it returns 403. If the plan has no customization or the  installation hides branding, the call returns 402. The details apply to the whole installation and reach all  its portals. The call always stores `isLicensor` as `false`. It stores `hideAbout` only if the plan includes  branding. The call changes data and returns `true`. You can repeat it with the same body. To undo the call,  use `DELETE api/2.0/settings/rebranding/company`. The call returns 400 if `settings`, `email`, or `site` is  missing or not valid.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-company-white-label-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **companyWhiteLabelSettingsRequestDto** | [**CompanyWhiteLabelSettingsRequestDto**](CompanyWhiteLabelSettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let companyWhiteLabelSettingsRequestDto = CompanyWhiteLabelSettingsRequestDto(settings: SaveCompanyInfoRequest(companyName: "companyName_example", site: "site_example", email: "email_example", address: "address_example", phone: "phone_example", isLicensor: false, hideAbout: false, lastModified: Date())) // CompanyWhiteLabelSettingsRequestDto |  (optional)

// Save the company white label settings
do {
    let response = try await SettingsRebrandingApi.saveCompanyWhiteLabelSettings(companyWhiteLabelSettingsRequestDto: companyWhiteLabelSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveWhiteLabelLogoText**
```swift
    open class func saveWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes the logo text of the current portal. The portal shows it next to or instead of a logo, on the login  page, in editors, and in letters. The call reads only `logoText` from the body. An empty or blank text, or  `ONLYOFFICE` itself, clears the setting. This has the same effect as  `PUT api/2.0/settings/whitelabel/logotext/restore`. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. If the plan has no customization or the  installation hides branding, the call returns 402. The call changes data and returns `true`. You can repeat it  with the same body. It does not change logo images and does not draw the text into them. With  `isDefault=true`, the call changes the installation-wide default text instead. Only a self-hosted installation  without limited space access allows this. Elsewhere the call returns 403. If the text is too long, the call  returns 400. To read the text, use `GET api/2.0/settings/whitelabel/logotext`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-logo-text/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 
 **whiteLabelRequestDto** | [**WhiteLabelRequestDto**](WhiteLabelRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
let whiteLabelRequestDto = WhiteLabelRequestDto(logoText: "logoText_example", logo: [ItemKeyValuePairStringLogoRequestDto(key: "key_example", value: LogoRequestDto(light: "light_example", dark: "dark_example"))]) // WhiteLabelRequestDto |  (optional)

// Save the white label logo text
do {
    let response = try await SettingsRebrandingApi.saveWhiteLabelLogoText(isDark: isDark, isDefault: isDefault, whiteLabelRequestDto: whiteLabelRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveWhiteLabelSettings**
```swift
    open class func saveWhiteLabelSettings(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Replaces logo images of the current portal. The portal shows them on the login page, in the menu, in editors,  and in letters. Each `logo` entry names a slot by its `type` number from  `GET api/2.0/settings/whitelabel/logos`. A slot left out of the request keeps its image. Only slots 1, 2, 6,  7, and 8 have a dark image. For other slots, the call ignores `dark`. Saving slot 2 also rebuilds the  notification logo, slot 8, from the light image. The call reads only `logo` from the body. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. If the  plan has no customization or the installation hides branding, the call returns 402. To check this first, use  `GET api/2.0/settings/enablewhitelabel`. The call changes data and returns `true`. You can repeat it with  base64 images. The call deletes a used temporary file, so a repeat must send that image again. To undo the  call, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the call changes the  installation-wide default logos instead. Only a self-hosted installation without limited space access allows  this. Elsewhere the call returns 403. The call also returns 400 if `logoText` is too long, although it does  not store the text. To upload image files, use `POST api/2.0/settings/whitelabel/logos/savefromfiles`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 
 **whiteLabelRequestDto** | [**WhiteLabelRequestDto**](WhiteLabelRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
let whiteLabelRequestDto = WhiteLabelRequestDto(logoText: "logoText_example", logo: [ItemKeyValuePairStringLogoRequestDto(key: "key_example", value: LogoRequestDto(light: "light_example", dark: "dark_example"))]) // WhiteLabelRequestDto |  (optional)

// Save the white label logos
do {
    let response = try await SettingsRebrandingApi.saveWhiteLabelSettings(isDark: isDark, isDefault: isDefault, whiteLabelRequestDto: whiteLabelRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveWhiteLabelSettingsFromFiles**
```swift
    open class func saveWhiteLabelSettingsFromFiles(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Replaces logo images of the current portal with files from a `multipart/form-data` request. The call ignores  form field names and reads each file name instead. A file name starts with the slot `type` number from  `GET api/2.0/settings/whitelabel/logos`. It ends with the image extension, as in `2.png`. A name that contains  `dark`, as in `2.dark.png`, sets the dark image of the slot. Only slots 1, 2, 6, 7, and 8 have a dark image.  For other slots, the call skips dark files. Slots without a file keep their image. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. A  request without files also returns 403. If the plan has no customization or the installation hides branding,  the call returns 402. The call changes data and returns `true`. You can repeat it with the same files. To undo  the call, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the call changes the  installation-wide default logos instead. Only a self-hosted installation without limited space access allows  this. Elsewhere the call returns 403. To send images as base64, use  `POST api/2.0/settings/whitelabel/logos/save`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings-from-files/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **isDark** | **Bool** | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. | [optional] 
 **isDefault** | **Bool** | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let isDark = true // Bool | Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
let isDefault = true // Bool | Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)

// Save the logos from files
do {
    let response = try await SettingsRebrandingApi.saveWhiteLabelSettingsFromFiles(isDark: isDark, isDefault: isDefault)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

