# PeopleThirdPartyAccountsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getThirdPartyAuthProviders**](PeopleThirdPartyAccountsApi.md#getthirdpartyauthproviders) | **GET** /api/2.0/people/thirdparty/providers | Get third-party providers
[**linkThirdPartyAccount**](PeopleThirdPartyAccountsApi.md#linkthirdpartyaccount) | **PUT** /api/2.0/people/thirdparty/linkaccount | Link a third-party account
[**signupThirdPartyAccount**](PeopleThirdPartyAccountsApi.md#signupthirdpartyaccount) | **POST** /api/2.0/people/thirdparty/signup | Sign up with a provider
[**unlinkThirdPartyAccount**](PeopleThirdPartyAccountsApi.md#unlinkthirdpartyaccount) | **DELETE** /api/2.0/people/thirdparty/unlinkaccount | Unlink a third-party account


# **getThirdPartyAuthProviders**
```swift
    open class func getThirdPartyAuthProviders(inviteView: Bool? = nil, settingsView: Bool? = nil, clientCallback: String? = nil, fromOnly: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountInfoArrayWrapper
```

Returns the third-party identity providers that the portal has turned on. Each item has the URL that starts  sign-in with that provider. Anyone can call it without signing in. The call is read-only. An empty list means  that the portal has no provider turned on. The `linked` field shows if the provider is linked to the account  of the caller. For an anonymous caller, `linked` is always false. The portal sets the order, but a caller in  China gets `weixin` first. If `fromOnly` is set, the call keeps only that provider. The value `openid`  selects `google`. With `inviteView`, the call leaves out the providers that cannot accept an invitation. With  `settingsView` or `inviteView`, the URLs always open in a popup. Otherwise, a URL redirects only for a mobile  browser or the desktop app. To link a provider to your account, use  `PUT api/2.0/people/thirdparty/linkaccount`. To create an account through a provider, use  `POST api/2.0/people/thirdparty/signup`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-third-party-auth-providers/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **inviteView** | **Bool** | Set it to true when the list is rendered on an invitation page: the providers that cannot be used to accept an  invitation, `twitter` and `appleid`, are then left out. It defaults to false, which returns every enabled  provider. | [optional] 
 **settingsView** | **Bool** | Set it to true when the list is rendered on a settings page, to get login URLs that open in a popup window.  With the default false the URL still opens in a popup for a desktop browser, and switches to a redirect only  for a mobile browser or for the DocSpace desktop application. | [optional] 
 **clientCallback** | **String** | The name of the client-side function the popup calls back when the provider authorization finishes. It is  placed into the returned URLs as they are, and it is only used by the popup mode. | [optional] 
 **fromOnly** | **String** | Keeps only the named provider, compared case-insensitively against the lowercase provider names such as  `google` or `microsoft`; the special value `openid` selects `google`. Omit it to get every enabled provider. | [optional] 

### Return type

[**AccountInfoArrayWrapper**](AccountInfoArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let inviteView = false // Bool | Set it to true when the list is rendered on an invitation page: the providers that cannot be used to accept an  invitation, `twitter` and `appleid`, are then left out. It defaults to false, which returns every enabled  provider. (optional)
let settingsView = false // Bool | Set it to true when the list is rendered on a settings page, to get login URLs that open in a popup window.  With the default false the URL still opens in a popup for a desktop browser, and switches to a redirect only  for a mobile browser or for the DocSpace desktop application. (optional)
let clientCallback = "clientCallback_example" // String | The name of the client-side function the popup calls back when the provider authorization finishes. It is  placed into the returned URLs as they are, and it is only used by the popup mode. (optional)
let fromOnly = "fromOnly_example" // String | Keeps only the named provider, compared case-insensitively against the lowercase provider names such as  `google` or `microsoft`; the special value `openid` selects `google`. Omit it to get every enabled provider. (optional)

// Get third-party providers
do {
    let response = try await PeopleThirdPartyAccountsApi.getThirdPartyAuthProviders(inviteView: inviteView, settingsView: settingsView, clientCallback: clientCallback, fromOnly: fromOnly)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linkThirdPartyAccount**
```swift
    open class func linkThirdPartyAccount(linkAccountRequestDto: LinkAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Links a third-party identity to the account of the caller. After this call, the account can sign in through  that provider. First, complete the sign-in that a URL of `GET api/2.0/people/thirdparty/providers` starts.  Then pass the `serializedProfile` that this sign-in returns. Any signed-in user can call it. If the portal  tariff does not include third-party sign-in, the call returns 403. A standalone installation always includes  it. The call changes data and returns no body. The call returns 400 if `serializedProfile` is empty, comes  from another portal, or is already linked to an account. It also returns 400 if the sign-in at the provider  ended with an error. So a repeated call returns 400. If the user  cancelled the sign-in at the provider, the call returns 200 and links nothing. To check the link, read  `linked` in `GET api/2.0/people/thirdparty/providers`. To delete a link, use  `DELETE api/2.0/people/thirdparty/unlinkaccount`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/link-third-party-account/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **linkAccountRequestDto** | [**LinkAccountRequestDto**](LinkAccountRequestDto.md) |  | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let linkAccountRequestDto = LinkAccountRequestDto(serializedProfile: "serializedProfile_example") // LinkAccountRequestDto |  (optional)

// Link a third-party account
do {
    try await PeopleThirdPartyAccountsApi.linkThirdPartyAccount(linkAccountRequestDto: linkAccountRequestDto)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **signupThirdPartyAccount**
```swift
    open class func signupThirdPartyAccount(signupAccountRequestDto: SignupAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeWrapper
```

Creates an account from a third-party identity and accepts the invitation of `key`. So a person can join by  signing in with a provider instead of a password. Pass the `serializedProfile` that the provider sign-in  returns. Anyone can call it without signing in. Instead, the call needs the key of a valid invitation link. If  the link is invalid or expired, the call returns 403. The invitation link sets the user type of the new  account. The value of `employeeType` only selects the kind of link to check. The call changes data. If an  account already has this identity or its email, the call links the provider to that account. It then returns  that account. It creates no second one. So a repeated call with a valid key returns the same profile and sends no  emails. If that account is not activated yet, the call returns 403. For a room invitation link, the call also  adds the account to the room. A repeat gives the account the room role of the link again. Each call with a room  link counts as one use of the link. So after the last allowed use of the link, a repeat returns 403. The call  returns 200 with an empty body if the user cancelled the sign-in. The body is also empty if the portal fails to  create the account. So check the body, not only the status. A `weixin` or `nextcloud` identity has no email. For  it, the portal generates an email. The account then stays in the `AutoGenerated` activation state. The call  returns 400 if `key` or `serializedProfile` is missing. A `serializedProfile` from another portal also returns 400. It also  returns 400 if the sign-in at the provider ended with an error. An identity without an email the portal can use  also returns 400. If the room of the invitation link has as many members as the plan allows, the call returns 402.  Raises the `user.created` webhook only when the call creates a new account.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/signup-third-party-account/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **signupAccountRequestDto** | [**SignupAccountRequestDto**](SignupAccountRequestDto.md) |  | [optional] 

### Return type

[**EmployeeWrapper**](EmployeeWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let signupAccountRequestDto = SignupAccountRequestDto(employeeType: EmployeeType(), key: "key_example", culture: "culture_example", serializedProfile: "serializedProfile_example") // SignupAccountRequestDto |  (optional)

// Sign up with a provider
do {
    let response = try await PeopleThirdPartyAccountsApi.signupThirdPartyAccount(signupAccountRequestDto: signupAccountRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unlinkThirdPartyAccount**
```swift
    open class func unlinkThirdPartyAccount(provider: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes the link between the account of the caller and a third-party provider. A later sign-in through that  provider links the account again if the provider returns its email. The account itself stays, with its password.  Any signed-in user can call it. The call changes data and returns no body. If the provider is not linked, the  call changes nothing and returns 200. So you can repeat it. To link the provider again, use `PUT  api/2.0/people/thirdparty/linkaccount`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-third-party-account/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **provider** | **String** | The name of the provider to unlink, in the lowercase form `GET api/2.0/people/thirdparty/providers` returns,  such as `google` or `microsoft`. A name that is not linked to the calling profile is accepted and changes  nothing. | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let provider = "provider_example" // String | The name of the provider to unlink, in the lowercase form `GET api/2.0/people/thirdparty/providers` returns,  such as `google` or `microsoft`. A name that is not linked to the calling profile is accepted and changes  nothing. (optional)

// Unlink a third-party account
do {
    try await PeopleThirdPartyAccountsApi.unlinkThirdPartyAccount(provider: provider)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

