# SettingsMessagesApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**enableAdminMessageSettings**](SettingsMessagesApi.md#enableadminmessagesettings) | **POST** /api/2.0/settings/messagesettings | Enable or disable administrator messages
[**sendAdminMail**](SettingsMessagesApi.md#sendadminmail) | **POST** /api/2.0/settings/sendadmmail | Send a message to the administrator
[**sendJoinInviteMail**](SettingsMessagesApi.md#sendjoininvitemail) | **POST** /api/2.0/settings/sendjoininvite | Send an invitation email


# **enableAdminMessageSettings**
```swift
    open class func enableAdminMessageSettings(turnOnAdminMessageSettingsRequestDto: TurnOnAdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Turns on or off the contact form of the sign-in page for visitors who cannot get into the portal. The form  sends their message to the DocSpace admins. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. Send `turnOn` as `true` to show the form, or `false` to hide  it. The change covers the whole portal and applies to the next sign-in page. The call changes data, and you  can repeat it with the same body. It returns a localized confirmation message, not the stored flag. To read  the flag without signing in, use `GET api/2.0/settings` and its `enableAdmMess` field. That field is also  `true` while the portal's payment has lapsed, even if the form is turned off here. The form sends messages  with `POST api/2.0/settings/sendadmmail`. This setting does not change the notifications that admins get as  portal members. To subscribe to those, use `POST api/2.0/settings/notification`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/enable-admin-message-settings/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **turnOnAdminMessageSettingsRequestDto** | [**TurnOnAdminMessageSettingsRequestDto**](TurnOnAdminMessageSettingsRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let turnOnAdminMessageSettingsRequestDto = TurnOnAdminMessageSettingsRequestDto(turnOn: true) // TurnOnAdminMessageSettingsRequestDto |  (optional)

// Enable or disable administrator messages
do {
    let response = try await SettingsMessagesApi.enableAdminMessageSettings(turnOnAdminMessageSettingsRequestDto: turnOnAdminMessageSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendAdminMail**
```swift
    open class func sendAdminMail(adminMessageSettingsRequestDto: AdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Sends a message to the DocSpace admins from someone who cannot get into the portal. This is the contact form  of the sign-in page. First, turn the form on with `POST api/2.0/settings/messagesettings`. While the portal's  payment has lapsed, the form works without that. The `enableAdmMess` field of `GET api/2.0/settings` shows  whether the form works. If the form is off, the call returns 405. Anyone can call it without signing in. The  call returns 400 if `email` is not a valid address or `message` is empty without its markup.  If the caller is not signed in and the installation has a CAPTCHA, `recaptchaResponse` must carry a solved  challenge. If it is missing or not accepted, the call returns 403. The call queues the letter to the admins  subscribed to admin notifications. So a success means that the portal accepted the message, not that anyone  read it. It returns a localized confirmation message. Do not repeat it, since each call sends another letter.  The portal limits attempts per network address. More attempts return 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-admin-mail/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **adminMessageSettingsRequestDto** | [**AdminMessageSettingsRequestDto**](AdminMessageSettingsRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let adminMessageSettingsRequestDto = AdminMessageSettingsRequestDto(message: "message_example", email: "email_example", culture: "culture_example", recaptchaType: RecaptchaType(), recaptchaResponse: "recaptchaResponse_example") // AdminMessageSettingsRequestDto |  (optional)

// Send a message to the administrator
do {
    let response = try await SettingsMessagesApi.sendAdminMail(adminMessageSettingsRequestDto: adminMessageSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendJoinInviteMail**
```swift
    open class func sendJoinInviteMail(adminMessageBaseSettingsRequestDto: AdminMessageBaseSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Sends an email with a join link to the address in the request. This is the self-registration behind the  register link of the sign-in page. First, the portal needs a trusted-domain policy, which  `POST api/2.0/settings/maildomainsettings` saves. Without one, the call returns 405 to every caller. The  `enabledJoin` field of `GET api/2.0/settings` shows whether the portal has such a policy. Anyone can call it  without signing in. The call returns 400 if `email` is not a valid ASCII address or already belongs to a  member. It also returns 400 if the address is outside the trusted domains of the policy. The invitee becomes a  member only after following the link. The trusted-domain settings make the new member a user or a room admin.  When the portal's paid places are taken, the new member is always a user. If the installation limits  invitations, each sent email spends one of `invitationLimit`. A success returns a localized confirmation  message. Do not repeat the call. Each call sends another email. After 11 calls from one network address, each  less than 2 minutes after the one before, the call returns 429.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-join-invite-mail/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **adminMessageBaseSettingsRequestDto** | [**AdminMessageBaseSettingsRequestDto**](AdminMessageBaseSettingsRequestDto.md) |  | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let adminMessageBaseSettingsRequestDto = AdminMessageBaseSettingsRequestDto(email: "email_example", culture: "culture_example") // AdminMessageBaseSettingsRequestDto |  (optional)

// Send an invitation email
do {
    let response = try await SettingsMessagesApi.sendJoinInviteMail(adminMessageBaseSettingsRequestDto: adminMessageBaseSettingsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

