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

open class SecurityCSPApi {

    /**
     Configure CSP settings
     
     See also:
     REST API Reference for configureCsp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-csp/
     - parameter cspRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CspWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func configureCsp(cspRequestDto: CspRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CspWrapper {
        return try await configureCspWithRequestBuilder(cspRequestDto: cspRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Configure CSP settings
     
     See also:
     REST API Reference for configureCsp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-csp/
     
     - POST /api/2.0/security/csp
     - Replaces the list of external domains that the Content Security Policy of the portal trusts. It returns the  stored list and the policy header of the portal. It also returns the value for the page of a private item's  link. Send the complete list in `domains`. An empty or omitted list restores the built-in policy of the portal.  Every domain becomes an allowed source for scripts, styles, images, fonts, frames, media, and connections.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. The call changes data for the whole portal, and you can repeat it with the same body. The call returns 400  for an unreadable body, an invalid address, or an entry with non-ASCII characters. It then saves nothing. It  also returns 403 if the built header is larger than the installation allows, 15 KB by default. To read the  current policy, use `GET api/2.0/security/csp`.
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
     - parameter cspRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CspWrapper> 
     */
    open class func configureCspWithRequestBuilder(cspRequestDto: CspRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CspWrapper> {
        let localVariablePath = "/api/2.0/security/csp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: cspRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CspWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get CSP settings
     
     See also:
     REST API Reference for getCspSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-csp-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CspWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCspSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CspWrapper {
        return try await getCspSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get CSP settings
     
     See also:
     REST API Reference for getCspSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-csp-settings/
     
     - GET /api/2.0/security/csp
     - Returns the Content Security Policy of the portal, with the allowed external domains and the full header  value. It also returns `privateLinkHeader`. That narrower value is for the page of a private item's link.  Anyone can call it without signing in, from any origin. The call is read-only. To skip an unchanged  policy, send the `Last-Modified` value of an earlier answer in `If-Modified-Since`. Send the value exactly  as you got it. If the policy has not changed since then, the call returns 304 with an empty body. With the  `asc_personal_csp` cookie, a signed-in member's header also allows their enabled personal plugins' domains.  A personal plugin that a portal or installation-wide plugin shadows adds no domains. A header that would  grow too large keeps the portal's domains only. A member with the cookie and personal domains never gets  304. Newly loaded pages may get a member's earlier header for up to a day. A re-cached portal header over  the size limit returns 403. The `domains` field and `privateLinkHeader` stay the portal's. The list call  `GET api/2.0/settings/webplugins` without `personal` sets or clears the cookie. Calls with `personal` to  `POST api/2.0/settings/webplugins` and to `PUT` or `DELETE api/2.0/settings/webplugins/{name}` do the same.  To change the allowed domains, use `POST api/2.0/security/csp`, which requires the EditPortalSettings  permission.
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
     - returns: RequestBuilder<CspWrapper> 
     */
    open class func getCspSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CspWrapper> {
        let localVariablePath = "/api/2.0/security/csp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CspWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
