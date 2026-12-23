# PeopleSearchApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getAccountsEntriesWithFilesShared**](PeopleSearchApi.md#getaccountsentrieswithfilesshared) | **GET** /api/2.0/accounts/file/{id}/search | Search accounts for a file
[**getAccountsEntriesWithFilesShared**](PeopleSearchApi.md#getaccountsentrieswithfilesshared-third-party-storage) | **GET** /api/2.0/accounts/file/{id}/search | Search accounts for a file (third-party storage)
[**getAccountsEntriesWithFoldersShared**](PeopleSearchApi.md#getaccountsentrieswithfoldersshared) | **GET** /api/2.0/accounts/folder/{id}/search | Search accounts for a folder
[**getAccountsEntriesWithFoldersShared**](PeopleSearchApi.md#getaccountsentrieswithfoldersshared-third-party-storage) | **GET** /api/2.0/accounts/folder/{id}/search | Search accounts for a folder (third-party storage)
[**getAccountsEntriesWithRoomsShared**](PeopleSearchApi.md#getaccountsentrieswithroomsshared) | **GET** /api/2.0/accounts/room/{id}/search | Search accounts for a room
[**getAccountsEntriesWithRoomsShared**](PeopleSearchApi.md#getaccountsentrieswithroomsshared-third-party-storage) | **GET** /api/2.0/accounts/room/{id}/search | Search accounts for a room (third-party storage)
[**getSearch**](PeopleSearchApi.md#getsearch) | **GET** /api/2.0/people/@search/{query} | Search users
[**getSimpleByFilter**](PeopleSearchApi.md#getsimplebyfilter) | **GET** /api/2.0/people/simple/filter | Filter users in brief
[**getUsersWithFilesShared**](PeopleSearchApi.md#getuserswithfilesshared) | **GET** /api/2.0/people/file/{id} | Search users for a file
[**getUsersWithFilesShared**](PeopleSearchApi.md#getuserswithfilesshared-third-party-storage) | **GET** /api/2.0/people/file/{id} | Search users for a file (third-party storage)
[**getUsersWithFoldersShared**](PeopleSearchApi.md#getuserswithfoldersshared) | **GET** /api/2.0/people/folder/{id} | Search users for a folder
[**getUsersWithFoldersShared**](PeopleSearchApi.md#getuserswithfoldersshared-third-party-storage) | **GET** /api/2.0/people/folder/{id} | Search users for a folder (third-party storage)
[**getUsersWithRoomShared**](PeopleSearchApi.md#getuserswithroomshared) | **GET** /api/2.0/people/room/{id} | Search users for a room
[**getUsersWithRoomShared**](PeopleSearchApi.md#getuserswithroomshared-third-party-storage) | **GET** /api/2.0/people/room/{id} | Search users for a room (third-party storage)
[**searchUsersByExtendedFilter**](PeopleSearchApi.md#searchusersbyextendedfilter) | **GET** /api/2.0/people/filter | Filter users in detail
[**searchUsersByQuery**](PeopleSearchApi.md#searchusersbyquery) | **GET** /api/2.0/people/search | Search users by query
[**searchUsersByStatus**](PeopleSearchApi.md#searchusersbystatus) | **GET** /api/2.0/people/status/{status}/search | Search users by status filter


# **getAccountsEntriesWithFilesShared**
```swift
    open class func getAccountsEntriesWithFilesShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the file. Requires the right  to change the access of the file. Other callers get 403. If no file has the ID, the call returns 404. The call is  read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches users by first  name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user must match every  term between spaces. With `filterSeparator`, a user may match any one term. Groups always match the whole text,  and they include the system group Everyone. The call returns groups first, sorted by name, and then users. The  `count` and `startIndex` parameters page over both together, and the total counts both. The `excludeShared` flag  keeps only accounts without access and wins over `includeShared`. The `includeShared` flag filters only users, so  groups without access still appear. Groups ignore the user filters, such as `employeeStatus`, `area`, and  `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related to them. With `area` set to  `All`, they also see guests with access. The `shared` field is also true for the owner and for an account with a  record that denies access. A user or a guest can call it for their own file. They find only the group Everyone and  the accounts they work with. These are the owners and members of their rooms, directly or through a group.  Accounts with their own record that gives access also count. A record on a parent folder counts too. For another  account, they get only the id, names, email, avatars, type flags, status, and `shared`. Only a DocSpace admin can  filter by the `inviterId` of another account. For other callers, the call ignores such an `inviterId`. If `count`  is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-files-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a file
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithFilesShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountsEntriesWithFilesShared** (third-party storage)
```swift
    open class func getAccountsEntriesWithFilesShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the file. Requires the right  to change the access of the file. Other callers get 403. If no file has the ID, the call returns 404. The call is  read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches users by first  name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user must match every  term between spaces. With `filterSeparator`, a user may match any one term. Groups always match the whole text,  and they include the system group Everyone. The call returns groups first, sorted by name, and then users. The  `count` and `startIndex` parameters page over both together, and the total counts both. The `excludeShared` flag  keeps only accounts without access and wins over `includeShared`. The `includeShared` flag filters only users, so  groups without access still appear. Groups ignore the user filters, such as `employeeStatus`, `area`, and  `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related to them. With `area` set to  `All`, they also see guests with access. The `shared` field is also true for the owner and for an account with a  record that denies access. A user or a guest can call it for their own file. They find only the group Everyone and  the accounts they work with. These are the owners and members of their rooms, directly or through a group.  Accounts with their own record that gives access also count. A record on a parent folder counts too. For another  account, they get only the id, names, email, avatars, type flags, status, and `shared`. Only a DocSpace admin can  filter by the `inviterId` of another account. For other callers, the call ignores such an `inviterId`. If `count`  is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-files-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a file (third-party storage)
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithFilesShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountsEntriesWithFoldersShared**
```swift
    open class func getAccountsEntriesWithFoldersShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the folder. Requires the  right to change the access of the folder. Other callers get 403. If no folder has the ID, the call returns 404.  The call is read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches  users by first name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user  must match every term between spaces. With `filterSeparator`, a user may match any one term. Groups always match  the whole text, and they include the system group Everyone. The call returns groups first, sorted by name, and  then users. The `count` and `startIndex` parameters page over both together, and the total counts both. The  `excludeShared` flag keeps only accounts without access and wins over `includeShared`. The `includeShared` flag  filters only users, so groups without access still appear. Groups ignore the user filters, such as  `employeeStatus`, `area`, and `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related  to them. With `area` set to `All`, they also see guests with access. The `shared` field is also true for the owner  and for an account with a record that denies access. A user or a guest can call it for their own folder. They find  only the group Everyone and the accounts they work with. These are the owners and members of their rooms, directly  or through a group. Accounts with their own record that gives access also count. A record on a parent folder  counts too. For another account, they get only the id, names, email, avatars, type flags, status, and `shared`.  Only a DocSpace admin can filter by the `inviterId` of another account. For other callers, the call ignores such  an `inviterId`. If `count` is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-folders-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a folder
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithFoldersShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountsEntriesWithFoldersShared** (third-party storage)
```swift
    open class func getAccountsEntriesWithFoldersShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the folder. Requires the  right to change the access of the folder. Other callers get 403. If no folder has the ID, the call returns 404.  The call is read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches  users by first name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user  must match every term between spaces. With `filterSeparator`, a user may match any one term. Groups always match  the whole text, and they include the system group Everyone. The call returns groups first, sorted by name, and  then users. The `count` and `startIndex` parameters page over both together, and the total counts both. The  `excludeShared` flag keeps only accounts without access and wins over `includeShared`. The `includeShared` flag  filters only users, so groups without access still appear. Groups ignore the user filters, such as  `employeeStatus`, `area`, and `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related  to them. With `area` set to `All`, they also see guests with access. The `shared` field is also true for the owner  and for an account with a record that denies access. A user or a guest can call it for their own folder. They find  only the group Everyone and the accounts they work with. These are the owners and members of their rooms, directly  or through a group. Accounts with their own record that gives access also count. A record on a parent folder  counts too. For another account, they get only the id, names, email, avatars, type flags, status, and `shared`.  Only a DocSpace admin can filter by the `inviterId` of another account. For other callers, the call ignores such  an `inviterId`. If `count` is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-folders-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a folder (third-party storage)
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithFoldersShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountsEntriesWithRoomsShared**
```swift
    open class func getAccountsEntriesWithRoomsShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the room. Requires the right  to change the access of the room. Other callers get 403. If no room has the ID, the call returns 404. The call is  read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches users by first  name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user must match every  term between spaces. With `filterSeparator`, a user may match any one term. Groups always match the whole text,  and they include the system group Everyone. The call returns groups first, sorted by name, and then users. The  `count` and `startIndex` parameters page over both together, and the total counts both. The `excludeShared` flag  keeps only accounts without access and wins over `includeShared`. The `includeShared` flag filters only users, so  groups without access still appear. Groups ignore the user filters, such as `employeeStatus`, `area`, and  `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related to them. With `area` set to  `All`, they also see guests with access. The `shared` field is also true for the owner and for an account with a  record that denies access. Only a DocSpace admin can filter by the `inviterId` of another account. For other  callers, the call ignores such an `inviterId`. If `count` is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-rooms-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a room
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithRoomsShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAccountsEntriesWithRoomsShared** (third-party storage)
```swift
    open class func getAccountsEntriesWithRoomsShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountEntryArrayWrapper
```

Returns the users and groups that match a search, with whether each one has access to the room. Requires the right  to change the access of the room. Other callers get 403. If no room has the ID, the call returns 404. The call is  read-only. If `filterValue` is empty, it returns an empty list and a total of 0. The call matches users by first  name, last name, or email, and groups by name, ignoring case. Without `filterSeparator`, a user must match every  term between spaces. With `filterSeparator`, a user may match any one term. Groups always match the whole text,  and they include the system group Everyone. The call returns groups first, sorted by name, and then users. The  `count` and `startIndex` parameters page over both together, and the total counts both. The `excludeShared` flag  keeps only accounts without access and wins over `includeShared`. The `includeShared` flag filters only users, so  groups without access still appear. Groups ignore the user filters, such as `employeeStatus`, `area`, and  `employeeTypes`. A caller who is not a DocSpace admin sees only the guests related to them. With `area` set to  `All`, they also see guests with access. The `shared` field is also true for the owner and for an account with a  record that denies access. Only a DocSpace admin can filter by the `inviterId` of another account. For other  callers, the call ignores such an `inviterId`. If `count` is out of range, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-accounts-entries-with-rooms-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. | [optional] 

### Return type

[**AccountEntryArrayWrapper**](AccountEntryArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file whose access the search is run against, taken from the route. It is an  integer for an entry stored in DocSpace and a provider-specific string for an entry in a connected  third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the users in the given account state: `Active` for a working account, `Terminated` for a disabled  one and `Pending` for one that has not accepted its invitation yet. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the users whose activation is in the given state: `NotActivated` for an account that has never  been activated, `Activated` for one that completed the activation, `Pending` for one whose invitation is  still open, and `AutoGenerated` for an account created by the portal itself. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when adding new  members. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when  `excludeShared` is also set. (optional)
let invitedByMe = false // Bool | Keeps only the users invited by the caller when true, and only the users invited by somebody else when false.  Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the users invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the users of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page, counting groups and users together. It defaults to 100, which is also the largest value  the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts, counted over the groups and users together. It defaults  to 0, and the total number of matches is reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to search for, matched case-insensitively against the first name, the last name and the email. It is  required in practice: while it is empty the search returns nothing at all rather than every account. (optional)

// Search accounts for a room (third-party storage)
do {
    let response = try await PeopleSearchApi.getAccountsEntriesWithRoomsShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSearch**
```swift
    open class func getSearch(query: String, filterBy: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Searches the active accounts of the portal by the term in the path. Requires a DocSpace admin. Other callers get  403, including a room admin. The call skips pending and disabled accounts. The call is read-only. It returns all  matches with full profiles, without paging or a total. With `filterBy` set to `group`, `filterValue` is a group  ID. The call then keeps only the members of that group. If it is not a group ID, the call returns 400. To  search in all states, use `GET api/2.0/people/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-search/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | **String** | The term to look for, taken from the route. Only accounts with the `Active` status are searched. | 
 **filterBy** | **String** | The only recognised value is `group`, which turns `filterValue` into a group ID and keeps only the members of  that group. Any other value, and omitting the field, applies no group filter. | [optional] 
 **filterValue** | **String** | The group ID to keep the members of, used only when `filterBy` is `group`. It has to be a valid identifier -  a group name is not accepted. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let query = "query_example" // String | The term to look for, taken from the route. Only accounts with the `Active` status are searched.
let filterBy = "filterBy_example" // String | The only recognised value is `group`, which turns `filterValue` into a group ID and keeps only the members of  that group. Any other value, and omitting the field, applies no group filter. (optional)
let filterValue = "filterValue_example" // String | The group ID to keep the members of, used only when `filterBy` is `group`. It has to be a valid identifier -  a group name is not accepted. (optional)

// Search users
do {
    let response = try await PeopleSearchApi.getSearch(query: query, filterBy: filterBy, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSimpleByFilter**
```swift
    open class func getSimpleByFilter(employeeStatus: EmployeeStatus? = nil, groupId: UUID? = nil, activationStatus: EmployeeActivationStatus? = nil, employeeType: EmployeeType? = nil, employeeTypes: [EmployeeTypes_getSimpleByFilter]? = nil, isAdministrator: Bool? = nil, payments: Payments? = nil, accountLoginType: AccountLoginType? = nil, quotaFilter: QuotaFilter? = nil, withoutGroup: Bool? = nil, excludeGroup: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterSeparator: String? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeArrayWrapper
```

Returns a page of the accounts that match all the given filters, with short profiles. Requires a room admin, a  DocSpace admin, or an admin of the People module. Other callers get 403. A DocSpace admin sees more accounts  than a room admin. The call is read-only. The response has the total number of matches. If `count` is out of  range, the call returns 400. If both are set, `employeeType` wins over `employeeTypes`. With `withoutGroup`, the  call ignores `groupId`. The `area` filter cancels the type filters that contradict it. For full profiles with  the same filters, use `GET api/2.0/people/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-simple-by-filter/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **groupId** | **UUID** | Keeps only the members of this group, or excludes them when `excludeGroup` is true. It is ignored when  `withoutGroup` is set. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **employeeType** | [**EmployeeType**](.md) | Keeps only the accounts of this single type: `DocSpaceAdmin`, `RoomAdmin`, `User` or `Guest`. When it is  sent it wins over `employeeTypes`, and a type that contradicts `area` is dropped. | [optional] 
 **employeeTypes** | [**[Int]**](Int.md) | Keeps the accounts of any of the listed types, combined as alternatives. It is ignored when `employeeType`  is also sent. | [optional] 
 **isAdministrator** | **Bool** | Set it to true to keep only the DocSpace administrators and the module administrators. Setting it to false  is the same as omitting it and does not exclude administrators. | [optional] 
 **payments** | [**Payments**](.md) | Keeps only the accounts that take a paid seat when `Paid`, or only the guests and members that do not when  `Free`. Omit it to search both. | [optional] 
 **accountLoginType** | [**AccountLoginType**](.md) | Keeps only the accounts that sign in this way: `SSO`, `LDAP`, or `Standart` for an ordinary portal  password. Omit it to search all of them. | [optional] 
 **quotaFilter** | [**QuotaFilter**](.md) | Keeps only the accounts whose storage quota is the portal default when `Default`, or set individually when  `Custom`. `All`, which is the same as omitting the field, searches both. | [optional] 
 **withoutGroup** | **Bool** | Set it to true to keep only the accounts that belong to no group at all, which makes `groupId` and  `excludeGroup` irrelevant. | [optional] 
 **excludeGroup** | **Bool** | Inverts `groupId`: with true the members of that group are left out instead of being the only ones kept. It  has no effect without `groupId`. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only. It also cancels the type filters that contradict  it. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **sortBy** | **String** | What to order the accounts by, compared without regard to case: `FirstName`, `LastName`, `DisplayName`,  `Type`, `Email`, `Department`, `UsedSpace`, `CreatedBy` or `RegistrationDate`. | [optional] 
 **sortOrder** | [**SortOrder**](.md) | The direction of the ordering: `Ascending`, which is the default, or `Descending`. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split  the value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to apply  no text filter at all. | [optional] 
 **fields** | **String** | A comma-separated list of the response fields to return. | [optional]

### Return type

[**EmployeeArrayWrapper**](EmployeeArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let groupId = 987 // UUID | Keeps only the members of this group, or excludes them when `excludeGroup` is true. It is ignored when  `withoutGroup` is set. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let employeeType = EmployeeType() // EmployeeType | Keeps only the accounts of this single type: `DocSpaceAdmin`, `RoomAdmin`, `User` or `Guest`. When it is  sent it wins over `employeeTypes`, and a type that contradicts `area` is dropped. (optional)
let employeeTypes = [123] // [Int] | Keeps the accounts of any of the listed types, combined as alternatives. It is ignored when `employeeType`  is also sent. (optional)
let isAdministrator = false // Bool | Set it to true to keep only the DocSpace administrators and the module administrators. Setting it to false  is the same as omitting it and does not exclude administrators. (optional)
let payments = Payments() // Payments | Keeps only the accounts that take a paid seat when `Paid`, or only the guests and members that do not when  `Free`. Omit it to search both. (optional)
let accountLoginType = AccountLoginType() // AccountLoginType | Keeps only the accounts that sign in this way: `SSO`, `LDAP`, or `Standart` for an ordinary portal  password. Omit it to search all of them. (optional)
let quotaFilter = QuotaFilter() // QuotaFilter | Keeps only the accounts whose storage quota is the portal default when `Default`, or set individually when  `Custom`. `All`, which is the same as omitting the field, searches both. (optional)
let withoutGroup = false // Bool | Set it to true to keep only the accounts that belong to no group at all, which makes `groupId` and  `excludeGroup` irrelevant. (optional)
let excludeGroup = false // Bool | Inverts `groupId`: with true the members of that group are left out instead of being the only ones kept. It  has no effect without `groupId`. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only. It also cancels the type filters that contradict  it. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let sortBy = "sortBy_example" // String | What to order the accounts by, compared without regard to case: `FirstName`, `LastName`, `DisplayName`,  `Type`, `Email`, `Department`, `UsedSpace`, `CreatedBy` or `RegistrationDate`. (optional)
let sortOrder = SortOrder() // SortOrder | The direction of the ordering: `Ascending`, which is the default, or `Descending`. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split  the value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to apply  no text filter at all. (optional)

// Filter users in brief
do {
    let response = try await PeopleSearchApi.getSimpleByFilter(employeeStatus: employeeStatus, groupId: groupId, activationStatus: activationStatus, employeeType: employeeType, employeeTypes: employeeTypes, isAdministrator: isAdministrator, payments: payments, accountLoginType: accountLoginType, quotaFilter: quotaFilter, withoutGroup: withoutGroup, excludeGroup: excludeGroup, invitedByMe: invitedByMe, inviterId: inviterId, area: area, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithFilesShared**
```swift
    open class func getUsersWithFilesShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the file. Any signed-in user  with read access to the file can call it, except a guest. Other callers get 403. If no file has the ID, the call  returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the other  filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it returns  only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each profile  shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it, and  `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With `area`  set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an account  with a record that denies access. Only a caller with the right to change the access learns who has access. For  other callers, `shared` is always false, and `includeShared` returns an empty list with a total of 0. For them,  `excludeShared` removes no account. A user sees only the accounts they work with. These are the owners and members  of the user's rooms, directly or through a group. If the user learns who has access, accounts with their own  record that gives access also count. A record on a parent folder counts too. For another account, a user gets only  the id, names, email, avatars, type flags, status, and `shared`. Only a DocSpace admin can filter by the  `inviterId` of another account. For other callers, the call ignores such an `inviterId`. If `count` is out of  range, the call returns 400. To search users and groups together, use `GET api/2.0/accounts/file/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-files-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a file
do {
    let response = try await PeopleSearchApi.getUsersWithFilesShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithFilesShared** (third-party storage)
```swift
    open class func getUsersWithFilesShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the file. Any signed-in user  with read access to the file can call it, except a guest. Other callers get 403. If no file has the ID, the call  returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the other  filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it returns  only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each profile  shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it, and  `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With `area`  set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an account  with a record that denies access. Only a caller with the right to change the access learns who has access. For  other callers, `shared` is always false, and `includeShared` returns an empty list with a total of 0. For them,  `excludeShared` removes no account. A user sees only the accounts they work with. These are the owners and members  of the user's rooms, directly or through a group. If the user learns who has access, accounts with their own  record that gives access also count. A record on a parent folder counts too. For another account, a user gets only  the id, names, email, avatars, type flags, status, and `shared`. Only a DocSpace admin can filter by the  `inviterId` of another account. For other callers, the call ignores such an `inviterId`. If `count` is out of  range, the call returns 400. To search users and groups together, use `GET api/2.0/accounts/file/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-files-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a file (third-party storage)
do {
    let response = try await PeopleSearchApi.getUsersWithFilesShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithFoldersShared**
```swift
    open class func getUsersWithFoldersShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the folder. Any signed-in  user with read access to the folder can call it, except a guest. Other callers get 403. If no folder has the ID,  the call returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the  other filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it  returns only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each  profile shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it,  and `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With  `area` set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an  account with a record that denies access. Only a caller with the right to change the access learns who has access.  A member of a room also learns it if the folder is that room. For other callers, `shared` is always false, and  `includeShared` returns an empty list with a total of 0. For them, `excludeShared` removes no account. A user sees  only the accounts they work with. These are the owners and members of the user's rooms, directly or through a  group. If the user learns who has access, accounts with their own record that gives access also count. A record on  a parent folder counts too. For another account, a user gets only the id, names, email, avatars, type flags,  status, and `shared`. Only a DocSpace admin can filter by the `inviterId` of another account. For other callers,  the call ignores such an `inviterId`. If `count` is out of range, the call returns 400. To search users and groups  together, use `GET api/2.0/accounts/folder/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-folders-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a folder
do {
    let response = try await PeopleSearchApi.getUsersWithFoldersShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithFoldersShared** (third-party storage)
```swift
    open class func getUsersWithFoldersShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the folder. Any signed-in  user with read access to the folder can call it, except a guest. Other callers get 403. If no folder has the ID,  the call returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the  other filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it  returns only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each  profile shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it,  and `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With  `area` set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an  account with a record that denies access. Only a caller with the right to change the access learns who has access.  A member of a room also learns it if the folder is that room. For other callers, `shared` is always false, and  `includeShared` returns an empty list with a total of 0. For them, `excludeShared` removes no account. A user sees  only the accounts they work with. These are the owners and members of the user's rooms, directly or through a  group. If the user learns who has access, accounts with their own record that gives access also count. A record on  a parent folder counts too. For another account, a user gets only the id, names, email, avatars, type flags,  status, and `shared`. Only a DocSpace admin can filter by the `inviterId` of another account. For other callers,  the call ignores such an `inviterId`. If `count` is out of range, the call returns 400. To search users and groups  together, use `GET api/2.0/accounts/folder/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-folders-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a folder (third-party storage)
do {
    let response = try await PeopleSearchApi.getUsersWithFoldersShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithRoomShared**
```swift
    open class func getUsersWithRoomShared(id: Int, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the room. Any signed-in user  with read access to the room can call it, except a guest. Other callers get 403. If no room has the ID, the call  returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the other  filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it returns  only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each profile  shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it, and  `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With `area`  set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an account  with a record that denies access. A user sees only the accounts they work with. These are the owners and members  of the user's rooms, directly or through a group. Accounts with their own record on the room that gives access  also count. For another account, a user gets only the id, names, email, avatars, type flags, status, and `shared`.  Only a DocSpace admin can filter by the `inviterId` of another account. For other callers, the call ignores such  an `inviterId`. If `count` is out of range, the call returns 400. To search users and groups together, use `GET  api/2.0/accounts/room/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-room-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = 987 // Int | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a room
do {
    let response = try await PeopleSearchApi.getUsersWithRoomShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getUsersWithRoomShared** (third-party storage)
```swift
    open class func getUsersWithRoomShared(id: String, employeeStatus: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, excludeShared: Bool? = nil, includeShared: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, employeeTypes: [EmployeeType]? = nil, count: Int? = nil, startIndex: Int? = nil, filterSeparator: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns the portal accounts that match a search, with whether each one has access to the room. Any signed-in user  with read access to the room can call it, except a guest. Other callers get 403. If no room has the ID, the call  returns 404. The call is read-only. If `filterValue` is empty, it returns every account that matches the other  filters. With `excludeShared`, the call returns only accounts without access. With `includeShared`, it returns  only accounts with access. If both are set, `excludeShared` wins. Without them, the `shared` field of each profile  shows the access. The call does not sort the list. The `count` and `startIndex` parameters page over it, and  `total` counts all matches. A caller who is not a DocSpace admin sees only the guests related to them. With `area`  set to `All`, they also see guests with access. The `shared` field is also true for the owner and for an account  with a record that denies access. A user sees only the accounts they work with. These are the owners and members  of the user's rooms, directly or through a group. Accounts with their own record on the room that gives access  also count. For another account, a user gets only the id, names, email, avatars, type flags, status, and `shared`.  Only a DocSpace admin can filter by the `inviterId` of another account. For other callers, the call ignores such  an `inviterId`. If `count` is out of range, the call returns 400. To search users and groups together, use `GET  api/2.0/accounts/room/{id}/search`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-users-with-room-shared/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage. | 
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **excludeShared** | **Bool** | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. | [optional] 
 **includeShared** | **Bool** | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. | [optional] 
 **employeeTypes** | [**[EmployeeType]**](EmployeeType.md) | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let id = "id_example" // String | The ID of the room, folder or file the search is run against, taken from the route. It is an integer for an  entry stored in DocSpace and a provider-specific string for an entry in a connected third-party storage.
let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let excludeShared = false // Bool | Keeps only the accounts that have no access record on the entry yet, which is the set to offer when granting  access. It takes precedence over `includeShared`, and every returned entry has `shared` set to false. (optional)
let includeShared = false // Bool | Keeps only the accounts that already have an access record on the entry, a denying one included, which is the set to offer when changing or  revoking access. Every returned entry has `shared` set to true, and the flag is ignored when `excludeShared`  is also set. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only - and for a caller who is not a DocSpace  administrator, only the guests that caller is related to. (optional)
let employeeTypes = [EmployeeType()] // [EmployeeType] | Keeps only the accounts of the listed types, combined as alternatives. An empty list, which is the default,  searches every type. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split the  value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to get  every account the caller may offer access to. (optional)

// Search users for a room (third-party storage)
do {
    let response = try await PeopleSearchApi.getUsersWithRoomShared(id: id, employeeStatus: employeeStatus, activationStatus: activationStatus, excludeShared: excludeShared, includeShared: includeShared, invitedByMe: invitedByMe, inviterId: inviterId, area: area, employeeTypes: employeeTypes, count: count, startIndex: startIndex, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchUsersByExtendedFilter**
```swift
    open class func searchUsersByExtendedFilter(employeeStatus: EmployeeStatus? = nil, groupId: UUID? = nil, activationStatus: EmployeeActivationStatus? = nil, employeeType: EmployeeType? = nil, employeeTypes: [EmployeeTypes_searchUsersByExtendedFilter]? = nil, isAdministrator: Bool? = nil, payments: Payments? = nil, accountLoginType: AccountLoginType? = nil, quotaFilter: QuotaFilter? = nil, withoutGroup: Bool? = nil, excludeGroup: Bool? = nil, invitedByMe: Bool? = nil, inviterId: UUID? = nil, area: AccountSearchArea? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterSeparator: String? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Returns a page of the accounts that match all the given filters, with full profiles. Requires a room admin, a  DocSpace admin, or an admin of the People module. Other callers get 403. A DocSpace admin sees more accounts  than a room admin. The call is read-only and works on an unpaid portal. The response has the total number of  matches. If `count` is out of range, the call returns 400. If both are set, `employeeType` wins over  `employeeTypes`. With `withoutGroup`, the call ignores `groupId`. The `area` filter cancels the type filters  that contradict it. For short profiles with the same filters, use `GET api/2.0/people/simple/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/search-users-by-extended-filter/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **employeeStatus** | [**EmployeeStatus**](.md) | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. | [optional] 
 **groupId** | **UUID** | Keeps only the members of this group, or excludes them when `excludeGroup` is true. It is ignored when  `withoutGroup` is set. | [optional] 
 **activationStatus** | [**EmployeeActivationStatus**](.md) | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. | [optional] 
 **employeeType** | [**EmployeeType**](.md) | Keeps only the accounts of this single type: `DocSpaceAdmin`, `RoomAdmin`, `User` or `Guest`. When it is  sent it wins over `employeeTypes`, and a type that contradicts `area` is dropped. | [optional] 
 **employeeTypes** | [**[Int]**](Int.md) | Keeps the accounts of any of the listed types, combined as alternatives. It is ignored when `employeeType`  is also sent. | [optional] 
 **isAdministrator** | **Bool** | Set it to true to keep only the DocSpace administrators and the module administrators. Setting it to false  is the same as omitting it and does not exclude administrators. | [optional] 
 **payments** | [**Payments**](.md) | Keeps only the accounts that take a paid seat when `Paid`, or only the guests and members that do not when  `Free`. Omit it to search both. | [optional] 
 **accountLoginType** | [**AccountLoginType**](.md) | Keeps only the accounts that sign in this way: `SSO`, `LDAP`, or `Standart` for an ordinary portal  password. Omit it to search all of them. | [optional] 
 **quotaFilter** | [**QuotaFilter**](.md) | Keeps only the accounts whose storage quota is the portal default when `Default`, or set individually when  `Custom`. `All`, which is the same as omitting the field, searches both. | [optional] 
 **withoutGroup** | **Bool** | Set it to true to keep only the accounts that belong to no group at all, which makes `groupId` and  `excludeGroup` irrelevant. | [optional] 
 **excludeGroup** | **Bool** | Inverts `groupId`: with true the members of that group are left out instead of being the only ones kept. It  has no effect without `groupId`. | [optional] 
 **invitedByMe** | **Bool** | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. | [optional] 
 **inviterId** | **UUID** | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. | [optional] 
 **area** | [**AccountSearchArea**](.md) | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only. It also cancels the type filters that contradict  it. | [optional] 
 **count** | **Int** | The size of the page. It defaults to 100, which is also the largest value the operation accepts. | [optional] 
 **startIndex** | **Int** | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. | [optional] 
 **sortBy** | **String** | What to order the accounts by, compared without regard to case: `FirstName`, `LastName`, `DisplayName`,  `Type`, `Email`, `Department`, `UsedSpace`, `CreatedBy` or `RegistrationDate`. | [optional] 
 **sortOrder** | [**SortOrder**](.md) | The direction of the ordering: `Ascending`, which is the default, or `Descending`. | [optional] 
 **filterSeparator** | **String** | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split  the value on spaces instead, in which case every term has to match. | [optional] 
 **filterValue** | **String** | The text to match against the first name, the last name and the email, case-insensitively. Omit it to apply  no text filter at all. | [optional] 
 **fields** | **String** | A comma-separated list of the response fields to return. | [optional]

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let employeeStatus = EmployeeStatus() // EmployeeStatus | Keeps only the accounts in the given state: `Active` for working accounts, `Terminated` for disabled ones  and `Pending` for open invitations. Omit it to search every state. (optional)
let groupId = 987 // UUID | Keeps only the members of this group, or excludes them when `excludeGroup` is true. It is ignored when  `withoutGroup` is set. (optional)
let activationStatus = EmployeeActivationStatus() // EmployeeActivationStatus | Keeps only the accounts whose activation is in the given state: `NotActivated`, `Activated`, `Pending` or  `AutoGenerated`. Omit it to search every state. (optional)
let employeeType = EmployeeType() // EmployeeType | Keeps only the accounts of this single type: `DocSpaceAdmin`, `RoomAdmin`, `User` or `Guest`. When it is  sent it wins over `employeeTypes`, and a type that contradicts `area` is dropped. (optional)
let employeeTypes = [123] // [Int] | Keeps the accounts of any of the listed types, combined as alternatives. It is ignored when `employeeType`  is also sent. (optional)
let isAdministrator = false // Bool | Set it to true to keep only the DocSpace administrators and the module administrators. Setting it to false  is the same as omitting it and does not exclude administrators. (optional)
let payments = Payments() // Payments | Keeps only the accounts that take a paid seat when `Paid`, or only the guests and members that do not when  `Free`. Omit it to search both. (optional)
let accountLoginType = AccountLoginType() // AccountLoginType | Keeps only the accounts that sign in this way: `SSO`, `LDAP`, or `Standart` for an ordinary portal  password. Omit it to search all of them. (optional)
let quotaFilter = QuotaFilter() // QuotaFilter | Keeps only the accounts whose storage quota is the portal default when `Default`, or set individually when  `Custom`. `All`, which is the same as omitting the field, searches both. (optional)
let withoutGroup = false // Bool | Set it to true to keep only the accounts that belong to no group at all, which makes `groupId` and  `excludeGroup` irrelevant. (optional)
let excludeGroup = false // Bool | Inverts `groupId`: with true the members of that group are left out instead of being the only ones kept. It  has no effect without `groupId`. (optional)
let invitedByMe = false // Bool | Keeps only the accounts invited by the caller when true, and only those invited by somebody else when  false. Omit it to search regardless of who sent the invitation. (optional)
let inviterId = 987 // UUID | Keeps only the accounts invited by the account with this ID. Omit it to search regardless of who sent the  invitation. (optional)
let area = AccountSearchArea() // AccountSearchArea | The part of the portal to search in: `All`, the default, searches members and guests together, `People`  leaves the guests out, and `Guests` returns guests only. It also cancels the type filters that contradict  it. (optional)
let count = 987 // Int | The size of the page. It defaults to 100, which is also the largest value the operation accepts. (optional)
let startIndex = 987 // Int | The number of matches to skip before the page starts. It defaults to 0, and the total number of matches is  reported in the total count of the response. (optional)
let sortBy = "sortBy_example" // String | What to order the accounts by, compared without regard to case: `FirstName`, `LastName`, `DisplayName`,  `Type`, `Email`, `Department`, `UsedSpace`, `CreatedBy` or `RegistrationDate`. (optional)
let sortOrder = SortOrder() // SortOrder | The direction of the ordering: `Ascending`, which is the default, or `Descending`. (optional)
let filterSeparator = "filterSeparator_example" // String | The character that splits `filterValue` into several terms, of which any one may match. Omit it to split  the value on spaces instead, in which case every term has to match. (optional)
let filterValue = "filterValue_example" // String | The text to match against the first name, the last name and the email, case-insensitively. Omit it to apply  no text filter at all. (optional)

// Filter users in detail
do {
    let response = try await PeopleSearchApi.searchUsersByExtendedFilter(employeeStatus: employeeStatus, groupId: groupId, activationStatus: activationStatus, employeeType: employeeType, employeeTypes: employeeTypes, isAdministrator: isAdministrator, payments: payments, accountLoginType: accountLoginType, quotaFilter: quotaFilter, withoutGroup: withoutGroup, excludeGroup: excludeGroup, invitedByMe: invitedByMe, inviterId: inviterId, area: area, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterSeparator: filterSeparator, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchUsersByQuery**
```swift
    open class func searchUsersByQuery(query: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Searches the active accounts of the portal by the term in `query`. Requires a DocSpace admin. Other callers get  403, including a room admin. The call skips pending and disabled accounts. The call is read-only. It returns all  matches with full profiles, without paging or a total. It has no group filter. To filter by group, use  `GET api/2.0/people/@search/{query}`. To search in all states, use `GET api/2.0/people/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/search-users-by-query/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **query** | **String** | The term to look for. Only accounts with the `Active` status are searched, and this is the only parameter the  operation reads. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let query = "query_example" // String | The term to look for. Only accounts with the `Active` status are searched, and this is the only parameter the  operation reads. (optional)

// Search users by query
do {
    let response = try await PeopleSearchApi.searchUsersByQuery(query: query)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchUsersByStatus**
```swift
    open class func searchUsersByStatus(status: EmployeeStatus, query: String? = nil, filterBy: String? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Searches the accounts with the status from the route. The term in `query` must be in the name, user name, email,  or contacts. Requires a DocSpace admin. Other callers get 403, including a room admin. The call is read-only. It  matches the term as a substring and ignores case. If `query` is missing, the call returns 400. With `filterBy`  set to `group`, `filterValue` is a group ID. The call then keeps only the members of that group. If it is not a  group ID, the call returns 400. The list has no paging, no total, and no fixed order. For a page with a total,  use `GET api/2.0/people/filter`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/search-users-by-status/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**EmployeeStatus**](.md) | The account state to search in, taken from the route: `Active` for working accounts, `Terminated` for  disabled ones, `Pending` for open invitations, or `All` for every state. | 
 **query** | **String** | The term to look for, matched as a case-insensitive substring of the first name, the last name, the user  name, the email and the contacts. It is required in practice, because the search cannot run without it. | [optional] 
 **filterBy** | **String** | The only recognised value is `group`, which turns `filterValue` into a group ID and keeps only the members of  that group. Any other value, and omitting the field, applies no group filter. | [optional] 
 **filterValue** | **String** | The group ID to keep the members of, used only when `filterBy` is `group`. It has to be a valid identifier -  a group name is not accepted. | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let status = EmployeeStatus() // EmployeeStatus | The account state to search in, taken from the route: `Active` for working accounts, `Terminated` for  disabled ones, `Pending` for open invitations, or `All` for every state.
let query = "query_example" // String | The term to look for, matched as a case-insensitive substring of the first name, the last name, the user  name, the email and the contacts. It is required in practice, because the search cannot run without it. (optional)
let filterBy = "filterBy_example" // String | The only recognised value is `group`, which turns `filterValue` into a group ID and keeps only the members of  that group. Any other value, and omitting the field, applies no group filter. (optional)
let filterValue = "filterValue_example" // String | The group ID to keep the members of, used only when `filterBy` is `group`. It has to be a valid identifier -  a group name is not accepted. (optional)

// Search users by status filter
do {
    let response = try await PeopleSearchApi.searchUsersByStatus(status: status, query: query, filterBy: filterBy, filterValue: filterValue)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

