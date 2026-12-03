# ApiKeysApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createApiKey**](ApiKeysApi.md#createapikey) | **POST** /api/2.0/keys | Create a user API key
[**deleteApiKey**](ApiKeysApi.md#deleteapikey) | **DELETE** /api/2.0/keys/{keyId} | Delete an API key
[**getAllPermissions**](ApiKeysApi.md#getallpermissions) | **GET** /api/2.0/keys/permissions | Get API key permissions
[**getApiKey**](ApiKeysApi.md#getapikey) | **GET** /api/2.0/keys/@self | Get the current API key
[**getApiKeys**](ApiKeysApi.md#getapikeys) | **GET** /api/2.0/keys | Get the API keys
[**updateApiKey**](ApiKeysApi.md#updateapikey) | **PUT** /api/2.0/keys/{keyId} | Update an API key


# **createApiKey**
```swift
    open class func createApiKey(createApiKeyRequestDto: CreateApiKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseWrapper
```

Creates an API key that authenticates requests as the caller.  Any signed-in user can call it, except a guest. A guest gets 403.  If the portal limits developer tools to DocSpace admins, other callers also get 403.  The call changes data. Do not repeat it. Each call creates a new key.  The response has the full secret in `key`. No other call returns it, so store it now.  Send it in the `Authorization` header as `Bearer sk-...`.  Pass `*` or leave out `permissions` to create a key without scope restrictions.  By default, the limit is 5 calls in 15 minutes per user. More calls return 429.  The call returns 400 if `name` is missing, empty, or too long, or if `expiresInDays` is out of range.  It also returns 400 if `permissions` is empty or has an unknown scope.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-api-key/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createApiKeyRequestDto** | [**CreateApiKeyRequestDto**](CreateApiKeyRequestDto.md) |  | [optional] 

### Return type

[**ApiKeyResponseWrapper**](ApiKeyResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let createApiKeyRequestDto = CreateApiKeyRequestDto(name: "name_example", permissions: ["permissions_example"], expiresInDays: 123) // CreateApiKeyRequestDto |  (optional)

// Create a user API key
do {
    let response = try await ApiKeysApi.createApiKey(createApiKeyRequestDto: createApiKeyRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteApiKey**
```swift
    open class func deleteApiKey(keyId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes an API key. The key stops authenticating requests immediately.  Requires the creator of the key or a DocSpace admin. Other callers get 403.  The call cannot be undone, and a repeated call returns 404.  It always returns `true`.  To stop a key for a time, set `isActive` to false with `PUT api/2.0/keys/{keyId}`.  To get a new key, use `POST api/2.0/keys`.  If no key has this ID, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-api-key/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **keyId** | **UUID** | The ID of the key to delete, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`. | 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let keyId = 987 // UUID | The ID of the key to delete, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`.

// Delete an API key
do {
    let response = try await ApiKeysApi.deleteApiKey(keyId: keyId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllPermissions**
```swift
    open class func getAllPermissions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper
```

Returns every scope that the `permissions` array of an API key accepts.  Use these values in `POST api/2.0/keys` and `PUT api/2.0/keys/{keyId}`.  Those calls accept no other value.  Any signed-in user can call it, except a guest. A guest gets 403.  The call is read-only.  The list is in alphabetical order and the same for every caller.  Besides the scopes of each area, it has `*:read`, `*:write`, and `*`.  The value `*` means a key without scope restrictions.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-permissions/).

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


// Get API key permissions
do {
    let response = try await ApiKeysApi.getAllPermissions()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApiKey**
```swift
    open class func getApiKey(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseWrapper
```

Returns the API key that authenticated this request.  So a key holder can read its scopes, expiry, and state without knowing its ID.  Send the key in the `Authorization` header as `Bearer sk-...`.  Any key can call it, whatever its scopes.  If the request uses a cookie or a user token, the call returns 400.  The call is read-only.  To read other keys, use `GET api/2.0/keys`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-key/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiKeyResponseWrapper**](ApiKeyResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the current API key
do {
    let response = try await ApiKeysApi.getApiKey()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getApiKeys**
```swift
    open class func getApiKeys(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseArrayWrapper
```

Returns the API keys that the caller can see.  A DocSpace admin gets every key of the portal. Other users get only the keys they created.  Any signed-in user can call it, except a guest. A guest gets 403.  The call is read-only.  The list includes expired and deactivated keys, so check `expiresAt` and `isActive`.  For a user, an empty list means they created no keys, not that the portal has none.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-keys/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiKeyResponseArrayWrapper**](ApiKeyResponseArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the API keys
do {
    let response = try await ApiKeysApi.getApiKeys()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateApiKey**
```swift
    open class func updateApiKey(keyId: UUID, updateApiKeyRequest: UpdateApiKeyRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Renames an API key, replaces its scopes, or turns it on or off. The secret stays the same.  Requires the creator of the key or a DocSpace admin. Other callers get 403.  While developer tools are limited to administrators, only a DocSpace admin can change a key.  The call changes data. You can repeat it with the same body.  It changes only the fields in the body.  A `permissions` list that contains `*` removes all scope restrictions.  With `isActive` set to false, the key stops authenticating requests but stays in the list.  The call returns `true` after a change.  For an expired key, it changes nothing and returns `false`.  To remove a key for good, use `DELETE api/2.0/keys/{keyId}`.  If no key has this ID, the call returns 404.  The call returns 400 if the name is empty, has only spaces, or is too long.  It also returns 400 if `permissions` is empty or has an unknown scope.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-api-key/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **keyId** | **UUID** | The ID of the key to update, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`. | 
 **updateApiKeyRequest** | [**UpdateApiKeyRequest**](UpdateApiKeyRequest.md) | The fields to change. Every field is optional and the ones that are left out keep their current values, so an  empty object changes nothing. | 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let keyId = 987 // UUID | The ID of the key to update, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`.
let updateApiKeyRequest = UpdateApiKeyRequest(name: "name_example", permissions: ["permissions_example"], isActive: true) // UpdateApiKeyRequest | The fields to change. Every field is optional and the ones that are left out keep their current values, so an  empty object changes nothing.

// Update an API key
do {
    let response = try await ApiKeysApi.updateApiKey(keyId: keyId, updateApiKeyRequest: updateApiKeyRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

