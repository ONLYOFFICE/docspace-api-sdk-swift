# PeopleUserDataApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getDeletePersonalFolderProgress**](PeopleUserDataApi.md#getdeletepersonalfolderprogress) | **GET** /api/2.0/people/delete/personal/progress | Get the personal folder deletion progress
[**getReassignProgress**](PeopleUserDataApi.md#getreassignprogress) | **GET** /api/2.0/people/reassign/progress/{userId} | Get the reassignment progress
[**getRemoveProgress**](PeopleUserDataApi.md#getremoveprogress) | **GET** /api/2.0/people/remove/progress/{userId} | Get the deletion progress
[**necessaryReassign**](PeopleUserDataApi.md#necessaryreassign) | **GET** /api/2.0/people/reassign/necessary | Check data for reassignment need
[**sendInstructionsToDelete**](PeopleUserDataApi.md#sendinstructionstodelete) | **PUT** /api/2.0/people/self/delete | Send the deletion instructions
[**startDeletePersonalFolder**](PeopleUserDataApi.md#startdeletepersonalfolder) | **POST** /api/2.0/people/delete/personal/start | Delete the personal folder
[**startReassign**](PeopleUserDataApi.md#startreassign) | **POST** /api/2.0/people/reassign/start | Start the data reassignment
[**startRemove**](PeopleUserDataApi.md#startremove) | **POST** /api/2.0/people/remove/start | Start the data deletion
[**terminateReassign**](PeopleUserDataApi.md#terminatereassign) | **PUT** /api/2.0/people/reassign/terminate | Terminate the data reassignment
[**terminateRemove**](PeopleUserDataApi.md#terminateremove) | **PUT** /api/2.0/people/remove/terminate | Terminate the data deletion


# **getDeletePersonalFolderProgress**
```swift
    open class func getDeletePersonalFolderProgress(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Returns the progress of the job that deletes the personal folder of the caller.  To start the job, use `POST api/2.0/people/delete/personal/start`. Any signed-in user can call it.  The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true.  If no job exists for the caller, the response has no progress object.  If the job fails, `error` holds the reason. You cannot cancel the job.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-delete-personal-folder-progress/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the personal folder deletion progress
do {
    let response = try await PeopleUserDataApi.getDeletePersonalFolderProgress()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getReassignProgress**
```swift
    open class func getReassignProgress(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Returns the progress of the job that moves the data of a user to another user.  To start the job, use `POST api/2.0/people/reassign/start`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can read the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after a job with `deleteProfile` deleted the profile.  The call is read-only. This is the call to poll.  Repeat it until `isCompleted` is true. If no job exists for the user, the response has no progress object.  If the job fails, `error` holds the reason.  A private room that nobody with an encryption key could take stays with the source and is in `keptPrivateRoomIds`.  A DocSpace admin who is a member of such a room can give it a new owner with `POST api/2.0/files/owner`.  To cancel a running job, use `PUT api/2.0/people/reassign/terminate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-reassign-progress/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. | 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started.

// Get the reassignment progress
do {
    let response = try await PeopleUserDataApi.getReassignProgress(userId: userId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getRemoveProgress**
```swift
    open class func getRemoveProgress(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Returns the progress of the job that deletes the data of a user.  To start the job, use `POST api/2.0/people/remove/start`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can read the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after the job deleted the profile.  The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true.  If no job exists for the user, the response has no progress object. If the job fails, `error` holds the reason.  A private room that nobody with an encryption key could take stays with the user and is in `keptPrivateRoomIds`.  A DocSpace admin who is a member of such a room can give it a new owner with `POST api/2.0/files/owner`.  To cancel a running job, use `PUT api/2.0/people/remove/terminate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-remove-progress/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. | 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started.

// Get the deletion progress
do {
    let response = try await PeopleUserDataApi.getRemoveProgress(userId: userId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **necessaryReassign**
```swift
    open class func necessaryReassign(userId: UUID? = nil, type: EmployeeType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Returns whether a user's data must move to another user before you delete the user or change its type.  Call it before `DELETE api/2.0/people/{userId}` or a type change.  If it returns true, first move the data through `POST api/2.0/people/reassign/start`.  Requires the right to add and remove users of the type in `type`. Other callers get 403.  Only the portal owner can check a DocSpace admin. Other callers get 403 for one. The call is read-only.  It returns true if the user owns a room. If `type` is `Guest`, it also returns true for shared files.  False means that you can delete the user or change the type without moving data.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/necessary-reassign/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the user whose rooms and shared files are checked. | [optional] 
 **type** | [**EmployeeType**](.md) | The type the user is about to be changed to, which decides what counts as data that has to be reassigned:  `RoomAdmin`, `DocSpaceAdmin` and `User` are checked for owned rooms only, while `Guest` is also checked for  files that are still shared. The default is `All`, which checks owned rooms only. | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the user whose rooms and shared files are checked. (optional)
let type = EmployeeType() // EmployeeType | The type the user is about to be changed to, which decides what counts as data that has to be reassigned:  `RoomAdmin`, `DocSpaceAdmin` and `User` are checked for owned rooms only, while `Guest` is also checked for  files that are still shared. The default is `All`, which checks owned rooms only. (optional)

// Check data for reassignment need
do {
    let response = try await PeopleUserDataApi.necessaryReassign(userId: userId, type: type)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendInstructionsToDelete**
```swift
    open class func sendInstructionsToDelete(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Emails the caller a link that confirms the deletion of their own profile. Any signed-in user can call it. The  portal owner and LDAP accounts get 403. The call changes no data and sends an email. Within 10 minutes after the  email, a repeated call sends no new email but returns the same text. A later call emails a new link. Every link  sent stays valid for 7 days. To delete the profile, the app calls `DELETE api/2.0/people/@self` with the  confirmation token from the link. To delete another account, use `DELETE api/2.0/people/{userId}`. The call  returns a text that you can show to the user, with the email address of the link. The address is wrapped in HTML  bold tags. Remove them before you show the text outside a web page.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-instructions-to-delete/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Send the deletion instructions
do {
    let response = try await PeopleUserDataApi.sendInstructionsToDelete()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startDeletePersonalFolder**
```swift
    open class func startDeletePersonalFolder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Starts a job that deletes the personal folder of the caller.  Only a guest can call it. Other callers get 403. If the guest has no personal folder, the call also returns 403.  Files and folders that the caller shared from the folder move to a new folder of another member.  That member last changed the personal folder. If that member is a guest, the portal owner gets the new folder.  The call queues work, and the deletion cannot be undone. You cannot cancel the job.  Repeat `GET api/2.0/people/delete/personal/progress` until `isCompleted` is true.  While the job runs, a repeated call returns that job. After the job succeeds, a repeated call returns 403. If  the job fails and the folder remains, a repeated call starts a new job.  Raises the `folder.created` webhook when the job moves shared files of the caller to a new folder of another member.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-delete-personal-folder/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Delete the personal folder
do {
    let response = try await PeopleUserDataApi.startDeletePersonalFolder()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startReassign**
```swift
    open class func startReassign(startReassignRequestDto: StartReassignRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Starts a job that moves the data of a disabled user to another user.  The job moves the rooms, third-party storage accounts, and files of the source.  A private room moves only to a recipient or, failing that, the portal owner who holds an encryption key.  Otherwise it stays with the source, and `keptPrivateRoomIds` of the progress names it.  Files and folders that the source shared from the personal section move to a new folder of the recipient.  First, disable the source account through `PUT api/2.0/people/status/{status}`.  To check whether any data needs to move, use `GET api/2.0/people/reassign/necessary`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can move the data of a DocSpace admin or People administrator.  Other callers get 400 for such a source. The call queues work.  Repeat `GET api/2.0/people/reassign/progress/{userId}` with the source ID until `isCompleted` is true.  While a job for the source runs, a repeated call returns that job and starts nothing new. After the job ends, a  repeated call starts a new job. The portal then emails the caller again. If the job deleted the source profile,  a repeated call returns 400. If `deleteProfile` is true, the job also deletes the other personal files of the  source, then the profile. It also deletes the chat threads the source created in AI projects, with their files.  This cannot be undone. Otherwise, the source keeps the personal files that it did not share. It also keeps its  chat threads in AI projects of other owners. The job deletes its threads in the AI projects that move to the  recipient. Files inside an AI project keep their creator. The portal emails the caller when the job succeeds or  fails. The call returns 400 if the recipient is  unknown or is not an active room admin or DocSpace admin. It also returns 400 if the source is unknown, a system  account, the portal owner, the caller, or not disabled.  Raises the `user.deleted` webhook when `deleteProfile` is true and the job succeeds. Raises the `folder.created` webhook when the job creates a folder for shared files, but not `room.updated` for moved rooms.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-reassign/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startReassignRequestDto** | [**StartReassignRequestDto**](StartReassignRequestDto.md) |  | [optional] 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startReassignRequestDto = StartReassignRequestDto(fromUserId: 123, toUserId: 123, deleteProfile: false) // StartReassignRequestDto |  (optional)

// Start the data reassignment
do {
    let response = try await PeopleUserDataApi.startReassign(startReassignRequestDto: startReassignRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startRemove**
```swift
    open class func startRemove(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Starts a job that deletes the data and the profile of a disabled user.  The job deletes the personal files of the account. It also deletes the account's chat threads in AI projects,  with their files. It moves the rooms and third-party storage accounts to the  caller. A private room moves only to the caller or, failing that, the portal owner who holds an encryption key.  Otherwise it stays with the account, and `keptPrivateRoomIds` of the progress names it.  Files and folders that the account shared from the personal section move to a new folder of the caller.  First, disable the account through `PUT api/2.0/people/status/{status}`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  A People administrator who is not a DocSpace admin cannot delete the data of a room admin.  Only the portal owner can delete the data of a DocSpace admin or People administrator.  Other callers get 403 for it.  The call queues work, and the deletion cannot be undone.  Repeat `GET api/2.0/people/remove/progress/{userId}` with the same user ID until `isCompleted` is true.  While a job for the account runs, a repeated call returns that job and starts nothing new. After the job  succeeds, a repeated call returns 400. After a failed job, a repeated call starts a new one. The portal emails  the caller when the job succeeds or fails. To cancel a running job, use `PUT api/2.0/people/remove/terminate`.  To move the data to a user you choose, use `POST api/2.0/people/reassign/start` instead. The call returns 400 if  the user is unknown, the portal owner, the caller, or not disabled.  Raises the `folder.created` webhook when the job moves shared files to a new folder of the caller, but no `user.deleted`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-remove/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **terminateRequestDto** | [**TerminateRequestDto**](TerminateRequestDto.md) |  | [optional] 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let terminateRequestDto = TerminateRequestDto(userId: 123) // TerminateRequestDto |  (optional)

// Start the data deletion
do {
    let response = try await PeopleUserDataApi.startRemove(terminateRequestDto: terminateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateReassign**
```swift
    open class func terminateReassign(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Cancels the job that moves the data of a user to another user.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can cancel the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after a job with `deleteProfile` deleted the profile.  The call changes data. It removes the job from the queue.  It does not undo the moves that the job already made. You cannot resume the job.  To start again, use `POST api/2.0/people/reassign/start`.  The returned progress has `status` `Canceled` and `isCompleted` true, even for a job that already finished.  If no job exists for the user, the response has no progress object. So you can repeat the call.  The call returns 400 if the body has no `userId`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-reassign/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **terminateRequestDto** | [**TerminateRequestDto**](TerminateRequestDto.md) |  | [optional] 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let terminateRequestDto = TerminateRequestDto(userId: 123) // TerminateRequestDto |  (optional)

// Terminate the data reassignment
do {
    let response = try await PeopleUserDataApi.terminateReassign(terminateRequestDto: terminateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateRemove**
```swift
    open class func terminateRemove(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Cancels the job that deletes the data of a user.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can cancel the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after the job deleted the profile.  The call changes data. It removes the job from the queue and returns no body.  It does not restore the data that the job already deleted. You cannot resume the job.  To start again, use `POST api/2.0/people/remove/start`.  If no job exists for the user, nothing changes. So you can repeat the call.  To check whether the job still runs, use `GET api/2.0/people/remove/progress/{userId}`.  The call returns 400 if the body has no `userId`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-remove/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **terminateRequestDto** | [**TerminateRequestDto**](TerminateRequestDto.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let terminateRequestDto = TerminateRequestDto(userId: 123) // TerminateRequestDto |  (optional)

// Terminate the data deletion
do {
    try await PeopleUserDataApi.terminateRemove(terminateRequestDto: terminateRequestDto)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

