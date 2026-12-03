# PeopleEmailApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**changeUserEmail**](PeopleEmailApi.md#changeuseremail) | **PUT** /api/2.0/people/{userId}/email | Change a user email
[**sendEmailChangeInstructions**](PeopleEmailApi.md#sendemailchangeinstructions) | **POST** /api/2.0/people/email | Send instructions to change email


# **changeUserEmail**
```swift
    open class func changeUserEmail(userId: UUID, changeEmailRequest: ChangeEmailRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullWrapper
```

Sets a new email address for an account. This is the last step of an email change. Sign the request with the  confirmation token from the emailed link. An expired token, or the token of an earlier link, returns 401. The  account must be `Active`. Otherwise the call returns 403. Only the portal owner can change the address of the portal owner. If no account  has the ID, the call returns 404. Pass the address in `email`, or encrypted in `encEmail` as the link has it.  The call returns 400 if the address is empty or malformed. The call changes data. You can repeat it with the  same body and token. It saves a new address in lowercase and marks the account `Activated`. An address equal to  the current one changes nothing. To send the link, use `POST api/2.0/people/email`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-user-email/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the account whose address is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active. | 
 **changeEmailRequest** | [**ChangeEmailRequest**](ChangeEmailRequest.md) | The new address, in plain text or in the encrypted form the confirmation link carries. | 

### Return type

[**EmployeeFullWrapper**](EmployeeFullWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the account whose address is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active.
let changeEmailRequest = ChangeEmailRequest(email: "email_example", encEmail: "encEmail_example") // ChangeEmailRequest | The new address, in plain text or in the encrypted form the confirmation link carries.

// Change a user email
do {
    let response = try await PeopleEmailApi.changeUserEmail(userId: userId, changeEmailRequest: changeEmailRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendEmailChangeInstructions**
```swift
    open class func sendEmailChangeInstructions(updateMemberRequestDto: UpdateMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Changes the email address of an account, or sends a link that confirms the change. If the caller is not a  DocSpace admin, the call emails a link to the new address. The address changes only when they follow the link  to `PUT api/2.0/people/{userId}/email`. A DocSpace admin changes the address of any account immediately. The  call then marks the account not activated, ends its sessions, and emails it activation instructions. If a  DocSpace admin changes the address back to one that recently got activation instructions, the call sends  nothing. The link of that email still works. Any signed-in user can call it for their own account. Another  account requires a DocSpace admin, and other callers get 403. Only the portal owner can change the address of  the portal owner. The same applies to another DocSpace admin. If the account does not exist, is disabled, or  is a pending invitation, the call returns 404. The call returns 400 if the address is empty or malformed. It  also returns 400 if any account has the address, even this one. The call changes data. A repeated call by a  DocSpace admin returns 400. For other callers, each call emails a new link, and the earlier link stops working.  The portal limits the rate of these calls. It returns a message for the user with the address.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-email-change-instructions/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateMemberRequestDto** | [**UpdateMemberRequestDto**](UpdateMemberRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateMemberRequestDto = UpdateMemberRequestDto(userId: "userId_example", disable: false, email: "email_example", isUser: true, firstName: "firstName_example", lastName: "lastName_example", department: [123], location: "location_example", comment: "comment_example", contacts: [Contact(type: "type_example", value: "value_example")], files: "files_example", spam: false) // UpdateMemberRequestDto |  (optional)

// Send instructions to change email
do {
    let response = try await PeopleEmailApi.sendEmailChangeInstructions(updateMemberRequestDto: updateMemberRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

