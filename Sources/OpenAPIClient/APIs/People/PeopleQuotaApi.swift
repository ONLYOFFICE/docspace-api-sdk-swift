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

open class PeopleQuotaApi {

    /**
     Reset a user quota limit
     
     See also:
     REST API Reference for resetUsersQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-users-quota/
     - parameter updateMembersQuotaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeFullArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resetUsersQuota(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper {
        return try await resetUsersQuotaWithRequestBuilder(updateMembersQuotaRequestDto: updateMembersQuotaRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reset a user quota limit
     
     See also:
     REST API Reference for resetUsersQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-users-quota/
     
     - PUT /api/2.0/people/resetquota
     - Resets the storage limit of the listed accounts to the portal default. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. On a hosted portal, the  tariff must include storage statistics. Otherwise the call returns 402. The call reads only `userIds` from the  body. It skips system accounts without an error. The call changes data. You can repeat it with the same body. It  returns the accounts with the portal default as their limit. The call deletes nothing and frees no space. To set  a limit for an account, use `PUT api/2.0/people/userquota`.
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
     - parameter updateMembersQuotaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeFullArrayWrapper> 
     */
    open class func resetUsersQuotaWithRequestBuilder(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeFullArrayWrapper> {
        let localVariablePath = "/api/2.0/people/resetquota"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMembersQuotaRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeFullArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change a user quota limit
     
     See also:
     REST API Reference for updateUserQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-user-quota/
     - parameter updateMembersQuotaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeFullArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateUserQuota(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullArrayWrapper {
        return try await updateUserQuotaWithRequestBuilder(updateMembersQuotaRequestDto: updateMembersQuotaRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change a user quota limit
     
     See also:
     REST API Reference for updateUserQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-user-quota/
     
     - PUT /api/2.0/people/userquota
     - Sets a storage limit for each listed account, instead of the portal default. Pass `quota` as a whole number of  bytes. The value -1 means no limit, and -2 returns the account to the portal default. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  returns 400 if `quota` is not a whole number or is over the storage the tariff allows. On a standalone  installation, it also returns 400 for a value over the portal quota. The call changes data. You can repeat it  with the same body. It skips system accounts without an error. It returns the changed accounts. A limit deletes  nothing and frees no space. While user quotas are on, an account over its limit cannot add more files. To return  accounts to the portal default, use `PUT api/2.0/people/resetquota`.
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
     - parameter updateMembersQuotaRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeFullArrayWrapper> 
     */
    open class func updateUserQuotaWithRequestBuilder(updateMembersQuotaRequestDto: UpdateMembersQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeFullArrayWrapper> {
        let localVariablePath = "/api/2.0/people/userquota"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMembersQuotaRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeFullArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
