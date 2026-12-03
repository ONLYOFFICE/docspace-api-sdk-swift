//
//  Copyright (c) Ascensio System SIA 2026
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.

import Foundation

open class SettingsSecurityApi {

    /**
     Get enabled modules
     
     See also:
     REST API Reference for getEnabledModules Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-enabled-modules/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: EnabledModuleArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEnabledModules(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EnabledModuleArrayWrapper {
        return try await getEnabledModulesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get enabled modules
     
     See also:
     REST API Reference for getEnabledModules Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-enabled-modules/
     
     - GET /api/2.0/settings/security/modules
     - Returns the portal modules that the calling user can open now. Each entry has the product class name in `id` and  the display name in `title`. Both values are HTML-encoded. Any signed-in user can call it. The call is read-only  and takes no parameters. The list depends on the caller. It leaves out hidden modules, modules whose access rules  exclude the caller, and nested sub-modules. Entries follow the portal's own module order, not the alphabet. An  empty list means the installation registers no such modules. This is the normal case on DocSpace, not an error.  The `id` values are class names, not module GUIDs. Do not pass them to `GET api/2.0/settings/security/{id}`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EnabledModuleArrayWrapper> 
     */
    open class func getEnabledModulesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EnabledModuleArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/security/modules"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EnabledModuleArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check product administrator
     
