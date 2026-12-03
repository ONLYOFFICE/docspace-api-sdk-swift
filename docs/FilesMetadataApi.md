# FilesMetadataApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**assignFileTemplates**](FilesMetadataApi.md#assignfiletemplates) | **PUT** /api/2.0/files/metadata/file/{fileId}/templates | Assign templates to a file
[**assignFolderTemplates**](FilesMetadataApi.md#assignfoldertemplates) | **PUT** /api/2.0/files/metadata/folder/{folderId}/templates | Assign templates to a folder
[**createField**](FilesMetadataApi.md#createfield) | **POST** /api/2.0/files/metadata/templates/{templateId}/fields | Add a metadata field
[**createTemplate**](FilesMetadataApi.md#createtemplate) | **POST** /api/2.0/files/metadata/templates | Create a metadata template
[**deleteField**](FilesMetadataApi.md#deletefield) | **DELETE** /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId} | Delete a metadata field
[**deleteTemplate**](FilesMetadataApi.md#deletetemplate) | **DELETE** /api/2.0/files/metadata/templates/{templateId} | Delete a metadata template
[**getCascadeProgress**](FilesMetadataApi.md#getcascadeprogress) | **GET** /api/2.0/files/metadata/folder/{folderId}/templates/progress | Get cascade progress
[**getFileMetadata**](FilesMetadataApi.md#getfilemetadata) | **GET** /api/2.0/files/metadata/file/{fileId} | Get file metadata
[**getFolderMetadata**](FilesMetadataApi.md#getfoldermetadata) | **GET** /api/2.0/files/metadata/folder/{folderId} | Get folder metadata
[**getTemplate**](FilesMetadataApi.md#gettemplate) | **GET** /api/2.0/files/metadata/templates/{templateId} | Get a metadata template
[**getTemplates**](FilesMetadataApi.md#gettemplates) | **GET** /api/2.0/files/metadata/templates | Get metadata templates
[**setFileCustomFields**](FilesMetadataApi.md#setfilecustomfields) | **PUT** /api/2.0/files/metadata/file/{fileId}/customfields | Set file custom fields
[**setFileValues**](FilesMetadataApi.md#setfilevalues) | **PUT** /api/2.0/files/metadata/file/{fileId}/values | Set file metadata values
[**setFolderCustomFields**](FilesMetadataApi.md#setfoldercustomfields) | **PUT** /api/2.0/files/metadata/folder/{folderId}/customfields | Set folder custom fields
[**setFolderValues**](FilesMetadataApi.md#setfoldervalues) | **PUT** /api/2.0/files/metadata/folder/{folderId}/values | Set folder metadata values
[**unassignFileTemplate**](FilesMetadataApi.md#unassignfiletemplate) | **DELETE** /api/2.0/files/metadata/file/{fileId}/templates/{templateId} | Unassign a template from a file
[**unassignFolderTemplate**](FilesMetadataApi.md#unassignfoldertemplate) | **DELETE** /api/2.0/files/metadata/folder/{folderId}/templates/{templateId} | Unassign a template from a folder
[**updateField**](FilesMetadataApi.md#updatefield) | **PUT** /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId} | Update a metadata field
[**updateFolderTemplate**](FilesMetadataApi.md#updatefoldertemplate) | **PUT** /api/2.0/files/metadata/folder/{folderId}/templates/{templateId} | Update a template assignment on a folder
[**updateTemplate**](FilesMetadataApi.md#updatetemplate) | **PUT** /api/2.0/files/metadata/templates/{templateId} | Update a metadata template


# **assignFileTemplates**
```swift
    open class func assignFileTemplates(fileId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Assigns metadata templates to a file. After this call, fill their fields with  `PUT api/2.0/files/metadata/file/{fileId}/values`. Requires editing access to the file. Other callers get 403. The  call changes data but writes no values. You can repeat it with the same body. The call skips templates that the  file already has, and an empty list changes nothing. If the file or any template does not exist, the call returns  404 and assigns nothing. The call returns 400 if the body has no `templateIds`. To remove a template, use  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-file-templates/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileId** | **Int** | The file ID. | 
 **assignMetadataTemplates** | [**AssignMetadataTemplates**](AssignMetadataTemplates.md) | The parameters for assigning templates. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileId = 987 // Int | The file ID.
let assignMetadataTemplates = AssignMetadataTemplates(templateIds: [123], cascade: true, conflictResolveType: MetadataConflictResolveType()) // AssignMetadataTemplates | The parameters for assigning templates.

// Assign templates to a file
do {
    try await FilesMetadataApi.assignFileTemplates(fileId: fileId, assignMetadataTemplates: assignMetadataTemplates)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **assignFolderTemplates**
```swift
    open class func assignFolderTemplates(folderId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper
```

Assigns metadata templates to a folder or a room. With `cascade` true, it also passes them down to the content.  Requires the right to create content in the folder, or a room manager for a room itself. Other callers  get 403. The root folders of sections also return 403. The call changes data but writes no values.  With `cascade` false, the assignment ends in the request. The response is then a completed operation without an  ID. With `cascade` true, the call also queues a pass over all folders and files below. The pass assigns the  templates and copies the values of the folder. The response is that pass with the `templateIds` it passes down.  Repeat `GET api/2.0/files/metadata/folder/{folderId}/templates/progress` until `isCompleted` is true. A failed  pass reports its `error` there. The `conflictResolveType` value `Skip` keeps an existing value below, and  `Overwrite` replaces it with the folder value. A folder below that cascades the same template keeps its own values for its  content. A template that already cascades keeps cascading. To turn a cascade off, use  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. You can repeat the call. With `cascade`  true, each call queues a new pass. It runs after the earlier passes in the same room or section. If a pass with  the same templates and `conflictResolveType` has not started yet, the call returns it instead. An empty list  changes nothing. If the folder or any template does not exist, the call returns 404. The call returns 400 if the  body has no `templateIds`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-folder-templates/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder ID. | 
 **assignMetadataTemplates** | [**AssignMetadataTemplates**](AssignMetadataTemplates.md) | The parameters for assigning templates. | 

### Return type

[**MetadataOperationWrapper**](MetadataOperationWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder ID.
let assignMetadataTemplates = AssignMetadataTemplates(templateIds: [123], cascade: true, conflictResolveType: MetadataConflictResolveType()) // AssignMetadataTemplates | The parameters for assigning templates.

// Assign templates to a folder
do {
    let response = try await FilesMetadataApi.assignFolderTemplates(folderId: folderId, assignMetadataTemplates: assignMetadataTemplates)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createField**
```swift
    open class func createField(templateId: Int, metadataFieldRequest: MetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataFieldWrapper
```

Adds a field to a metadata template. Requires a DocSpace admin. Other callers get 403. The call changes data. A  repeated call returns 400, since the field name is then taken. A field without `order` goes after the last field  of the template. Entries with the template get the field without a value. The response is the created field with  the generated option IDs. If no template has this ID, the call returns 404. The call returns 400 if the name is  empty, over 255 characters, or taken in any case. It also returns 400 for an unknown type or wrong options. A  choice field needs at least one option, and its options must be unique. Other field types take no options.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-field/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 
 **metadataFieldRequest** | [**MetadataFieldRequest**](MetadataFieldRequest.md) | The parameters of the field. | 

### Return type

[**MetadataFieldWrapper**](MetadataFieldWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.
let metadataFieldRequest = MetadataFieldRequest(name: "name_example", type: MetadataFieldType(), options: [MetadataFieldOptionRequest(id: 123, value: "value_example")], order: 123) // MetadataFieldRequest | The parameters of the field.

// Add a metadata field
do {
    let response = try await FilesMetadataApi.createField(templateId: templateId, metadataFieldRequest: metadataFieldRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createTemplate**
```swift
    open class func createTemplate(createMetadataTemplateRequestDto: CreateMetadataTemplateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper
```

Creates a metadata template of the portal together with its fields. Requires a DocSpace admin. Other callers  get 403. The call changes data. A repeated call returns 400, since the name is then taken. A field without `order` goes  after the fields with one, in the order of the request. The response is the created template with the generated  option IDs. The values of `PUT api/2.0/files/metadata/file/{fileId}/values` refer to these IDs. To add fields  later, use `POST api/2.0/files/metadata/templates/{templateId}/fields`. The call compares names regardless of case.  It returns 400 if `fields` is empty, or the name is empty, `System`, or taken. It also returns 400 for a name  over 255 characters, repeated field names, an unknown field type, or wrong options. A choice field needs at least  one option, and its options must be unique. Other field types take no options. If any field is invalid, the call  creates nothing.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createMetadataTemplateRequestDto** | [**CreateMetadataTemplateRequestDto**](CreateMetadataTemplateRequestDto.md) |  | [optional] 

### Return type

[**MetadataTemplateWrapper**](MetadataTemplateWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let createMetadataTemplateRequestDto = CreateMetadataTemplateRequestDto(name: "name_example", visible: true, fields: [MetadataFieldRequest(name: "name_example", type: MetadataFieldType(), options: [MetadataFieldOptionRequest(id: 123, value: "value_example")], order: 123)]) // CreateMetadataTemplateRequestDto |  (optional)

// Create a metadata template
do {
    let response = try await FilesMetadataApi.createTemplate(createMetadataTemplateRequestDto: createMetadataTemplateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteField**
```swift
    open class func deleteField(templateId: Int, fieldId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes a metadata field with its values on all files, folders, and rooms. Requires a DocSpace admin. Other callers  get 403. The deletion cannot be undone. The template and its other fields stay. A template always keeps at least  one field. If this is the last field, the call returns 400 and deletes nothing. To delete the whole template, use  `DELETE api/2.0/files/metadata/templates/{templateId}`. If the template has no field with this ID, the call  returns 404. So a repeated call also returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-field/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 
 **fieldId** | **Int** | The field ID. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.
let fieldId = 987 // Int | The field ID.

// Delete a metadata field
do {
    try await FilesMetadataApi.deleteField(templateId: templateId, fieldId: fieldId)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteTemplate**
```swift
    open class func deleteTemplate(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes a metadata template with its fields, assignments, and the values of its fields on all files, folders,  and rooms. Requires a DocSpace admin. Other callers get 403. The deletion cannot be undone, and the call asks for  no confirmation. All entries lose the template immediately. The call returns 404 for an unknown ID, so a repeated  call also returns 404. To remove the template from one entry only, use  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}` or  `DELETE api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.

// Delete a metadata template
do {
    try await FilesMetadataApi.deleteTemplate(templateId: templateId)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getCascadeProgress**
```swift
    open class func getCascadeProgress(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper
```

Returns the running cascade pass of a folder, or the most recent one if none is running. A pass starts with  `PUT api/2.0/files/metadata/folder/{folderId}/templates` or  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. Requires read access to the folder. Other  callers get 403. The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true. The  `templateIds` field names the templates of the pass. The `progress` field is the share of the subtree done. A  failed pass has an `error`. A completed pass without an error has written all its templates and values. If the  folder has no pass to report, the response is a completed operation with empty `templateIds`. If no folder or room  has this ID, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-cascade-progress/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. | 

### Return type

[**MetadataOperationWrapper**](MetadataOperationWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string.

// Get cascade progress
do {
    let response = try await FilesMetadataApi.getCascadeProgress(folderId: folderId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFileMetadata**
```swift
    open class func getFileMetadata(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper
```

Returns the metadata templates of a file with their fields and values, and the custom text fields of the file. A  template can be assigned directly or inherited from a cascading folder above. The response does not tell these  apart. Requires read access to the file. Other callers get 403. An anonymous caller can use an external link to  the file or to a folder above it. Pass the link key in the `Request-Token` header or the `share` query parameter.  Without a session or a link key, the call returns 401. The call is read-only. A field without a value on the file  has no `value`. For a file, `cascade` is always false, and `conflictResolveType` is absent. The custom fields are  name and value pairs outside any template. A file without metadata returns empty lists. The `hasMetadataFields`  flag is true if a visible template has a field or the file has a custom field. After a write,  `PUT api/2.0/files/metadata/file/{fileId}/values` returns the same object. If no file has this ID, the call  returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-metadata/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileId** | **Int** | The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. | 

### Return type

[**EntryMetadataWrapper**](EntryMetadataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileId = 987 // Int | The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.

// Get file metadata
do {
    let response = try await FilesMetadataApi.getFileMetadata(fileId: fileId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFolderMetadata**
```swift
    open class func getFolderMetadata(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper
```

Returns the metadata templates of a folder or a room with their fields and values, and its custom text fields. A  template can be assigned directly or inherited from a cascading folder above. Requires read access to the folder.  Other callers get 403. An anonymous caller can use an external link to the folder or to a folder above it. Pass  the link key in the `Request-Token` header or the `share` query parameter. Without a session or a link key, the  call returns 401. The call is read-only. A field without a value on the folder has no `value`. A template has  `cascade` true if this folder passes it down to its content. Then `conflictResolveType` gives the rule for  existing values. Otherwise, `conflictResolveType` is absent. The custom fields are name and value pairs outside any  template. A folder without metadata returns empty lists. The `hasMetadataFields` flag is true if a visible  template has a field or the folder has a custom field. To turn a cascade on or off, use  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. If no folder or room has this ID, the call  returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-metadata/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. | 

### Return type

[**EntryMetadataWrapper**](EntryMetadataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string.

// Get folder metadata
do {
    let response = try await FilesMetadataApi.getFolderMetadata(folderId: folderId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTemplate**
```swift
    open class func getTemplate(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper
```

Returns one metadata template with its fields and the options of its choice fields. The fields come in display  order. Any signed-in user can call it. The call is read-only. Use it to get the names and fields of the IDs  in `assignedMetadataTemplates` of a file or a folder. If no template has this ID, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 

### Return type

[**MetadataTemplateWrapper**](MetadataTemplateWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.

// Get a metadata template
do {
    let response = try await FilesMetadataApi.getTemplate(templateId: templateId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTemplates**
```swift
    open class func getTemplates(visible: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateArrayWrapper
```

Returns the metadata templates of the portal with their fields. A template is a set of fields that describes a file,  a folder, or a room. Any signed-in user can call it. The call is read-only. Every caller gets the same list. The  templates come in the order of their creation. Their fields come in display order, with the options of choice  fields. Without `visible`, the call returns both shown and hidden templates. The author and the last editor of a  template come as user objects. An empty list means the portal has no templates. The custom text fields of entries  are not templates, and the call does not return them. To read them, use `GET api/2.0/files/metadata/file/{fileId}`  or `GET api/2.0/files/metadata/folder/{folderId}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-templates/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **visible** | **Bool** | Filters the templates by their visibility. | [optional] 

### Return type

[**MetadataTemplateArrayWrapper**](MetadataTemplateArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let visible = true // Bool | Filters the templates by their visibility. (optional)

// Get metadata templates
do {
    let response = try await FilesMetadataApi.getTemplates(visible: visible)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setFileCustomFields**
```swift
    open class func setFileCustomFields(fileId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomFieldValueArrayWrapper
```

Sets the custom text fields of a file. These are name and value pairs that need no template. Requires editing  access to the file. Other callers get 403. The call changes data, and you can repeat it with the same body. The  call matches names regardless of case. A listed name gets the value, and a null or empty value removes the field.  The call leaves the names that are not listed unchanged. A new name creates the field for the whole portal. When no  entry has a value for a name, the portal deletes that field. The text search and the `metadataFilters` of listings  find the values. The response is the custom fields of the file after the write. The call returns 400 for an empty  list, or a blank or repeated name. It also returns 400 for a name over 255 characters or a value over 8000. It  also returns 400 if the file would have more than 50 custom fields. If no file has this ID, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-custom-fields/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileId** | **Int** | The file ID. | 
 **setCustomFields** | [**SetCustomFields**](SetCustomFields.md) | The custom fields to set. | 

### Return type

[**CustomFieldValueArrayWrapper**](CustomFieldValueArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileId = 987 // Int | The file ID.
let setCustomFields = SetCustomFields(fields: [CustomFieldRequest(name: "name_example", value: "value_example")]) // SetCustomFields | The custom fields to set.

// Set file custom fields
do {
    let response = try await FilesMetadataApi.setFileCustomFields(fileId: fileId, setCustomFields: setCustomFields)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setFileValues**
```swift
    open class func setFileValues(fileId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper
```

Writes the values of metadata fields on a file. Requires editing access to the file. Other callers get 403. An  anonymous caller can use an external link that grants editing. Pass the link key in the `Request-Token` header or  the `share` query parameter. A link for viewing, commenting, reviewing, or form filling gets 403. Without a session  or a link key, the call returns 401. The call changes data, and you can repeat it with the same body. Each field  must belong to a template of the file, assigned with `PUT api/2.0/files/metadata/file/{fileId}/templates` or  inherited. Fill only the member for the field type: `stringValue`, `numberValue`, `dateValue`, or `optionIds`. A  text value has at most 8000 characters. A single-choice field takes one option. An empty value clears the field.  The metadata filters of listings find the new values immediately. To set the custom text fields, use  `PUT api/2.0/files/metadata/file/{fileId}/customFields`. The response is the whole metadata of the file, as  `GET api/2.0/files/metadata/file/{fileId}` returns it. The call returns 400 if a value does not fit the field type  or limits. It also returns 400 for a field listed twice, a custom field, or a field of another template. If any  value is invalid, the call writes nothing. If the file or a field does not exist, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-values/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileId** | **Int** | The file ID. | 
 **setMetadataValues** | [**SetMetadataValues**](SetMetadataValues.md) | The parameters for setting values. | 

### Return type

[**EntryMetadataWrapper**](EntryMetadataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileId = 987 // Int | The file ID.
let setMetadataValues = SetMetadataValues(values: [MetadataValueRequest(fieldId: 123, stringValue: "stringValue_example", numberValue: 123, dateValue: Date(), optionIds: [123])]) // SetMetadataValues | The parameters for setting values.

// Set file metadata values
do {
    let response = try await FilesMetadataApi.setFileValues(fileId: fileId, setMetadataValues: setMetadataValues)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setFolderCustomFields**
```swift
    open class func setFolderCustomFields(folderId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomFieldValueArrayWrapper
```

Sets the custom text fields of a folder or a room. These are name and value pairs that need no template. Requires  the right to create content in the folder, or a room manager for a room itself. Other callers  get 403. The root folders of sections also return 403. The call changes data, and you can repeat it with the same  body. The call matches names regardless of case. A listed name gets the value, and a null or empty value removes  the field. The call leaves the names that are not listed unchanged. A new name creates the field for the whole  portal. When no entry has a value for a name, the portal deletes that field. The custom fields never cascade to the  content of the folder. The response is the custom fields of the folder after the write. The call returns 400 for  an empty list, or a blank or repeated name. It also returns 400 for a name over 255 characters or a value  over 8000. It also returns 400 if the folder would have more than 50 custom fields. If no folder or room has this ID,  the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-custom-fields/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder ID. | 
 **setCustomFields** | [**SetCustomFields**](SetCustomFields.md) | The custom fields to set. | 

### Return type

[**CustomFieldValueArrayWrapper**](CustomFieldValueArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder ID.
let setCustomFields = SetCustomFields(fields: [CustomFieldRequest(name: "name_example", value: "value_example")]) // SetCustomFields | The custom fields to set.

// Set folder custom fields
do {
    let response = try await FilesMetadataApi.setFolderCustomFields(folderId: folderId, setCustomFields: setCustomFields)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setFolderValues**
```swift
    open class func setFolderValues(folderId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper
```

Writes the values of metadata fields on a folder or a room. Requires the right to create content in the folder,  or a room manager for a room itself. Other callers get 403. The root folders of sections also  return 403. The call changes data, and you can repeat it with the same body. Each field must belong to a template  of the folder, assigned with `PUT api/2.0/files/metadata/folder/{folderId}/templates` or inherited. Fill only the  member for the field type: `stringValue`, `numberValue`, `dateValue`, or `optionIds`. A text value has at most  8000 characters. A single-choice field takes one option. An empty value clears the field. The call writes on the  folder only. To pass the new values down, run the cascade again with `Overwrite`. To set the custom text fields,  use `PUT api/2.0/files/metadata/folder/{folderId}/customFields`. The response is the whole metadata of the folder.  The call returns 400 if a value does not fit the field type or limits. It also returns 400 for a field listed  twice, a custom field, or a field of another template. If any value is invalid, the call writes nothing. If the  folder or a field does not exist, the call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-values/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder ID. | 
 **setMetadataValues** | [**SetMetadataValues**](SetMetadataValues.md) | The parameters for setting values. | 

### Return type

[**EntryMetadataWrapper**](EntryMetadataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder ID.
let setMetadataValues = SetMetadataValues(values: [MetadataValueRequest(fieldId: 123, stringValue: "stringValue_example", numberValue: 123, dateValue: Date(), optionIds: [123])]) // SetMetadataValues | The parameters for setting values.

// Set folder metadata values
do {
    let response = try await FilesMetadataApi.setFolderValues(folderId: folderId, setMetadataValues: setMetadataValues)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unassignFileTemplate**
```swift
    open class func unassignFileTemplate(fileId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Removes a metadata template from a file, together with the values of its fields. Requires editing access to the  file. Other callers get 403. The deletion of the values cannot be undone. The template stays on the portal and on other  entries. The call also removes a template inherited from a cascading folder. A later cascade from that folder  assigns it again. A repeated call changes nothing. If the file or the template does not exist, the call  returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-file-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fileId** | **Int** | The file ID. | 
 **templateId** | **Int** | The template ID. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let fileId = 987 // Int | The file ID.
let templateId = 987 // Int | The template ID.

// Unassign a template from a file
do {
    try await FilesMetadataApi.unassignFileTemplate(fileId: fileId, templateId: templateId)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unassignFolderTemplate**
```swift
    open class func unassignFolderTemplate(folderId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Removes a metadata template from a folder or a room, together with the values of its fields. Requires the right to  create content in the folder, or a room manager for a room itself. Other callers get 403. The root folders  of sections also return 403. The deletion of the values cannot be undone. If this folder cascaded the  template, the cascade stops here. A running pass also stops for this template. The folders and files below keep  the template and their values as direct assignments. To remove it from them, call this operation or  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}` on each entry. To stop the cascade but keep  the template and values on the folder, use `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`.  Set `cascade` to false there. A repeated call changes nothing. If the folder or the template does not exist, the  call returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-folder-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder ID. | 
 **templateId** | **Int** | The template ID. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder ID.
let templateId = 987 // Int | The template ID.

// Unassign a template from a folder
do {
    try await FilesMetadataApi.unassignFolderTemplate(folderId: folderId, templateId: templateId)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateField**
```swift
    open class func updateField(templateId: Int, fieldId: Int, updateMetadataFieldRequest: UpdateMetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataFieldWrapper
```

Changes the name, the type, the options, or the display order of a metadata field. Requires a DocSpace admin.  Other callers get 403. The call changes data. A property left out keeps its value. The `options` list replaces  all options of the field. Send a new option without an ID. The response gives it a new ID. So a repeat replaces  the options of the first call with new options and new IDs. If an entry has selected one of them by then, the  repeat returns 400. To repeat safely, send the options with the IDs from the response. The values already written  stay as they are. The call returns 400 if another field of the template has the new name in any case. It also  returns 400 if you change the type of a field with values. It also returns 400 if you remove an option that an  entry has selected, or if the field is invalid. If the template has no field with this ID, the call returns 404.  A field of another template also returns 404.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-field/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 
 **fieldId** | **Int** | The field ID. | 
 **updateMetadataFieldRequest** | [**UpdateMetadataFieldRequest**](UpdateMetadataFieldRequest.md) | The parameters of the field update. | 

### Return type

[**MetadataFieldWrapper**](MetadataFieldWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.
let fieldId = 987 // Int | The field ID.
let updateMetadataFieldRequest = UpdateMetadataFieldRequest(name: "name_example", type: MetadataFieldType(), options: [MetadataFieldOptionRequest(id: 123, value: "value_example")], order: 123) // UpdateMetadataFieldRequest | The parameters of the field update.

// Update a metadata field
do {
    let response = try await FilesMetadataApi.updateField(templateId: templateId, fieldId: fieldId, updateMetadataFieldRequest: updateMetadataFieldRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateFolderTemplate**
```swift
    open class func updateFolderTemplate(folderId: Int, templateId: Int, updateFolderMetadataTemplateRequest: UpdateFolderMetadataTemplateRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper
```

Turns the cascade of a metadata template on a folder or a room on or off. The template stays on the folder. First,  assign the template with `PUT api/2.0/files/metadata/folder/{folderId}/templates`, or inherit it from a folder  above. Requires the right to create content in the folder, or a room manager for a room itself. Other  callers get 403. The root folders of sections also return 403. The call changes data. With `cascade` true, the  template cascades with the given `conflictResolveType`. An inherited assignment becomes the folder's own. The call  queues a pass, even if the cascade was already on. The response is that pass. Repeat  `GET api/2.0/files/metadata/folder/{folderId}/templates/progress` until `isCompleted` is true. With `cascade`  false or left out, the call turns the cascade off. The folder then keeps the template and its values. The entries  below keep them as their own assignments. New entries no longer inherit the template from this folder. A running  pass stops at its next batch. The response is then a completed operation without an ID, and the call ignores  `conflictResolveType`. You can repeat the call. With `cascade` true, each call queues a new pass. It runs after  the earlier passes in the same room or section. If a pass of this template with the same `conflictResolveType`  has not started yet, the call returns it instead. The call returns 404 if the folder or template does not exist,  or the template is not on the folder. If the body cannot be read, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-folder-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **folderId** | **Int** | The folder ID. | 
 **templateId** | **Int** | The ID of a template the folder already carries. | 
 **updateFolderMetadataTemplateRequest** | [**UpdateFolderMetadataTemplateRequest**](UpdateFolderMetadataTemplateRequest.md) | The new state of the assignment. | 

### Return type

[**MetadataOperationWrapper**](MetadataOperationWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let folderId = 987 // Int | The folder ID.
let templateId = 987 // Int | The ID of a template the folder already carries.
let updateFolderMetadataTemplateRequest = UpdateFolderMetadataTemplateRequest(cascade: true, conflictResolveType: MetadataConflictResolveType()) // UpdateFolderMetadataTemplateRequest | The new state of the assignment.

// Update a template assignment on a folder
do {
    let response = try await FilesMetadataApi.updateFolderTemplate(folderId: folderId, templateId: templateId, updateFolderMetadataTemplateRequest: updateFolderMetadataTemplateRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTemplate**
```swift
    open class func updateTemplate(templateId: Int, updateMetadataTemplate: UpdateMetadataTemplate, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper
```

Renames a metadata template or changes whether it is shown in the pickers. Requires a DocSpace admin. Other  callers get 403. The call changes data, and you can repeat it with the same body. A property left out keeps its  value. This call does not change the fields. To change a field, use  `PUT api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}`. With `visible` false, the template keeps its  assignments and values. Its fields leave the pickers, the filling, and the default text search. An entry with the  template then has `hasMetadataFields` false if no other visible template or custom field gives it fields. With  `visible` true, the call reverses this. The response is the whole template with its fields. If no template has  this ID, the call returns 404. The call returns 400 if another template has the new name in any case. It also  returns 400 for a name over 255 characters.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-template/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **templateId** | **Int** | The template ID. | 
 **updateMetadataTemplate** | [**UpdateMetadataTemplate**](UpdateMetadataTemplate.md) | The parameters for updating the template. | 

### Return type

[**MetadataTemplateWrapper**](MetadataTemplateWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let templateId = 987 // Int | The template ID.
let updateMetadataTemplate = UpdateMetadataTemplate(name: "name_example", visible: true) // UpdateMetadataTemplate | The parameters for updating the template.

// Update a metadata template
do {
    let response = try await FilesMetadataApi.updateTemplate(templateId: templateId, updateMetadataTemplate: updateMetadataTemplate)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

