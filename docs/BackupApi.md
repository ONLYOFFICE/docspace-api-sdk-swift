# BackupApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cancelBackup**](BackupApi.md#cancelbackup) | **POST** /api/2.0/backup/cancelbackup | Cancel the running backup
[**createBackupSchedule**](BackupApi.md#createbackupschedule) | **POST** /api/2.0/backup/createbackupschedule | Create the backup schedule
[**deleteBackup**](BackupApi.md#deletebackup) | **DELETE** /api/2.0/backup/deletebackup/{id} | Delete the backup
[**deleteBackupHistory**](BackupApi.md#deletebackuphistory) | **DELETE** /api/2.0/backup/deletebackuphistory | Delete the backup history
[**deleteBackupSchedule**](BackupApi.md#deletebackupschedule) | **DELETE** /api/2.0/backup/deletebackupschedule | Delete the backup schedule
[**getBackupHistory**](BackupApi.md#getbackuphistory) | **GET** /api/2.0/backup/getbackuphistory | Get the backup history
[**getBackupProgress**](BackupApi.md#getbackupprogress) | **GET** /api/2.0/backup/getbackupprogress | Get the backup progress
[**getBackupSchedule**](BackupApi.md#getbackupschedule) | **GET** /api/2.0/backup/getbackupschedule | Get the backup schedule
[**getBackupsCount**](BackupApi.md#getbackupscount) | **GET** /api/2.0/backup/getbackupscount | Get the number of backups
[**getBackupsCounts**](BackupApi.md#getbackupscounts) | **GET** /api/2.0/backup/getbackupscountbypaid | Get free and paid backup counts
[**getBackupsServiceState**](BackupApi.md#getbackupsservicestate) | **GET** /api/2.0/backup/getservicestate | Check whether backups are enabled
[**getRestoreProgress**](BackupApi.md#getrestoreprogress) | **GET** /api/2.0/backup/getrestoreprogress | Get the restoring progress
[**startBackup**](BackupApi.md#startbackup) | **POST** /api/2.0/backup/startbackup | Start the backup
[**startBackupRestore**](BackupApi.md#startbackuprestore) | **POST** /api/2.0/backup/startrestore | Start the restoring process


# **cancelBackup**
```swift
    open class func cancelBackup(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Cancels the backup job of the portal and removes it from the queue. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes  data. It returns `true` if it removed a job and `false` if there was none. A repeated call returns  `false`. After this call, `GET api/2.0/backup/getbackupprogress` returns no job, not a job with the  `Canceled` status. The call cannot cancel a restore.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-backup/).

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


// Cancel the running backup
do {
    let response = try await BackupApi.cancelBackup()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createBackupSchedule**
```swift
    open class func createBackupSchedule(createBackupScheduleRequestDto: CreateBackupScheduleRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Creates the backup schedule of the portal, or replaces the current one. A portal has at most one  schedule. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. With `dump`, a caller without the space access permission also gets 403. The call  changes data. You can repeat it with the same body. It returns `true`. If the free backups of the month  are spent and the paid service is off, the scheduler deletes the schedule. It then sends a notice that  the scheduled backup failed. The call returns 400 if `cronParams` is missing or a value is out of range.  A weekly or monthly schedule without `day` also returns 400. It also returns 400 if `storageParams` has  no key that the storage needs, or repeats a key. An item of `storageParams` without a key or a value also  returns 400. On a portal that is not a standalone installation, `Local` storage also returns 400. It also  returns 400 for an unknown `module` or a `Documents` folder ID that is not a number. If the target folder does not exist,  the call returns 404.  It returns 403 if you cannot create files in the folder. The root folders of rooms, the archive, and  room templates also return 403. If the plan has no free backups and the paid backup service is off, the  call returns 402. It also returns 402 if the portal subscription has expired or is not paid.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/create-backup-schedule/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createBackupScheduleRequestDto** | [**CreateBackupScheduleRequestDto**](CreateBackupScheduleRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let createBackupScheduleRequestDto = CreateBackupScheduleRequestDto(storageType: BackupStorageType(), storageParams: [ItemKeyValuePairObjectObject(key: 123, value: 123)], backupsStored: 123, cronParams: BackupCronRequest(period: BackupPeriod(), hour: 123, day: 123), dump: false) // CreateBackupScheduleRequestDto |  (optional)

// Create the backup schedule
do {
    let response = try await BackupApi.createBackupSchedule(createBackupScheduleRequestDto: createBackupScheduleRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteBackup**
```swift
    open class func deleteBackup(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes a backup. The call first deletes its history record, then its archive in the storage. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. For a server-wide backup, a caller without the space access permission also gets 403. The call  changes data and cannot be undone. It returns `true` even if it deletes nothing, for example for a  backup of another portal or a repeated call. If the call cannot reach the storage, the archive stays  there without a record. To check what is left, use `GET api/2.0/backup/getbackuphistory`. If no backup  ever had this ID, the call returns 404. If the portal subscription has expired or is not paid, the call  returns 402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | The ID of the backup to delete, taken from the route. It is the `id` of a record listed by  `GET api/2.0/backup/getbackuphistory`, which is also the `taskId` the backup was started with. | 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // UUID | The ID of the backup to delete, taken from the route. It is the `id` of a record listed by  `GET api/2.0/backup/getbackuphistory`, which is also the `taskId` the backup was started with.

// Delete the backup
do {
    let response = try await BackupApi.deleteBackup(id: id)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteBackupHistory**
```swift
    open class func deleteBackupHistory(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes all backups of the portal, both the history records and the archives. The call keeps the backup  schedule. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. With `dump`, a caller without the space access permission also gets 403. The call  changes data and cannot be undone. If an archive fails to delete, the call goes on, and the archive  stays in the storage without a record. It always returns `true`, so you can repeat it. To check what is  left, use `GET api/2.0/backup/getbackuphistory`. If the portal subscription has expired or is not paid,  the call returns 402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-history/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)

// Delete the backup history
do {
    let response = try await BackupApi.deleteBackupHistory(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteBackupSchedule**
```swift
    open class func deleteBackupSchedule(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes the backup schedule of the portal, so scheduled backups stop. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. With `dump`, a  caller without the space access permission also gets 403. The call changes data. It always returns  `true`, even if there was no schedule, so you can repeat it. The call keeps the backups that the  schedule created. To delete them, use `DELETE api/2.0/backup/deletebackup/{id}`. If the portal  subscription has expired or is not paid, the call returns 402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-schedule/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)

// Delete the backup schedule
do {
    let response = try await BackupApi.deleteBackupSchedule(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupHistory**
```swift
    open class func getBackupHistory(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupHistoryRecordArrayWrapper
```

Returns the backups of the portal whose archive is still in its storage. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. With `dump`, a caller  without the space access permission also gets 403. The call changes data. It deletes the record of each backup  whose archive is gone, in the Trash, or unreadable. It skips a backup only when its storage cannot be opened,  and keeps its record. You can repeat the call. The list has no set order, so sort it by `createdOn`. If the  portal subscription has expired or is not paid, the call returns 402.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-history/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. | [optional] 

### Return type

[**BackupHistoryRecordArrayWrapper**](BackupHistoryRecordArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)

// Get the backup history
do {
    let response = try await BackupApi.getBackupHistory(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupProgress**
```swift
    open class func getBackupProgress(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper
```

Returns the state of the backup job of the portal. A portal has at most one backup job. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call is read-only. This is  the call to poll after `POST api/2.0/backup/startbackup`. Repeat it until `isCompleted` is true. If  there is no job, the call returns 200 without the `response` field.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-progress/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. | [optional] 

### Return type

[**BackupProgressWrapper**](BackupProgressWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)

// Get the backup progress
do {
    let response = try await BackupApi.getBackupProgress(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupSchedule**
```swift
    open class func getBackupSchedule(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ScheduleWrapper
```

Returns the backup schedule of the portal. A portal has at most one schedule. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call is read-only. If no  schedule is set, the call returns 200 without the `response` field. If the portal subscription has  expired or is not paid, the call returns 402. To set the schedule, use  `POST api/2.0/backup/createbackupschedule`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-schedule/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. | [optional] 

### Return type

[**ScheduleWrapper**](ScheduleWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)

// Get the backup schedule
do {
    let response = try await BackupApi.getBackupSchedule(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupsCount**
```swift
    open class func getBackupsCount(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper
```

Returns how many free backups the portal created in a period, or paid ones if `paid` is true. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. With no parameters, it returns the count that the free monthly allowance  is checked against. The count includes deleted backups. To list the stored backups, use  `GET api/2.0/backup/getbackuphistory`. The call returns 400 if `from` is later than `to` or a value  cannot be parsed.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-count/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **from** | **Date** | The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. | [optional] 
 **to** | **Date** | The end of the period, in UTC and inclusive. It defaults to the moment of the call. | [optional] 
 **paid** | **Bool** | Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. | [optional] 

### Return type

[**Int32Wrapper**](Int32Wrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let from = Date() // Date | The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)
let to = Date() // Date | The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)
let paid = false // Bool | Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)

// Get the number of backups
do {
    let response = try await BackupApi.getBackupsCount(from: from, to: to, paid: paid)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupsCounts**
```swift
    open class func getBackupsCounts(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupsCountResultWrapper
```

Returns the number of free and of paid backups that the portal created in a period. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  The call is read-only. It ignores `paid` and always returns both numbers. The counts include deleted  backups. The call returns 400 if `from` is later than `to` or a value cannot be parsed.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-counts/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **from** | **Date** | The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. | [optional] 
 **to** | **Date** | The end of the period, in UTC and inclusive. It defaults to the moment of the call. | [optional] 
 **paid** | **Bool** | Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. | [optional] 

### Return type

[**BackupsCountResultWrapper**](BackupsCountResultWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let from = Date() // Date | The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)
let to = Date() // Date | The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)
let paid = false // Bool | Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)

// Get free and paid backup counts
do {
    let response = try await BackupApi.getBackupsCounts(from: from, to: to, paid: paid)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBackupsServiceState**
```swift
    open class func getBackupsServiceState(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupServiceStateWrapper
```

Returns whether the paid backup service is on for the portal. While it is on, the portal wallet pays for  backups beyond the free monthly allowance. This is a wallet setting, not whether the backup service  works. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call is read-only. When `POST api/2.0/backup/startbackup` charges a backup to  the wallet, the portal turns the service on. While the service is off,  `POST api/2.0/backup/createbackupschedule` returns 402 on a plan without free backups. The scheduler  then also deletes the schedule after the free backups of the month are spent.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-service-state/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**BackupServiceStateWrapper**](BackupServiceStateWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Check whether backups are enabled
do {
    let response = try await BackupApi.getBackupsServiceState()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getRestoreProgress**
```swift
    open class func getRestoreProgress(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper
```

Returns the state of the restore job of the portal. Anyone can call it without signing in. It also works  while the portal is being restored and other calls are refused. The call is read-only. This is the call  to poll after `POST api/2.0/backup/startrestore`. Repeat it until `isCompleted` is true. Without `dump`,  the call returns any restore job of the portal, including a server-wide one. If there is no job, the  call returns 200 without the `response` field.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restore-progress/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dump** | **Bool** | Which restoring job to look for, read as three states rather than as a flag: leave it out for  whichever job concerns this portal, including a server-wide one, send false for the job of this  portal alone, and send true for the server-wide job. On a portal that is not a standalone  installation the value is forced to false. | [optional] 

### Return type

[**BackupProgressWrapper**](BackupProgressWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let dump = false // Bool | Which restoring job to look for, read as three states rather than as a flag: leave it out for  whichever job concerns this portal, including a server-wide one, send false for the job of this  portal alone, and send true for the server-wide job. On a portal that is not a standalone  installation the value is forced to false. (optional)

// Get the restoring progress
do {
    let response = try await BackupApi.getRestoreProgress(dump: dump)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startBackup**
```swift
    open class func startBackup(startBackupRequestDto: StartBackupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper
```

Starts a backup of the portal and returns the queued job. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. With `dump`, a caller without the space access  permission also gets 403. The call queues work. To follow the job, poll `GET api/2.0/backup/getbackupprogress`  until `isCompleted` is true. Do not repeat it while a backup runs. A repeat returns the running job. But after  the free backups of the month, it opens another payment session in the wallet. Once the job ends, a repeated  call makes another backup. After the portal spends its free backups of the month, the call charges each backup  to the portal wallet. It then also turns on the paid backup service. If the wallet cannot pay for the backup,  the call returns 402. It also returns 402 if a spending limit of the caller refuses the charge. It also  returns 402 for a `Documents` backup if the portal is over its storage quota. The  call returns 400 if `folderId` is missing or does not match `storageType`. It also returns 400 if an item of  `storageParams` has no key or value, or repeats a key. If `Local` storage has no `filePath`, the call also  returns 400. On a portal that is not a standalone installation, `Local` storage also returns 400. If the target  folder does not exist, the call returns 404. It returns 403 if you cannot create files in the folder. The root  folders of rooms, the archive, and room templates also return 403.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startBackupRequestDto** | [**StartBackupRequestDto**](StartBackupRequestDto.md) |  | [optional] 

### Return type

[**BackupProgressWrapper**](BackupProgressWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startBackupRequestDto = StartBackupRequestDto(storageType: BackupStorageType(), storageParams: [ItemKeyValuePairObjectObject(key: 123, value: 123)], dump: false) // StartBackupRequestDto |  (optional)

// Start the backup
do {
    let response = try await BackupApi.startBackup(startBackupRequestDto: startBackupRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startBackupRestore**
```swift
    open class func startBackupRestore(startBackupRestoreRequestDto: StartBackupRestoreRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper
```

Starts restoring the portal from a backup and returns the queued job. The restore replaces the current  data of the portal. The source is a backup from the history, or a file in `storageParams` if `backupId`  is not a GUID. An all-zero `backupId` selects no backup, so the job fails. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call queues work and  cannot be undone. While the restore runs, most API calls return 403. To follow the job, poll  `GET api/2.0/backup/getrestoreprogress` until `isCompleted` is true. You cannot cancel a restore  through the API. A repeated call during the restore returns 403 or the running job. After the restore ends, a  repeated call restores the portal again. If the plan does not allow restoring, the call returns 402. The call  returns 400 if `backupId` is missing, or it is not a GUID and `storageParams` has no `filePath`. It also returns  400 if an item of `storageParams` has no key or value, or repeats a key. The call returns 404 if the backup, the  file, or its folder does not exist. For `Local` storage, a missing uploaded archive also returns 404. It returns  403 if you cannot create files in the folder of the backup file.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup-restore/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startBackupRestoreRequestDto** | [**StartBackupRestoreRequestDto**](StartBackupRestoreRequestDto.md) |  | [optional] 

### Return type

[**BackupProgressWrapper**](BackupProgressWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startBackupRestoreRequestDto = StartBackupRestoreRequestDto(backupId: "backupId_example", storageType: BackupStorageType(), storageParams: [ItemKeyValuePairObjectObject(key: 123, value: 123)], notify: true, dump: false) // StartBackupRestoreRequestDto |  (optional)

// Start the restoring process
do {
    let response = try await BackupApi.startBackupRestore(startBackupRestoreRequestDto: startBackupRestoreRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

