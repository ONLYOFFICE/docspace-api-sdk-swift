# SecurityBannersVisibilityApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**setTenantBannerSettings**](SecurityBannersVisibilityApi.md#settenantbannersettings) | **POST** /api/2.0/settings/banner | Set the banners visibility


# **setTenantBannerSettings**
```swift
    open class func setTenantBannerSettings(tenantBannerSettingsRequestDto: TenantBannerSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantBannerSettingsWrapper
```

Sets whether the portal hides its promotional banners from all users. The flag works only on a Standalone  installation, and SaaS portals always show the banners. If the installation has no Enterprise license, the  call returns 402. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call changes data. You can repeat it with the same body. It returns the saved  setting.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-banner-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tenantBannerSettingsRequestDto** | [**TenantBannerSettingsRequestDto**](TenantBannerSettingsRequestDto.md) |  | [optional] 

### Return type

[**TenantBannerSettingsWrapper**](TenantBannerSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tenantBannerSettingsRequestDto = TenantBannerSettingsRequestDto(hidden: true) // TenantBannerSettingsRequestDto |  (optional)

// Set the banners visibility
do {
    let response = try await SecurityBannersVisibilityApi.setTenantBannerSettings(tenantBannerSettingsRequestDto: tenantBannerSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

