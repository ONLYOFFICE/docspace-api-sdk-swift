# SettingsTFASettingsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getTfaAppCodes**](SettingsTFASettingsApi.md#gettfaappcodes) | **GET** /api/2.0/settings/tfaappcodes | Get the TFA backup codes
[**getTfaConfirmData**](SettingsTFASettingsApi.md#gettfaconfirmdata) | **GET** /api/2.0/settings/tfaapp/confirm | Get TFA confirmation data
[**getTfaSettings**](SettingsTFASettingsApi.md#gettfasettings) | **GET** /api/2.0/settings/tfaapp | Get the TFA settings
[**tfaAppGenerateSetupCode**](SettingsTFASettingsApi.md#tfaappgeneratesetupcode) | **GET** /api/2.0/settings/tfaapp/setup | Generate the TFA setup code
[**tfaValidateAuthCode**](SettingsTFASettingsApi.md#tfavalidateauthcode) | **POST** /api/2.0/settings/tfaapp/validate | Validate the TFA code
[**unlinkTfaApp**](SettingsTFASettingsApi.md#unlinktfaapp) | **PUT** /api/2.0/settings/tfaappnewapp | Unlink the TFA application
[**updateTfaAppCodes**](SettingsTFASettingsApi.md#updatetfaappcodes) | **PUT** /api/2.0/settings/tfaappnewcodes | Regenerate the TFA backup codes
[**updateTfaSettings**](SettingsTFASettingsApi.md#updatetfasettings) | **PUT** /api/2.0/settings/tfaapp | Update the TFA settings
[**updateTfaSettingsLink**](SettingsTFASettingsApi.md#updatetfasettingslink) | **PUT** /api/2.0/settings/tfaappwithlink | Update TFA settings with a link


# **getTfaAppCodes**
```swift
    open class func getTfaAppCodes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaAppCodeArrayWrapper
```

Returns the backup codes of the current user's authenticator app, including the spent ones. At sign-in, each  backup code can replace a code from the app once. Any signed-in user can call it, always for their own account.  There is no way to read the codes of another account. If the authenticator method is unavailable or off on the  portal, or no app is linked, the call returns 405. To link an app, use `GET api/2.0/settings/tfaapp/confirm` and  then `POST api/2.0/settings/tfaapp/validate`. The call is read-only. The portal generates the codes when the app  is first linked. To replace the whole set, use `PUT api/2.0/settings/tfaappnewcodes`. By default, there are five  codes of six characters. The installation can set another number and length.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-app-codes/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TfaAppCodeArrayWrapper**](TfaAppCodeArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the TFA backup codes
do {
    let response = try await SettingsTFASettingsApi.getTfaAppCodes()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTfaConfirmData**
```swift
    open class func getTfaConfirmData(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaConfirmDataWrapper
```

Returns the confirmation link that the current user follows to pass the portal two-factor step. Any signed-in  user can call it, always for their own account. If the portal policy does not require TFA from the caller, the  response body is empty. With the SMS method, the call is read-only and fills only `url`. The link activates a  phone while the account has no activated number. After that, it authorizes the phone. With the authenticator  method, the call changes data. It issues a new confirmation key and sets it as a cookie. Earlier keys stay valid  for one hour by default. The link activates an app while none is linked. Once one is linked, it verifies a code.  If the portal last turned TFA off and the app was linked over a day ago, the call unlinks it. To send the code  from that flow, use `POST api/2.0/settings/tfaapp/validate`. To read the portal policy, use  `GET api/2.0/settings/tfaapp`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-confirm-data/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TfaConfirmDataWrapper**](TfaConfirmDataWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get TFA confirmation data
do {
    let response = try await SettingsTFASettingsApi.getTfaConfirmData()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTfaSettings**
```swift
    open class func getTfaSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaSettingsArrayWrapper
```

Returns the two-factor authentication methods the portal offers, with the portal-wide state of each. The list  has at most two entries, `sms` and `app`. Each entry appears only if the installation offers its method. Its  `available` field says if the portal can turn it on. An empty list means the portal offers neither method. Any  signed-in user can call it. The call is read-only. It returns the portal policy, not the caller's own linked  app. To change the policy, use `PUT api/2.0/settings/tfaapp`. To read your own backup codes, use `GET  api/2.0/settings/tfaappcodes`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-settings/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TfaSettingsArrayWrapper**](TfaSettingsArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get the TFA settings
do {
    let response = try await SettingsTFASettingsApi.getTfaSettings()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tfaAppGenerateSetupCode**
```swift
    open class func tfaAppGenerateSetupCode(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaSetupCodeWrapper
```

Returns the secret that the current user enters in an authenticator app, as a QR code and a key. Sign the  request with the confirmation token of a `TfaActivation` link. With an ordinary sign-in token, the call returns  403. The sign-in flow or `GET api/2.0/settings/tfaapp/confirm` issues that link. The  authenticator method must be the current portal policy, and the account must have no app linked. Otherwise, the  call returns 405. To replace a linked app, first unlink it with `PUT api/2.0/settings/tfaappnewapp`. The first  call changes data and creates the secret. Later calls return the same secret until the app is unlinked. To  finish the setup, send a code from the app to `POST api/2.0/settings/tfaapp/validate`. The call works even when  the portal payment is overdue.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-app-generate-setup-code/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TfaSetupCodeWrapper**](TfaSetupCodeWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Generate the TFA setup code
do {
    let response = try await SettingsTFASettingsApi.tfaAppGenerateSetupCode()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **tfaValidateAuthCode**
```swift
    open class func tfaValidateAuthCode(tfaValidateRequestDto: TfaValidateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Checks a two-factor code for the account of the confirmation link. Then it completes the pending TFA step. Sign  the request with the confirmation token of a `TfaActivation` or `TfaAuth` link. The sign-in flow or  `GET api/2.0/settings/tfaapp/confirm` issues that link. With an ordinary sign-in token, the call returns 403. It  accepts a code from the app or an unused backup code, which it spends. The call changes data and signs the  account in. It clears the confirmation cookie, but the key stays valid for one hour by default. A repeat with  that key accepts the same app code for 5 minutes. It signs in again and returns `false`. For a `TfaAuth` link,  send the repeat without the new session cookie. A repeat with a spent backup code returns 400. On the first  activation, it also generates the backup codes. It returns `true` for the first activation, and `false` if an  app was already linked. If the authenticator method is off on the portal, the call checks no code and returns  `false`. If the code is wrong, the call returns 400. If the account exceeds the portal login attempt limit  within a minute, the call returns 403. The call works even when the portal payment is overdue.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-validate-auth-code/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tfaValidateRequestDto** | [**TfaValidateRequestDto**](TfaValidateRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tfaValidateRequestDto = TfaValidateRequestDto(code: "code_example", session: true) // TfaValidateRequestDto |  (optional)

// Validate the TFA code
do {
    let response = try await SettingsTFASettingsApi.tfaValidateAuthCode(tfaValidateRequestDto: tfaValidateRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unlinkTfaApp**
```swift
    open class func unlinkTfaApp(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Unlinks the authenticator app from an account. While the portal requires TFA, the account must link a new app at  its next sign-in. To reset your own app, pass your own ID in `id`. Only the portal owner can reset the app of  another account. Other callers get 403, including DocSpace admins. The call also returns 403 for a missing or  unknown `id`, the empty GUID, or a terminated account. If the authenticator method is unavailable on the portal  or the account has no app linked, the call returns 405. The call changes data and cannot be undone. It deletes  the app and the backup codes of the account. It also signs out all sessions of the account. For your own  account, it then sets a new session cookie. A repeated call returns 405. For your own account, the call returns  the activation link to follow next and sets its confirmation cookie. For another account, the call returns an  empty string and emails its user about the reset. The portal policy does not change. The account links a new app  through `GET api/2.0/settings/tfaapp/confirm`. To turn TFA off for everyone, use `PUT api/2.0/settings/tfaapp`.  The call returns 400 if a body field is unreadable, such as an `id` that is not a GUID.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-tfa-app/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tfaRequestDto** | [**TfaRequestDto**](TfaRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tfaRequestDto = TfaRequestDto(type: TfaType(), id: 123, trustedIps: ["trustedIps_example"], mandatoryUsers: [123], mandatoryGroups: [123]) // TfaRequestDto |  (optional)

// Unlink the TFA application
do {
    let response = try await SettingsTFASettingsApi.unlinkTfaApp(tfaRequestDto: tfaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTfaAppCodes**
```swift
    open class func updateTfaAppCodes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaAppCodeArrayWrapper
```

Replaces the current user's backup codes with a new set and returns it. Use it after the old codes are spent or  may have leaked. Any signed-in user can call it, always for their own account. If the authenticator method is  unavailable on the portal or no app is linked, the call returns 405. The call changes data, and the old codes  stop working immediately. Store the new codes before you leave the response. Do not repeat it. Each call creates  another set and discards the previous one, so a retry returns different codes. The new codes are unused. By  default, there are five codes of six characters. The installation can set another number and length. The secret  of the linked app does not change, so the app keeps working. To read the current set without a change, use  `GET api/2.0/settings/tfaappcodes`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-app-codes/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TfaAppCodeArrayWrapper**](TfaAppCodeArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Regenerate the TFA backup codes
do {
    let response = try await SettingsTFASettingsApi.updateTfaAppCodes()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTfaSettings**
```swift
    open class func updateTfaSettings(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Sets the portal-wide two-factor authentication policy. With `type` `1`, it switches on the SMS method, and with  `2`, the authenticator app. With `0`, it turns TFA off. Switching one method on switches the  other off. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. If `id` or `mandatoryUsers` names the portal owner while `id` is not the caller, the call  returns 403. The call changes data and replaces the trusted and mandatory lists. Switching a method on signs out  every session on the portal, including the caller's. With `type` `1` or `2`, a repeated call saves the same  policy and signs everyone out again. You can repeat a call that turns TFA off. It returns `true` if it switched  a method on. It returns `false` if it turned TFA off. To also get the caller's own confirmation link, use  `PUT api/2.0/settings/tfaappwithlink`. If the method is unavailable on the portal or SMS has no provider, the  call returns 405. The call returns 400 for a missing, unreadable or unknown `type`, or a malformed ID. It also  returns 400 if a `trustedIps` entry is not an address, range, or CIDR block. Then the policy stays as it was. It  works even when the portal payment is overdue.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tfaRequestDto** | [**TfaRequestDto**](TfaRequestDto.md) |  | [optional] 

### Return type

[**BooleanWrapper**](BooleanWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tfaRequestDto = TfaRequestDto(type: TfaType(), id: 123, trustedIps: ["trustedIps_example"], mandatoryUsers: [123], mandatoryGroups: [123]) // TfaRequestDto |  (optional)

// Update the TFA settings
do {
    let response = try await SettingsTFASettingsApi.updateTfaSettings(tfaRequestDto: tfaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTfaSettingsLink**
```swift
    open class func updateTfaSettingsLink(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Sets the portal-wide two-factor policy as `PUT api/2.0/settings/tfaapp` does. It also returns the caller's own  confirmation link. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. If `id` or `mandatoryUsers` names the portal owner while `id` is not the caller, the call  returns 403. With `type` `0`, the call turns TFA off. The call changes data. Switching a method on signs  out every session on the portal. With `type` `1` or `2`, a repeated call signs everyone out again and returns a  new link. You can repeat a call that turns TFA off. The call returns an empty string if it turned TFA off or the  caller is exempt. Usually, the caller is exempt through their own address in `trustedIps`. For the authenticator  method, the call sets the link's cookie but does not return its value. To get the value, use  `GET api/2.0/settings/tfaapp/confirm`, which issues a new link. If the method is unavailable on the portal or  SMS has no provider, the call returns 405. A missing, unreadable or unknown `type` returns 400. A malformed  ID returns 400 too. A `trustedIps` entry that is not an address, range, or CIDR block returns 400 as well.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings-link/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tfaRequestDto** | [**TfaRequestDto**](TfaRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let tfaRequestDto = TfaRequestDto(type: TfaType(), id: 123, trustedIps: ["trustedIps_example"], mandatoryUsers: [123], mandatoryGroups: [123]) // TfaRequestDto |  (optional)

// Update TFA settings with a link
do {
    let response = try await SettingsTFASettingsApi.updateTfaSettingsLink(tfaRequestDto: tfaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

