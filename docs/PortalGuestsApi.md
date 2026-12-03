# PortalGuestsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getGuestSharingLink**](PortalGuestsApi.md#getguestsharinglink) | **GET** /api/2.0/people/guests/{userId}/share | Get a guest sharing link


# **getGuestSharingLink**
```swift
    open class func getGuestSharingLink(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns a link that lets another admin add a guest of the caller to their own guest list. Any signed-in user can  call it, except a guest. A guest gets 403. If the caller cannot see the account, the call also returns 403. If  the account is not a guest, the call returns 400. If no account has the ID, the call returns 404. The call is  read-only. It returns a short confirmation link. Give it to the room admin or DocSpace admin who should get the  guest. They accept it with `POST api/2.0/people/guests/share/approve`. The link has a token that expires, so  create it right before use.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-guest-sharing-link/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the guest to be handed over, taken from the route. The account has to exist, has to be a guest, and  has to be one the caller can see. | 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the guest to be handed over, taken from the route. The account has to exist, has to be a guest, and  has to be one the caller can see.

// Get a guest sharing link
do {
    let response = try await PortalGuestsApi.getGuestSharingLink(userId: userId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