     See also:
     REST API Reference for getIsProductAdministrator Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-product-administrator/
     - parameter productId: (query) The module being asked about, by module GUID. The all-zero GUID asks about the portal itself rather than a  single module.      - parameter userId: (query) The account being asked about, by portal user ID. An ID that names no account is answered as a plain negative  rather than a failure, so a negative answer does not prove the account exists. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ProductAdministratorWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsProductAdministrator(productId: UUID, userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ProductAdministratorWrapper {
        return try await getIsProductAdministratorWithRequestBuilder(productId: productId, userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check product administrator
     
     See also:
     REST API Reference for getIsProductAdministrator Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-product-administrator/
     
     - GET /api/2.0/settings/security/administrator
     - Returns whether one user administers one portal module. The answer repeats `productId` and `userId` and adds the  `administrator` flag. The all-zero `productId` asks about the whole portal. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The  flag is `true` if the user is in the DocSpace admin group or in the module group. So a DocSpace admin is an  administrator of every module. Unknown user or module IDs give `false`, not an error. So `false` does not prove  that the user exists. The flag comes only from group membership and does not show whether the module is available.  To check that, use `GET api/2.0/settings/security/{id}`. To list all administrators of a module, use  `GET api/2.0/settings/security/administrator/{productId}`. To change the role, use  `PUT api/2.0/settings/security/administrator`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter productId: (query) The module being asked about, by module GUID. The all-zero GUID asks about the portal itself rather than a  single module. 
     - parameter userId: (query) The account being asked about, by portal user ID. An ID that names no account is answered as a plain negative  rather than a failure, so a negative answer does not prove the account exists. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ProductAdministratorWrapper> 
     */
    open class func getIsProductAdministratorWithRequestBuilder(productId: UUID, userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ProductAdministratorWrapper> {
        let localVariablePath = "/api/2.0/settings/security/administrator"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "productId": (wrappedValue: productId.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "userId": (wrappedValue: userId.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ProductAdministratorWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get password settings
     
     See also:
     REST API Reference for getPasswordSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-password-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: PasswordSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPasswordSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PasswordSettingsWrapper {
        return try await getPasswordSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get password settings
     
     See also:
     REST API Reference for getPasswordSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-password-settings/
     
     - GET /api/2.0/settings/security/password
     - Returns the password policy of the portal. It has the minimum length and the flags that require an uppercase  letter, a digit, and a special symbol. It also has regular expressions to check a password before sending it. Any  signed-in user can call it. A request signed with the confirmation token from an emailed link also works. So an  invited user or a user who resets a password can check the new password. The call works even if the portal payment  is overdue. The call is read-only. It supports `If-Modified-Since` with the `Last-Modified` value of an earlier  answer. If the policy has not changed since then, the call returns 304 with an empty body. A portal that nobody  configured requires 8 characters with all three flags off. The portal also refuses passwords over 30 characters,  and the answer does not show this limit. To change the policy, use `PUT api/2.0/settings/security/password`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PasswordSettingsWrapper> 
     */
    open class func getPasswordSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PasswordSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/security/password"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PasswordSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get product administrators
     
     See also:
     REST API Reference for getProductAdministrators Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-product-administrators/
     - parameter productId: (path) The module the operation acts on, by module GUID. The all-zero GUID stands for the portal itself rather than  for a single module, and a GUID that names no module group is answered with an empty result instead of a  failure. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getProductAdministrators(productId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeArrayWrapper {
        return try await getProductAdministratorsWithRequestBuilder(productId: productId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get product administrators
     
     See also:
     REST API Reference for getProductAdministrators Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-product-administrators/
     
     - GET /api/2.0/settings/security/administrator/{productId}
     - Returns the users who administer the portal module with the GUID `productId`. The all-zero GUID means the whole  portal. Then the list covers the DocSpace admin group and every product group, and it includes the portal owner.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. If `productId` names no group, the call returns an empty list. Entries come in  group order, with the DocSpace admin group first. A user who is in several of these groups appears once per group.  The list has no paging and no filter. To check one user against one module, use  `GET api/2.0/settings/security/administrator`. To add or remove an administrator, use  `PUT api/2.0/settings/security/administrator`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter productId: (path) The module the operation acts on, by module GUID. The all-zero GUID stands for the portal itself rather than  for a single module, and a GUID that names no module group is answered with an empty result instead of a  failure. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeArrayWrapper> 
     */
    open class func getProductAdministratorsWithRequestBuilder(productId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeArrayWrapper> {
        var localVariablePath = "/api/2.0/settings/security/administrator/{productId}"
        let productIdPreEscape = "\(APIHelper.mapValueToPathItem(productId))"
        let productIdPostEscape = productIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{productId}", with: productIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check module availability
     
     See also:
     REST API Reference for getWebItemSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-item-security-info/
     - parameter id: (path) The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWebItemSecurityInfo(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getWebItemSecurityInfoWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check module availability
     
     See also:
     REST API Reference for getWebItemSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-item-security-info/
     
     - GET /api/2.0/settings/security/{id}
     - Returns whether the calling user can open the portal module with the GUID `id`. The answer is a single boolean.  Any signed-in user can call it. The call is read-only, and the answer depends on the caller. The value `true`  means the module is registered and visible, and the caller may read it. The value `false` covers all other cases:  an unknown module, a hidden module, or a caller outside the allow-list. So `false` does not tell these cases  apart, and an unknown `id` is not an error. A value that is not a GUID does not match the route. To read the  allow-list, use `GET api/2.0/settings/security`. To list the modules the caller can open, use  `GET api/2.0/settings/security/modules`. To change access, use `PUT api/2.0/settings/security`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter id: (path) The identifier of the object the operation acts on, as the listing operation of that kind of object reports  it. It has to match the shape the route declares - a GUID where the route is typed as one - since a value of  another shape does not match the route at all and is answered as not found. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func getWebItemSecurityInfoWithRequestBuilder(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/settings/security/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get module access settings
     
     See also:
     REST API Reference for getWebItemSettingsSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-item-settings-security-info/
     - parameter ids: (query) The modules to report on, each given as a GUID and sent as a repeated query value. An entry that is not a  GUID fails the whole request as invalid. Leaving the list out asks about every module registered in the  portal, which on a DocSpace installation is none, so the answer is then empty rather than complete. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SecurityArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWebItemSettingsSecurityInfo(ids: [String]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SecurityArrayWrapper {
        return try await getWebItemSettingsSecurityInfoWithRequestBuilder(ids: ids, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get module access settings
     
     See also:
     REST API Reference for getWebItemSettingsSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-web-item-settings-security-info/
     
     - GET /api/2.0/settings/security
     - Returns the access rules of portal modules, one entry per GUID in `ids`. Entries follow the order of `ids`. Each  entry says whether the module is enabled and which groups and users may open it. Without `ids`, the call reports  every module the portal registers. DocSpace registers none, so the list is then empty. Any signed-in user can call  it. The call is read-only. If an `ids` value is not a GUID, the call returns 400. A module that nobody configured  has `enabled` set to `false`. The `users` list leaves out users the caller cannot see. So two callers can get  different lists for one module. The `isSubItem` flag is `true` for a module nested under another module. To change  the rules, use `PUT api/2.0/settings/security`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter ids: (query) The modules to report on, each given as a GUID and sent as a repeated query value. An entry that is not a  GUID fails the whole request as invalid. Leaving the list out asks about every module registered in the  portal, which on a DocSpace installation is none, so the answer is then empty rather than complete. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SecurityArrayWrapper> 
     */
    open class func getWebItemSettingsSecurityInfoWithRequestBuilder(ids: [String]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SecurityArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/security"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "ids": (wrappedValue: ids?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SecurityArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set access to modules in bulk
     
     See also:
     REST API Reference for setAccessToWebItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-access-to-web-items/
     - parameter webItemsSecurityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SecurityArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setAccessToWebItems(webItemsSecurityRequestDto: WebItemsSecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SecurityArrayWrapper {
        return try await setAccessToWebItemsWithRequestBuilder(webItemsSecurityRequestDto: webItemsSecurityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set access to modules in bulk
     
     See also:
     REST API Reference for setAccessToWebItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-access-to-web-items/
     
     - PUT /api/2.0/settings/security/access
     - Turns several portal modules on or off in one call. Each `items` entry has a module GUID in `key` and the enabled  flag in `value`. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call also returns 403 on an open portal, where everyone is admitted. The call changes  data, and you can repeat it with the same body. If a module is listed twice, the call applies only its first  entry. The body has no list of users and groups. Turning a product module on restores its last list of users and  groups. In all other cases, the call allows or denies the module for everyone. To change that list, use  `PUT api/2.0/settings/security`. If the body cannot be read or a `key` is not a GUID, the call returns 400. It  returns the resulting rules of the listed modules in the shape of `GET api/2.0/settings/security`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter webItemsSecurityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SecurityArrayWrapper> 
     */
    open class func setAccessToWebItemsWithRequestBuilder(webItemsSecurityRequestDto: WebItemsSecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SecurityArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/security/access"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: webItemsSecurityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SecurityArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set product administrator
     
     See also:
     REST API Reference for setProductAdministrator Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-product-administrator/
     - parameter securityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ProductAdministratorWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setProductAdministrator(securityRequestDto: SecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ProductAdministratorWrapper {
        return try await setProductAdministratorWithRequestBuilder(securityRequestDto: securityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set product administrator
     
     See also:
     REST API Reference for setProductAdministrator Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-product-administrator/
     
     - PUT /api/2.0/settings/security/administrator
     - Adds a portal member to the administrators of one module, or removes the member, by the `administrator` flag.  The all-zero `productId` means the DocSpace admin role for the whole portal. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. Only the portal owner can  grant the DocSpace admin role or take any role away from a DocSpace admin. Other callers get 403 for these  changes. On a free cloud plan, the call returns 402. Promoting a guest or a user takes a paid seat. If no paid  seat is left, the call returns 402. It also returns 402 for a promotion that takes a paid seat if the tariff is  restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. Removing the DocSpace admin role also removes  the member from every product group. The call changes data immediately, and you can repeat it with the same  body. It never creates a user, so invite the member first. If the body cannot be read or has no `productId` or  `userId`, the call returns 400. The call returns the identifiers and the flag as sent. To check membership, use  `GET api/2.0/settings/security/administrator`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter securityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ProductAdministratorWrapper> 
     */
    open class func setProductAdministratorWithRequestBuilder(securityRequestDto: SecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ProductAdministratorWrapper> {
        let localVariablePath = "/api/2.0/settings/security/administrator"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: securityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ProductAdministratorWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set module access
     
     See also:
     REST API Reference for setWebItemSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-web-item-security/
     - parameter webItemSecurityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SecurityArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setWebItemSecurity(webItemSecurityRequestDto: WebItemSecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SecurityArrayWrapper {
        return try await setWebItemSecurityWithRequestBuilder(webItemSecurityRequestDto: webItemSecurityRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set module access
     
     See also:
     REST API Reference for setWebItemSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-web-item-security/
     
     - PUT /api/2.0/settings/security
     - Replaces the access rule of one portal module. The rule says whether the module may be opened, and for which users  and groups. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. The call also returns 403 on an open portal, where everyone is admitted. The call changes data,  and you can repeat it with the same body. It deletes the stored subjects instead of adding to them. So send the  full list of subjects every time. If `subjects` is left out, `enabled` applies to everyone. An empty `subjects`  array gives access to everyone, whatever `enabled` says. The call returns 400 if the body cannot be read, has no  `id`, or `id` is not a GUID. It returns the resulting rule as a list with one entry, in the shape of  `GET api/2.0/settings/security`. To switch several modules in one call, use  `PUT api/2.0/settings/security/access`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter webItemSecurityRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SecurityArrayWrapper> 
     */
    open class func setWebItemSecurityWithRequestBuilder(webItemSecurityRequestDto: WebItemSecurityRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SecurityArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/security"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: webItemSecurityRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SecurityArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update password settings
     
     See also:
     REST API Reference for updatePasswordSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-password-settings/
     - parameter passwordSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PasswordSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updatePasswordSettings(passwordSettingsRequestDto: PasswordSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PasswordSettingsWrapper {
        return try await updatePasswordSettingsWithRequestBuilder(passwordSettingsRequestDto: passwordSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update password settings
     
     See also:
     REST API Reference for updatePasswordSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-password-settings/
     
     - PUT /api/2.0/settings/security/password
     - Updates the password policy of the portal with `minLength`, `upperCase`, `digits`, and `specSymbols`. The call  replaces all four values, and a flag left out of the body is stored as `false`. So first read the policy with  `GET api/2.0/settings/security/password`. Then send it back with your change. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes data, and you  can repeat it with the same body. The new policy applies only to passwords set after this call. Existing passwords  keep working, and nobody is asked to change them. The call returns 400 if the body cannot be read, `minLength` is  missing, or `minLength` is out of range. It returns the stored policy with its regular expressions.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter passwordSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PasswordSettingsWrapper> 
     */
    open class func updatePasswordSettingsWithRequestBuilder(passwordSettingsRequestDto: PasswordSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PasswordSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/security/password"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: passwordSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PasswordSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
