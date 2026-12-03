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

open class SettingsIPRestrictionsApi {

    /**
     Get IP restrictions
     
     See also:
     REST API Reference for getIpRestrictions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-ip-restrictions/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: IpRestrictionArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIpRestrictions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IpRestrictionArrayWrapper {
        return try await getIpRestrictionsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get IP restrictions
     
     See also:
     REST API Reference for getIpRestrictions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-ip-restrictions/
     
     - GET /api/2.0/settings/iprestrictions
     - Returns the IP restriction list of the current portal, the addresses allowed to reach it. Each entry has its `id`  and the `forAdmin` flag. An entry with `forAdmin` admits only DocSpace admins. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only and  honours `If-None-Match`. The list has no defined order. On a portal without restrictions, the list is empty, and  an empty list blocks nobody. The portal owner and the installation's own networks are never blocked. If it holds  the `ETag` of an earlier answer, unchanged addresses return 304 with an empty body. The `ETag` covers only the  addresses, so a change of `forAdmin` alone also returns 304. To check whether the restrictions are enforced, use  `GET api/2.0/settings/iprestrictions/settings`. To replace the whole list, use  `PUT api/2.0/settings/iprestrictions`. It takes addresses, not the IDs returned here. You cannot add or delete a  single entry.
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
     - returns: RequestBuilder<IpRestrictionArrayWrapper> 
     */
    open class func getIpRestrictionsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IpRestrictionArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/iprestrictions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IpRestrictionArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get IP restriction settings
     
     See also:
     REST API Reference for readIpRestrictionsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/read-ip-restrictions-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: IpRestrictionsSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func readIpRestrictionsSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IpRestrictionsSettingsWrapper {
        return try await readIpRestrictionsSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get IP restriction settings
     
     See also:
     REST API Reference for readIpRestrictionsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/read-ip-restrictions-settings/
     
     - GET /api/2.0/settings/iprestrictions/settings
     - Returns whether the IP restrictions of the current portal are enforced, and when the setting last changed.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only and honours `If-Modified-Since`. If it holds the `Last-Modified` of an earlier  answer, an unchanged setting returns 304 with an empty body. On a portal nobody has configured, `enable` is  `false`. A `true` flag blocks nothing while the address list is empty. To read the addresses, use  `GET api/2.0/settings/iprestrictions`. The installation configuration can also turn enforcement off for all its  portals. The portal owner and the installation's own networks are never blocked. To change the flag, use  `PUT api/2.0/settings/iprestrictions/settings`. It also replaces the address list, so resend the addresses in  force.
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
     - returns: RequestBuilder<IpRestrictionsSettingsWrapper> 
     */
    open class func readIpRestrictionsSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IpRestrictionsSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/iprestrictions/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IpRestrictionsSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save IP restrictions
     
     See also:
     REST API Reference for saveIpRestrictions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-ip-restrictions/
     - parameter ipRestrictionsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: IpRestrictionsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveIpRestrictions(ipRestrictionsDto: IpRestrictionsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IpRestrictionsWrapper {
        return try await saveIpRestrictionsWithRequestBuilder(ipRestrictionsDto: ipRestrictionsDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save IP restrictions
     
     See also:
     REST API Reference for saveIpRestrictions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-ip-restrictions/
     
     - PUT /api/2.0/settings/iprestrictions
     - Replaces the whole IP restriction list of the current portal and stores the enforcement flag. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  changes data, and you can repeat it with the same body. It deletes every stored entry that the body does not  repeat. The new list applies to new requests immediately. An omitted `enable` is on for a list with addresses and  off for an empty one. The call returns 400 if the body has no `ipRestrictions` or `enable` is `true` with an empty  list. It also returns 400 if an entry is not a single IPv4 or IPv6 address. Ranges and CIDR blocks also  return 400. The portal owner and the installation's own networks are never blocked. So a DocSpace admin who leaves  out their own address locks themselves out. The answer echoes the request, so it has no entry IDs, and an omitted  `enable` stays empty. To read the stored list, use `GET api/2.0/settings/iprestrictions`.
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
     - parameter ipRestrictionsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<IpRestrictionsWrapper> 
     */
    open class func saveIpRestrictionsWithRequestBuilder(ipRestrictionsDto: IpRestrictionsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IpRestrictionsWrapper> {
        let localVariablePath = "/api/2.0/settings/iprestrictions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ipRestrictionsDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IpRestrictionsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update IP restriction settings
     
     See also:
     REST API Reference for updateIpRestrictionsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-ip-restrictions-settings/
     - parameter ipRestrictionsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: IpRestrictionsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateIpRestrictionsSettings(ipRestrictionsDto: IpRestrictionsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IpRestrictionsWrapper {
        return try await updateIpRestrictionsSettingsWithRequestBuilder(ipRestrictionsDto: ipRestrictionsDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update IP restriction settings
     
     See also:
     REST API Reference for updateIpRestrictionsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-ip-restrictions-settings/
     
     - PUT /api/2.0/settings/iprestrictions/settings
     - Stores the enforcement flag of the IP restrictions of the current portal, together with the whole address list. It  works exactly like `PUT api/2.0/settings/iprestrictions`. So to change only the flag, resend the addresses in  force. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call changes data, and you can repeat it with the same body. It deletes every stored entry that the  body does not repeat. The new list applies to new requests immediately. An omitted `enable` is on for a list with  addresses and off for an empty one. The call returns 400 if the body has no `ipRestrictions` or `enable` is `true`  with an empty list. It also returns 400 if an entry is not a single IPv4 or IPv6 address. Ranges and CIDR blocks  also return 400. The portal owner and the installation's own networks are never blocked. So a DocSpace admin who  leaves out their own address locks themselves out. The answer echoes the request, so it has no entry IDs, and an  omitted `enable` stays empty. To read the stored list, use `GET api/2.0/settings/iprestrictions`.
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
     - parameter ipRestrictionsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<IpRestrictionsWrapper> 
     */
    open class func updateIpRestrictionsSettingsWithRequestBuilder(ipRestrictionsDto: IpRestrictionsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IpRestrictionsWrapper> {
        let localVariablePath = "/api/2.0/settings/iprestrictions/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ipRestrictionsDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IpRestrictionsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
