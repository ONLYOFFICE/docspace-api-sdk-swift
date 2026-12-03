# SecurityAccessToDevToolsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**setTenantDevToolsAccessSettings**](SecurityAccessToDevToolsApi.md#settenantdevtoolsaccesssettings) | **POST** /api/2.0/settings/devtoolsaccess | Set the Developer Tools access settings


# **setTenantDevToolsAccessSettings**
```swift
    open class func setTenantDevToolsAccessSettings(tenantDevToolsAccessSettingsRequestDto: TenantDevToolsAccessSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantDevToolsAccessSettingsWrapper
```

Sets whether the portal blocks the developer tools for the user type `user`. The tools are API keys, OAuth  apps, and webhooks. Room admins and DocSpace admins keep access. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call changes data. You can repeat  it with the same body. The change applies to all users immediately. It returns the saved setting.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-dev-tools-access-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantDevToolsAccessSettingsRequestDto** | [**TenantDevToolsAccessSettingsRequestDto**](TenantDevToolsAccessSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantDevToolsAccessSettingsWrapper**](TenantDevToolsAccessSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantDevToolsAccessSettingsRequestDto = TenantDevToolsAccessSettingsRequestDto(limitedAccessForUsers: false) // TenantDevToolsAccessSettingsRequestDto |  (optional)

// Set the Developer Tools access settings
do {
    let response = try await SecurityAccessToDevToolsApi.setTenantDevToolsAccessSettings(tenantDevToolsAccessSettingsRequestDto: tenantDevToolsAccessSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

