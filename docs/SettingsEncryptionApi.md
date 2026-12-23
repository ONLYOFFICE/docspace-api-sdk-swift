# SettingsEncryptionApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getStorageEncryptionProgress**](SettingsEncryptionApi.md#getstorageencryptionprogress) | **GET** /api/2.0/settings/encryption/progress | Get the storage encryption progress
[**getStorageEncryptionSettings**](SettingsEncryptionApi.md#getstorageencryptionsettings) | **GET** /api/2.0/settings/encryption/settings | Get the storage encryption settings
[**startStorageEncryption**](SettingsEncryptionApi.md#startstorageencryption) | **POST** /api/2.0/settings/encryption/start | Start the storage encryption


# **getStorageEncryptionProgress**
```swift
    open class func getStorageEncryptionProgress(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DoubleNullableWrapper
```

Returns the progress of the encryption or decryption run of the installation storage, as a percentage from 0  to 100. To start a run, use `POST api/2.0/settings/encryption/start`. To see its direction, use  `GET api/2.0/settings/encryption/settings`. Any signed-in user can call it. The call is read-only. This is the  call to poll. Repeat it until the value reaches 100. The server keeps the final value for one minute after the  run ends. After that, and when no run exists, the response is empty. So poll at least once a minute. In a custom  build, the call returns -1. The call returns 415 if the installation does not offer encryption or is not  self-hosted.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-progress/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DoubleNullableWrapper**](DoubleNullableWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the storage encryption progress
do {
    let response = try await SettingsEncryptionApi.getStorageEncryptionProgress()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStorageEncryptionSettings**
```swift
    open class func getStorageEncryptionSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionSettingsWrapper
```

Returns the encryption state of the installation storage and whether users get an email when a run starts. The  response never includes the encryption password. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get an empty body, not an error. The call also returns an empty  body if the installation is not self-hosted. The same happens if it has no encryption or limits the access  space. It returns an empty body on any other error too. So an empty body does not mean that encryption is off.  The call is read-only. To follow a run, use `GET api/2.0/settings/encryption/progress`. To start one, use  `POST api/2.0/settings/encryption/start`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**EncryptionSettingsWrapper**](EncryptionSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the storage encryption settings
do {
    let response = try await SettingsEncryptionApi.getStorageEncryptionSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startStorageEncryption**
```swift
    open class func startStorageEncryption(storageEncryptionRequestDto: StorageEncryptionRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Starts encryption of the local storage of the installation, or decryption if the data is already encrypted. The  saved encryption state sets the direction. The run covers all portals of the installation. First, reset a  third-party storage with `DELETE api/2.0/settings/storage` and a CDN with `DELETE api/2.0/settings/storage/cdn`.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call also returns 403 if the installation is not self-hosted or limits the access space. The call  queues work and deletes the backup schedules of all portals. Every portal stays unavailable until the run ends.  Repeat `GET api/2.0/settings/encryption/progress` until it returns 100. During a run, a repeated call returns  403. After the run, a repeated call starts the opposite run. The server generates the password and never  returns it. To email every user before the portals go down, set `notifyUsers` to true. The call returns `true`  when the run is queued. In a custom build, it returns `false` and starts nothing. The call returns 415 if the  installation does not offer encryption. It also returns 415 if the current portal uses a third-party storage  or CDN. If a backup of any portal is running, the call returns 409. If the portal is not paid, the call returns  402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-storage-encryption/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **storageEncryptionRequestDto** | [**StorageEncryptionRequestDto**](StorageEncryptionRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let storageEncryptionRequestDto = StorageEncryptionRequestDto(notifyUsers: true) // StorageEncryptionRequestDto |  (optional)

// Start the storage encryption
do {
    let response = try await SettingsEncryptionApi.startStorageEncryption(storageEncryptionRequestDto: storageEncryptionRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

