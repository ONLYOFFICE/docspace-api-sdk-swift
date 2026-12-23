# FilesSettingsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**changeAccessToThirdparty**](FilesSettingsApi.md#changeaccesstothirdparty) | **PUT** /api/2.0/files/thirdparty | Change the third-party settings access
[**changeAutomaticallyCleanUp**](FilesSettingsApi.md#changeautomaticallycleanup) | **PUT** /api/2.0/files/settings/autocleanup | Update the trash bin auto-clearing setting
[**changeDefaultAccessRights**](FilesSettingsApi.md#changedefaultaccessrights) | **PUT** /api/2.0/files/settings/dafaultaccessrights | Change the default access rights
[**changeDeleteConfirm**](FilesSettingsApi.md#changedeleteconfirm) | **PUT** /api/2.0/files/changedeleteconfrim | Ask for delete confirmation
[**changeDownloadZip**](FilesSettingsApi.md#changedownloadzip) | **PUT** /api/2.0/files/settings/downloadtargz | Change the download archive format
[**changeExternalSharingSettings**](FilesSettingsApi.md#changeexternalsharingsettings) | **PUT** /api/2.0/files/settings/externalsharingsettings | Configure external sharing
[**checkDocServiceUrl**](FilesSettingsApi.md#checkdocserviceurl) | **PUT** /api/2.0/files/docservice | Set the document service address
[**displayFileExtension**](FilesSettingsApi.md#displayfileextension) | **PUT** /api/2.0/files/displayfileextension | Display a file extension
[**displayRecent**](FilesSettingsApi.md#displayrecent) | **PUT** /api/2.0/files/displayrecent | Show the Recent section
[**externalShare**](FilesSettingsApi.md#externalshare) | **PUT** /api/2.0/files/settings/external | Change the external sharing ability
[**externalShareSocialMedia**](FilesSettingsApi.md#externalsharesocialmedia) | **PUT** /api/2.0/files/settings/externalsocialmedia | Change the external sharing ability on social networks
[**forcesave**](FilesSettingsApi.md#forcesave) | **PUT** /api/2.0/files/forcesave | Change the forcesaving ability
[**getAutomaticallyCleanUp**](FilesSettingsApi.md#getautomaticallycleanup) | **GET** /api/2.0/files/settings/autocleanup | Get the trash bin auto-clearing setting
[**getDefaultTemplates**](FilesSettingsApi.md#getdefaulttemplates) | **GET** /api/2.0/files/settings/defaulttemplate | Get the default template setting
[**getDocServiceUrl**](FilesSettingsApi.md#getdocserviceurl) | **GET** /api/2.0/files/docservice | Get the document service address
[**getFilesModule**](FilesSettingsApi.md#getfilesmodule) | **GET** /api/2.0/files/info | Get the Documents module information
[**getFilesSettings**](FilesSettingsApi.md#getfilessettings) | **GET** /api/2.0/files/settings | Get file settings
[**hideConfirmCancelOperation**](FilesSettingsApi.md#hideconfirmcanceloperation) | **PUT** /api/2.0/files/hideconfirmcanceloperation | Hide confirmation dialog when canceling operations
[**hideConfirmConvert**](FilesSettingsApi.md#hideconfirmconvert) | **PUT** /api/2.0/files/hideconfirmconvert | Hide the confirmation dialog when converting
[**hideConfirmRoomLifetime**](FilesSettingsApi.md#hideconfirmroomlifetime) | **PUT** /api/2.0/files/hideconfirmroomlifetime | Hide confirmation dialog when changing room lifetime settings
[**keepNewFileName**](FilesSettingsApi.md#keepnewfilename) | **PUT** /api/2.0/files/keepnewfilename | Keep the default file name
[**privateRoomLinks**](FilesSettingsApi.md#privateroomlinks) | **PUT** /api/2.0/files/settings/external/encrypted | Change the private room links setting
[**resetDefaultTemplate**](FilesSettingsApi.md#resetdefaulttemplate) | **DELETE** /api/2.0/files/settings/defaulttemplate | Reset the default template setting
[**setDeepLinkHandlingMode**](FilesSettingsApi.md#setdeeplinkhandlingmode) | **PUT** /api/2.0/files/deeplinkhandlingmode | Set the deep link handling mode
[**setDefaultTemplate**](FilesSettingsApi.md#setdefaulttemplate) | **PUT** /api/2.0/files/settings/defaulttemplate | Change the default template setting
[**setOpenEditorInSameTab**](FilesSettingsApi.md#setopeneditorinsametab) | **PUT** /api/2.0/files/settings/openeditorinsametab | Open document in the same browser tab
[**setOrganizeRoomsGrouping**](FilesSettingsApi.md#setorganizeroomsgrouping) | **PUT** /api/2.0/files/settings/organizegrouping | Organize rooms grouping
[**showQuickActions**](FilesSettingsApi.md#showquickactions) | **PUT** /api/2.0/files/showquickactions | Display quick actions
[**storeForcesave**](FilesSettingsApi.md#storeforcesave) | **PUT** /api/2.0/files/storeforcesave | Change the ability to store the forcesaved files
[**storeOriginal**](FilesSettingsApi.md#storeoriginal) | **PUT** /api/2.0/files/storeoriginal | Change the ability to upload original formats
[**updateFileIfExist**](FilesSettingsApi.md#updatefileifexist) | **PUT** /api/2.0/files/updateifexist | Update a file version if it exists
[**uploadDefaultTemplate**](FilesSettingsApi.md#uploaddefaulttemplate) | **POST** /api/2.0/files/settings/defaulttemplate | Upload a file as the default template setting


# **changeAccessToThirdparty**
```swift
    open class func changeAccessToThirdparty(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Turns the connection of third-party storages on or off for the whole portal. It returns the value that is now  stored. Requires a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with  the same body. While the setting is off, `POST api/2.0/files/thirdparty` returns 403. Reading a folder of a  connected storage also returns 403, but the connections stay. After the setting is turned on again, they work  again. To list the storages the portal offers, use `GET api/2.0/files/thirdparty/capabilities`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-access-to-thirdparty/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Change the third-party settings access
do {
    let response = try await FilesSettingsApi.changeAccessToThirdparty(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeAutomaticallyCleanUp**
```swift
    open class func changeAutomaticallyCleanUp(autoCleanupRequestDto: AutoCleanupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AutoCleanUpDataWrapper
```

Changes the trash auto-clearing setting of the calling account. It returns the setting that is now stored. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. The call writes  `set` and `gap` together. If you omit `gap`, the call stores 0, which is not a valid interval. So send `gap`  even when `set` is false. While clearing is on, the portal deletes an item after it stays in the trash longer  than `gap`. This deletion cannot be undone. Turning clearing off keeps the items in the trash.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-automatically-clean-up/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **autoCleanupRequestDto** | [**AutoCleanupRequestDto**](AutoCleanupRequestDto.md) |  | [optional] 

### Return type

[**AutoCleanUpDataWrapper**](AutoCleanUpDataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let autoCleanupRequestDto = AutoCleanupRequestDto(_set: true, gap: DateToAutoCleanUp()) // AutoCleanupRequestDto |  (optional)

// Update the trash bin auto-clearing setting
do {
    let response = try await FilesSettingsApi.changeAutomaticallyCleanUp(autoCleanupRequestDto: autoCleanupRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeDefaultAccessRights**
```swift
    open class func changeDefaultAccessRights(defaultAccessRightsRequestDto: [Int]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareResponseArrayWrapper
```

Changes the access rights that the sharing dialog offers the calling account by default. The body is an array  of access rights, not an object. Any signed-in user can call it. The call changes data, and you can repeat it  with the same body. The portal keeps `FillForms`, `CustomFilter`, and `Review` from the array. Then it adds  `ReadWrite` or `Comment`, the first one the array has. If the array has neither, it adds `Read`. So the  response can be shorter than the request and have another order. An empty array clears the setting, and the  call then returns `Read` alone. If a value is not an access right, the call returns 400. Existing shares do  not change.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-default-access-rights/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **defaultAccessRightsRequestDto** | [**[Int]**](Int.md) | The access rights the sharing dialog should offer by default. The array is the whole request body rather than  a field of an object, and the portal stores a normalised subset of it instead of the array as sent, so read  the answer to learn what was kept. An empty array clears the setting, after which the portal reports read  access alone. A value outside the published list is rejected as an invalid request. | [optional] 

### Return type

[**FileShareResponseArrayWrapper**](FileShareResponseArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let defaultAccessRightsRequestDto = [123] // [Int] | The access rights the sharing dialog should offer by default. The array is the whole request body rather than  a field of an object, and the portal stores a normalised subset of it instead of the array as sent, so read  the answer to learn what was kept. An empty array clears the setting, after which the portal reports read  access alone. A value outside the published list is rejected as an invalid request. (optional)

// Change the default access rights
do {
    let response = try await FilesSettingsApi.changeDefaultAccessRights(defaultAccessRightsRequestDto: defaultAccessRightsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeDeleteConfirm**
```swift
    open class func changeDeleteConfirm(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether the calling account is asked to confirm a deletion of files and folders. It returns the value  that is now stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same  body. The setting only guides the app. The delete operations under `api/2.0/files/fileops` ignore it. To read  the value, use the `confirmDelete` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-delete-confirm/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Ask for delete confirmation
do {
    let response = try await FilesSettingsApi.changeDeleteConfirm(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeDownloadZip**
```swift
    open class func changeDownloadZip(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ICompressWrapper
```

Changes the archive format of multi-item downloads for the calling account. If `set` is true, the portal packs  them as `.tar.gz`. If it is false, the portal uses `.zip`. Any signed-in user can call it. The call changes  data, and you can repeat it with the same body. The format applies to the archives that  `PUT api/2.0/files/fileops/bulkdownload` builds after this call. The response is an object without fields. To  read the format, use the `downloadTarGz` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-download-zip/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **displayRequestDto** | [**DisplayRequestDto**](DisplayRequestDto.md) |  | [optional] 

### Return type

[**ICompressWrapper**](ICompressWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let displayRequestDto = DisplayRequestDto(_set: true) // DisplayRequestDto |  (optional)

// Change the download archive format
do {
    let response = try await FilesSettingsApi.changeDownloadZip(displayRequestDto: displayRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **changeExternalSharingSettings**
```swift
    open class func changeExternalSharingSettings(externalSharingSettingsRequestDto: ExternalSharingSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ExternalSharingSettingsWrapper
```

Changes the whole external sharing policy of the portal. It returns the policy that is now in force. Requires  a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the same body. The  call writes every field, so an omitted field becomes false. Send the whole policy, not only the changed field.  If `externalShare` is false, the portal sets `defaultShareLinkInternal` to true. It also turns off sharing on  social networks. The `blockExistingLinksOnRestrict` field decides if existing links keep working while  external sharing is off.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-external-sharing-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **externalSharingSettingsRequestDto** | [**ExternalSharingSettingsRequestDto**](ExternalSharingSettingsRequestDto.md) |  | [optional] 

### Return type

[**ExternalSharingSettingsWrapper**](ExternalSharingSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let externalSharingSettingsRequestDto = ExternalSharingSettingsRequestDto(externalShare: true, defaultShareLinkInternal: false, externalShareApplyToDocuments: true, externalShareApplyToRooms: true, blockExistingLinksOnRestrict: true) // ExternalSharingSettingsRequestDto |  (optional)

// Configure external sharing
do {
    let response = try await FilesSettingsApi.changeExternalSharingSettings(externalSharingSettingsRequestDto: externalSharingSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **checkDocServiceUrl**
```swift
    open class func checkDocServiceUrl(checkDocServiceUrlRequestDto: CheckDocServiceUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocServiceUrlWrapper
```

Changes the ONLYOFFICE Docs connection settings of the portal and checks them on the running Document Server.  An empty address deletes the portal's own value, and the deployment default applies again. The portal adds  `http://` to an address without a scheme. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. The call changes data. You can repeat it with the same  body. The check calls the editor api script, the healthcheck, the converter, the command service, and the  document builder. If one fails, the portal restores all previous settings. The call then returns 502. On success,  it returns what `GET api/2.0/files/docservice` returns without `version`. The call returns 400 if an address  cannot be parsed or is an absolute address with a query string. It also returns 400 for a secret without a  header. It also returns 400 for an `http` public address on a portal served over `https`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/check-doc-service-url/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **checkDocServiceUrlRequestDto** | [**CheckDocServiceUrlRequestDto**](CheckDocServiceUrlRequestDto.md) |  | [optional] 

### Return type

[**DocServiceUrlWrapper**](DocServiceUrlWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let checkDocServiceUrlRequestDto = CheckDocServiceUrlRequestDto(docServiceUrl: "docServiceUrl_example", docServiceUrlInternal: "docServiceUrlInternal_example", docServiceUrlPortal: "docServiceUrlPortal_example", docServiceSignatureSecret: "docServiceSignatureSecret_example", docServiceSignatureHeader: "docServiceSignatureHeader_example", docServiceSslVerification: true) // CheckDocServiceUrlRequestDto |  (optional)

// Set the document service address
do {
    let response = try await FilesSettingsApi.checkDocServiceUrl(checkDocServiceUrlRequestDto: checkDocServiceUrlRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **displayFileExtension**
```swift
    open class func displayFileExtension(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether the calling account sees file names with their extension. It returns the value that is now  stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting only guides the app. File titles in the API always include the extension. So send the full title when  you rename or search. To read the value, use the `displayFileExtension` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/display-file-extension/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Display a file extension
do {
    let response = try await FilesSettingsApi.displayFileExtension(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **displayRecent**
```swift
    open class func displayRecent(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Shows or hides the Recent section for the calling account. It returns `true` if the section is shown. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. A hidden section  no longer appears in `GET api/2.0/files/@root` and in the document editor. The portal still records recent  files, and `GET api/2.0/files/recent` still returns them. To read the value, use the `recentSection` field of  `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/display-recent/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **displayRequestDto** | [**DisplayRequestDto**](DisplayRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let displayRequestDto = DisplayRequestDto(_set: true) // DisplayRequestDto |  (optional)

// Show the Recent section
do {
    let response = try await FilesSettingsApi.displayRecent(displayRequestDto: displayRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **externalShare**
```swift
    open class func externalShare(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Turns external links on or off for the whole portal. It returns the value that is now stored. Requires a  DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the same body.  Turning external links off also turns off sharing on social networks. The call does not delete existing links.  The `blockExistingLinksOnRestrict` field decides if they keep working. To set it and the rest of the sharing  policy, use `PUT api/2.0/files/settings/externalsharingsettings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **displayRequestDto** | [**DisplayRequestDto**](DisplayRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let displayRequestDto = DisplayRequestDto(_set: true) // DisplayRequestDto |  (optional)

// Change the external sharing ability
do {
    let response = try await FilesSettingsApi.externalShare(displayRequestDto: displayRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **externalShareSocialMedia**
```swift
    open class func externalShareSocialMedia(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Turns sharing on social networks on or off for the whole portal. It returns the value that is now in force. It  needs external links turned on with `PUT api/2.0/files/settings/external`. Requires a DocSpace admin. Other  callers get 403. The call changes data, and you can repeat it with the same body. While external links are  off, the call stores false and returns false. If external links are turned off later, this setting is turned  off too. The setting does not create or delete links.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share-social-media/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **displayRequestDto** | [**DisplayRequestDto**](DisplayRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let displayRequestDto = DisplayRequestDto(_set: true) // DisplayRequestDto |  (optional)

// Change the external sharing ability on social networks
do {
    let response = try await FilesSettingsApi.externalShareSocialMedia(displayRequestDto: displayRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **forcesave**
```swift
    open class func forcesave(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes nothing and always returns `true`. Forcesaving is on in every portal, and the API cannot turn it off.  With forcesaving, the editor saves a document to storage while it is still open. The call is kept for  compatibility and takes no body. Any signed-in user can call it. You can repeat it. The `forcesave` field of  `GET api/2.0/files/settings` returns the same value.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/forcesave/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Change the forcesaving ability
do {
    let response = try await FilesSettingsApi.forcesave()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAutomaticallyCleanUp**
```swift
    open class func getAutomaticallyCleanUp(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AutoCleanUpDataWrapper
```

Returns the trash auto-clearing setting of the calling account. Any signed-in user can call it. If the account  has no setting yet, the call stores the default and returns it. The default turns clearing on with an interval  of thirty days. After this, the call is read-only. Each entry in the trash shows in its `autoDelete` field  when the portal deletes it. To change the setting, use `PUT api/2.0/files/settings/autocleanup`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-automatically-clean-up/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**AutoCleanUpDataWrapper**](AutoCleanUpDataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the trash bin auto-clearing setting
do {
    let response = try await FilesSettingsApi.getAutomaticallyCleanUp()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDefaultTemplates**
```swift
    open class func getDefaultTemplates(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper
```

Returns the blank documents that the portal uses for new files, one entry per extension. The list has every  extension of the built-in template set. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. If `selectedFile` is null, the portal uses  its built-in blank. The other file fields are filled only for a custom blank. The list starts with `.docx`,  `.xlsx`, `.pptx`, and `.pdf`, and the rest follow by extension. To set a portal file as a blank, use  `PUT api/2.0/files/settings/defaulttemplate`. To upload one, use  `POST api/2.0/files/settings/defaulttemplate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-default-templates/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**DefaultTemplateSettingsWrapper**](DefaultTemplateSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the default template setting
do {
    let response = try await FilesSettingsApi.getDefaultTemplates()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDocServiceUrl**
```swift
    open class func getDocServiceUrl(version: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocServiceUrlWrapper
```

Returns the ONLYOFFICE Docs connection settings of the portal and the editor script URLs. Anyone can call it  without signing in, and every caller gets the same values. The call is read-only. With `version` true, the  portal asks the Document Server for its editor version. Otherwise, `version` is empty and the call does not  contact the Document Server. If the Document Server does not answer, `version` holds a fallback value instead  of an error. So a version does not prove that the Document Server works. To change the settings, use  `PUT api/2.0/files/docservice`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-doc-service-url/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **version** | **Bool** | Whether the running Document Server is asked for its editor version so that `version` can report it. Left off,  the portal answers from its own settings without contacting the Document Server and `version` comes back  empty. | [optional] 

### Return type

[**DocServiceUrlWrapper**](DocServiceUrlWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let version = true // Bool | Whether the running Document Server is asked for its editor version so that `version` can report it. Left off,  the portal answers from its own settings without contacting the Document Server and `version` comes back  empty. (optional)

// Get the document service address
do {
    let response = try await FilesSettingsApi.getDocServiceUrl(version: version)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFilesModule**
```swift
    open class func getFilesModule(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ModuleWrapper
```

Returns the descriptor of the Documents module of the portal. Any signed-in user can call it. The call is  read-only. The title and the description come in the language of the caller. The response is the same for  every user of the portal. For the format tables, the editor URLs, and the upload limits, use  `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-module/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**ModuleWrapper**](ModuleWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the Documents module information
do {
    let response = try await FilesSettingsApi.getFilesModule()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFilesSettings**
```swift
    open class func getFilesSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FilesSettingsWrapper
```

Returns the Files settings of the caller and the portal in one object. The object has the caller's  preferences, the portal switches, the format tables, the editor URLs, and the upload limits. Any signed-in  user can call it. A visitor with an external link can also call it without signing in. Other callers get 401.  The call is read-only. Most setting calls of this section return only the value they changed. Read the other  values here.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**FilesSettingsWrapper**](FilesSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get file settings
do {
    let response = try await FilesSettingsApi.getFilesSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hideConfirmCancelOperation**
```swift
    open class func hideConfirmCancelOperation(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Hides or shows the confirmation that the app asks before it cancels a running file operation. The setting is  for the calling account. If `set` is true, the app hides the confirmation. If it is false, the app shows it  again. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. It  returns the value that is now stored. The setting does not change how the API cancels operations. To read it,  use the `hideConfirmCancelOperation` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-cancel-operation/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Hide confirmation dialog when canceling operations
do {
    let response = try await FilesSettingsApi.hideConfirmCancelOperation(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hideConfirmConvert**
```swift
    open class func hideConfirmConvert(hideConfirmConvertRequestDto: HideConfirmConvertRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Hides one of two conversion prompts for the calling account. If `save` is true, the call hides the prompt to  keep a copy in the original format. If `save` is false, it hides the prompt to open the converted file. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. No call of the  API shows a hidden prompt again. The call always returns `true`. To read both flags, use  `hideConfirmConvertSave` and `hideConfirmConvertOpen` of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-convert/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **hideConfirmConvertRequestDto** | [**HideConfirmConvertRequestDto**](HideConfirmConvertRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let hideConfirmConvertRequestDto = HideConfirmConvertRequestDto(save: true) // HideConfirmConvertRequestDto |  (optional)

// Hide the confirmation dialog when converting
do {
    let response = try await FilesSettingsApi.hideConfirmConvert(hideConfirmConvertRequestDto: hideConfirmConvertRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hideConfirmRoomLifetime**
```swift
    open class func hideConfirmRoomLifetime(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Hides or shows the warning that the app shows before it changes the lifetime of a room. The setting is for the  calling account. If `set` is true, the app hides the warning. If it is false, the app shows it again. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. It returns the  value that is now stored. The setting does not change room lifetimes or `PUT api/2.0/files/rooms/{id}`. To  read it, use the `hideConfirmRoomLifetime` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-room-lifetime/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Hide confirmation dialog when changing room lifetime settings
do {
    let response = try await FilesSettingsApi.hideConfirmRoomLifetime(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **keepNewFileName**
```swift
    open class func keepNewFileName(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether new documents get the default name without asking the user. The setting is for the calling  account and only guides the app. It returns the value that is now stored. Any signed-in user can call it. The  call changes data, and you can repeat it with the same body. Calls that create files, such as `POST  api/2.0/files/{folderId}/file`, never pick a default name, but may change the extension. To read the value, use  the `keepNewFileName` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/keep-new-file-name/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Keep the default file name
do {
    let response = try await FilesSettingsApi.keepNewFileName(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **privateRoomLinks**
```swift
    open class func privateRoomLinks(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Turns external links of items in private rooms on or off for the whole portal. It returns the value that is now  stored. Requires a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the  same body. This setting turns off only these links. While it is off, setting such a link returns 403 and a  stored one opens as an invalid link. The call deletes no link, so turning it on again serves the stored links as  before. To read the value, use the `privateRoomLinks` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/private-room-links/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **displayRequestDto** | [**DisplayRequestDto**](DisplayRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let displayRequestDto = DisplayRequestDto(_set: true) // DisplayRequestDto |  (optional)

// Change the private room links setting
do {
    let response = try await FilesSettingsApi.privateRoomLinks(displayRequestDto: displayRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resetDefaultTemplate**
```swift
    open class func resetDefaultTemplate(defaultTemplateSettingsResetRequestDto: DefaultTemplateSettingsResetRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper
```

Deletes the custom blank of one extension. New files of that extension then start from the built-in blank. It  returns all blanks after the reset. The extension comes in the request body. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes data. It  deletes the stored copy of the blank, but not the file it was copied from. Files already created from the  blank do not change. You can repeat it. Without a custom blank, the call changes nothing. It also changes  nothing for an extension outside the built-in template set. If the body has no `fileExtension`, the call  returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-default-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **defaultTemplateSettingsResetRequestDto** | [**DefaultTemplateSettingsResetRequestDto**](DefaultTemplateSettingsResetRequestDto.md) |  | [optional] 

### Return type

[**DefaultTemplateSettingsWrapper**](DefaultTemplateSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let defaultTemplateSettingsResetRequestDto = DefaultTemplateSettingsResetRequestDto(fileExtension: "fileExtension_example") // DefaultTemplateSettingsResetRequestDto |  (optional)

// Reset the default template setting
do {
    let response = try await FilesSettingsApi.resetDefaultTemplate(defaultTemplateSettingsResetRequestDto: defaultTemplateSettingsResetRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setDeepLinkHandlingMode**
```swift
    open class func setDeepLinkHandlingMode(setDeepLinkHandlingModeRequestDto: SetDeepLinkHandlingModeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DeepLinkHandlingModeWrapper
```

Changes how the calling account opens documents in a mobile browser. Any signed-in user can call it. The call  changes data, and you can repeat it with the same body. An account that never set the value is asked each  time. The portal stores the value as sent and does not compare it with the portal mode. The app applies it only  while the portal mode of `GET api/2.0/settings/deeplink` is `ProvideChoice`. The call returns the stored mode.  To read it later, use the `deepLinkHandlingMode` field of `GET api/2.0/files/settings`. If `handlingMode` is  missing or not a defined value, the call returns 400 and saves nothing. If the settings store refuses the save,  the call returns 500. The settings then still report the old mode. A repeated call tries the save again.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-deep-link-handling-mode/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **setDeepLinkHandlingModeRequestDto** | [**SetDeepLinkHandlingModeRequestDto**](SetDeepLinkHandlingModeRequestDto.md) |  | [optional] 

### Return type

[**DeepLinkHandlingModeWrapper**](DeepLinkHandlingModeWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let setDeepLinkHandlingModeRequestDto = SetDeepLinkHandlingModeRequestDto(handlingMode: DeepLinkHandlingMode()) // SetDeepLinkHandlingModeRequestDto |  (optional)

// Set the deep link handling mode
do {
    let response = try await FilesSettingsApi.setDeepLinkHandlingMode(setDeepLinkHandlingModeRequestDto: setDeepLinkHandlingModeRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setDefaultTemplate**
```swift
    open class func setDefaultTemplate(defaultTemplateSettingsRequestDto: DefaultTemplateSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper
```

Makes a copy of an existing file the blank for new files of one extension. It returns all blanks after the  change. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. The call changes data. Later edits of the original file do not change the blank. The call  deletes the previous custom blank of that extension. So a repeated call makes a new copy and deletes the  previous one. If the extension is not in the built-in template set, the call changes nothing. If the caller  cannot copy the file, the call returns 403. The call returns 400 if `selectedFile` is neither a number nor a  string. It also returns 400 for a number that is not a 32-bit integer. It also returns 400 if the file  extension is not exactly `fileExtension`, including case. If the file does not exist, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-default-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **defaultTemplateSettingsRequestDto** | [**DefaultTemplateSettingsRequestDto**](DefaultTemplateSettingsRequestDto.md) |  | [optional] 

### Return type

[**DefaultTemplateSettingsWrapper**](DefaultTemplateSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let defaultTemplateSettingsRequestDto = DefaultTemplateSettingsRequestDto(selectedFile: DefaultTemplateSettingsRequestDto_selectedFile(), fileExtension: "fileExtension_example") // DefaultTemplateSettingsRequestDto |  (optional)

// Change the default template setting
do {
    let response = try await FilesSettingsApi.setDefaultTemplate(defaultTemplateSettingsRequestDto: defaultTemplateSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setOpenEditorInSameTab**
```swift
    open class func setOpenEditorInSameTab(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether documents open in the current browser tab for the calling account. It returns the value that  is now stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same  body. The setting only guides the app. The editor URLs that the API returns are the same either way. To read  the value, use the `openEditorInSameTab` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-open-editor-in-same-tab/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Open document in the same browser tab
do {
    let response = try await FilesSettingsApi.setOpenEditorInSameTab(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setOrganizeRoomsGrouping**
```swift
    open class func setOrganizeRoomsGrouping(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether the calling account sees rooms arranged by room groups. It returns the value that is now  stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting only guides the app. The room groups under `api/2.0/files/group` and the list of  `GET api/2.0/files/rooms` stay the same either way. To read the value, use the `organizeRoomsGrouping` field  of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-organize-rooms-grouping/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Organize rooms grouping
do {
    let response = try await FilesSettingsApi.setOrganizeRoomsGrouping(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **showQuickActions**
```swift
    open class func showQuickActions(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Turns the quick action buttons next to file names on or off for the calling account. Any signed-in user can  call it. The call changes data, and you can repeat it with the same body. An account that never set the value  has the buttons on. The response repeats the sent value and does not read the stored one. To read the stored  value, use the `showQuickActions` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/show-quick-actions/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Display quick actions
do {
    let response = try await FilesSettingsApi.showQuickActions(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **storeForcesave**
```swift
    open class func storeForcesave(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes nothing and always returns `false`. The value means that the portal does not keep forcesaved states as  separate file versions. The call is kept for compatibility and takes no body. Any signed-in user can call it.  You can repeat it. The `storeForcesave` field of `GET api/2.0/files/settings` returns the same value.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/store-forcesave/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Change the ability to store the forcesaved files
do {
    let response = try await FilesSettingsApi.storeForcesave()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **storeOriginal**
```swift
    open class func storeOriginal(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes whether a conversion on upload keeps the original file for the calling account. It returns the value  that is now stored. If `set` is true, the portal saves the converted file next to the original. If it is  false, the converted file replaces the upload as its new version. This happens only when the caller can edit  the file. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting also applies to `PUT api/2.0/files/file/{fileId}/checkconversion`. To read it, use the  `storeOriginalFiles` field of `GET api/2.0/files/settings`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/store-original/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Change the ability to upload original formats
do {
    let response = try await FilesSettingsApi.storeOriginal(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateFileIfExist**
```swift
    open class func updateFileIfExist(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Changes nothing and always returns `false`. The call is kept for compatibility and ignores the body. Any  signed-in user can call it. You can repeat it. The call does not make an upload update a file with the same  name. The parameters of the upload call decide what happens on a name clash. To add a version to a file, use  the update calls under `api/2.0/files/file/{fileId}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file-if-exist/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **settingsRequestDto** | [**SettingsRequestDto**](SettingsRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let settingsRequestDto = SettingsRequestDto(_set: true) // SettingsRequestDto |  (optional)

// Update a file version if it exists
do {
    let response = try await FilesSettingsApi.updateFileIfExist(settingsRequestDto: settingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **uploadDefaultTemplate**
```swift
    open class func uploadDefaultTemplate(fileExtension: String, file: URL, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper
```

Uploads a file and makes it the blank for new files of one extension. It returns all blanks after the upload.  Send the file as multipart form data and the extension in the `fileExtension` query parameter. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data and deletes the previous custom blank of that extension. So a repeated call stores a new  copy and deletes the previous one. If the extension is not in the built-in template set, the call changes  nothing. The call returns 400 if the file is missing, is larger than 100 MB, or has another extension. The  extension comparison is case-sensitive. If a PDF is not a fillable form, the call returns 403. To use a file  that is already in the portal, use `PUT api/2.0/files/settings/defaulttemplate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-default-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileExtension** | **String** | The extension the uploaded blank is set for, written in lower case with the leading dot, and travelling in the  query string rather than in the form. It must match the extension of the uploaded file name. Only the  extensions the portal's built-in template set covers are accepted, and  `GET api/2.0/files/settings/defaulttemplate` returns exactly that list; an extension outside it leaves the  settings unchanged instead of failing. | 
 **file** | **URL** | The template document itself. Its file name must end with the extension named above, a PDF must be a fillable  form, and the body is capped at 100 MB - a larger one is refused while it is still streaming in. | 

### Return type

[**DefaultTemplateSettingsWrapper**](DefaultTemplateSettingsWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileExtension = "fileExtension_example" // String | The extension the uploaded blank is set for, written in lower case with the leading dot, and travelling in the  query string rather than in the form. It must match the extension of the uploaded file name. Only the  extensions the portal's built-in template set covers are accepted, and  `GET api/2.0/files/settings/defaulttemplate` returns exactly that list; an extension outside it leaves the  settings unchanged instead of failing.
let file = URL(string: "https://example.com")! // URL | The template document itself. Its file name must end with the extension named above, a PDF must be a fillable  form, and the body is capped at 100 MB - a larger one is refused while it is still streaming in.

// Upload a file as the default template setting
do {
    let response = try await FilesSettingsApi.uploadDefaultTemplate(fileExtension: fileExtension, file: file)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

