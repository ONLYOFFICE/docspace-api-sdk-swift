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

open class SettingsEncryptionApi {

    /**
     Get the storage encryption progress
     
     See also:
     REST API Reference for getStorageEncryptionProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-progress/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DoubleNullableWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getStorageEncryptionProgress(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DoubleNullableWrapper {
        return try await getStorageEncryptionProgressWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the storage encryption progress
     
     See also:
     REST API Reference for getStorageEncryptionProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-progress/
     
     - GET /api/2.0/settings/encryption/progress
     - Returns the progress of the encryption or decryption run of the installation storage, as a percentage from 0  to 100. To start a run, use `POST api/2.0/settings/encryption/start`. To see its direction, use  `GET api/2.0/settings/encryption/settings`. Any signed-in user can call it. The call is read-only. This is the  call to poll. Repeat it until the value reaches 100. The server keeps the final value for one minute after the  run ends. After that, and when no run exists, the response is empty. So poll at least once a minute. In a custom  build, the call returns -1. The call returns 415 if the installation does not offer encryption or is not  self-hosted.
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
     - returns: RequestBuilder<DoubleNullableWrapper> 
     */
    open class func getStorageEncryptionProgressWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DoubleNullableWrapper> {
        let localVariablePath = "/api/2.0/settings/encryption/progress"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DoubleNullableWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the storage encryption settings
     
     See also:
     REST API Reference for getStorageEncryptionSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getStorageEncryptionSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionSettingsWrapper {
        return try await getStorageEncryptionSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the storage encryption settings
     
     See also:
     REST API Reference for getStorageEncryptionSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-storage-encryption-settings/
     
     - GET /api/2.0/settings/encryption/settings
     - Returns the encryption state of the installation storage and whether users get an email when a run starts. The  response never includes the encryption password. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get an empty body, not an error. The call also returns an empty  body if the installation is not self-hosted. The same happens if it has no encryption or limits the access  space. It returns an empty body on any other error too. So an empty body does not mean that encryption is off.  The call is read-only. To follow a run, use `GET api/2.0/settings/encryption/progress`. To start one, use  `POST api/2.0/settings/encryption/start`.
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
     - returns: RequestBuilder<EncryptionSettingsWrapper> 
     */
    open class func getStorageEncryptionSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/encryption/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the storage encryption
     
     See also:
     REST API Reference for startStorageEncryption Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-storage-encryption/
     - parameter storageEncryptionRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startStorageEncryption(storageEncryptionRequestDto: StorageEncryptionRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await startStorageEncryptionWithRequestBuilder(storageEncryptionRequestDto: storageEncryptionRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the storage encryption
     
     See also:
     REST API Reference for startStorageEncryption Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-storage-encryption/
     
     - POST /api/2.0/settings/encryption/start
     - Starts encryption of the local storage of the installation, or decryption if the data is already encrypted. The  saved encryption state sets the direction. The run covers all portals of the installation. First, reset a  third-party storage with `DELETE api/2.0/settings/storage` and a CDN with `DELETE api/2.0/settings/storage/cdn`.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call also returns 403 if the installation is not self-hosted or limits the access space. The call  queues work and deletes the backup schedules of all portals. Every portal stays unavailable until the run ends.  Repeat `GET api/2.0/settings/encryption/progress` until it returns 100. During a run, a repeated call returns  403. After the run, a repeated call starts the opposite run. The server generates the password and never  returns it. To email every user before the portals go down, set `notifyUsers` to true. The call returns `true`  when the run is queued. In a custom build, it returns `false` and starts nothing. The call returns 415 if the  installation does not offer encryption. It also returns 415 if the current portal uses a third-party storage  or CDN. If a backup of any portal is running, the call returns 409. If the portal is not paid, the call returns  402.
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
     - parameter storageEncryptionRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func startStorageEncryptionWithRequestBuilder(storageEncryptionRequestDto: StorageEncryptionRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/encryption/start"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: storageEncryptionRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
