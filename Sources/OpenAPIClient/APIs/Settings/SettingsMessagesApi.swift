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

open class SettingsMessagesApi {

    /**
     Enable or disable administrator messages
     
     See also:
     REST API Reference for enableAdminMessageSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/enable-admin-message-settings/
     - parameter turnOnAdminMessageSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func enableAdminMessageSettings(turnOnAdminMessageSettingsRequestDto: TurnOnAdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await enableAdminMessageSettingsWithRequestBuilder(turnOnAdminMessageSettingsRequestDto: turnOnAdminMessageSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Enable or disable administrator messages
     
     See also:
     REST API Reference for enableAdminMessageSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/enable-admin-message-settings/
     
     - POST /api/2.0/settings/messagesettings
     - Turns on or off the contact form of the sign-in page for visitors who cannot get into the portal. The form  sends their message to the DocSpace admins. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. Send `turnOn` as `true` to show the form, or `false` to hide  it. The change covers the whole portal and applies to the next sign-in page. The call changes data, and you  can repeat it with the same body. It returns a localized confirmation message, not the stored flag. To read  the flag without signing in, use `GET api/2.0/settings` and its `enableAdmMess` field. That field is also  `true` while the portal's payment has lapsed, even if the form is turned off here. The form sends messages  with `POST api/2.0/settings/sendadmmail`. This setting does not change the notifications that admins get as  portal members. To subscribe to those, use `POST api/2.0/settings/notification`.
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
     - parameter turnOnAdminMessageSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func enableAdminMessageSettingsWithRequestBuilder(turnOnAdminMessageSettingsRequestDto: TurnOnAdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/messagesettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: turnOnAdminMessageSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send a message to the administrator
     
     See also:
     REST API Reference for sendAdminMail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-admin-mail/
     - parameter adminMessageSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendAdminMail(adminMessageSettingsRequestDto: AdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await sendAdminMailWithRequestBuilder(adminMessageSettingsRequestDto: adminMessageSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send a message to the administrator
     
     See also:
     REST API Reference for sendAdminMail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-admin-mail/
     
     - POST /api/2.0/settings/sendadmmail
     - Sends a message to the DocSpace admins from someone who cannot get into the portal. This is the contact form  of the sign-in page. First, turn the form on with `POST api/2.0/settings/messagesettings`. While the portal's  payment has lapsed, the form works without that. The `enableAdmMess` field of `GET api/2.0/settings` shows  whether the form works. If the form is off, the call returns 405. Anyone can call it without signing in. The  call returns 400 if `email` is not a valid address or `message` is empty without its markup.  If the caller is not signed in and the installation has a CAPTCHA, `recaptchaResponse` must carry a solved  challenge. If it is missing or not accepted, the call returns 403. The call queues the letter to the admins  subscribed to admin notifications. So a success means that the portal accepted the message, not that anyone  read it. It returns a localized confirmation message. Do not repeat it, since each call sends another letter.  The portal limits attempts per network address. More attempts return 429.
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
     - parameter adminMessageSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func sendAdminMailWithRequestBuilder(adminMessageSettingsRequestDto: AdminMessageSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/sendadmmail"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: adminMessageSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send an invitation email
     
     See also:
     REST API Reference for sendJoinInviteMail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-join-invite-mail/
     - parameter adminMessageBaseSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendJoinInviteMail(adminMessageBaseSettingsRequestDto: AdminMessageBaseSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await sendJoinInviteMailWithRequestBuilder(adminMessageBaseSettingsRequestDto: adminMessageBaseSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send an invitation email
     
     See also:
     REST API Reference for sendJoinInviteMail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-join-invite-mail/
     
     - POST /api/2.0/settings/sendjoininvite
     - Sends an email with a join link to the address in the request. This is the self-registration behind the  register link of the sign-in page. First, the portal needs a trusted-domain policy, which  `POST api/2.0/settings/maildomainsettings` saves. Without one, the call returns 405 to every caller. The  `enabledJoin` field of `GET api/2.0/settings` shows whether the portal has such a policy. Anyone can call it  without signing in. The call returns 400 if `email` is not a valid ASCII address or already belongs to a  member. It also returns 400 if the address is outside the trusted domains of the policy. The invitee becomes a  member only after following the link. The trusted-domain settings make the new member a user or a room admin.  When the portal's paid places are taken, the new member is always a user. If the installation limits  invitations, each sent email spends one of `invitationLimit`. A success returns a localized confirmation  message. Do not repeat the call. Each call sends another email. After 11 calls from one network address, each  less than 2 minutes after the one before, the call returns 429.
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
     - parameter adminMessageBaseSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func sendJoinInviteMailWithRequestBuilder(adminMessageBaseSettingsRequestDto: AdminMessageBaseSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/sendjoininvite"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: adminMessageBaseSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
