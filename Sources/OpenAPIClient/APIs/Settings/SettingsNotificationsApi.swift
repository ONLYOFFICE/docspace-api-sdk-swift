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

open class SettingsNotificationsApi {

    /**
     Get notification channels
     
     See also:
     REST API Reference for getNotificationChannels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-notification-channels/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: NotificationChannelStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNotificationChannels(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NotificationChannelStatusWrapper {
        return try await getNotificationChannelsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get notification channels
     
     See also:
     REST API Reference for getNotificationChannels Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-notification-channels/
     
     - GET /api/2.0/settings/notification/channels
     - Returns the channels this installation can use to deliver notifications, each with `isEnabled`. The channel  names are `email.sender` for letters and `telegram.sender` for Telegram messages. The list describes the  installation and the portal, so every user gets the same answer. Any signed-in user can call it, including a  guest. The call is read-only. A channel appears only if the notification service configures a sender with that  name. An empty list means the configuration names no channel this build supports. The call always reports  `email.sender` as enabled when it is listed. It reports `telegram.sender` as enabled only while the portal  stores a Telegram bot name and token. To store them, use `POST api/2.0/settings/authservice`. An enabled  channel says nothing about the caller. To get Telegram messages, a user also connects their own Telegram  account. To get the link, use `GET api/2.0/settings/telegram/link`. To check the result, use  `GET api/2.0/settings/telegram/check`. To read which kinds of notification a user receives, use  `GET api/2.0/settings/notification/{type}`.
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
     - returns: RequestBuilder<NotificationChannelStatusWrapper> 
     */
    open class func getNotificationChannelsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NotificationChannelStatusWrapper> {
        let localVariablePath = "/api/2.0/settings/notification/channels"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<NotificationChannelStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check notification availability
     
