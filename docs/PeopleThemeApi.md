# PeopleThemeApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**changePortalTheme**](PeopleThemeApi.md#changeportaltheme) | **PUT** /api/2.0/people/theme | Change the portal theme
[**getPortalTheme**](PeopleThemeApi.md#getportaltheme) | **GET** /api/2.0/people/theme | Get the portal theme


# **changePortalTheme**
```swift
    open class func changePortalTheme(darkThemeSettingsRequestDto: DarkThemeSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DarkThemeSettingsWrapper
```

Changes the interface theme of the caller to `Base`, `Dark`, or `System`. The optional `pluginTheme` sets the  plugin theme drawn over it. A body without `pluginTheme`, or with a blank one, clears the stored plugin theme.  The portal does not check the format of `pluginTheme` or its plugin. The theme belongs to the account, not to  the portal. Any signed-in user can call it, including a guest. The call changes data. You can repeat it with  the same body. It returns the saved theme. The call returns 400 if `theme` is missing or `pluginTheme` is too  long, even a blank one. The `theme` and `pluginTheme` fields of `GET api/2.0/people/@self` have the same values.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-portal-theme/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **darkThemeSettingsRequestDto** | [**DarkThemeSettingsRequestDto**](DarkThemeSettingsRequestDto.md) |  | [optional] 

### Return type

[**DarkThemeSettingsWrapper**](DarkThemeSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let darkThemeSettingsRequestDto = DarkThemeSettingsRequestDto(theme: DarkThemeSettingsType(), pluginTheme: "pluginTheme_example") // DarkThemeSettingsRequestDto |  (optional)

// Change the portal theme
do {
    let response = try await PeopleThemeApi.changePortalTheme(darkThemeSettingsRequestDto: darkThemeSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalTheme**
```swift
    open class func getPortalTheme(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DarkThemeSettingsWrapper
```

Returns the interface theme of the caller, which is `Base`, `Dark`, or `System`. The theme belongs to the  account, not to the portal. Any signed-in user can call it, including a guest. The call is read-only. If the  caller has never chosen a theme, the call returns `System` with no `pluginTheme`. The `theme` and `pluginTheme`  fields of `GET api/2.0/people/@self` have the same values.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-theme/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DarkThemeSettingsWrapper**](DarkThemeSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the portal theme
do {
    let response = try await PeopleThemeApi.getPortalTheme()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

