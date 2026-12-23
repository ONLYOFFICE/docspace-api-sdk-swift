# SettingsWebpluginsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**addWebPluginFromFile**](SettingsWebpluginsApi.md#addwebpluginfromfile) | **POST** /api/2.0/settings/webplugins | Add a web plugin
[**deleteMemberWebPlugin**](SettingsWebpluginsApi.md#deletememberwebplugin) | **DELETE** /api/2.0/settings/personalwebplugins/plugins/{userId}/{name} | Delete a member's web plugin
[**deleteWebPlugin**](SettingsWebpluginsApi.md#deletewebplugin) | **DELETE** /api/2.0/settings/webplugins/{name} | Delete a web plugin
[**getMembersWebPlugins**](SettingsWebpluginsApi.md#getmemberswebplugins) | **GET** /api/2.0/settings/personalwebplugins/plugins | List members' web plugins
[**getWebPlugin**](SettingsWebpluginsApi.md#getwebplugin) | **GET** /api/2.0/settings/webplugins/{name} | Get a web plugin by name
[**getWebPlugins**](SettingsWebpluginsApi.md#getwebplugins) | **GET** /api/2.0/settings/webplugins | Get web plugins
[**refreshWebPlugin**](SettingsWebpluginsApi.md#refreshwebplugin) | **PUT** /api/2.0/settings/webplugins/{name}/refresh | Refresh a web plugin
[**setMemberWebPlugin**](SettingsWebpluginsApi.md#setmemberwebplugin) | **PUT** /api/2.0/settings/personalwebplugins/plugins/{userId}/{name} | Switch a member's web plugin
[**updateWebPlugin**](SettingsWebpluginsApi.md#updatewebplugin) | **PUT** /api/2.0/settings/webplugins/{name} | Update a web plugin


# **addWebPluginFromFile**
```swift
    open class func addWebPluginFromFile(system: Bool? = nil, personal: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebPluginWrapper
```

Installs a web plugin from an uploaded package and switches it on. Without `personal`, the plugin serves the  portal. With `personal` set to true, it serves the caller alone. Send a `.zip` archive with `config.json` and  `plugin.js` as `multipart/form-data`. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. With `personal` set to true, any signed-in user can call it, except  a guest. A guest gets 403. The call also returns 403 while the installation turns off web plugins or their  upload. With `personal`, it also returns 403 while the installation turns off personal plugins. While the portal  limits developer tools to DocSpace admins, a personal upload by any other caller returns 403 too. The personal  plugins installed before keep working, and their owner can only switch them off or delete them. With `system` set to true, a  standalone installation installs an installation-wide plugin. Elsewhere `system` returns 403. An installation-wide  upload returns 400 while a portal plugin of any portal has its `name` or `pluginName`. A package that keeps  the `name` and `pluginName` of an installed installation-wide plugin is accepted. The check skips a portal whose  plugins cannot be read. It also misses a portal plugin uploaded at the same time. With both `system`  and `personal`, the call returns 400. The call changes data and can be repeated. A package with an installed  name replaces its files and keeps its settings. A portal plugin's domains go into the portal Content Security  Policy. A personal plugin's domains apply to the caller's pages only. Domains that would make the header too large  return 403. The call then changes nothing. A concurrent portal policy change can still give 403 after the  install. A personal upload still succeeds when the check fails or a concurrent change overtakes it. The  caller's pages then get the portal header. A personal  plugin whose `cspDomains` lists an invalid address or is too long returns 400. A bad package or manifest returns 400. A `pluginName` that another portal or installation-wide  plugin uses also returns 400. For a personal plugin, so does one that another personal plugin of the caller  uses. A personal plugin with the `name` of a portal plugin returns 400 too. A new plugin returns 400 at 100  portal plugins or 10 personal ones by default. A request that carries the session cookie or Basic credentials must come  from a portal page. Otherwise the call returns 403. A script uses a Bearer token or an API key without the  session cookie.  With `personal`, the call returns 409 while another change of the caller's personal plugins is still running.  A failure after the upload started to store the package returns 500. The plugin may or may not be installed  then, and the call can be repeated.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/add-web-plugin-from-file/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **system** | **Bool** | Whether the plugin is installed for every portal of the installation rather than only this one. An  installation-wide plugin hides a portal plugin that carries the same name. | [optional] 
 **personal** | **Bool** | Whether the plugin is installed for the calling user alone rather than for the portal. | [optional] 

### Return type

[**WebPluginWrapper**](WebPluginWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let system = false // Bool | Whether the plugin is installed for every portal of the installation rather than only this one. An  installation-wide plugin hides a portal plugin that carries the same name. (optional)
let personal = false // Bool | Whether the plugin is installed for the calling user alone rather than for the portal. (optional)

// Add a web plugin
do {
    let response = try await SettingsWebpluginsApi.addWebPluginFromFile(system: system, personal: personal)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteMemberWebPlugin**
```swift
    open class func deleteMemberWebPlugin(userId: UUID, name: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes a personal web plugin of a member together with the files of its package. Take the member from  `createBy` and the name from `name` of `GET api/2.0/settings/personalwebplugins/plugins`. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  also returns 403 while the installation turns off web plugins. It works on the plugins of every member, the  owner included. It also works while the installation forbids deleting the portal's own plugins. The call ignores  the case of the name. The call cannot be undone. It also deletes the state and the settings the member stored for the plugin. The call returns 400 if  `userId` is not a valid GUID. It returns 404 if the member has no plugin with this name. A repeated call  returns 404 too.  The call returns 409 while another change of the member's personal plugins is still running.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-member-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The member who installed the plugin for themselves: the `id` of the `createBy` object that  `GET api/2.0/settings/personalwebplugins/plugins` returns with the plugin. | 
 **name** | **String** | The plugin, by the manifest name that `GET api/2.0/settings/personalwebplugins/plugins` publishes as `name`. | 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The member who installed the plugin for themselves: the `id` of the `createBy` object that  `GET api/2.0/settings/personalwebplugins/plugins` returns with the plugin.
let name = "name_example" // String | The plugin, by the manifest name that `GET api/2.0/settings/personalwebplugins/plugins` publishes as `name`.

// Delete a member's web plugin
do {
    try await SettingsWebpluginsApi.deleteMemberWebPlugin(userId: userId, name: name)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteWebPlugin**
```swift
    open class func deleteWebPlugin(name: String, personal: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deletes a web plugin together with the files of its package. Without `personal`, it deletes a portal plugin.  With `personal` set to true, it deletes one of the caller's personal plugins. A portal plugin of the same name  stays installed. Take the name, in any case, from the `name` field of `GET api/2.0/settings/webplugins`.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. With `personal` set to true, any signed-in user can call it, except a guest. A guest gets 403. The call  also returns 403 while the installation turns off web plugins. With `personal`, it also returns 403 while the  installation turns off personal plugins. A portal plugin also needs plugin deletion on. A plugin with `system` set to true is installation-wide. Only a standalone installation can  delete it, from every portal. Elsewhere the call returns 403. The call cannot be undone. It deletes the stored  state and settings of the plugin. For a portal plugin, it also removes its domains from the portal Content  Security Policy. Uploading the package again with `POST api/2.0/settings/webplugins` restores the plugin without  its old settings. If no plugin has this name or its files are missing, the call returns 404. A repeated call  also returns 404.  With `personal`, the call returns 409 while another change of the caller's personal plugins is still running.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String** | The plugin to act on, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`. | 
 **personal** | **Bool** | Whether the plugin addressed is the calling user's personal plugin rather than a plugin of the portal. | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let name = "name_example" // String | The plugin to act on, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`.
let personal = false // Bool | Whether the plugin addressed is the calling user's personal plugin rather than a plugin of the portal. (optional)

// Delete a web plugin
do {
    try await SettingsWebpluginsApi.deleteWebPlugin(name: name, personal: personal)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getMembersWebPlugins**
```swift
    open class func getMembersWebPlugins(count: Int? = nil, startIndex: Int? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MemberWebPluginArrayWrapper
```

Returns the personal web plugins that the members of the portal installed for themselves. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  also returns 403 while the installation turns off web plugins. The call is read-only. The list includes  plugins hidden by a portal plugin, and the plugins kept while the installation turns off personal plugins. It  also includes the  plugins of deleted members. It is empty when the installation keeps no storage for personal plugins. The plugins  come without the `settings` field. The `enabled` field is the state stored for the member. A plugin hidden by a  portal plugin keeps that state but does not run. The list is ordered by `name`, then by the member's ID. The  call pages with `startIndex` and `count`, up to 100 plugins a page. The response gives the number of all the  members' plugins in `total`. If `count` or `startIndex` is out of its range, the call returns 400. After a portal restore,  the list can miss the restored plugins for up to an hour. An upload of a new personal  plugin is refused once its member holds 10 by default. To switch a plugin off for its member, use  `PUT api/2.0/settings/personalwebplugins/plugins/{userId}/{name}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-members-web-plugins/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **count** | **Int** | How many plugins one page may hold. The maximum is also the default. | [optional] 
 **startIndex** | **Int** | How many plugins to skip before the page begins, in the order of the list. Advance it by `count` to read the  next page. | [optional] 
 **fields** | **String** | A comma-separated list of the response fields to return. | [optional]

### Return type

[**MemberWebPluginArrayWrapper**](MemberWebPluginArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let count = 987 // Int | How many plugins one page may hold. The maximum is also the default. (optional)
let startIndex = 987 // Int | How many plugins to skip before the page begins, in the order of the list. Advance it by `count` to read the  next page. (optional)

// List members' web plugins
do {
    let response = try await SettingsWebpluginsApi.getMembersWebPlugins(count: count, startIndex: startIndex)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebPlugin**
```swift
    open class func getWebPlugin(name: String, personal: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebPluginWrapper
```

Returns one web plugin by its manifest name. Without `personal`, the call searches the portal plugins,  including the installation-wide ones. With `personal` set to true, it searches only the caller's personal  plugins. Take the name from the `name` field of `GET api/2.0/settings/webplugins`. The call ignores the case of  the name. Any signed-in user can call it. With `personal`, a guest gets 403. With `personal`, every caller also gets  403 while the installation turns off personal plugins. If the installation turns off web plugins, the call returns 403. The call is  read-only, except that it switches off a plugin whose stored settings cannot be decrypted. The response  includes the `enabled` state and the `settings` stored for the plugin. If no  plugin has this name, the call returns 404. To change the state of the plugin, use  `PUT api/2.0/settings/webplugins/{name}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String** | The plugin to act on, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`. | 
 **personal** | **Bool** | Whether the plugin addressed is the calling user's personal plugin rather than a plugin of the portal. | [optional] 

### Return type

[**WebPluginWrapper**](WebPluginWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let name = "name_example" // String | The plugin to act on, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`.
let personal = false // Bool | Whether the plugin addressed is the calling user's personal plugin rather than a plugin of the portal. (optional)

// Get a web plugin by name
do {
    let response = try await SettingsWebpluginsApi.getWebPlugin(name: name, personal: personal)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getWebPlugins**
```swift
    open class func getWebPlugins(enabled: Bool? = nil, personal: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebPluginArrayWrapper
```

Returns the web plugins available to the caller. The installation-wide plugins come first, then the portal  plugins, then the caller's personal plugins. The list leaves out a portal plugin with the name of an  installation-wide plugin. It also leaves out a personal plugin whose `name` or `pluginName` a plugin above uses.  With `personal` set to true, the call returns only the caller's personal plugins, the hidden ones included. Any  signed-in user can call it. With `personal`, a guest gets 403. With `personal`, every caller also gets 403 while  the installation turns off personal plugins. If the installation turns off web plugins, the call returns 403. The call is read-only, except that it  switches off a plugin whose stored settings cannot be decrypted. Without `personal`, it refreshes the caller's  personal Content Security Policy. It also sets or clears the `asc_personal_csp` cookie that  `GET api/2.0/security/csp` reads. Each entry includes the `enabled` state and the `settings` stored for the  plugin. The `personal` field marks the caller's own. With `enabled` set, the call returns only the plugins in  that state. An empty list means that there are no plugins of this kind. The list has no paging. It holds at most 100  portal and installation-wide plugins by default. To get one plugin, use  `GET api/2.0/settings/webplugins/{name}`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-plugins/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **enabled** | **Bool** | Which plugins are kept: `true` the ones switched on, `false` the ones switched off. Omitting it lists every  installed plugin whatever its state. | [optional] 
 **personal** | **Bool** | Whether to list the calling user's personal plugins alone instead of every plugin available to the caller. | [optional] 

### Return type

[**WebPluginArrayWrapper**](WebPluginArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let enabled = true // Bool | Which plugins are kept: `true` the ones switched on, `false` the ones switched off. Omitting it lists every  installed plugin whatever its state. (optional)
let personal = false // Bool | Whether to list the calling user's personal plugins alone instead of every plugin available to the caller. (optional)

// Get web plugins
do {
    let response = try await SettingsWebpluginsApi.getWebPlugins(enabled: enabled, personal: personal)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **refreshWebPlugin**
```swift
    open class func refreshWebPlugin(name: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WebPluginWrapper
```

Reloads a web plugin whose files someone replaced in storage without an upload. For example, a deployment can  put a new version of an installation-wide plugin in storage. Take the name from the `name` field of  `GET api/2.0/settings/webplugins`. The call ignores the case of the name. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. If the installation turns  off web plugins, the call also returns 403. The call compares the version it serves with the `version` of the  manifest in storage. The server reloads the plugin list if they differ or the plugin appeared or disappeared.  For an installation-wide plugin, it reloads the list of every portal. The call changes data only then, so you  can repeat it. It does not change the stored state, the settings, or the portal Content Security Policy. After a  reload, the members of this portal get their personal policy computed anew. The call does not check personal  plugins. The call returns the plugin as the portal serves it after the check. If no plugin  has this name after the check, the call returns 404. To install a new version, use  `POST api/2.0/settings/webplugins`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/refresh-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String** | The plugin to check, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`. It is neither  the localized display name nor the JavaScript object name in `pluginName`. | 

### Return type

[**WebPluginWrapper**](WebPluginWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let name = "name_example" // String | The plugin to check, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`. It is neither  the localized display name nor the JavaScript object name in `pluginName`.

// Refresh a web plugin
do {
    let response = try await SettingsWebpluginsApi.refreshWebPlugin(name: name)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setMemberWebPlugin**
```swift
    open class func setMemberWebPlugin(userId: UUID, name: String, setMemberWebPluginRequest: SetMemberWebPluginRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MemberWebPluginWrapper
```

Switches a personal web plugin of a member on or off for that member. Take the member from `createBy` and the  name from `name` of `GET api/2.0/settings/personalwebplugins/plugins`. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call also returns 403  while the installation turns off web plugins. It works on the plugins of every member, the owner included. The  call changes data, and you can repeat it with the same body. A call that keeps the state changes nothing.  The call ignores the case of the name. It keeps the settings the member saved. The member can switch the  plugin on again. A member who is not a DocSpace admin cannot while the portal limits developer tools to  administrators. Nor can a guest, or anyone while the installation turns off personal plugins. The call returns 400 if `userId` is not a valid GUID or the body  cannot be read. It returns 404 if the member has no plugin with this name. To remove the plugin, use  `DELETE api/2.0/settings/personalwebplugins/plugins/{userId}/{name}`.  The call returns 409 while another change of the member's personal plugins is still running.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/set-member-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userId** | **UUID** | The member who installed the plugin for themselves: the `id` of the `createBy` object that  `GET api/2.0/settings/personalwebplugins/plugins` returns with the plugin. | 
 **name** | **String** | The plugin, by the manifest name that `GET api/2.0/settings/personalwebplugins/plugins` publishes as `name`. | 
 **setMemberWebPluginRequest** | [**SetMemberWebPluginRequest**](SetMemberWebPluginRequest.md) | The state the plugin is to have for the member. | 

### Return type

[**MemberWebPluginWrapper**](MemberWebPluginWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let userId = 987 // UUID | The member who installed the plugin for themselves: the `id` of the `createBy` object that  `GET api/2.0/settings/personalwebplugins/plugins` returns with the plugin.
let name = "name_example" // String | The plugin, by the manifest name that `GET api/2.0/settings/personalwebplugins/plugins` publishes as `name`.
let setMemberWebPluginRequest = SetMemberWebPluginRequest(enabled: false) // SetMemberWebPluginRequest | The state the plugin is to have for the member.

// Switch a member's web plugin
do {
    let response = try await SettingsWebpluginsApi.setMemberWebPlugin(userId: userId, name: name, setMemberWebPluginRequest: setMemberWebPluginRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateWebPlugin**
```swift
    open class func updateWebPlugin(name: String, webPluginRequest: WebPluginRequest, personal: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Switches an installed web plugin on or off and saves its settings string. Without `personal`, it changes a  portal plugin. With `personal` set to true, it changes one of the caller's personal plugins. Take the name, in  any case, from the `name` field of `GET api/2.0/settings/webplugins`. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. With `personal` set to true,  any signed-in user can call it, except a guest. A guest gets 403. The call also returns 403 while the  installation turns off web plugins. With `personal`, it also returns 403 while the installation turns off  personal plugins. While the portal limits developer tools to DocSpace admins, other callers can only switch a  personal plugin off. A call with `enabled` true or with other settings returns 403.  The call changes data. The body replaces the stored state and settings, so you can repeat the  call with the same body. Switching a portal plugin on adds its manifest domains to the portal Content Security Policy. Switching it  off removes them. Switching a plugin on can add domains that make a policy header too large. Then the call  returns 403 and changes nothing. A concurrent portal policy change can still give 403 after the switch. A  personal switch-on still succeeds when the check fails or a concurrent change overtakes it. The caller's pages  then get the portal header. A personal plugin keeps its state for the caller alone. The call returns  400 if the body has no `settings` or `settings` is too long. If no plugin has this name, the call returns 404. To install a plugin, use  `POST api/2.0/settings/webplugins`.  With `personal`, the call returns 409 while another change of the caller's personal plugins is still running.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-web-plugin/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **name** | **String** | The plugin to change, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`, so it cannot be read off the interface. | 
 **webPluginRequest** | [**WebPluginRequest**](WebPluginRequest.md) | The whole state the plugin is to have afterwards. It replaces what was stored instead of merging into it, so  both the enabled flag and the settings have to be sent every time. | 
 **personal** | **Bool** | Whether the plugin to change is the calling user's personal plugin rather than a plugin of the portal. | [optional] 

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let name = "name_example" // String | The plugin to change, by the manifest name `GET api/2.0/settings/webplugins` publishes as `name`, matched  without regard to case. It is neither the localized display name nor the JavaScript object name in  `pluginName`, so it cannot be read off the interface.
let webPluginRequest = WebPluginRequest(enabled: true, settings: "settings_example") // WebPluginRequest | The whole state the plugin is to have afterwards. It replaces what was stored instead of merging into it, so  both the enabled flag and the settings have to be sent every time.
let personal = false // Bool | Whether the plugin to change is the calling user's personal plugin rather than a plugin of the portal. (optional)

// Update a web plugin
do {
    try await SettingsWebpluginsApi.updateWebPlugin(name: name, webPluginRequest: webPluginRequest, personal: personal)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

