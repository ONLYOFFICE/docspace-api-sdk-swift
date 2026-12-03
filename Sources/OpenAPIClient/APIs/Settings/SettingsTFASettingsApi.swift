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

open class SettingsTFASettingsApi {

    /**
     Get the TFA backup codes
     
     See also:
     REST API Reference for getTfaAppCodes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-app-codes/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TfaAppCodeArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTfaAppCodes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaAppCodeArrayWrapper {
        return try await getTfaAppCodesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the TFA backup codes
     
     See also:
     REST API Reference for getTfaAppCodes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-app-codes/
     
     - GET /api/2.0/settings/tfaappcodes
     - Returns the backup codes of the current user's authenticator app, including the spent ones. At sign-in, each  backup code can replace a code from the app once. Any signed-in user can call it, always for their own account.  There is no way to read the codes of another account. If the authenticator method is unavailable or off on the  portal, or no app is linked, the call returns 405. To link an app, use `GET api/2.0/settings/tfaapp/confirm` and  then `POST api/2.0/settings/tfaapp/validate`. The call is read-only. The portal generates the codes when the app  is first linked. To replace the whole set, use `PUT api/2.0/settings/tfaappnewcodes`. By default, there are five  codes of six characters. The installation can set another number and length.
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
     - returns: RequestBuilder<TfaAppCodeArrayWrapper> 
     */
    open class func getTfaAppCodesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TfaAppCodeArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaappcodes"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TfaAppCodeArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get TFA confirmation data
     
