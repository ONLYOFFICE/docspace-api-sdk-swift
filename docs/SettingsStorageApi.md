# SettingsStorageApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getAllBackupStorages**](SettingsStorageApi.md#getallbackupstorages) | **GET** /api/2.0/settings/storage/backup | Get the backup storages
[**getAllCdnStorages**](SettingsStorageApi.md#getallcdnstorages) | **GET** /api/2.0/settings/storage/cdn | Get the CDN storages
[**getAllStorages**](SettingsStorageApi.md#getallstorages) | **GET** /api/2.0/settings/storage | Get the portal storages
[**getAmazonS3Regions**](SettingsStorageApi.md#getamazons3regions) | **GET** /api/2.0/settings/storage/s3/regions | Get the Amazon S3 regions
[**getStorageProgress**](SettingsStorageApi.md#getstorageprogress) | **GET** /api/2.0/settings/storage/progress | Get the storage migration progress
[**resetCdnToDefault**](SettingsStorageApi.md#resetcdntodefault) | **DELETE** /api/2.0/settings/storage/cdn | Reset the CDN storage settings
[**resetStorageToDefault**](SettingsStorageApi.md#resetstoragetodefault) | **DELETE** /api/2.0/settings/storage | Reset the storage settings
[**updateCdnStorage**](SettingsStorageApi.md#updatecdnstorage) | **PUT** /api/2.0/settings/storage/cdn | Update the CDN storage
[**updateStorage**](SettingsStorageApi.md#updatestorage) | **PUT** /api/2.0/settings/storage | Switch the portal storage


# **getAllBackupStorages**
```swift
    open class func getAllBackupStorages(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StorageArrayWrapper
```

Returns the storages that can keep portal backups. The storage of the saved backup schedule is `current`, with  its keys from the schedule. If no schedule exists or it uses no third-party storage, no entry is `current`.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. If the installation is not self-hosted and offers no backup, the call also returns 403. The call is  read-only. It does not show where the portal keeps its data. To change that storage, use  `PUT api/2.0/settings/storage`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-backup-storages/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Whether the schedule of the whole server is read instead of the one of the current portal. It only changes  which schedule marks an entry as `current`; the list of storages itself is the same either way, and the flag  makes sense only on a self-hosted installation. | [optional] 

### Return type

[**StorageArrayWrapper**](StorageArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = true // Bool | Whether the schedule of the whole server is read instead of the one of the current portal. It only changes  which schedule marks an entry as `current`; the list of storages itself is the same either way, and the flag  makes sense only on a self-hosted installation. (optional)

// Get the backup storages
do {
    let response = try await SettingsStorageApi.getAllBackupStorages(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllCdnStorages**
```swift
    open class func getAllCdnStorages(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StorageArrayWrapper
```

Returns the storages that can serve the static content of the portal through a CDN. The list has only the  providers of `GET api/2.0/settings/storage` that offer a CDN. Each entry shows its keys, whether the server has  them set (`isSet`), and whether the portal uses it (`current`). Keys of the current entry come from the saved  CDN settings. If no entry is `current`, the portal serves its static content itself. An empty list means that  the build has no CDN provider. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call also returns 403 if the installation is not self-hosted or limits  the access space. The call is read-only. To select a CDN, use `PUT api/2.0/settings/storage/cdn`. To stop using  one, use `DELETE api/2.0/settings/storage/cdn`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-cdn-storages/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StorageArrayWrapper**](StorageArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the CDN storages
do {
    let response = try await SettingsStorageApi.getAllCdnStorages()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllStorages**
```swift
    open class func getAllStorages(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StorageArrayWrapper
```

Returns the third-party storages that can keep the portal data, such as Amazon S3 or Google Cloud Storage. The  built-in local storage is not in the list. If no entry is `current`, the portal keeps its data in the local  storage. Each entry shows its keys and whether the server has them set (`isSet`). Keys of the current storage  come from the saved settings. Keys of other storages come from the provider configuration and are empty if  nobody set them. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call also returns 403 if the installation is not self-hosted or limits the access  space. The call is read-only. To switch the storage, use `PUT api/2.0/settings/storage`. To return to the local  storage, use `DELETE api/2.0/settings/storage`. For the CDN and backup storages, use  `GET api/2.0/settings/storage/cdn` and `GET api/2.0/settings/storage/backup`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-storages/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StorageArrayWrapper**](StorageArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the portal storages
do {
    let response = try await SettingsStorageApi.getAllStorages()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAmazonS3Regions**
```swift
    open class func getAmazonS3Regions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AmazonS3RegionArrayWrapper
```

Returns the Amazon regions that the server knows, with their display names and partition details. The list is  built into the server, so it is the same for every portal. It changes only with a server update, so you can  cache it. Use the system name of an entry as the region in `props` of an Amazon S3 storage. This applies to  `PUT api/2.0/settings/storage`, `PUT api/2.0/settings/storage/cdn`, and a backup schedule. Pick the region from  this list. Any signed-in user can call it. The call is read-only. The list has no paging or filters.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-amazon-s3-regions/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AmazonS3RegionArrayWrapper**](AmazonS3RegionArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the Amazon S3 regions
do {
    let response = try await SettingsStorageApi.getAmazonS3Regions()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getStorageProgress**
```swift
    open class func getStorageProgress(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DoubleWrapper
```

Returns the progress of moving the portal data to another storage, as a percentage from 0 to 100. To start the  move, use `PUT api/2.0/settings/storage` or `DELETE api/2.0/settings/storage`. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call works even if the  portal is not paid. The call is read-only. This is the call to poll. Repeat it until the value reaches 100. Then  the portal works from the new storage. If the server has no migration for the portal, the call fails with a  server error. On an installation that is not self-hosted, the call returns -1. The value does not show migration  errors. If it stops growing, check the portal state with `GET api/2.0/portal`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-progress/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DoubleWrapper**](DoubleWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the storage migration progress
do {
    let response = try await SettingsStorageApi.getStorageProgress()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resetCdnToDefault**
```swift
    open class func resetCdnToDefault(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Clears the CDN settings of the portal, so the portal serves its static content itself again. The call does not  upload, move, or delete files. Files on the CDN stay there until you delete them in the provider console. After  the change reaches all services, the links that the portal builds no longer use the CDN. An open page may use  the CDN until you reload it. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call also returns 403 if the installation is not self-hosted or limits  the access space. The call changes data and returns no body. You can repeat it. To see the current CDN, use `GET  api/2.0/settings/storage/cdn`. To select a CDN again, use `PUT api/2.0/settings/storage/cdn`. To reset the  document storage, use `DELETE api/2.0/settings/storage`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-cdn-to-default/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Reset the CDN storage settings
do {
    try await SettingsStorageApi.resetCdnToDefault()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resetStorageToDefault**
```swift
    open class func resetStorageToDefault(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Clears the third-party storage of the portal and starts moving the portal data back to the local storage.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call also returns 403 if the installation is not self-hosted or limits the access space. The call  queues work and returns no body. The portal stays unavailable until the move ends. Repeat  `GET api/2.0/settings/storage/progress` until it returns 100. You can repeat the call. During a move, a  repeated call starts no second move. The move copies the documents and does not delete them. The call deletes  the saved keys of the previous storage. To switch back, send them again with `PUT api/2.0/settings/storage`.  Before `POST api/2.0/settings/encryption/start`, reset the storage with this call.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-storage-to-default/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Reset the storage settings
do {
    try await SettingsStorageApi.resetStorageToDefault()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateCdnStorage**
```swift
    open class func updateCdnStorage(storageRequestDto: StorageRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StorageSettingsWrapper
```

Selects the CDN that serves the static content of the portal and starts copying the content to it. Set `module`  to an entry of `GET api/2.0/settings/storage/cdn` and `props` to the keys of that provider. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  also returns 403 if the installation is not self-hosted or limits the access space. The call queues work. No  call shows its progress. The content appears on the CDN after the server copies it. You can repeat it. If  `module` is already the current CDN, the call changes nothing and returns the current settings. Otherwise, it  returns the requested CDN settings. If the provider of `module` is not set on the server (`isSet` is false), the  call returns 400. The call does not move documents. To move them, use `PUT api/2.0/settings/storage`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-cdn-storage/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **storageRequestDto** | [**StorageRequestDto**](StorageRequestDto.md) |  | [optional] 

### Return type

[**StorageSettingsWrapper**](StorageSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let storageRequestDto = StorageRequestDto(module: "module_example", props: [ItemKeyValuePairStringString(key: "key_example", value: "value_example")]) // StorageRequestDto |  (optional)

// Update the CDN storage
do {
    let response = try await SettingsStorageApi.updateCdnStorage(storageRequestDto: storageRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateStorage**
```swift
    open class func updateStorage(storageRequestDto: StorageRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StorageSettingsWrapper
```

Switches the portal to another storage and starts moving the portal data to it. Set `module` to an entry of  `GET api/2.0/settings/storage` and `props` to the keys of that provider. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call also returns 403 if  the installation is not self-hosted or limits the access space. The call queues work. The portal stays  unavailable until the move ends. Repeat `GET api/2.0/settings/storage/progress` until it returns 100. Do not  send another switch during a move. If `module` is already the current storage, the call changes nothing and  returns the current settings. Otherwise, it returns the requested settings, not the state of the move. If the  provider of `module` is not set on the server (`isSet` is false), the call returns 400. To return to the local  storage, use `DELETE api/2.0/settings/storage`. To select a CDN, use `PUT api/2.0/settings/storage/cdn`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-storage/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **storageRequestDto** | [**StorageRequestDto**](StorageRequestDto.md) |  | [optional] 

### Return type

[**StorageSettingsWrapper**](StorageSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let storageRequestDto = StorageRequestDto(module: "module_example", props: [ItemKeyValuePairStringString(key: "key_example", value: "value_example")]) // StorageRequestDto |  (optional)

// Switch the portal storage
do {
    let response = try await SettingsStorageApi.updateStorage(storageRequestDto: storageRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

