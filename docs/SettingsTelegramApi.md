# SettingsTelegramApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**checkTelegram**](SettingsTelegramApi.md#checktelegram) | **GET** /api/2.0/settings/telegram/check | Check the Telegram connection
[**linkTelegram**](SettingsTelegramApi.md#linktelegram) | **GET** /api/2.0/settings/telegram/link | Get the Telegram link
[**unlinkTelegram**](SettingsTelegramApi.md#unlinktelegram) | **DELETE** /api/2.0/settings/telegram/link | Unlink Telegram


# **checkTelegram**
```swift
    open class func checkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TelegramStatusWrapper
```

Returns whether the current user's account is linked to the portal's Telegram bot. Linking needs a bot that  `POST api/2.0/settings/authservice` configures for the portal. Any signed-in user can call it, including a  guest. The call is read-only and covers only the caller's own account. The `status` field is `unlinked`,  `linked`, or `linking`. The value `linking` means the user got a registration link but has not opened it in  Telegram yet. This state ends when the user opens the link or the link expires. The `username` field is  filled only when `status` is `linked`. To start linking, use `GET api/2.0/settings/telegram/link`. To remove  a link, use `DELETE api/2.0/settings/telegram/link`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/check-telegram/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TelegramStatusWrapper**](TelegramStatusWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Check the Telegram connection
do {
    let response = try await SettingsTelegramApi.checkTelegram()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linkTelegram**
```swift
    open class func linkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the personal `t.me` link that connects the current user's account to the portal's Telegram bot. After  linking, the portal can send the user notifications in Telegram. Linking needs a bot that  `POST api/2.0/settings/authservice` configures for the portal. Without a bot name, the call returns an empty  link. Any signed-in user can call it, including a guest. The call changes data. If the user has no valid registration token, it issues a new one. A repeated call  returns the same link while the token is valid. The token expires in 20 minutes by default. After that, call  this operation again for a new link. The user completes linking by opening the link in Telegram. Then poll  `GET api/2.0/settings/telegram/check` until `status` is `linked`. To remove a link, use  `DELETE api/2.0/settings/telegram/link`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/link-telegram/).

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


// Get the Telegram link
do {
    let response = try await SettingsTelegramApi.linkTelegram()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unlinkTelegram**
```swift
    open class func unlinkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper
```

Deletes the link between the current user's account and the portal's Telegram bot. After this call, the  portal no longer sends the user notifications in Telegram. Any signed-in user can call it, including a guest.  The call deletes only the caller's own link, and other members keep theirs. The call changes data, and you can  repeat it. It returns `true` both when it deleted a link and when there was none. The chat stays in the user's  Telegram. The bot settings of the portal and the other notification channels do not change. To list the channels of the portal, use `GET api/2.0/settings/notification/channels`. To link the  account again, use `GET api/2.0/settings/telegram/link`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-telegram/).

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


// Unlink Telegram
do {
    let response = try await SettingsTelegramApi.unlinkTelegram()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

