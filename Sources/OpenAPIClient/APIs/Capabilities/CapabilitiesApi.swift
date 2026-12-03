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

open class CapabilitiesApi {

    /**
     Get portal capabilities
     
     See also:
     REST API Reference for getPortalCapabilities Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-capabilities/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CapabilitiesWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalCapabilities(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CapabilitiesWrapper {
        return try await getPortalCapabilitiesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get portal capabilities
     
     See also:
     REST API Reference for getPortalCapabilities Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-capabilities/
     
     - GET /api/2.0/capabilities
     - Returns the portal sign-in methods: LDAP, external identity providers, SAML single sign-on, and the built-in  identity server. A login app calls it before the user signs in. Anyone can call it without signing  in. It also works while the portal is not paid. The call is read-only. Only the `providers` list depends on  the caller. Its order follows the country of the caller's IP address. On a server installation, mobile apps  do not get Facebook and Apple ID in it. If the portal cannot read the settings of a method, it reports the  method as off. The call still succeeds. The answer holds no settings of these methods. To read them, use  `GET api/2.0/settings/ssov2` and `GET api/2.0/settings/authservice`. Both need the EditPortalSettings  permission, which the portal owner and DocSpace admins have.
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
     - returns: RequestBuilder<CapabilitiesWrapper> 
     */
    open class func getPortalCapabilitiesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CapabilitiesWrapper> {
        let localVariablePath = "/api/2.0/capabilities"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CapabilitiesWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
