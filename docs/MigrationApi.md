# MigrationApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelMigration**](MigrationApi.md#cancelmigration) | **POST** /api/2.0/migration/cancel | Cancel migration
[**clearMigration**](MigrationApi.md#clearmigration) | **POST** /api/2.0/migration/clear | Clear migration
[**finishMigration**](MigrationApi.md#finishmigration) | **POST** /api/2.0/migration/finish | Finish migration
[**getMigrationLogs**](MigrationApi.md#getmigrationlogs) | **GET** /api/2.0/migration/logs | Get migration logs
[**getMigrationStatus**](MigrationApi.md#getmigrationstatus) | **GET** /api/2.0/migration/status | Get migration status
[**listMigrations**](MigrationApi.md#listmigrations) | **GET** /api/2.0/migration/list | Get available migrators
[**startMigration**](MigrationApi.md#startmigration) | **POST** /api/2.0/migration/migrate | Start migration
[**uploadAndInitializeMigration**](MigrationApi.md#uploadandinitializemigration) | **POST** /api/2.0/migration/init/{migratorName} | Parse migration archive


# **cancelMigration**
```swift
    open class func cancelMigration(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Stops the parse job of the portal and deletes the uploaded backup. Use it after a wrong archive or a wrong  migrator name. Requires a DocSpace admin. Other callers get 403. The call only queues the request and returns  an empty body. Soon after, `GET api/2.0/migration/status` no longer shows the parse. You cannot restore the  deleted backup. Before a new parse, upload it to `migrationFileUpload.ashx` again. You can repeat the call. With  no parse job, it still returns 200 and deletes the upload folder. The call does not stop an import. It still  deletes the backup that the import reads. To delete a finished import, use `POST api/2.0/migration/clear`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-migration/).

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


// Cancel migration
do {
    try await MigrationApi.cancelMigration()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **clearMigration**
```swift
    open class func clearMigration(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes the finished import job of the portal and the backup uploaded for it. Call it after  `GET api/2.0/migration/status` reports `isCompleted` for a job whose `parseResult.operation` is `migration`.  Requires a DocSpace admin. Other callers get 403. The users, groups, and files already imported stay on the  portal. The call only queues the request and returns an empty body. You can repeat it. With nothing to clear,  it still returns 200. After it runs, `GET api/2.0/migration/status` returns an empty result. Also,  `GET api/2.0/migration/logs` returns 404, so download the log first. The call does not stop a running parse or  import. It still deletes the backup they read. To stop a parse, use `POST api/2.0/migration/cancel`. You do  not need this call after `POST api/2.0/migration/finish`, which does the same clean-up.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/clear-migration/).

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


// Clear migration
do {
    try await MigrationApi.clearMigration()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **finishMigration**
```swift
    open class func finishMigration(finishDto: FinishDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Closes a finished import and can email the imported users their activation links. Call it after  `GET api/2.0/migration/status` reports `isCompleted` for the import. Requires a DocSpace admin. Other callers  get 403. If `isSendWelcomeEmail` is true, the call emails each imported user who is not active yet. With  `false`, it sends nothing, and you can invite these users later. Then it queues the same clean-up as  `POST api/2.0/migration/clear`. The clean-up deletes the job and the uploaded backup, and the imported data  stays. The call returns an empty body. After it, `GET api/2.0/migration/status` returns an empty result. Also,  `GET api/2.0/migration/logs` returns 404, so download the log first. You can repeat the call with `false`.  With `true`, do not repeat it. A repeat before the clean-up ends can send the emails again, and after it the  call returns 404. With `true`, the call also returns 404 if there is no job or the job ended before it imported  users. With `true`, it returns 409 while the job still runs and has not imported users yet. It returns 400 if  the body has no `isSendWelcomeEmail`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/finish-migration/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **finishDto** | [**FinishDto**](FinishDto.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let finishDto = FinishDto(isSendWelcomeEmail: true) // FinishDto |  (optional)

// Finish migration
do {
    try await MigrationApi.finishMigration(finishDto: finishDto)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMigrationLogs**
```swift
    open class func getMigrationLogs(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Returns the log of the parse or import job of the portal as a file. The log has a timestamped line for each  step, including why the job skipped a user or file. Requires a DocSpace admin. Other callers get 403. The  call is read-only. The body is not JSON. It is `text/plain; charset=UTF-8`, sent as the attachment  `migration.log`. Each job has its own log, and the call returns the log of the job that  `GET api/2.0/migration/status` shows. The portal saves the log only when the job ends. So wait until  `isCompleted` is true, since the call fails while the job runs. If the portal has no job, the call  returns 404. This happens after `POST api/2.0/migration/clear` or `POST api/2.0/migration/finish`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-logs/).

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


// Get migration logs
do {
    try await MigrationApi.getMigrationLogs()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMigrationStatus**
```swift
    open class func getMigrationStatus(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MigrationStatusWrapper
```

Returns the progress and the result of the parse or import job of the portal. The other operations of this  group only queue work, so their outcome appears here. Requires a DocSpace admin. Other callers get 403. The  call is read-only. This is the call to poll. Repeat it until `isCompleted` is true. A failed job also sets  `isCompleted` to true, so then check `error`. If the portal has no job, the call returns 200 with an empty  result. This happens before the first parse and after `POST api/2.0/migration/finish`. To read each step of  the job, use `GET api/2.0/migration/logs`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-status/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**MigrationStatusWrapper**](MigrationStatusWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get migration status
do {
    let response = try await MigrationApi.getMigrationStatus()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listMigrations**
```swift
    open class func listMigrations(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper
```

Returns the names of the source products this installation can import a portal from. Pass a name as  `migratorName` to `POST api/2.0/migration/init/{migratorName}`, which ignores case. Requires a DocSpace admin.  Other callers get 403. The call is read-only. The names are not localized, for example `GoogleWorkspace` or  `Nextcloud`. The list keeps the order in which the installation registers its migrators. It depends on the  installation, not on the portal. The parse call does not reject a name outside this list. Instead, its job  ends with an error in `GET api/2.0/migration/status`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/list-migrations/).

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


// Get available migrators
do {
    let response = try await MigrationApi.listMigrations()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startMigration**
```swift
    open class func startMigration(migrationApiInfo: MigrationApiInfo? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Starts the import of the users, groups, and files selected in the body from the parsed backup. First, call  `POST api/2.0/migration/init/{migratorName}` and wait until `isCompleted` is true. Then send `parseResult`  from `GET api/2.0/migration/status` back here. Mark the users and groups to import with `shouldImport`, and  the content with the `import` flags. Requires a DocSpace admin. Other callers get 403. Only the portal owner  can import a user as `DocSpaceAdmin` who is not a DocSpace admin of this portal yet. If another admin tries  this, the call returns 403 and imports nothing. The call only queues the job and returns an empty body  immediately. Repeat `GET api/2.0/migration/status` until `isCompleted` is true. There, `successedUsers`,  `failedUsers`, and `error` show the result. The log in `GET api/2.0/migration/logs` has a line for each step.  The import changes the portal and cannot be undone. Do not repeat the call. While the job runs, a repeated  call does nothing. After the job ends, the portal deletes the backup. A repeated call then starts a job that  fails and replaces the result and the log of the import. So read them first, and upload and parse the backup  before a new import. The call returns 400 for a missing or unreadable body, an unknown `userType`, or an empty  or invalid `email`. When the import ends, close it with `POST api/2.0/migration/finish`. That call can also  email the imported users their activation links.  Raises the `room.created` webhook for every room the queued import creates, but no webhooks for imported users, groups, and files. Raises the `folder.created` webhook for every folder the queued import creates, including one per imported user for their files. Raises the `room.updated` webhook for every room the queued import moves to its owner, a room admin or DocSpace admin.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-migration/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **migrationApiInfo** | [**MigrationApiInfo**](MigrationApiInfo.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let migrationApiInfo = MigrationApiInfo(migratorName: "migratorName_example", operation: "operation_example", failedArchives: ["failedArchives_example"], users: [MigratingApiUser(shouldImport: true, key: "key_example", email: "email_example", displayName: "displayName_example", firstName: "firstName_example", lastName: "lastName_example", userType: EmployeeType(), migratingFiles: MigratingApiFiles(foldersCount: 123, filesCount: 123, bytesTotal: 123))], withoutEmailUsers: [nil], existUsers: [nil], groups: [MigratingApiGroup(shouldImport: true, groupName: "groupName_example", moduleName: "moduleName_example", userUidList: ["userUidList_example"])], importPersonalFiles: true, importSharedFiles: true, importSharedFolders: true, importCommonFiles: true, importProjectFiles: false, importGroups: true, successedUsers: 123, failedUsers: 123, files: ["files_example"], errors: ["errors_example"]) // MigrationApiInfo |  (optional)

// Start migration
do {
    try await MigrationApi.startMigration(migrationApiInfo: migrationApiInfo)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **uploadAndInitializeMigration**
```swift
    open class func uploadAndInitializeMigration(migratorName: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Starts a job that reads the uploaded backup of the portal with the migrator named in the path. The job lists  the users, the groups, and the archives it cannot open. Users without an email and users that already exist  come in lists of their own. First, call `migrationFileUpload.ashx` with `Init=true`. This opens a new upload  folder and deletes the previous one. Then post each part of the archive to it with `Name` set to the file  name. Take `migratorName` from `GET api/2.0/migration/list`. Requires a DocSpace admin. Other callers get 403.  The call only queues the job and returns an empty body immediately. Repeat `GET api/2.0/migration/status`  until `isCompleted` is true. Then read the result from `parseResult` and any failure from `error`. The job  changes nothing on the portal. To import, edit `parseResult` and send it to `POST api/2.0/migration/migrate`.  A portal runs one job at a time. While a parse or an import runs, the call does nothing and reports nothing.  After the job ends, a repeated call starts a new parse. A failed parse deletes the backup, so upload it again  first. If the backup is larger than the storage quota of the portal, the job ends with an error.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-and-initialize-migration/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **migratorName** | **String** | The migrator that knows the format of the uploaded backup. It has to be one of the names  `GET api/2.0/migration/list` reports for this installation, spelled exactly as listed. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let migratorName = "migratorName_example" // String | The migrator that knows the format of the uploaded backup. It has to be one of the names  `GET api/2.0/migration/list` reports for this installation, spelled exactly as listed.

// Parse migration archive
do {
    try await MigrationApi.uploadAndInitializeMigration(migratorName: migratorName)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

