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

open class SecurityOAuth2Api {

    /**
     Generate JWT token
     
     See also:
     REST API Reference for generateJwtToken Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-jwt-token/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func generateJwtToken(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await generateJwtTokenWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Generate JWT token
     
     See also:
     REST API Reference for generateJwtToken Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-jwt-token/
     
     - GET /api/2.0/security/oauth2/token
     - Issues a JWT that identifies the caller to the identity service. That service stores the OAuth2 apps of the  installation. Any signed-in user can call it, including a guest. The token always describes the caller, never  another user. The installation signs it with its own key, and it expires after five minutes. The token  carries the user ID, name, and email, and the portal ID and address. It also says if the caller is a DocSpace  admin or a guest. Last, it says if the developer tools setting opens OAuth2 apps to all users. Send the token  to the identity service in the `x-signature` header. This API does not accept it instead of the token of  `POST api/2.0/authentication`. The call is read-only and returns the token as a plain string. Request a new  token before each exchange instead of storing it.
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
    open class func generateJwtTokenWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/security/oauth2/token"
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
}
