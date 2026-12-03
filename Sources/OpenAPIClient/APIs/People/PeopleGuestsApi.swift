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

open class PeopleGuestsApi {

    /**
     Approve a guest sharing link
     
     See also:
     REST API Reference for approveGuestShareLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/approve-guest-share-link/
     - parameter emailMemberRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeFullWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func approveGuestShareLink(emailMemberRequestDto: EmailMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullWrapper {
        return try await approveGuestShareLinkWithRequestBuilder(emailMemberRequestDto: emailMemberRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Approve a guest sharing link
     
     See also:
     REST API Reference for approveGuestShareLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/approve-guest-share-link/
     
     - POST /api/2.0/people/guests/share/approve
     - Adds a shared guest to the guest list of the caller. Sign the request with the confirmation token from the link  of `GET api/2.0/people/guests/{userId}/share`. An expired or used token returns 401. The call takes all data  from the token and ignores the body. Requires a room admin or a DocSpace admin. Other callers get 403. If the  account of the token no longer exists, the call returns 404. If it is no longer a guest, the call returns 400.  The call changes data. You can repeat it, and the call returns the guest again. It returns the full profile of  the guest.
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
     - parameter emailMemberRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeFullWrapper> 
     */
    open class func approveGuestShareLinkWithRequestBuilder(emailMemberRequestDto: EmailMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeFullWrapper> {
        let localVariablePath = "/api/2.0/people/guests/share/approve"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: emailMemberRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeFullWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove guest relations
     
     See also:
     REST API Reference for deleteGuests Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-guests/
     - parameter updateMembersRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteGuests(updateMembersRequestDto: UpdateMembersRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteGuestsWithRequestBuilder(updateMembersRequestDto: updateMembersRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove guest relations
     
     See also:
     REST API Reference for deleteGuests Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-guests/
     
     - DELETE /api/2.0/people/guests
     - Removes the listed guests from the guest list of the caller. The call also deletes the shares that the caller  gave them. It does not delete the accounts. Each guest keeps its profile and the access that other users gave  it. Requires a room admin or a DocSpace admin. Other callers get 403. Each listed account must exist, be an  active guest, and be a guest of the caller. Otherwise the call returns 403 and changes nothing. The call changes  data, and a repeated call returns 403. If `userIds` is missing, the call returns 400. It returns no body. To see  the remaining guests, use `GET api/2.0/people/filter` with `area` set to `Guests`. To delete a guest account,  disable it, then use `DELETE api/2.0/people/{userId}`.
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
     - parameter updateMembersRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteGuestsWithRequestBuilder(updateMembersRequestDto: UpdateMembersRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/people/guests"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMembersRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
