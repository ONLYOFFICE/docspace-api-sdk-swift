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

open class PeopleThirdPartyAccountsApi {

    /**
     Get third-party providers
     
     See also:
     REST API Reference for getThirdPartyAuthProviders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-third-party-auth-providers/
     - parameter inviteView: (query) Set it to true when the list is rendered on an invitation page: the providers that cannot be used to accept an  invitation, `twitter` and `appleid`, are then left out. It defaults to false, which returns every enabled  provider. (optional)     - parameter settingsView: (query) Set it to true when the list is rendered on a settings page, to get login URLs that open in a popup window.  With the default false the URL still opens in a popup for a desktop browser, and switches to a redirect only  for a mobile browser or for the DocSpace desktop application. (optional)     - parameter clientCallback: (query) The name of the client-side function the popup calls back when the provider authorization finishes. It is  placed into the returned URLs as they are, and it is only used by the popup mode. (optional)     - parameter fromOnly: (query) Keeps only the named provider, compared case-insensitively against the lowercase provider names such as  `google` or `microsoft`; the special value `openid` selects `google`. Omit it to get every enabled provider. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AccountInfoArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getThirdPartyAuthProviders(inviteView: Bool? = nil, settingsView: Bool? = nil, clientCallback: String? = nil, fromOnly: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AccountInfoArrayWrapper {
        return try await getThirdPartyAuthProvidersWithRequestBuilder(inviteView: inviteView, settingsView: settingsView, clientCallback: clientCallback, fromOnly: fromOnly, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get third-party providers
     
     See also:
     REST API Reference for getThirdPartyAuthProviders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-third-party-auth-providers/
     
     - GET /api/2.0/people/thirdparty/providers
     - Returns the third-party identity providers that the portal has turned on. Each item has the URL that starts  sign-in with that provider. Anyone can call it without signing in. The call is read-only. An empty list means  that the portal has no provider turned on. The `linked` field shows if the provider is linked to the account  of the caller. For an anonymous caller, `linked` is always false. The portal sets the order, but a caller in  China gets `weixin` first. If `fromOnly` is set, the call keeps only that provider. The value `openid`  selects `google`. With `inviteView`, the call leaves out the providers that cannot accept an invitation. With  `settingsView` or `inviteView`, the URLs always open in a popup. Otherwise, a URL redirects only for a mobile  browser or the desktop app. To link a provider to your account, use  `PUT api/2.0/people/thirdparty/linkaccount`. To create an account through a provider, use  `POST api/2.0/people/thirdparty/signup`.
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
     - parameter inviteView: (query) Set it to true when the list is rendered on an invitation page: the providers that cannot be used to accept an  invitation, `twitter` and `appleid`, are then left out. It defaults to false, which returns every enabled  provider. (optional)
     - parameter settingsView: (query) Set it to true when the list is rendered on a settings page, to get login URLs that open in a popup window.  With the default false the URL still opens in a popup for a desktop browser, and switches to a redirect only  for a mobile browser or for the DocSpace desktop application. (optional)
     - parameter clientCallback: (query) The name of the client-side function the popup calls back when the provider authorization finishes. It is  placed into the returned URLs as they are, and it is only used by the popup mode. (optional)
     - parameter fromOnly: (query) Keeps only the named provider, compared case-insensitively against the lowercase provider names such as  `google` or `microsoft`; the special value `openid` selects `google`. Omit it to get every enabled provider. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AccountInfoArrayWrapper> 
     */
    open class func getThirdPartyAuthProvidersWithRequestBuilder(inviteView: Bool? = nil, settingsView: Bool? = nil, clientCallback: String? = nil, fromOnly: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AccountInfoArrayWrapper> {
        let localVariablePath = "/api/2.0/people/thirdparty/providers"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "inviteView": (wrappedValue: inviteView?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "settingsView": (wrappedValue: settingsView?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "clientCallback": (wrappedValue: clientCallback?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "fromOnly": (wrappedValue: fromOnly?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AccountInfoArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Link a third-party account
     
     See also:
     REST API Reference for linkThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-third-party-account/
     - parameter linkAccountRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func linkThirdPartyAccount(linkAccountRequestDto: LinkAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await linkThirdPartyAccountWithRequestBuilder(linkAccountRequestDto: linkAccountRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Link a third-party account
     
     See also:
     REST API Reference for linkThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-third-party-account/
     
     - PUT /api/2.0/people/thirdparty/linkaccount
     - Links a third-party identity to the account of the caller. After this call, the account can sign in through  that provider. First, complete the sign-in that a URL of `GET api/2.0/people/thirdparty/providers` starts.  Then pass the `serializedProfile` that this sign-in returns. Any signed-in user can call it. If the portal  tariff does not include third-party sign-in, the call returns 403. A standalone installation always includes  it. The call changes data and returns no body. The call returns 400 if `serializedProfile` is empty, comes  from another portal, or is already linked to an account. It also returns 400 if the sign-in at the provider  ended with an error. So a repeated call returns 400. If the user  cancelled the sign-in at the provider, the call returns 200 and links nothing. To check the link, read  `linked` in `GET api/2.0/people/thirdparty/providers`. To delete a link, use  `DELETE api/2.0/people/thirdparty/unlinkaccount`.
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
     - parameter linkAccountRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func linkThirdPartyAccountWithRequestBuilder(linkAccountRequestDto: LinkAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/people/thirdparty/linkaccount"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: linkAccountRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Sign up with a provider
     
     See also:
     REST API Reference for signupThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/signup-third-party-account/
     - parameter signupAccountRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func signupThirdPartyAccount(signupAccountRequestDto: SignupAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeWrapper {
        return try await signupThirdPartyAccountWithRequestBuilder(signupAccountRequestDto: signupAccountRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Sign up with a provider
     
     See also:
     REST API Reference for signupThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/signup-third-party-account/
     
     - POST /api/2.0/people/thirdparty/signup
     - Creates an account from a third-party identity and accepts the invitation of `key`. So a person can join by  signing in with a provider instead of a password. Pass the `serializedProfile` that the provider sign-in  returns. Anyone can call it without signing in. Instead, the call needs the key of a valid invitation link. If  the link is invalid or expired, the call returns 403. The invitation link sets the user type of the new  account. The value of `employeeType` only selects the kind of link to check. The call changes data. If an  account already has this identity or its email, the call links the provider to that account. It then returns  that account. It creates no second one. So a repeated call with a valid key returns the same profile and sends no  emails. If that account is not activated yet, the call returns 403. For a room invitation link, the call also  adds the account to the room. A repeat gives the account the room role of the link again. Each call with a room  link counts as one use of the link. So after the last allowed use of the link, a repeat returns 403. The call  returns 200 with an empty body if the user cancelled the sign-in. The body is also empty if the portal fails to  create the account. So check the body, not only the status. A `weixin` or `nextcloud` identity has no email. For  it, the portal generates an email. The account then stays in the `AutoGenerated` activation state. The call  returns 400 if `key` or `serializedProfile` is missing. A `serializedProfile` from another portal also returns 400. It also  returns 400 if the sign-in at the provider ended with an error. An identity without an email the portal can use  also returns 400. If the room of the invitation link has as many members as the plan allows, the call returns 402.  Raises the `user.created` webhook only when the call creates a new account.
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
     - parameter signupAccountRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeWrapper> 
     */
    open class func signupThirdPartyAccountWithRequestBuilder(signupAccountRequestDto: SignupAccountRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeWrapper> {
        let localVariablePath = "/api/2.0/people/thirdparty/signup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: signupAccountRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unlink a third-party account
     
     See also:
     REST API Reference for unlinkThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-third-party-account/
     - parameter provider: (query) The name of the provider to unlink, in the lowercase form `GET api/2.0/people/thirdparty/providers` returns,  such as `google` or `microsoft`. A name that is not linked to the calling profile is accepted and changes  nothing. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unlinkThirdPartyAccount(provider: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await unlinkThirdPartyAccountWithRequestBuilder(provider: provider, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unlink a third-party account
     
     See also:
     REST API Reference for unlinkThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-third-party-account/
     
     - DELETE /api/2.0/people/thirdparty/unlinkaccount
     - Deletes the link between the account of the caller and a third-party provider. A later sign-in through that  provider links the account again if the provider returns its email. The account itself stays, with its password.  Any signed-in user can call it. The call changes data and returns no body. If the provider is not linked, the  call changes nothing and returns 200. So you can repeat it. To link the provider again, use `PUT  api/2.0/people/thirdparty/linkaccount`.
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
     - parameter provider: (query) The name of the provider to unlink, in the lowercase form `GET api/2.0/people/thirdparty/providers` returns,  such as `google` or `microsoft`. A name that is not linked to the calling profile is accepted and changes  nothing. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func unlinkThirdPartyAccountWithRequestBuilder(provider: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/people/thirdparty/unlinkaccount"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "provider": (wrappedValue: provider?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