     See also:
     REST API Reference for getNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-notification-settings/
     - parameter type: (path) The kind of notification being asked about. A value outside the defined set fails the call rather than  falling back to a default. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: NotificationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNotificationSettings(type: NotificationType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NotificationSettingsWrapper {
        return try await getNotificationSettingsWithRequestBuilder(type: type, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check notification availability
     
     See also:
     REST API Reference for getNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-notification-settings/
     
     - GET /api/2.0/settings/notification/{type}
     - Returns whether one kind of notification is turned on for the calling user. Set the kind in the route `type`.  Kinds 0 and 1 are the new-item badges and the room activity letters. Kinds 2 and 3 are the daily feed digest  and the tips letters. Any signed-in user can call it, including a guest. The call is read-only and reads only  the caller's own settings. Badges are on by default. Kinds 1, 2, and 3 are off until  `POST api/2.0/settings/notification` turns them on. The call returns 400 if `type` is not one of these kinds.  To list the muted rooms, use `GET api/2.0/settings/notification/rooms`. To list the delivery channels, use  `GET api/2.0/settings/notification/channels`.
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
     - parameter type: (path) The kind of notification being asked about. A value outside the defined set fails the call rather than  falling back to a default. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<NotificationSettingsWrapper> 
     */
    open class func getNotificationSettingsWithRequestBuilder(type: NotificationType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NotificationSettingsWrapper> {
        var localVariablePath = "/api/2.0/settings/notification/{type}"
        let typePreEscape = "\(APIHelper.mapValueToPathItem(type))"
        let typePostEscape = typePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{type}", with: typePostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<NotificationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get muted rooms
     
     See also:
     REST API Reference for getRoomsNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-notification-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomsNotificationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsNotificationSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomsNotificationSettingsWrapper {
        return try await getRoomsNotificationSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get muted rooms
     
     See also:
     REST API Reference for getRoomsNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-notification-settings/
     
     - GET /api/2.0/settings/notification/rooms
     - Returns the IDs of the rooms the calling user has muted, as `disabledRooms`. Any signed-in user can call it,  including a guest. The call is read-only and reads only the caller's own list. An empty list means no room is  muted. The list is in the order the rooms were added, without paging. It holds the IDs as  `POST api/2.0/settings/notification/rooms` stored them. So it can hold numeric portal room IDs and string IDs  of third-party rooms. An ID stays in the list after its room is deleted. For a muted room, the portal leaves  its activity out of the hourly room digest and the daily feed. It also skips that room's immediate letters.  The Files responses hide its new-item counters. Muting a room changes nothing for its other members. To turn  whole kinds of notification on or off, use `POST api/2.0/settings/notification`.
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
     - returns: RequestBuilder<RoomsNotificationSettingsWrapper> 
     */
    open class func getRoomsNotificationSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomsNotificationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/notification/rooms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomsNotificationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set notification status
     
     See also:
     REST API Reference for setNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-notification-settings/
     - parameter notificationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: NotificationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setNotificationSettings(notificationSettingsRequestDto: NotificationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NotificationSettingsWrapper {
        return try await setNotificationSettingsWithRequestBuilder(notificationSettingsRequestDto: notificationSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set notification status
     
     See also:
     REST API Reference for setNotificationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-notification-settings/
     
     - POST /api/2.0/settings/notification
     - Turns one kind of notification on or off for the calling user. Kinds 0 and 1 of `type` are the new-item badges  and the room activity letters. Kinds 2 and 3 are the daily feed digest and the tips letters. Any signed-in  user can call it, including a guest. It changes data only in the caller's own settings. You can repeat it  with the same body. With badges off, the Files responses show `new` as 0 and mark files as muted. With room  activity off, the hourly room digest and immediate room letters, such as mentions, stop. Turning off  kind 2 or 3 stops the daily digest or the tips letters. The call returns the request as sent, not the stored  state. If `type` is not one of these kinds, the call stores nothing but still returns it. So check the result  with `GET api/2.0/settings/notification/{type}`. The call returns 400 if the body cannot be read or has no  `type`. To mute a single room, use `POST api/2.0/settings/notification/rooms`.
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
     - parameter notificationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<NotificationSettingsWrapper> 
     */
    open class func setNotificationSettingsWithRequestBuilder(notificationSettingsRequestDto: NotificationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NotificationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/notification"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: notificationSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<NotificationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Mute or unmute a room
     
     See also:
     REST API Reference for setRoomsNotificationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-rooms-notification-status/
     - parameter roomsNotificationsSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomsNotificationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRoomsNotificationStatus(roomsNotificationsSettingsRequestDto: RoomsNotificationsSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomsNotificationSettingsWrapper {
        return try await setRoomsNotificationStatusWithRequestBuilder(roomsNotificationsSettingsRequestDto: roomsNotificationsSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Mute or unmute a room
     
     See also:
     REST API Reference for setRoomsNotificationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-rooms-notification-status/
     
     - POST /api/2.0/settings/notification/rooms
     - Mutes or unmutes one room for the calling user. Set `mute` to true to mute the room, or to false to unmute it.  Any signed-in user can call it, including a guest. It changes data only in the caller's own list. One call  changes one room. A repeated call with the same body changes nothing. Name the room in `roomsId`, as a numeric  portal room ID or a string ID of a third-party room. The call checks neither that the room exists nor that the  caller can access it. So it stores a mistyped ID as sent. For a muted room, the portal leaves its activity out  of the hourly room digest and the daily feed. It also skips that room's immediate letters. The Files responses  hide its new-item counters. They stop offering the `mute` action on rooms when badges, room activity, and the  daily feed are all off. This call still works then. It returns the whole updated list, like  `GET api/2.0/settings/notification/rooms`.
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
     - parameter roomsNotificationsSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomsNotificationSettingsWrapper> 
     */
    open class func setRoomsNotificationStatusWithRequestBuilder(roomsNotificationsSettingsRequestDto: RoomsNotificationsSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomsNotificationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/notification/rooms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomsNotificationsSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomsNotificationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
