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

open class SettingsTelegramApi {

    /**
     Check the Telegram connection
     
     See also:
     REST API Reference for checkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-telegram/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TelegramStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TelegramStatusWrapper {
        return try await checkTelegramWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the Telegram connection
     
     See also:
     REST API Reference for checkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-telegram/
     
     - GET /api/2.0/settings/telegram/check
     - Returns whether the current user's account is linked to the portal's Telegram bot. Linking needs a bot that  `POST api/2.0/settings/authservice` configures for the portal. Any signed-in user can call it, including a  guest. The call is read-only and covers only the caller's own account. The `status` field is `unlinked`,  `linked`, or `linking`. The value `linking` means the user got a registration link but has not opened it in  Telegram yet. This state ends when the user opens the link or the link expires. The `username` field is  filled only when `status` is `linked`. To start linking, use `GET api/2.0/settings/telegram/link`. To remove  a link, use `DELETE api/2.0/settings/telegram/link`.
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
     - returns: RequestBuilder<TelegramStatusWrapper> 
     */
    open class func checkTelegramWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TelegramStatusWrapper> {
        let localVariablePath = "/api/2.0/settings/telegram/check"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TelegramStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Telegram link
     
     See also:
     REST API Reference for linkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-telegram/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func linkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await linkTelegramWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Telegram link
     
     See also:
     REST API Reference for linkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-telegram/
     
     - GET /api/2.0/settings/telegram/link
     - Returns the personal `t.me` link that connects the current user's account to the portal's Telegram bot. After  linking, the portal can send the user notifications in Telegram. Linking needs a bot that  `POST api/2.0/settings/authservice` configures for the portal. Without a bot name, the call returns an empty  link. Any signed-in user can call it, including a guest. The call changes data. If the user has no valid registration token, it issues a new one. A repeated call  returns the same link while the token is valid. The token expires in 20 minutes by default. After that, call  this operation again for a new link. The user completes linking by opening the link in Telegram. Then poll  `GET api/2.0/settings/telegram/check` until `status` is `linked`. To remove a link, use  `DELETE api/2.0/settings/telegram/link`.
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
    open class func linkTelegramWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/telegram/link"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unlink Telegram
     
     See also:
     REST API Reference for unlinkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-telegram/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unlinkTelegram(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await unlinkTelegramWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unlink Telegram
     
     See also:
     REST API Reference for unlinkTelegram Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-telegram/
     
     - DELETE /api/2.0/settings/telegram/link
     - Deletes the link between the current user's account and the portal's Telegram bot. After this call, the  portal no longer sends the user notifications in Telegram. Any signed-in user can call it, including a guest.  The call deletes only the caller's own link, and other members keep theirs. The call changes data, and you can  repeat it. It returns `true` both when it deleted a link and when there was none. The chat stays in the user's  Telegram. The bot settings of the portal and the other notification channels do not change. To list the channels of the portal, use `GET api/2.0/settings/notification/channels`. To link the  account again, use `GET api/2.0/settings/telegram/link`.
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
    open class func unlinkTelegramWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/telegram/link"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
