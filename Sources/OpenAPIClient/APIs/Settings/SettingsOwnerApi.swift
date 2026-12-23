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

open class SettingsOwnerApi {

    /**
     Start the portal owner change
     
     See also:
     REST API Reference for sendOwnerChangeInstructions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-owner-change-instructions/
     - parameter ownerIdSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: OwnerChangeInstructionsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendOwnerChangeInstructions(ownerIdSettingsRequestDto: OwnerIdSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> OwnerChangeInstructionsWrapper {
        return try await sendOwnerChangeInstructionsWithRequestBuilder(ownerIdSettingsRequestDto: ownerIdSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the portal owner change
     
     See also:
     REST API Reference for sendOwnerChangeInstructions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-owner-change-instructions/
     
     - POST /api/2.0/settings/owner
     - Starts moving the portal to another owner. The portal sends a confirmation letter to the portal owner's email  address. Ownership moves only after `PUT api/2.0/settings/owner` with the link from this letter. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. A DocSpace  admin who is not the portal owner gets 200 with `status` 0 and a refusal text. The call also returns `status` 0  for an unknown or inactive new owner. So read `status`, not the HTTP code. On success, `status` is 1. The  `message` then shows the owner's address as an HTML `mailto:` link. Do not repeat the call. Each successful call  sends a new letter with a new link. Earlier links keep working until ownership moves. A link works for seven days  by default. The call returns 400 if `ownerId` is missing or the owner's email address is not confirmed. To check  the address, read `activationStatus` from `GET api/2.0/people/@self`. It also returns 403 if the new owner is a  guest. To change a user type instead, use `PUT api/2.0/people/type/{type}`.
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
     - parameter ownerIdSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<OwnerChangeInstructionsWrapper> 
     */
    open class func sendOwnerChangeInstructionsWithRequestBuilder(ownerIdSettingsRequestDto: OwnerIdSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<OwnerChangeInstructionsWrapper> {
        let localVariablePath = "/api/2.0/settings/owner"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ownerIdSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<OwnerChangeInstructionsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Confirm the portal owner change
     
     See also:
     REST API Reference for updatePortalOwner Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-portal-owner/
     - parameter ownerIdSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updatePortalOwner(ownerIdSettingsRequestDto: OwnerIdSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await updatePortalOwnerWithRequestBuilder(ownerIdSettingsRequestDto: ownerIdSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Confirm the portal owner change
     
     See also:
     REST API Reference for updatePortalOwner Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-portal-owner/
     
     - PUT /api/2.0/settings/owner
     - Completes the portal owner change that `POST api/2.0/settings/owner` started. The user in `ownerId` becomes the  portal owner. Sign the request with the confirmation link from that letter, not with a session. A signed-in  caller without this link gets 403, even the portal owner. A caller with neither a session nor this link gets  401. Pass the link's `type`, `key`, `uid`, and `encemail` parameters in the `confirm` header. An invalid or  expired link returns 401. A link expires after seven days by default. It also becomes invalid when its address  no longer belongs to the portal owner. A deleted or disabled `uid` account has the same effect. To check that  the link still works, use `POST api/2.0/authentication/confirm`. The call changes data, and a repeated call with  the same link returns 401. If the new owner is not a DocSpace admin yet, the call makes them one first. The  previous owner keeps their account and role but loses the owner's rights. The call returns no body. To read the  new `ownerId`, use `GET api/2.0/settings` as a signed-in user. After this call, a new transfer needs the new  owner. If no user has the ID in `ownerId`, the call returns 404. If the new owner is a guest or not active, the  call returns 403. It also returns 403 if the `encemail` of the link does not name the portal owner. If  promoting the new owner needs a paid seat that the portal lacks, the call returns 402. It also returns 402 in  that case if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. Then ownership does  not move. Without `ownerId`, the call returns 400.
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
     - parameter ownerIdSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func updatePortalOwnerWithRequestBuilder(ownerIdSettingsRequestDto: OwnerIdSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/settings/owner"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ownerIdSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
