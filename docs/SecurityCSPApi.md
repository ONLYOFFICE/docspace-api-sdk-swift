# SecurityCSPApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**configureCsp**](SecurityCSPApi.md#configurecsp) | **POST** /api/2.0/security/csp | Configure CSP settings
[**getCspSettings**](SecurityCSPApi.md#getcspsettings) | **GET** /api/2.0/security/csp | Get CSP settings


# **configureCsp**
```swift
    open class func configureCsp(cspRequestDto: CspRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CspWrapper
```

Replaces the list of external domains that the Content Security Policy of the portal trusts. It returns the  stored list and the policy header of the portal. It also returns the value for the page of a private item's  link. Send the complete list in `domains`. An empty or omitted list restores the built-in policy of the portal.  Every domain becomes an allowed source for scripts, styles, images, fonts, frames, media, and connections.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. The call changes data for the whole portal, and you can repeat it with the same body. The call returns 400  for an unreadable body, an invalid address, or an entry with non-ASCII characters. It then saves nothing. It  also returns 403 if the built header is larger than the installation allows, 15 KB by default. To read the  current policy, use `GET api/2.0/security/csp`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-csp/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cspRequestDto** | [**CspRequestDto**](CspRequestDto.md) |  | [optional] 

### Return type

[**CspWrapper**](CspWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let cspRequestDto = CspRequestDto(domains: ["domains_example"]) // CspRequestDto |  (optional)

// Configure CSP settings
do {
    let response = try await SecurityCSPApi.configureCsp(cspRequestDto: cspRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCspSettings**
```swift
    open class func getCspSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CspWrapper
```

Returns the Content Security Policy of the portal, with the allowed external domains and the full header  value. It also returns `privateLinkHeader`. That narrower value is for the page of a private item's link.  Anyone can call it without signing in, from any origin. The call is read-only. To skip an unchanged  policy, send the `Last-Modified` value of an earlier answer in `If-Modified-Since`. Send the value exactly  as you got it. If the policy has not changed since then, the call returns 304 with an empty body. With the  `asc_personal_csp` cookie, a signed-in member's header also allows their enabled personal plugins' domains.  A personal plugin that a portal or installation-wide plugin shadows adds no domains. A header that would  grow too large keeps the portal's domains only. A member with the cookie and personal domains never gets  304. Newly loaded pages may get a member's earlier header for up to a day. A re-cached portal header over  the size limit returns 403. The `domains` field and `privateLinkHeader` stay the portal's. The list call  `GET api/2.0/settings/webplugins` without `personal` sets or clears the cookie. Calls with `personal` to  `POST api/2.0/settings/webplugins` and to `PUT` or `DELETE api/2.0/settings/webplugins/{name}` do the same.  To change the allowed domains, use `POST api/2.0/security/csp`, which requires the EditPortalSettings  permission.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-csp-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**CspWrapper**](CspWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get CSP settings
do {
    let response = try await SecurityCSPApi.getCspSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

