# AIBYOKApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**aiByokKeysDelete**](AIBYOKApi.md#aibyokkeysdelete) | **DELETE** /api/2.0/ai/byok/{id} | Delete a BYOK key
[**aiByokKeysList**](AIBYOKApi.md#aibyokkeyslist) | **GET** /api/2.0/ai/byok | List BYOK keys
[**aiByokKeysSet**](AIBYOKApi.md#aibyokkeysset) | **PUT** /api/2.0/ai/byok/{id} | Set a BYOK key
[**aiByokProviders**](AIBYOKApi.md#aibyokproviders) | **GET** /api/2.0/ai/byok/providers | List BYOK providers


# **aiByokKeysDelete**
```swift
    open class func aiByokKeysDelete(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSuccessResponse
```



For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-byok-keys-delete/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 

### Return type

[**AiSuccessResponse**](AiSuccessResponse.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | 

// Delete a BYOK key
do {
    let response = try await AIBYOKApi.aiByokKeysDelete(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiByokKeysList**
```swift
    open class func aiByokKeysList(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> [AiByokKey]
```



For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-byok-keys-list/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**[AiByokKey]**](AiByokKey.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// List BYOK keys
do {
    let response = try await AIBYOKApi.aiByokKeysList()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiByokKeysSet**
```swift
    open class func aiByokKeysSet(id: String, aiByokKeyInput: AiByokKeyInput, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiByokKey
```



For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-byok-keys-set/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** |  | 
 **aiByokKeyInput** | [**AiByokKeyInput**](AiByokKeyInput.md) |  | 

### Return type

[**AiByokKey**](AiByokKey.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | 
let aiByokKeyInput = AiByokKeyInput(provider: "provider_example", key: "key_example") // AiByokKeyInput | 

// Set a BYOK key
do {
    let response = try await AIBYOKApi.aiByokKeysSet(id: id, aiByokKeyInput: aiByokKeyInput)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiByokProviders**
```swift
    open class func aiByokProviders(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> [AiByokProvider]
```



For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-byok-providers/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**[AiByokProvider]**](AiByokProvider.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// List BYOK providers
do {
    let response = try await AIBYOKApi.aiByokProviders()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

