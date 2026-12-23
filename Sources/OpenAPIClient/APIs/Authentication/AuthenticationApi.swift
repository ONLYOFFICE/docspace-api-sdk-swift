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

open class AuthenticationApi {

    /**
     Authenticate a user
     
     See also:
     REST API Reference for authenticateMe Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/authenticate-me/
     - parameter authRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuthenticationTokenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func authenticateMe(authRequestDto: AuthRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuthenticationTokenWrapper {
        return try await authenticateMeWithRequestBuilder(authRequestDto: authRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Authenticate a user
     
     See also:
     REST API Reference for authenticateMe Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/authenticate-me/
     
     - POST /api/2.0/authentication
     - Signs a user in to the current portal and returns an authentication token. If the user has a second factor, the  call returns what that factor needs instead. Send `userName` with `password` or `passwordHash`, a confirmation  link in `confirmData`, or a third-party account. Anyone can call it without signing in. The call changes data.  Each successful call opens a new session. You can repeat it with the same password or third-party account. After  a sign-in with a `confirmData` link, a repeated call with this link returns 404. A new `culture` also becomes  the user's language. With SMS codes on, the answer has `sms` and no `token`. Without an activated phone number,  `confirmUrl` holds a phone activation link for `POST api/2.0/authentication/setphone`. Otherwise the call sends  an SMS code. It sends none while an earlier code is still valid. After too many codes for the number, the call  returns 403. With an authenticator app on, the answer has  `tfa` and no `token`. Before the app is connected, the answer also has its setup key in `tfaKey`. To finish such  a sign-in, send the code to `POST api/2.0/authentication/{code}`. The call returns 401 for a wrong password, an  unknown user, or a rejected third-party account. It also returns 401 if the portal does not allow third-party  sign-in. A rejected `confirmData` key or its unknown user returns 404. The call returns 403 for a disabled user,  a wrong CAPTCHA, or too many failed attempts. Failed attempts count per user name and IP address. During a  block, a solved CAPTCHA in `recaptchaResponse` lets the call through. The portal's login settings set the  attempt limit and the block time. If `confirmData.email` is not an email address, the call returns 400.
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
     - parameter authRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuthenticationTokenWrapper> 
     */
    open class func authenticateMeWithRequestBuilder(authRequestDto: AuthRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuthenticationTokenWrapper> {
        let localVariablePath = "/api/2.0/authentication"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: authRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuthenticationTokenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Authenticate a user by code
     
     See also:
     REST API Reference for authenticateMeFromBodyWithCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/authenticate-me-from-body-with-code/
     - parameter code: (path) The two-factor authentication code. Send the same value as the `code` of the request body, which is the one the handler reads.      - parameter authWithCodeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuthenticationTokenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func authenticateMeFromBodyWithCode(code: String, authWithCodeRequestDto: AuthWithCodeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuthenticationTokenWrapper {
        return try await authenticateMeFromBodyWithCodeWithRequestBuilder(code: code, authWithCodeRequestDto: authWithCodeRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Authenticate a user by code
     
     See also:
     REST API Reference for authenticateMeFromBodyWithCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/authenticate-me-from-body-with-code/
     
     - POST /api/2.0/authentication/{code}
     - Finishes a two-factor sign-in with a one-time code and returns the authentication token. Call it after `POST  api/2.0/authentication` returns `sms` or `tfa`. Send the same credentials again, with the code in `code`. With  SMS codes on, the call checks an SMS code. Otherwise it checks an authenticator app code or a backup code.  Anyone can call it without signing in. The call changes data. An SMS code or a backup code works only once, so a  repeated call returns 401. An app code is accepted again for up to 5 minutes, and each call opens a new session.  An accepted SMS code cancels the other codes and activates the phone number. The first accepted app code  connects the app and creates backup codes. A new `culture` also becomes the user's language. The answer has  `token`, and `sms` or `tfa` shows the checked factor. To get a new SMS code, use `POST  api/2.0/authentication/sendsms`. The call returns 401 for a wrong, empty, or expired code. It also returns 401  if the user has no second factor. After too many wrong SMS codes, even a right one returns 401, by default for  up to 10 minutes. More app code attempts than the portal's login attempt limit return 401 until one minute  passes without attempts. A wrong password or an unknown user also returns 401. The call returns 403 for a  disabled user or too many failed password attempts. A rejected key in `confirmData` returns 404. If  `confirmData.email` is not an email address, the call returns 400.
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
     - parameter code: (path) The two-factor authentication code. Send the same value as the `code` of the request body, which is the one the handler reads. 
     - parameter authWithCodeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuthenticationTokenWrapper> 
     */
    open class func authenticateMeFromBodyWithCodeWithRequestBuilder(code: String, authWithCodeRequestDto: AuthWithCodeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuthenticationTokenWrapper> {
        var localVariablePath = "/api/2.0/authentication/{code}"
        let codePreEscape = "\(APIHelper.mapValueToPathItem(code))"
        let codePostEscape = codePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{code}", with: codePostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: authWithCodeRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuthenticationTokenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check a confirmation link
     
     See also:
     REST API Reference for checkConfirm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-confirm/
     - parameter checkConfirmRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ConfirmWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkConfirm(checkConfirmRequestDto: CheckConfirmRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ConfirmWrapper {
        return try await checkConfirmWithRequestBuilder(checkConfirmRequestDto: checkConfirmRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check a confirmation link
     
     See also:
     REST API Reference for checkConfirm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-confirm/
     
     - POST /api/2.0/authentication/confirm
     - Checks the key of a confirmation link and returns whether the link can still be used. Links include  invitations, phone activation, password changes, and portal deletion. Take `key`, `type`, and the other values  from the query string of the link. If `key` is empty, the call uses the confirmation cookie of this `type`.  Anyone can call it without signing in, even on an unpaid, suspended, or blocked portal. For a signed-out  caller, the call is read-only. It does not accept an invitation or sign anyone in. A signed-in caller with a  room's shared invitation link joins that room with the link's role. The call also counts one use of that link.  A repeated call changes nothing. For a signed-in caller, a valid invitation link returns `UserExisted` instead  of `Ok`. Follow only an `Ok` result with the action of the link. For an invitation, use `POST api/2.0/people`  with `fromInviteLink`. For a sign-in link, use `POST api/2.0/authentication` with `confirmData`. If the  portal's IP restrictions block the caller, an invitation link returns 403. The call returns 400 if `email` is  not a valid email address.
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
     - parameter checkConfirmRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ConfirmWrapper> 
     */
    open class func checkConfirmWithRequestBuilder(checkConfirmRequestDto: CheckConfirmRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ConfirmWrapper> {
        let localVariablePath = "/api/2.0/authentication/confirm"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkConfirmRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ConfirmWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check authentication
     
     See also:
     REST API Reference for getIsAuthentificated Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-authentificated/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsAuthentificated(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getIsAuthentificatedWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check authentication
     
     See also:
     REST API Reference for getIsAuthentificated Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-authentificated/
     
     - GET /api/2.0/authentication
     - Returns whether the request carries a valid sign-in to the current portal. The call checks the authentication  cookie or the token in the `Authorization` header. Anyone can call it without signing in. It is read-only and  also works while the portal is unpaid. It returns `true` for a signed-in user and `false` in every other case.  A `false` result gives no reason. The token may be missing, malformed, expired, or revoked. To sign in again,  use `POST api/2.0/authentication`. To learn who the caller is, use `GET api/2.0/people/@self`.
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
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func getIsAuthentificatedWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/authentication"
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
     Log out
     
     See also:
     REST API Reference for logout Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/logout/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func logout(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await logoutWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Log out
     
     See also:
     REST API Reference for logout Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/logout/
     
     - POST /api/2.0/authentication/logout
     - Ends the session of the authentication cookie that comes with the request. The token of that session stops  working, and the call clears the portal cookies. A token sent only in the `Authorization` header stays valid.  To end such a session, use `PUT api/2.0/security/activeconnections/logout/{loginEventId}`. Anyone can call it  without signing in. Without a session cookie, the call ends nothing. You can repeat it. Other sessions of the  user stay open. To end them, use `PUT api/2.0/security/activeconnections/logoutallexceptthis`. For a user who  signed in through SSO, the call can return a single logout URL. It does so when SSO is on and has an SLO  address. Open this URL to end the session at the identity provider too. For other users, the result is empty.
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
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func logoutWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/authentication/logout"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set a mobile phone
     
     See also:
     REST API Reference for saveMobilePhone Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-mobile-phone/
     - parameter mobileRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuthenticationTokenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveMobilePhone(mobileRequestDto: MobileRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuthenticationTokenWrapper {
        return try await saveMobilePhoneWithRequestBuilder(mobileRequestDto: mobileRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set a mobile phone
     
     See also:
     REST API Reference for saveMobilePhone Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-mobile-phone/
     
     - POST /api/2.0/authentication/setphone
     - Saves the phone number of a user and sends an SMS code to it. Use it when `POST api/2.0/authentication`  returns `sms` with a phone activation link in `confirmUrl`. Sign the request with the confirmation token from  that link. An anonymous call or an invalid or expired link returns 401. An authentication token alone returns  403. The call changes data. It saves the number as not activated. The number becomes activated when  `POST api/2.0/authentication/{code}` accepts a code sent to it. If a code sent to this number is still valid,  the call sends no new SMS. You can repeat it to change a number that is not activated yet. The answer has no  token. To send another code, use `POST api/2.0/authentication/sendsms`. If the number of the account is already  activated, the call returns 409 and changes nothing. A number without digits returns 400. If SMS codes are on  for the user but the portal cannot send them, the call returns 405. It still saves the number but sends no  SMS.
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
     - parameter mobileRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuthenticationTokenWrapper> 
     */
    open class func saveMobilePhoneWithRequestBuilder(mobileRequestDto: MobileRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuthenticationTokenWrapper> {
        let localVariablePath = "/api/2.0/authentication/setphone"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: mobileRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuthenticationTokenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send SMS code
     
     See also:
     REST API Reference for sendSmsCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-sms-code/
     - parameter authRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuthenticationTokenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendSmsCode(authRequestDto: AuthRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuthenticationTokenWrapper {
        return try await sendSmsCodeWithRequestBuilder(authRequestDto: authRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send SMS code
     
     See also:
     REST API Reference for sendSmsCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-sms-code/
     
     - POST /api/2.0/authentication/sendsms
     - Sends a new SMS code to the stored phone number of a user. Use it to resend the code after `POST  api/2.0/authentication` returns `sms`. The call checks the credentials in the body as `POST  api/2.0/authentication` does. Anyone can call it without signing in. Each call sends another SMS and counts  toward the SMS usage of the portal. Earlier codes stay valid until they expire, by default after 10 minutes. The  first accepted code cancels every code of the number. By default, a number gets at most 6 codes until its newest  code expires or a code is accepted. You can repeat the call up to this limit. After it, wait until the newest  code expires. The answer has no token. To finish the sign-in, send the code to `POST  api/2.0/authentication/{code}`. The call returns 401 for a wrong password or an unknown user. It returns 403 for  a disabled user or after too many failed attempts. A rejected key in `confirmData` returns 404. If the user has  no stored phone number, the call returns 400. If SMS codes are off on the portal or for the user, it returns  405.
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
     - parameter authRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuthenticationTokenWrapper> 
     */
    open class func sendSmsCodeWithRequestBuilder(authRequestDto: AuthRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuthenticationTokenWrapper> {
        let localVariablePath = "/api/2.0/authentication/sendsms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: authRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuthenticationTokenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
