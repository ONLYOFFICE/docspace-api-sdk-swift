# PeoplePasswordApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**changeUserPassword**](PeoplePasswordApi.md#changeuserpassword) | **PUT** /api/2.0/people/{userId}/password | Change a user password
[**sendUserPassword**](PeoplePasswordApi.md#senduserpassword) | **POST** /api/2.0/people/password | Remind a user password


# **changeUserPassword**
```swift
    open class func changeUserPassword(userId: UUID, changePasswordRequest: ChangePasswordRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullWrapper
```

Sets a new password for an account. This is the last step of a password change or a password recovery. Sign the  request with the confirmation token from the emailed link. An expired or used token returns 401. The account  must be `Active`. Otherwise the call returns 403. Only the portal owner can set the password of the portal  owner. If no account has the ID, the call returns 404. Send `passwordHash`, or a plain `password` that the call  checks against the password policy. The call returns 400 if both are missing or the policy rejects the password.  The call changes data. A repeated call with the token of a password change link returns 401. With the token of  an activation link, a repeat with the same password returns 400. It ends the other sessions of the account and  emails it a notice about the change. To get the recovery link, use `POST api/2.0/people/password`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/change-user-password/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The ID of the account whose password is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active. | 
 **changePasswordRequest** | [**ChangePasswordRequest**](ChangePasswordRequest.md) | The new password, sent either in plain text or already hashed. Exactly one of the two fields is needed. | 

### Return type

[**EmployeeFullWrapper**](EmployeeFullWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The ID of the account whose password is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active.
let changePasswordRequest = ChangePasswordRequest(password: "password_example", passwordHash: "passwordHash_example") // ChangePasswordRequest | The new password, sent either in plain text or already hashed. Exactly one of the two fields is needed.

// Change a user password
do {
    let response = try await PeoplePasswordApi.changeUserPassword(userId: userId, changePasswordRequest: changePasswordRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendUserPassword**
```swift
    open class func sendUserPassword(emailMemberRequestDto: EmailMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Emails a password recovery link for an account. Anyone can call it without signing in. If the portal has a  CAPTCHA, a request without sign-in must pass it. Otherwise the call returns 403. Without sign-in, the call  returns the same message whether or not the address has an account. A signed-in caller can ask for their own  account. A DocSpace admin can also ask for other accounts, except the portal owner. Only the portal owner can  ask for another DocSpace admin. Other signed-in callers get 403. A signed-in caller also gets 403 if the account  is missing or disabled. The same applies to an LDAP or SSO account, or one with a generated email. If `email` is  missing, malformed, or too long, the call returns 400. The call changes data, but not the password. Do not  repeat it. Each call sends the email again, and the earlier recovery link stops working. The portal limits the  rate of these calls. The link leads to `PUT api/2.0/people/{userId}/password`, which sets the new password. The  email never contains a password.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-user-password/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **emailMemberRequestDto** | [**EmailMemberRequestDto**](EmailMemberRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let emailMemberRequestDto = EmailMemberRequestDto(email: "email_example", recaptchaType: RecaptchaType(), recaptchaResponse: "recaptchaResponse_example") // EmailMemberRequestDto |  (optional)

// Remind a user password
do {
    let response = try await PeoplePasswordApi.sendUserPassword(emailMemberRequestDto: emailMemberRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

