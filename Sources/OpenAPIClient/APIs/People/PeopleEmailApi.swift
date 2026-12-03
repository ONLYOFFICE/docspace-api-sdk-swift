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

open class PeopleEmailApi {

    /**
     Change a user email
     
     See also:
     REST API Reference for changeUserEmail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-user-email/
     - parameter userId: (path) The ID of the account whose address is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active.      - parameter changeEmailRequest: (body) The new address, in plain text or in the encrypted form the confirmation link carries. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmployeeFullWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeUserEmail(userId: UUID, changeEmailRequest: ChangeEmailRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmployeeFullWrapper {
        return try await changeUserEmailWithRequestBuilder(userId: userId, changeEmailRequest: changeEmailRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change a user email
     
     See also:
     REST API Reference for changeUserEmail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-user-email/
     
     - PUT /api/2.0/people/{userId}/email
     - Sets a new email address for an account. This is the last step of an email change. Sign the request with the  confirmation token from the emailed link. An expired token, or the token of an earlier link, returns 401. The  account must be `Active`. Otherwise the call returns 403. Only the portal owner can change the address of the portal owner. If no account  has the ID, the call returns 404. Pass the address in `email`, or encrypted in `encEmail` as the link has it.  The call returns 400 if the address is empty or malformed. The call changes data. You can repeat it with the  same body and token. It saves a new address in lowercase and marks the account `Activated`. An address equal to  the current one changes nothing. To send the link, use `POST api/2.0/people/email`.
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
     - parameter userId: (path) The ID of the account whose address is set, taken from the route. It has to match the account the  confirmation token was issued for, and the account has to be active. 
     - parameter changeEmailRequest: (body) The new address, in plain text or in the encrypted form the confirmation link carries. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmployeeFullWrapper> 
     */
    open class func changeUserEmailWithRequestBuilder(userId: UUID, changeEmailRequest: ChangeEmailRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmployeeFullWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/email"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: changeEmailRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmployeeFullWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send instructions to change email
     
     See also:
     REST API Reference for sendEmailChangeInstructions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-email-change-instructions/
     - parameter updateMemberRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendEmailChangeInstructions(updateMemberRequestDto: UpdateMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await sendEmailChangeInstructionsWithRequestBuilder(updateMemberRequestDto: updateMemberRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send instructions to change email
     
     See also:
     REST API Reference for sendEmailChangeInstructions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-email-change-instructions/
     
     - POST /api/2.0/people/email
     - Changes the email address of an account, or sends a link that confirms the change. If the caller is not a  DocSpace admin, the call emails a link to the new address. The address changes only when they follow the link  to `PUT api/2.0/people/{userId}/email`. A DocSpace admin changes the address of any account immediately. The  call then marks the account not activated, ends its sessions, and emails it activation instructions. If a  DocSpace admin changes the address back to one that recently got activation instructions, the call sends  nothing. The link of that email still works. Any signed-in user can call it for their own account. Another  account requires a DocSpace admin, and other callers get 403. Only the portal owner can change the address of  the portal owner. The same applies to another DocSpace admin. If the account does not exist, is disabled, or  is a pending invitation, the call returns 404. The call returns 400 if the address is empty or malformed. It  also returns 400 if any account has the address, even this one. The call changes data. A repeated call by a  DocSpace admin returns 400. For other callers, each call emails a new link, and the earlier link stops working.  The portal limits the rate of these calls. It returns a message for the user with the address.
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
     - parameter updateMemberRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func sendEmailChangeInstructionsWithRequestBuilder(updateMemberRequestDto: UpdateMemberRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/people/email"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMemberRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
