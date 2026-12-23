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

open class SettingsLicenseApi {

    /**
     Activate a license
     
     See also:
     REST API Reference for acceptLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/accept-license/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func acceptLicense(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await acceptLicenseWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Activate a license
     
     See also:
     REST API Reference for acceptLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/accept-license/
     
     - POST /api/2.0/settings/license/accept
     - Activates the license file staged by `POST api/2.0/settings/license` on this Enterprise installation. The call  makes the staged file the active one and applies its quota and tariff to the portal. This replaces any trial in  force. Without a staged file, it applies the active license file again. Requires a DocSpace admin. Other  callers get 403. The call changes data, and you can repeat it. Read the result from the body, not from the status  code. An empty string means the license is now active. Any other string is a message that explains why the activation failed. The call  returns such a message for a missing or incorrect file, or a license the editing service rejects. It also  returns a message if the license starts later. The call records the acceptance of the license even if the  activation fails. On a SaaS or open-source installation, the call changes nothing. It returns a message that the  pricing plan does not support the option. The call works while the portal is unpaid.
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
    open class func acceptLicenseWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/license/accept"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check if a license is required
     
     See also:
     REST API Reference for getIsLicenseRequired Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-license-required/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsLicenseRequired(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getIsLicenseRequiredWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check if a license is required
     
     See also:
     REST API Reference for getIsLicenseRequired Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-license-required/
     
     - GET /api/2.0/settings/license/required
     - Returns whether this installation still needs a license file. The setup wizard asks this before it offers a  license upload. Anyone can call it without signing in. The call is read-only, except that its tariff read may  start the 30-day trial. It returns `true` only for an Enterprise installation whose license file is not on disk  yet. The editing service must also run no trial of its own. While that trial runs, the call returns `false`. The  wizard then completes without a file. After that, the portal's trial ends by the day the editing service's trial  ends. If the portal's own trial already ended, the call still returns `true`. It asks the editing service only  about its trial, not the active license. It reuses the editing service's answer for up to 15 minutes. While the  service does not answer, the call uses its last answer for up to 3 days. With no answer known yet, a silent  service counts as no trial. It returns `false` on a SaaS or open-source installation, which needs no license. It  also returns `false` if the portal lets anyone in without an account, or hides the pricing section. The same  applies to an installation set up from cloud image metadata. So `false` does not mean the portal has a license.  An uploaded file makes the answer `false` only once it is activated, not on upload. To activate it, use `POST  api/2.0/settings/license/accept`. The call works while the portal is unpaid.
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
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func getIsLicenseRequiredWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/license/required"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Refresh the license
     
     See also:
     REST API Reference for refreshLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/refresh-license/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func refreshLicense(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await refreshLicenseWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Refresh the license
     
     See also:
     REST API Reference for refreshLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/refresh-license/
     
     - GET /api/2.0/settings/license/refresh
     - Re-reads the license file of this Enterprise installation and applies its quota and tariff to the portal. So a  replaced file or a renewed license takes effect without a restart. If a file was staged by  `POST api/2.0/settings/license`, the call activates it. For the first activation, use  `POST api/2.0/settings/license/accept` instead. Requires a DocSpace admin. Other callers get 403. Despite the  `GET`, the call changes data. You can repeat it, and each call applies the same license again. The call returns  `true` when it applied the license. It returns `false` and changes nothing on a SaaS or open-source installation, which  has no license path. The call returns 402 if the file is missing, cannot be read, or has no customer id or  signature. It also returns 402 if the editing service does not confirm the license or reports another one. If  the license starts later, the call returns 400. The call works while the portal is unpaid.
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
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func refreshLicenseWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/license/refresh"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a license
     
     See also:
     REST API Reference for uploadLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-license/
     - parameter files: (form) The license file, sent as `multipart/form-data`. Only the first entry is read and the rest are ignored, and a  request carrying none is refused with 400. A file that cannot be read as a license, that carries no customer  id or signature, or that was issued for the other edition fails the call; one whose start date has not  arrived yet is refused, while one already past its due date is still accepted. Staging only stores the file -  `POST api/2.0/settings/license/accept` puts it in force - and a file staged earlier is overwritten. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadLicense(files: [URL], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await uploadLicenseWithRequestBuilder(files: files, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a license
     
     See also:
     REST API Reference for uploadLicense Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-license/
     
     - POST /api/2.0/settings/license
     - Uploads a license file for this Enterprise installation as `multipart/form-data` and stages it. The call reads  only the first entry of `Files` and ignores the rest. It checks the file but does not activate it. To activate  it, use `POST api/2.0/settings/license/accept`. Until then, the portal keeps its current license. Requires a  DocSpace admin, or a wizard or admin link token before the setup wizard is complete. Other callers get 403,  including such a token after the wizard is complete. The call changes data. A  new upload replaces the staged file, so you can repeat it. The call returns a localized text that you can show  to the user. For a license past its due date, the text adds the date when support and updates ended. The call  still accepts such a license. The call returns 400 if the request has no file or the license starts later. It  also returns 400 for a file that is empty, cannot be read, or has no customer ID or signature. It returns 415  on a SaaS or open-source installation, which takes no license file. An installation without a license path also  returns 415. The editing service checks the license  only at activation.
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
     - parameter files: (form) The license file, sent as `multipart/form-data`. Only the first entry is read and the rest are ignored, and a  request carrying none is refused with 400. A file that cannot be read as a license, that carries no customer  id or signature, or that was issued for the other edition fails the call; one whose start date has not  arrived yet is refused, while one already past its due date is still accepted. Staging only stores the file -  `POST api/2.0/settings/license/accept` puts it in force - and a file staged earlier is overwritten. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func uploadLicenseWithRequestBuilder(files: [URL], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/license"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "files": files.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
