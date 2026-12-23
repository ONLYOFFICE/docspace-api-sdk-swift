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

open class SecurityFirebaseApi {

    /**
     Register a push device
     
     See also:
     REST API Reference for docRegisterPusnNotificationDevice Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/doc-register-pusn-notification-device/
     - parameter firebaseRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FirebaseDeviceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func docRegisterPusnNotificationDevice(firebaseRequestDto: FirebaseRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FirebaseDeviceWrapper {
        return try await docRegisterPusnNotificationDeviceWithRequestBuilder(firebaseRequestDto: firebaseRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Register a push device
     
     See also:
     REST API Reference for docRegisterPusnNotificationDevice Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/doc-register-pusn-notification-device/
     
     - POST /api/2.0/settings/push/docregisterdevice
     - Registers a mobile device of the calling user for push notifications of the Documents app. First get the  device's Firebase token on the device. The call stores the token with the initial `isSubscribed` state. Any  signed-in user can call it, including a guest. Each registration belongs to the caller and the current portal.  The call changes data, and you can repeat it with the same body. If the token is already registered, the call  returns the stored registration unchanged. It then ignores `isSubscribed`. To turn an existing registration on  or off, use `PUT api/2.0/settings/push/docsubscribe`. In the response, `application` is always `doc`. Only a  subscribed device gets room activity messages, such as an invitation to a room or a new document. The  installation also needs Firebase credentials to send them. If `firebaseDeviceToken` is longer than 255  characters, the call returns 400.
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
     - parameter firebaseRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FirebaseDeviceWrapper> 
     */
    open class func docRegisterPusnNotificationDeviceWithRequestBuilder(firebaseRequestDto: FirebaseRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FirebaseDeviceWrapper> {
        let localVariablePath = "/api/2.0/settings/push/docregisterdevice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: firebaseRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FirebaseDeviceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set push subscription
     
     See also:
     REST API Reference for subscribeDocumentsPushNotification Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/subscribe-documents-push-notification/
     - parameter firebaseRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FirebaseDeviceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func subscribeDocumentsPushNotification(firebaseRequestDto: FirebaseRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FirebaseDeviceWrapper {
        return try await subscribeDocumentsPushNotificationWithRequestBuilder(firebaseRequestDto: firebaseRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set push subscription
     
     See also:
     REST API Reference for subscribeDocumentsPushNotification Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/subscribe-documents-push-notification/
     
     - PUT /api/2.0/settings/push/docsubscribe
     - Changes the push subscription of one registered device of the calling user in the Documents app. Send the  device's Firebase token with `isSubscribed` true to turn notifications on, or false to turn them off. First  register the device with `POST api/2.0/settings/push/docregisterdevice`. Any signed-in user can call it,  including a guest. The call matches only registrations of the caller on the current portal. It changes only  the subscription state, never the token. The call changes data, and you can repeat it with the same body. It  returns the updated registration. An empty response means that no registration of the caller has this token.  Then nothing changes, so register the device and call again. A device that is turned off keeps its token but  gets no messages. Other devices of the same account do not change. The kinds of notification an account gets  are a separate setting, returned by `GET api/2.0/settings/notification/{type}`. If the request body cannot be  read, the call returns 400.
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
     - parameter firebaseRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FirebaseDeviceWrapper> 
     */
    open class func subscribeDocumentsPushNotificationWithRequestBuilder(firebaseRequestDto: FirebaseRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FirebaseDeviceWrapper> {
        let localVariablePath = "/api/2.0/settings/push/docsubscribe"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: firebaseRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FirebaseDeviceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
