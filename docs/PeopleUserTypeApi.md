# PeopleUserTypeApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getUserTypeUpdateProgress**](PeopleUserTypeApi.md#getusertypeupdateprogress) | **GET** /api/2.0/people/type/progress/{userId} | Get the user type change progress
[**startUserTypeUpdate**](PeopleUserTypeApi.md#startusertypeupdate) | **POST** /api/2.0/people/type | Start updating user type
[**terminateUserTypeUpdate**](PeopleUserTypeApi.md#terminateusertypeupdate) | **PUT** /api/2.0/people/type/terminate | Terminate updating user type
[**updateUserType**](PeopleUserTypeApi.md#updateusertype) | **PUT** /api/2.0/people/type/{type} | Change a user type


# **getUserTypeUpdateProgress**
```swift
    open class func getUserTypeUpdateProgress(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Returns the state of the type change job of an account. Start the job with `POST api/2.0/people/type`. Requires  a DocSpace admin. Other callers get 403. A room admin also gets 403, even for its own job. Only the portal owner  can read the job of a DocSpace admin, until the job changes the type. Other DocSpace admins get 403 for it. The  call is read-only. This is the call to poll. Repeat it until `isCompleted` is true. If no job exists for the account,  the call returns 200 with an empty body. A failed job has its message in `error`. To cancel a running job, use  `PUT api/2.0/people/type/terminate`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-type-update-progress/).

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

// Get the user type change progress
do {
    let response = try await PeopleUserTypeApi.getUserTypeUpdateProgress(userId: userId)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startUserTypeUpdate**
```swift
    open class func startUserTypeUpdate(startUpdateUserTypeDto: StartUpdateUserTypeDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Starts a job that changes an account to `Guest` or `User`. The same job moves the rooms and shared files of the  account to another admin. Changing an account to `Guest` also removes it from every AI project. The job deletes  its chat threads there, with their files. For other types, use `PUT api/2.0/people/type/{type}`. Any other type  returns 400. Requires a room admin or a DocSpace admin. Other callers get 403. A room admin also gets 403 for a  guest they are not related to, such as one another member invited. The `Guest` type also returns 403 if the  portal does not allow inviting guests. Only the portal owner can change a DocSpace admin. Otherwise the call  returns 400. The call also returns 400 for a system or disabled account, or for the account of the caller. The  recipient is `reassignUserId`, or the caller if it is empty. It must be an active room admin or DocSpace admin,  other than the account. Otherwise the call returns 400. A new guest leaves every private room. The recipient  gets its own private rooms. Its file keys and key pair are deleted, and a later type change restores none of  it. If the recipient lacks an encryption key or a key of an encrypted file there, the call returns 403. The  call queues work. While the job runs, a repeated call returns its state and starts nothing. After the job ends,  a repeat starts a new job, which emails the caller again. Poll `GET api/2.0/people/type/progress/{userId}`  until `isCompleted` is true. To cancel the job, use `PUT api/2.0/people/type/terminate`. A failure inside the  job shows in `error` of the progress, not as a status code. Terminating the job after it took a user out of  private rooms brings back no room, key, or key pair.  Raises the `user.updated` webhook once the queued type change succeeds, not when it is cancelled or fails. Raises the `room.updated` webhook for every room of the account, once the job moves it to the recipient. Raises the `agent.updated` webhook instead for an AI agent the account owns. Raises the `skillSet.updated` webhook instead for a skill set the account owns. Raises the `knowledgeBase.updated` webhook instead for a knowledge base the account owns.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/start-user-type-update/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **startUpdateUserTypeDto** | [**StartUpdateUserTypeDto**](StartUpdateUserTypeDto.md) |  | [optional] 

### Return type

[**TaskProgressResponseWrapper**](TaskProgressResponseWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let startUpdateUserTypeDto = StartUpdateUserTypeDto(type: EmployeeType(), userId: 123, reassignUserId: 123) // StartUpdateUserTypeDto |  (optional)

// Start updating user type
do {
    let response = try await PeopleUserTypeApi.startUserTypeUpdate(startUpdateUserTypeDto: startUpdateUserTypeDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **terminateUserTypeUpdate**
```swift
    open class func terminateUserTypeUpdate(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper
```

Cancels the type change job of an account. Requires a DocSpace admin. Other callers get 403. Only the portal  owner can cancel the job of a DocSpace admin, until the job changes the type. Other DocSpace admins get 403  for it. The call changes  data, and you can repeat it. If no job exists for the account, the call returns 200 with an empty body.  Cancelling does not undo the type change or the moves that the job already made. You cannot resume a cancelled  job. To try again, start a new job with `POST api/2.0/people/type`. The response has `status` set to `Canceled`  and `isCompleted` set to true. If `userId` is missing, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-user-type-update/).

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

// Terminate updating user type
do {
    let response = try await PeopleUserTypeApi.terminateUserTypeUpdate(terminateRequestDto: terminateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateUserType**
```swift
    open class func updateUserType(type: EmployeeType, updateMembersRequestDto: UpdateMembersRequestDto, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Changes the type of the listed accounts to the type in the route. Only these changes work: a guest to `User`, a  user or guest to `RoomAdmin`, and any account to `DocSpaceAdmin`. The portal owner can also make a DocSpace  admin a `RoomAdmin`. Any other change returns 403, including any change to `Guest`. A room admin can make a  guest a `User`. Only a DocSpace admin can set `RoomAdmin`, and only the portal owner can set `DocSpaceAdmin`.  Other callers get 403. Nobody can change their own type or the type of the portal owner. The caller must see  each account, and no account can be disabled. Otherwise the call returns 403. The call changes data, and a  repeated call returns 403. It emails each changed account. An account that got an email about the same type  recently gets no new one. The call changes the accounts one by one, so an error in the middle leaves the earlier  ones changed. A paid type takes a paid seat. If the tariff has no free paid seat, the call returns 402. A change  to a paid type also returns 402 if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff`  shows. If `userIds` is missing, the call returns 400. The call does not move rooms or shared files. To move them  in the same step, use `POST api/2.0/people/type`.  Raises the `user.updated` webhook for every changed account, one by one.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-user-type/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **type** | [**EmployeeType**](.md) | The type to convert the listed accounts to, taken from the route: `User`, `Guest`, `RoomAdmin` or  `DocSpaceAdmin`. `RoomAdmin` and `DocSpaceAdmin` take a paid seat. | 
 **updateMembersRequestDto** | [**UpdateMembersRequestDto**](UpdateMembersRequestDto.md) | The accounts to convert. Only `userIds` is read by this operation; `resendAll` belongs to the invitation  operations and is ignored here. | 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let type = EmployeeType() // EmployeeType | The type to convert the listed accounts to, taken from the route: `User`, `Guest`, `RoomAdmin` or  `DocSpaceAdmin`. `RoomAdmin` and `DocSpaceAdmin` take a paid seat.
let updateMembersRequestDto = UpdateMembersRequestDto(userIds: [123], resendAll: false) // UpdateMembersRequestDto | The accounts to convert. Only `userIds` is read by this operation; `resendAll` belongs to the invitation  operations and is ignored here.

// Change a user type
do {
    let response = try await PeopleUserTypeApi.updateUserType(type: type, updateMembersRequestDto: updateMembersRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

