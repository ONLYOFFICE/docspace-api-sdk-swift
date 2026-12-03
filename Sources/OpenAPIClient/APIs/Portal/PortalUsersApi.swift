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

open class PortalUsersApi {

    /**
     Create an invitation link
     
     See also:
     REST API Reference for createInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-invitation-link/
     - parameter invitationLinkCreateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: InvitationLinkWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createInvitationLink(invitationLinkCreateRequestDto: InvitationLinkCreateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> InvitationLinkWrapper {
        return try await createInvitationLinkWithRequestBuilder(invitationLinkCreateRequestDto: invitationLinkCreateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create an invitation link
     
     See also:
     REST API Reference for createInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-invitation-link/
     
     - POST /api/2.0/portal/users/invitationlink
     - Creates the invitation link of the portal for one role and returns it with the URL to share. If inviting members  is turned off in `GET api/2.0/settings/invitationsettings`, the call returns 403. The portal owner can create a  link for any role. A DocSpace admin can create the `RoomAdmin` and `User` links, and a room admin only the  `User` link. Other callers get 403. The call changes data. A role has at most one link, so a repeated call  returns 400. To change an existing link, use `PUT api/2.0/portal/users/invitationlink`. Without `expiration`,  the link never expires. Without `maxUseCount`, it has no use limit. The answer has the `id` that the update and  delete calls need. The call returns 400 for another role, an `expiration` in the past, or a `maxUseCount` out of  range. For a `RoomAdmin` or `DocSpaceAdmin` link, it returns 402 if no paid seat is free. It also returns 402  for such a link if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows.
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
     - parameter invitationLinkCreateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<InvitationLinkWrapper> 
     */
    open class func createInvitationLinkWithRequestBuilder(invitationLinkCreateRequestDto: InvitationLinkCreateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<InvitationLinkWrapper> {
        let localVariablePath = "/api/2.0/portal/users/invitationlink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: invitationLinkCreateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<InvitationLinkWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete an invitation link
     
     See also:
     REST API Reference for deleteInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-invitation-link/
     - parameter invitationLinkDeleteRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteInvitationLink(invitationLinkDeleteRequestDto: InvitationLinkDeleteRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await deleteInvitationLinkWithRequestBuilder(invitationLinkDeleteRequestDto: invitationLinkDeleteRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete an invitation link
     
     See also:
     REST API Reference for deleteInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-invitation-link/
     
     - DELETE /api/2.0/portal/users/invitationlink
     - Deletes an invitation link of the portal by its `id`. Its URL then stops letting anyone join, and the accounts  that joined through it stay. If inviting members is turned off in `GET api/2.0/settings/invitationsettings`,  the call returns 403. The portal owner can delete every link. A DocSpace admin can delete the `RoomAdmin` and  `User` links, and a room admin only the `User` link. Other callers get 403. The call cannot be undone. A  repeated call or an unknown `id` returns 404. A body without `id` returns 400. A new link for the role gets a  new `id` and URL, and its use count starts from zero. To create it, use  `POST api/2.0/portal/users/invitationlink`. To stop invitations and keep the links, turn inviting off with  `PUT api/2.0/settings/invitationsettings`. The links then stop working until you turn it on again.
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
     - parameter invitationLinkDeleteRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func deleteInvitationLinkWithRequestBuilder(invitationLinkDeleteRequestDto: InvitationLinkDeleteRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/portal/users/invitationlink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: invitationLinkDeleteRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a legacy invitation link
     
     See also:
     REST API Reference for getInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-invitation-link/
     - parameter employeeType: (path) The role whoever follows the link joins with. Only `DocSpaceAdmin`, `RoomAdmin` and `User` have a link; any  other role is refused. The portal keeps at most one link per role, so this value alone identifies it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(*, deprecated, message: "This operation is deprecated.")
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getInvitationLink(employeeType: EmployeeType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getInvitationLinkWithRequestBuilder(employeeType: employeeType, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a legacy invitation link
     
     See also:
     REST API Reference for getInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-invitation-link/
     
     - GET /api/2.0/portal/users/invite/{employeeType}
     - Returns an invitation URL for the role in `employeeType`, and is deprecated. Use  `POST api/2.0/portal/users/invitationlink` and the other operations under that path instead. Anyone who opens  the URL can join the portal with that role. The portal does not store the link, so you cannot list or revoke  it later. If inviting members is turned off in `GET api/2.0/settings/invitationsettings`, the call  returns 403. The caller needs the right to add users of that role. Only the portal owner gets a DocSpace admin  link. Other callers get an empty string instead of an error. The call is read-only, and you can repeat it.  Each call returns an equivalent link as a bare string. The link is signed for the calling account and has no  use limit. It expires with the email key lifetime of the portal, by default after 7 days.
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
     - parameter employeeType: (path) The role whoever follows the link joins with. Only `DocSpaceAdmin`, `RoomAdmin` and `User` have a link; any  other role is refused. The portal keeps at most one link per role, so this value alone identifies it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    @available(*, deprecated, message: "This operation is deprecated.")
    open class func getInvitationLinkWithRequestBuilder(employeeType: EmployeeType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/portal/users/invite/{employeeType}"
        let employeeTypePreEscape = "\(APIHelper.mapValueToPathItem(employeeType))"
        let employeeTypePostEscape = employeeTypePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{employeeType}", with: employeeTypePostEscape, options: .literal, range: nil)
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
     Get an invitation link by role
     
     See also:
     REST API Reference for getInvitationLinkByEmployeeType Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-invitation-link-by-employee-type/
     - parameter employeeType: (path) The role whoever follows the link joins with. Only `DocSpaceAdmin`, `RoomAdmin` and `User` have a link; any  other role is refused. The portal keeps at most one link per role, so this value alone identifies it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: InvitationLinkWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getInvitationLinkByEmployeeType(employeeType: EmployeeType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> InvitationLinkWrapper {
        return try await getInvitationLinkByEmployeeTypeWithRequestBuilder(employeeType: employeeType, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get an invitation link by role
     
     See also:
     REST API Reference for getInvitationLinkByEmployeeType Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-invitation-link-by-employee-type/
     
     - GET /api/2.0/portal/users/invitationlink/{employeeType}
     - Returns the invitation link of the portal for one role, with its URL, deadline, and use count. If inviting  members is turned off in `GET api/2.0/settings/invitationsettings`, the call returns 403. The portal owner can  read every link. A DocSpace admin can read the `RoomAdmin` and `User` links, and a room admin only the `User`  link. Other callers get 403. The call is read-only. If the role has no link yet, the call returns 200 with no  link. To create one, use `POST api/2.0/portal/users/invitationlink`. The call returns 400 for a role other than  `DocSpaceAdmin`, `RoomAdmin`, or `User`. For a `RoomAdmin` or `DocSpaceAdmin` link, it returns 402 if no paid  seat is free. It also returns 402 for such a link if the tariff is restricted, as `restricted` of  `GET api/2.0/portal/tariff` shows. It returns 402 even when the role has no link.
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
     - parameter employeeType: (path) The role whoever follows the link joins with. Only `DocSpaceAdmin`, `RoomAdmin` and `User` have a link; any  other role is refused. The portal keeps at most one link per role, so this value alone identifies it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<InvitationLinkWrapper> 
     */
    open class func getInvitationLinkByEmployeeTypeWithRequestBuilder(employeeType: EmployeeType, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<InvitationLinkWrapper> {
        var localVariablePath = "/api/2.0/portal/users/invitationlink/{employeeType}"
        let employeeTypePreEscape = "\(APIHelper.mapValueToPathItem(employeeType))"
        let employeeTypePostEscape = employeeTypePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{employeeType}", with: employeeTypePostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<InvitationLinkWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a number of portal users
     
     See also:
     REST API Reference for getPortalUsersCount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-users-count/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Int64Wrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalUsersCount(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int64Wrapper {
        return try await getPortalUsersCountWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a number of portal users
     
     See also:
     REST API Reference for getPortalUsersCount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-users-count/
     
     - GET /api/2.0/portal/userscount
     - Returns how many accounts of the portal have the active status, of every user type. Disabled and deleted  accounts are not counted. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call is read-only. The answer is a number, not an object. To compare  it with the allowance, use `countUser` and `countPaidUser` of `GET api/2.0/portal/quota`. To list the accounts  or filter them by type, group, or status, use `GET api/2.0/people/filter`.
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
     - returns: RequestBuilder<Int64Wrapper> 
     */
    open class func getPortalUsersCountWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Int64Wrapper> {
        let localVariablePath = "/api/2.0/portal/userscount"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Int64Wrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a portal user
     
     See also:
     REST API Reference for getUserById Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-by-id/
     - parameter userId: (path) The portal account the operation acts on, by user ID as `GET api/2.0/people` reports it. An ID belonging to  no account of this portal and an ID of an internal system account are both answered as not found. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalUserWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getUserById(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalUserWrapper {
        return try await getUserByIdWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a portal user
     
     See also:
     REST API Reference for getUserById Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-by-id/
     
     - GET /api/2.0/portal/users/{userId}
     - Returns an account of the current portal by its ID, in the internal user format. Any signed-in user can read  their own profile. A DocSpace admin can read any account. A room admin can read any account except a guest  they have no relation with. A user or a guest can read only their own profile. Other callers get 403, even for  an ID that does not exist. The call is read-only. It returns 404 for an unknown ID or a system account. To  read your own profile, use `GET api/2.0/people/@self`. To get the account in the People format, with groups,  quota, and access data, use `GET api/2.0/people/{userId}`.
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
     - parameter userId: (path) The portal account the operation acts on, by user ID as `GET api/2.0/people` reports it. An ID belonging to  no account of this portal and an ID of an internal system account are both answered as not found. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalUserWrapper> 
     */
    open class func getUserByIdWithRequestBuilder(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalUserWrapper> {
        var localVariablePath = "/api/2.0/portal/users/{userId}"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalUserWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Mark a gift message as read
     
     See also:
     REST API Reference for markGiftMessageAsRead Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/mark-gift-message-as-read/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func markGiftMessageAsRead(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await markGiftMessageAsReadWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Mark a gift message as read
     
     See also:
     REST API Reference for markGiftMessageAsRead Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/mark-gift-message-as-read/
     
     - POST /api/2.0/portal/present/mark
     - Marks the open-source gift message as read for the calling user, so the app stops showing it. Any signed-in  user can call it. The portal saves the flag per user, so other accounts still see the message. The call  changes data, and you can repeat it. It returns success even if saving fails. In that case, it only writes the  error to the portal log. So a success does not prove that the portal saved the flag. No operation reads the  flag or clears it again.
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
     - returns: RequestBuilder<Void> 
     */
    open class func markGiftMessageAsReadWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/present/mark"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send congratulations
     
     See also:
     REST API Reference for sendCongratulations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-congratulations/
     - parameter userid: (query) The account the welcome letter is addressed to, by portal user ID. The key in `key` has to have been issued  for this same account, so the pair is what authorises the call.      - parameter key: (query) The confirmation key from the sign-in link the portal issued for that account, which stands in for a token  here. It is accepted for one hour after it was created; a wrong, foreign or expired key answers 403 and sends  nothing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendCongratulations(userid: UUID, key: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await sendCongratulationsWithRequestBuilder(userid: userid, key: key, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send congratulations
     
     See also:
     REST API Reference for sendCongratulations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-congratulations/
     
     - POST /api/2.0/portal/sendcongratulations
     - Sends the welcome email of a newly registered portal to its owner, named in `userid`. Anyone can call it  without signing in. Instead of a token, `key` must be the confirmation key of the sign-in link for that account.  The key works for one hour. The call returns 403 for another account, or a wrong, foreign, or expired key, and  then sends nothing. The call changes data. Call it once, right after registration. Each repeated call with a  valid key sends the emails again. On a hosted portal, the password link of the earlier email then stops  working. If the installation requires SMS or an authenticator app after registration, the call turns that  method on for the portal. It skips this step for an internal test address. On a hosted portal in custom mode,  the call also sends the registration data to the sales address. The call returns no data.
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
     - parameter userid: (query) The account the welcome letter is addressed to, by portal user ID. The key in `key` has to have been issued  for this same account, so the pair is what authorises the call. 
     - parameter key: (query) The confirmation key from the sign-in link the portal issued for that account, which stands in for a token  here. It is accepted for one hour after it was created; a wrong, foreign or expired key answers 403 and sends  nothing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func sendCongratulationsWithRequestBuilder(userid: UUID, key: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/portal/sendcongratulations"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userid": (wrappedValue: userid.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "key": (wrappedValue: key.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update an invitation link
     
     See also:
     REST API Reference for updateInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-invitation-link/
     - parameter invitationLinkUpdateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: InvitationLinkWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateInvitationLink(invitationLinkUpdateRequestDto: InvitationLinkUpdateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> InvitationLinkWrapper {
        return try await updateInvitationLinkWithRequestBuilder(invitationLinkUpdateRequestDto: invitationLinkUpdateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update an invitation link
     
     See also:
     REST API Reference for updateInvitationLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-invitation-link/
     
     - PUT /api/2.0/portal/users/invitationlink
     - Changes the deadline and the use limit of an invitation link by its `id`. The call applies the whole body. So a  missing `expiration` removes the deadline, and a missing `maxUseCount` removes the use limit. You cannot change  the role of a link. To do this, delete the link and create a new one. If inviting members is turned off in  `GET api/2.0/settings/invitationsettings`, the call returns 403. The portal owner can change every link. A  DocSpace admin can change the `RoomAdmin` and `User` links, and a room admin only the `User` link. Other  callers get 403. The call changes data, and you can repeat it with the same body. It keeps the use count of the  link. After `expiration` passes, a repeated call returns 400. The call returns the whole link as it now stands.  If no link has this `id`, the call returns 404. The call returns 400 for an `expiration` in the past or a  `maxUseCount` out of range. It also returns 400 if `maxUseCount` is lower than the `currentUseCount` of the  link.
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
     - parameter invitationLinkUpdateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<InvitationLinkWrapper> 
     */
    open class func updateInvitationLinkWithRequestBuilder(invitationLinkUpdateRequestDto: InvitationLinkUpdateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<InvitationLinkWrapper> {
        let localVariablePath = "/api/2.0/portal/users/invitationlink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: invitationLinkUpdateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<InvitationLinkWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
