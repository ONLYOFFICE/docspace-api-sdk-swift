# PeopleQuotaApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**resetUsersQuota**](PeopleQuotaApi.md#resetusersquota) | **PUT** /api/2.0/people/resetquota | Reset a user quota limit
[**updateUserQuota**](PeopleQuotaApi.md#updateuserquota) | **PUT** /api/2.0/people/userquota | Change a user quota limit


# **resetUsersQuota**
```swift
    open class func resetUsersQuota(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Resets the storage limit of the listed accounts to the portal default. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. On a hosted portal, the  tariff must include storage statistics. Otherwise the call returns 402. The call reads only `userIds` from the  body. It skips system accounts without an error. The call changes data. You can repeat it with the same body. It  returns the accounts with the portal default as their limit. The call deletes nothing and frees no space. To set  a limit for an account, use `PUT api/2.0/people/userquota`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-users-quota/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateMembersQuotaRequestDto** | [**UpdateMembersQuotaRequestDto**](UpdateMembersQuotaRequestDto.md) |  | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateMembersQuotaRequestDto = UpdateMembersQuotaRequestDto(userIds: [123], quota: UpdateMembersQuotaRequestDto_quota()) // UpdateMembersQuotaRequestDto |  (optional)

// Reset a user quota limit
do {
    let response = try await PeopleQuotaApi.resetUsersQuota(updateMembersQuotaRequestDto: updateMembersQuotaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateUserQuota**
```swift
    open class func updateUserQuota(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper
```

Sets a storage limit for each listed account, instead of the portal default. Pass `quota` as a whole number of  bytes. The value -1 means no limit, and -2 returns the account to the portal default. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  returns 400 if `quota` is not a whole number or is over the storage the tariff allows. On a standalone  installation, it also returns 400 for a value over the portal quota. The call changes data. You can repeat it  with the same body. It skips system accounts without an error. It returns the changed accounts. A limit deletes  nothing and frees no space. While user quotas are on, an account over its limit cannot add more files. To return  accounts to the portal default, use `PUT api/2.0/people/resetquota`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-user-quota/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateMembersQuotaRequestDto** | [**UpdateMembersQuotaRequestDto**](UpdateMembersQuotaRequestDto.md) |  | [optional] 

### Return type

[**EmployeeFullArrayWrapper**](EmployeeFullArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateMembersQuotaRequestDto = UpdateMembersQuotaRequestDto(userIds: [123], quota: UpdateMembersQuotaRequestDto_quota()) // UpdateMembersQuotaRequestDto |  (optional)

// Change a user quota limit
do {
    let response = try await PeopleQuotaApi.updateUserQuota(updateMembersQuotaRequestDto: updateMembersQuotaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

