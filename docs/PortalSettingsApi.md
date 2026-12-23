# PortalSettingsApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**continuePortal**](PortalSettingsApi.md#continueportal) | **PUT** /api/2.0/portal/continue | Restore a portal
[**deletePortal**](PortalSettingsApi.md#deleteportal) | **DELETE** /api/2.0/portal/delete | Delete a portal
[**getPortalInformation**](PortalSettingsApi.md#getportalinformation) | **GET** /api/2.0/portal | Get portal information
[**getPortalPath**](PortalSettingsApi.md#getportalpath) | **GET** /api/2.0/portal/path | Get a path to the portal
[**sendDeleteInstructions**](PortalSettingsApi.md#senddeleteinstructions) | **POST** /api/2.0/portal/delete | Send removal instructions
[**sendSuspendInstructions**](PortalSettingsApi.md#sendsuspendinstructions) | **POST** /api/2.0/portal/suspend | Send suspension instructions
[**suspendPortal**](PortalSettingsApi.md#suspendportal) | **PUT** /api/2.0/portal/suspend | Deactivate a portal
[**unblockPortal**](PortalSettingsApi.md#unblockportal) | **PUT** /api/2.0/portal/unblock | Unblock a portal


# **continuePortal**
```swift
    open class func continuePortal(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Makes a deactivated portal active again, so its users can sign in. Sign the request with the confirmation  token from the second link of the email that `POST api/2.0/portal/suspend` sends. An ordinary sign-in token  does not work here. The call changes data, and you can repeat it. An active portal stays active. The call  returns no data. To check the result, read `status` from `GET api/2.0/portal`. The call cannot bring back a  deleted portal.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/continue-portal/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Restore a portal
do {
    try await PortalSettingsApi.continuePortal()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deletePortal**
```swift
    open class func deletePortal(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Deletes the portal with its rooms, files, accounts, settings, and OAuth apps. Its domain then stops serving  the portal. Sign the request with the confirmation token from the email that `POST api/2.0/portal/delete`  sends. The call also checks that the token belongs to the portal owner. Other callers get 403, including an  ordinary sign-in token. The call cannot be undone, and no operation restores the portal. To keep the content,  first start a backup with `POST api/2.0/backup/startbackup`. The call also works while the portal is unpaid.  Do not repeat it. The portal emails the owner a confirmation. The call returns the absolute URL of a feedback  form to send the owner to. To deactivate the portal instead, use `POST api/2.0/portal/suspend`. On a server  installation, you cannot delete the last space. Spaces with limited access do not count. For the last space,  the call returns 400. If the OAuth service refuses to delete the OAuth apps of the portal, the call returns 403.  If it fails, the call returns 502. In both cases the call keeps the portal.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-portal/).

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


// Delete a portal
do {
    let response = try await PortalSettingsApi.deletePortal()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalInformation**
```swift
    open class func getPortalInformation(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantWrapper
```

Returns the record of the current portal, with its name, alias, owner, language, time zone, status, and dates.  Any signed-in user can call it, including a guest. A caller with the EditPortalSettings permission, which the  portal owner and DocSpace admins have, gets the full record. Other callers get an object with only `tenantId`  filled. So check `tenantAlias` for null first. The call is read-only and also works while the portal is  unpaid. To read the portal settings, use `GET api/2.0/settings`. To read the tariff and the quota, use  `GET api/2.0/portal/tariff` and `GET api/2.0/portal/quota`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-information/).

### Parameters
This endpoint does not need any parameter.

### Return type

[**TenantWrapper**](TenantWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Get portal information
do {
    let response = try await PortalSettingsApi.getPortalInformation()
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPortalPath**
```swift
    open class func getPortalPath(virtualPath: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper
```

Returns the absolute URL of a path on the portal, with the scheme, the current domain, and the virtual root.  Any signed-in user can call it, including a guest. The call is read-only. It does not check the path or the  access of the caller to it. An empty `virtualPath` returns the portal root. The call adds a path that starts  with `/` to the root and resolves `~/` against the virtual root. It returns a value that starts with  `http://`, `https://`, or `mailto:` unchanged. The answer is a JSON string. It has the current domain, so  after a rename the call returns the new domain.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-path/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **virtualPath** | **String** | The path to resolve. It is taken as it is: an omitted or empty value yields the portal root, a value starting  with `/` is appended to that root, a value starting with `~/` is resolved against the virtual root, and one  that already begins with `http://`, `https://` or `mailto:` is handed back unchanged. Nothing checks that the  path exists or that the caller may open it. | [optional] 

### Return type

[**StringWrapper**](StringWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let virtualPath = "virtualPath_example" // String | The path to resolve. It is taken as it is: an omitted or empty value yields the portal root, a value starting  with `/` is appended to that root, a value starting with `~/` is resolved against the virtual root, and one  that already begins with `http://`, `https://` or `mailto:` is handed back unchanged. Nothing checks that the  path exists or that the caller may open it. (optional)

// Get a path to the portal
do {
    let response = try await PortalSettingsApi.getPortalPath(virtualPath: virtualPath)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendDeleteInstructions**
```swift
    open class func sendDeleteInstructions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Sends the portal owner an email with the link that deletes the portal. This call does not change the portal.  Only the portal owner can call it. Other callers get 403, including a DocSpace admin. The call also works while  the portal is unpaid. By default, a repeated call within 10 minutes of the email sends nothing and returns 200.  A later call sends a new email, and the links of earlier emails keep working for 7 days by default. If the  portal has payments and is not on trial, the email also warns that the subscription stops renewing. The link  signs `DELETE api/2.0/portal/delete`, which deletes the portal and cannot be undone. To deactivate the portal  instead, use `POST api/2.0/portal/suspend`. On a server installation, you cannot delete the last space. Spaces  with limited access do not count. For the last space, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-delete-instructions/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Send removal instructions
do {
    try await PortalSettingsApi.sendDeleteInstructions()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendSuspendInstructions**
```swift
    open class func sendSuspendInstructions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Sends the portal owner an email with the links that deactivate the portal and make it active again. This call  does not change the portal. Only the portal owner can call it. Other callers get 403, including a DocSpace  admin. The call also works while the portal is unpaid. By default, a repeated call within 10 minutes of the  email sends nothing and returns 200. A later call sends a new email, and the links of earlier emails keep  working. The first link signs `PUT api/2.0/portal/suspend`, and the second signs `PUT api/2.0/portal/continue`.  By default, the first link works for 7 days, and the second never expires. To delete the portal instead, use  `POST api/2.0/portal/delete`. On a server installation, you cannot deactivate the last space. Spaces with  limited access do not count. For the last space, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/send-suspend-instructions/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Send suspension instructions
do {
    try await PortalSettingsApi.sendSuspendInstructions()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **suspendPortal**
```swift
    open class func suspendPortal(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Deactivates the portal. Its users can no longer work in it, and its rooms, files, and accounts stay. Sign the  request with the confirmation token from the first link of the email that `POST api/2.0/portal/suspend` sends.  The call also checks that the token belongs to the portal owner. Other callers get 403, including an ordinary  sign-in token. The call changes data. After it, the portal returns 404 for most calls, and a repeated call also  returns 404. To make the portal active again, use `PUT api/2.0/portal/continue` with the second link of the  email. To delete the portal for good, use `DELETE api/2.0/portal/delete`. On a server installation, you cannot  deactivate the last space. Spaces with limited access do not count. For the last space, the call returns 400.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/suspend-portal/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Deactivate a portal
do {
    try await PortalSettingsApi.suspendPortal()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unblockPortal**
```swift
    open class func unblockPortal(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse)
```

Unblocks the portal after the retention policy blocked it for a long time without use. Its users can then sign  in again. Sign the request with the confirmation token from the unblocking link in the retention email to the  owner. An ordinary sign-in token gets 403. The call changes data and makes the portal active. It also restarts  the retention count. A repeated call returns 401. It also returns 401 for an invalid link, an earlier block's  link, or a portal that is not blocked. The call returns no data. To check the status, read `tenantStatus` from  `GET api/2.0/settings`, which a blocked portal still answers. A lapsed paid tariff stays unpaid, so renew it  next. The emails of a free portal have no such link, and support unblocks it. The call does not bring back a  deleted portal or one that its owner deactivated. To make a deactivated portal active, use  `PUT api/2.0/portal/continue`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/unblock-portal/).

### Parameters
This endpoint does not need any parameter.

### Return type

Void (empty response body)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient


// Unblock a portal
do {
    try await PortalSettingsApi.unblockPortal()
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

