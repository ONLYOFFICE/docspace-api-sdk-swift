# APISystemSettingsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**checkApiSystemDomain**](APISystemSettingsApi.md#checkapisystemdomain) | **POST** /apisystem/settings/checkdomain | Check the domain name
[**getApiSystemSettings**](APISystemSettingsApi.md#getapisystemsettings) | **GET** /apisystem/settings/get | Get settings
[**saveApiSystemSettings**](APISystemSettingsApi.md#saveapisystemsettings) | **POST** /apisystem/settings/save | Save settings


# **checkApiSystemDomain**
```swift
    open class func checkApiSystemDomain(domainModel: DomainModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DomainCheckResponseDto
```

Checks whether a host name points to this server.  The call resolves `hostName` through DNS and compares the addresses with the addresses of the server.  It returns `value` as true if any address matches. If a lookup fails, `value` is false.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The call is read-only. The call returns 400 if the body cannot be read.  It also returns 400 if `hostName` is empty, too long, or not a DNS host name.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/check-api-system-domain/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **domainModel** | [**DomainModel**](DomainModel.md) |  | [optional] 

### Return type

[**DomainCheckResponseDto**](DomainCheckResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let domainModel = DomainModel(hostName: "hostName_example") // DomainModel |  (optional)

// Check the domain name
do {
    let response = try await APISystemSettingsApi.checkApiSystemDomain(domainModel: domainModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApiSystemSettings**
```swift
    open class func getApiSystemSettings(portalName: String? = nil, tenantId: Int? = nil, key: String? = nil, value: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSettingResponseDto
```

Returns the stored value of one portal setting by its `key`. Name the portal by `portalName` or `tenantId`.  A `tenantId` of -1 means the whole installation. Otherwise, `portalName` wins over `tenantId`.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The portal you name can be a different one.  The call is read-only. If the setting is not stored, the answer has no `settings` field.  The call returns 400 if `portalName` or `key` is too long, or no portal is named or found.  It also returns 400 if `key` is empty.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-system-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **portalName** | **String** | The portal name. | [optional] 
 **tenantId** | **Int** | The tenant ID. | [optional] 
 **key** | **String** | The settings parameter key. | [optional] 
 **value** | **String** | The settings parameter value. | [optional] 

### Return type

[**PortalSettingResponseDto**](PortalSettingResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let portalName = "portalName_example" // String | The portal name. (optional)
let tenantId = 987 // Int | The tenant ID. (optional)
let key = "key_example" // String | The settings parameter key. (optional)
let value = "value_example" // String | The settings parameter value. (optional)

// Get settings
do {
    let response = try await APISystemSettingsApi.getApiSystemSettings(portalName: portalName, tenantId: tenantId, key: key, value: value)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **saveApiSystemSettings**
```swift
    open class func saveApiSystemSettings(settingsModel: SettingsModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSettingResponseDto
```

Saves the value of one portal setting by its `key` and returns the saved value.  Name the portal by `portalName` or `tenantId`. A `tenantId` of -1 means the whole installation.  Otherwise, `portalName` wins over `tenantId`.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The portal you name can be a different one.  The call replaces the stored value, and you can repeat it with the same body.  The call returns 400 if the body cannot be read, or `portalName` or `key` is too long.  It also returns 400 if no portal is named or found, or `key` or `value` is empty.  It also returns 400 if `key` is `BaseDomain` and `value` is not a DNS host name.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/save-api-system-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsModel** | [**SettingsModel**](SettingsModel.md) |  | [optional] 

### Return type

[**PortalSettingResponseDto**](PortalSettingResponseDto.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsModel = SettingsModel(portalName: "portalName_example", tenantId: 123, key: "key_example", value: "value_example") // SettingsModel |  (optional)

// Save settings
do {
    let response = try await APISystemSettingsApi.saveApiSystemSettings(settingsModel: settingsModel)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json, application/xml, text/xml, application/*+xml
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