     See also:
     REST API Reference for getTfaConfirmData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-confirm-data/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TfaConfirmDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTfaConfirmData(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaConfirmDataWrapper {
        return try await getTfaConfirmDataWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get TFA confirmation data
     
     See also:
     REST API Reference for getTfaConfirmData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-confirm-data/
     
     - GET /api/2.0/settings/tfaapp/confirm
     - Returns the confirmation link that the current user follows to pass the portal two-factor step. Any signed-in  user can call it, always for their own account. If the portal policy does not require TFA from the caller, the  response body is empty. With the SMS method, the call is read-only and fills only `url`. The link activates a  phone while the account has no activated number. After that, it authorizes the phone. With the authenticator  method, the call changes data. It issues a new confirmation key and sets it as a cookie. Earlier keys stay valid  for one hour by default. The link activates an app while none is linked. Once one is linked, it verifies a code.  If the portal last turned TFA off and the app was linked over a day ago, the call unlinks it. To send the code  from that flow, use `POST api/2.0/settings/tfaapp/validate`. To read the portal policy, use  `GET api/2.0/settings/tfaapp`.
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
     - returns: RequestBuilder<TfaConfirmDataWrapper> 
     */
    open class func getTfaConfirmDataWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TfaConfirmDataWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaapp/confirm"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TfaConfirmDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the TFA settings
     
     See also:
     REST API Reference for getTfaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TfaSettingsArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTfaSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaSettingsArrayWrapper {
        return try await getTfaSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the TFA settings
     
     See also:
     REST API Reference for getTfaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tfa-settings/
     
     - GET /api/2.0/settings/tfaapp
     - Returns the two-factor authentication methods the portal offers, with the portal-wide state of each. The list  has at most two entries, `sms` and `app`. Each entry appears only if the installation offers its method. Its  `available` field says if the portal can turn it on. An empty list means the portal offers neither method. Any  signed-in user can call it. The call is read-only. It returns the portal policy, not the caller's own linked  app. To change the policy, use `PUT api/2.0/settings/tfaapp`. To read your own backup codes, use `GET  api/2.0/settings/tfaappcodes`.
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
     - returns: RequestBuilder<TfaSettingsArrayWrapper> 
     */
    open class func getTfaSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TfaSettingsArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaapp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TfaSettingsArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Generate the TFA setup code
     
     See also:
     REST API Reference for tfaAppGenerateSetupCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-app-generate-setup-code/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TfaSetupCodeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func tfaAppGenerateSetupCode(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaSetupCodeWrapper {
        return try await tfaAppGenerateSetupCodeWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Generate the TFA setup code
     
     See also:
     REST API Reference for tfaAppGenerateSetupCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-app-generate-setup-code/
     
     - GET /api/2.0/settings/tfaapp/setup
     - Returns the secret that the current user enters in an authenticator app, as a QR code and a key. Sign the  request with the confirmation token of a `TfaActivation` link. With an ordinary sign-in token, the call returns  403. The sign-in flow or `GET api/2.0/settings/tfaapp/confirm` issues that link. The  authenticator method must be the current portal policy, and the account must have no app linked. Otherwise, the  call returns 405. To replace a linked app, first unlink it with `PUT api/2.0/settings/tfaappnewapp`. The first  call changes data and creates the secret. Later calls return the same secret until the app is unlinked. To  finish the setup, send a code from the app to `POST api/2.0/settings/tfaapp/validate`. The call works even when  the portal payment is overdue.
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
     - returns: RequestBuilder<TfaSetupCodeWrapper> 
     */
    open class func tfaAppGenerateSetupCodeWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TfaSetupCodeWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaapp/setup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TfaSetupCodeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Validate the TFA code
     
     See also:
     REST API Reference for tfaValidateAuthCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-validate-auth-code/
     - parameter tfaValidateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func tfaValidateAuthCode(tfaValidateRequestDto: TfaValidateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await tfaValidateAuthCodeWithRequestBuilder(tfaValidateRequestDto: tfaValidateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Validate the TFA code
     
     See also:
     REST API Reference for tfaValidateAuthCode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/tfa-validate-auth-code/
     
     - POST /api/2.0/settings/tfaapp/validate
     - Checks a two-factor code for the account of the confirmation link. Then it completes the pending TFA step. Sign  the request with the confirmation token of a `TfaActivation` or `TfaAuth` link. The sign-in flow or  `GET api/2.0/settings/tfaapp/confirm` issues that link. With an ordinary sign-in token, the call returns 403. It  accepts a code from the app or an unused backup code, which it spends. The call changes data and signs the  account in. It clears the confirmation cookie, but the key stays valid for one hour by default. A repeat with  that key accepts the same app code for 5 minutes. It signs in again and returns `false`. For a `TfaAuth` link,  send the repeat without the new session cookie. A repeat with a spent backup code returns 400. On the first  activation, it also generates the backup codes. It returns `true` for the first activation, and `false` if an  app was already linked. If the authenticator method is off on the portal, the call checks no code and returns  `false`. If the code is wrong, the call returns 400. If the account exceeds the portal login attempt limit  within a minute, the call returns 403. The call works even when the portal payment is overdue.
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
     - parameter tfaValidateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func tfaValidateAuthCodeWithRequestBuilder(tfaValidateRequestDto: TfaValidateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaapp/validate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tfaValidateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unlink the TFA application
     
     See also:
     REST API Reference for unlinkTfaApp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-tfa-app/
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unlinkTfaApp(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await unlinkTfaAppWithRequestBuilder(tfaRequestDto: tfaRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unlink the TFA application
     
     See also:
     REST API Reference for unlinkTfaApp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-tfa-app/
     
     - PUT /api/2.0/settings/tfaappnewapp
     - Unlinks the authenticator app from an account. While the portal requires TFA, the account must link a new app at  its next sign-in. To reset your own app, pass your own ID in `id`. Only the portal owner can reset the app of  another account. Other callers get 403, including DocSpace admins. The call also returns 403 for a missing or  unknown `id`, the empty GUID, or a terminated account. If the authenticator method is unavailable on the portal  or the account has no app linked, the call returns 405. The call changes data and cannot be undone. It deletes  the app and the backup codes of the account. It also signs out all sessions of the account. For your own  account, it then sets a new session cookie. A repeated call returns 405. For your own account, the call returns  the activation link to follow next and sets its confirmation cookie. For another account, the call returns an  empty string and emails its user about the reset. The portal policy does not change. The account links a new app  through `GET api/2.0/settings/tfaapp/confirm`. To turn TFA off for everyone, use `PUT api/2.0/settings/tfaapp`.  The call returns 400 if a body field is unreadable, such as an `id` that is not a GUID.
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
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func unlinkTfaAppWithRequestBuilder(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaappnewapp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tfaRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Regenerate the TFA backup codes
     
     See also:
     REST API Reference for updateTfaAppCodes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-app-codes/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TfaAppCodeArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateTfaAppCodes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TfaAppCodeArrayWrapper {
        return try await updateTfaAppCodesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Regenerate the TFA backup codes
     
     See also:
     REST API Reference for updateTfaAppCodes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-app-codes/
     
     - PUT /api/2.0/settings/tfaappnewcodes
     - Replaces the current user's backup codes with a new set and returns it. Use it after the old codes are spent or  may have leaked. Any signed-in user can call it, always for their own account. If the authenticator method is  unavailable on the portal or no app is linked, the call returns 405. The call changes data, and the old codes  stop working immediately. Store the new codes before you leave the response. Do not repeat it. Each call creates  another set and discards the previous one, so a retry returns different codes. The new codes are unused. By  default, there are five codes of six characters. The installation can set another number and length. The secret  of the linked app does not change, so the app keeps working. To read the current set without a change, use  `GET api/2.0/settings/tfaappcodes`.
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
     - returns: RequestBuilder<TfaAppCodeArrayWrapper> 
     */
    open class func updateTfaAppCodesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TfaAppCodeArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaappnewcodes"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TfaAppCodeArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the TFA settings
     
     See also:
     REST API Reference for updateTfaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings/
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateTfaSettings(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await updateTfaSettingsWithRequestBuilder(tfaRequestDto: tfaRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the TFA settings
     
     See also:
     REST API Reference for updateTfaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings/
     
     - PUT /api/2.0/settings/tfaapp
     - Sets the portal-wide two-factor authentication policy. With `type` `1`, it switches on the SMS method, and with  `2`, the authenticator app. With `0`, it turns TFA off. Switching one method on switches the  other off. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. If `id` or `mandatoryUsers` names the portal owner while `id` is not the caller, the call  returns 403. The call changes data and replaces the trusted and mandatory lists. Switching a method on signs out  every session on the portal, including the caller's. With `type` `1` or `2`, a repeated call saves the same  policy and signs everyone out again. You can repeat a call that turns TFA off. It returns `true` if it switched  a method on. It returns `false` if it turned TFA off. To also get the caller's own confirmation link, use  `PUT api/2.0/settings/tfaappwithlink`. If the method is unavailable on the portal or SMS has no provider, the  call returns 405. The call returns 400 for a missing, unreadable or unknown `type`, or a malformed ID. It also  returns 400 if a `trustedIps` entry is not an address, range, or CIDR block. Then the policy stays as it was. It  works even when the portal payment is overdue.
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
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func updateTfaSettingsWithRequestBuilder(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaapp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tfaRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update TFA settings with a link
     
     See also:
     REST API Reference for updateTfaSettingsLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings-link/
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateTfaSettingsLink(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await updateTfaSettingsLinkWithRequestBuilder(tfaRequestDto: tfaRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update TFA settings with a link
     
     See also:
     REST API Reference for updateTfaSettingsLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tfa-settings-link/
     
     - PUT /api/2.0/settings/tfaappwithlink
     - Sets the portal-wide two-factor policy as `PUT api/2.0/settings/tfaapp` does. It also returns the caller's own  confirmation link. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. If `id` or `mandatoryUsers` names the portal owner while `id` is not the caller, the call  returns 403. With `type` `0`, the call turns TFA off. The call changes data. Switching a method on signs  out every session on the portal. With `type` `1` or `2`, a repeated call signs everyone out again and returns a  new link. You can repeat a call that turns TFA off. The call returns an empty string if it turned TFA off or the  caller is exempt. Usually, the caller is exempt through their own address in `trustedIps`. For the authenticator  method, the call sets the link's cookie but does not return its value. To get the value, use  `GET api/2.0/settings/tfaapp/confirm`, which issues a new link. If the method is unavailable on the portal or  SMS has no provider, the call returns 405. A missing, unreadable or unknown `type` returns 400. A malformed  ID returns 400 too. A `trustedIps` entry that is not an address, range, or CIDR block returns 400 as well.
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
     - parameter tfaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func updateTfaSettingsLinkWithRequestBuilder(tfaRequestDto: TfaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/tfaappwithlink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tfaRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
