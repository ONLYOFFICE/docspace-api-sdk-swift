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

open class APISystemPortalApi {

    /**
     Change a portal status
     
     See also:
     REST API Reference for changeStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-status/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalStatusResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeStatus(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalStatusResponseDto {
        return try await changeStatusWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change a portal status
     
     See also:
     REST API Reference for changeStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-status/
     
     - PUT /apisystem/portal/status
     - Changes a portal activation status with a value specified in the request.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalStatusResponseDto> 
     */
    open class func changeStatusWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalStatusResponseDto> {
        let localVariablePath = "/apisystem/portal/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalStatusResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Validate the portal name
     
     See also:
     REST API Reference for checkExistingNamePortal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-existing-name-portal/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalNameValidationResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkExistingNamePortal(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalNameValidationResponseDto {
        return try await checkExistingNamePortalWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Validate the portal name
     
     See also:
     REST API Reference for checkExistingNamePortal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-existing-name-portal/
     
     - POST /apisystem/portal/validateportalname
     - Checks if the specified name is available to create a portal.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalNameValidationResponseDto> 
     */
    open class func checkExistingNamePortalWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalNameValidationResponseDto> {
        let localVariablePath = "/apisystem/portal/validateportalname"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalNameValidationResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Generate the Document Server license quota report
     
     See also:
     REST API Reference for createDocumentServerLicenseQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-document-server-license-quota-report/
     - parameter useCache: (query)  (optional, default to true)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: LicenseQuotaReportResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createDocumentServerLicenseQuotaReport(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicenseQuotaReportResponseDto {
        return try await createDocumentServerLicenseQuotaReportWithRequestBuilder(useCache: useCache, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Generate the Document Server license quota report
     
     See also:
     REST API Reference for createDocumentServerLicenseQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-document-server-license-quota-report/
     
     - POST /apisystem/portal/licensequota/report
     - Generates the Document Server license quota report.  Raises the `file.created` webhook for the report file it saves into the caller's personal section, unless there is no license quota data to report.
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
     - parameter useCache: (query)  (optional, default to true)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<LicenseQuotaReportResponseDto> 
     */
    open class func createDocumentServerLicenseQuotaReportWithRequestBuilder(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LicenseQuotaReportResponseDto> {
        let localVariablePath = "/apisystem/portal/licensequota/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "useCache": (wrappedValue: useCache?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LicenseQuotaReportResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get an Document Server license quota
     
     See also:
     REST API Reference for getDocumentServerLicenseQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-document-server-license-quota/
     - parameter useCache: (query)  (optional, default to true)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: LicenseQuotaResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDocumentServerLicenseQuota(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicenseQuotaResponseDto {
        return try await getDocumentServerLicenseQuotaWithRequestBuilder(useCache: useCache, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get an Document Server license quota
     
     See also:
     REST API Reference for getDocumentServerLicenseQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-document-server-license-quota/
     
     - GET /apisystem/portal/licensequota
     - Returns an Document Server license quota.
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
     - parameter useCache: (query)  (optional, default to true)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<LicenseQuotaResponseDto> 
     */
    open class func getDocumentServerLicenseQuotaWithRequestBuilder(useCache: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LicenseQuotaResponseDto> {
        let localVariablePath = "/apisystem/portal/licensequota"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "useCache": (wrappedValue: useCache?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LicenseQuotaResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get portals
     
     See also:
     REST API Reference for getPortals Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portals/
     - parameter portalName: (query) The portal name. (optional)     - parameter tenantId: (query) The tenant ID. (optional)     - parameter affiliateId: (query) The affiliate ID. (optional)     - parameter partnerId: (query) The partner ID. (optional)     - parameter campaign: (query) The portal campaign. (optional)     - parameter firstName: (query) The first name of the portal owner. (optional)     - parameter email: (query) The email address of the portal owner. (optional)     - parameter industry: (query) The tenant industry. (optional)     - parameter language: (query) The portal language. (optional)     - parameter lastName: (query) The last name of the portal owner. (optional)     - parameter module: (query) The name for the storage module to be configured. (optional)     - parameter password: (query) The password of the portal owner. (optional)     - parameter passwordHash: (query) The password hash. (optional)     - parameter phone: (query) The phone numberr of the portal owner. (optional)     - parameter recaptchaResponse: (query) The user's response to the CAPTCHA challenge. (optional)     - parameter recaptchaType: (query) The type of CAPTCHA validation used. (optional)     - parameter region: (query) The portal region. (optional)     - parameter awsRegion: (query) The portal AWS region. (optional)     - parameter status: (query) The tenant status. (optional)     - parameter skipWelcome: (query) Specifies whether to send the welcome email to the user or not. (optional)     - parameter timeZoneName: (query) The portal time zone name. (optional)     - parameter spam: (query) Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)     - parameter calls: (query) Specifies if the calls are available for the current tenant or not. (optional)     - parameter appKey: (query) The application key. (optional)     - parameter limitedAccessSpace: (query) Specifies whether the access to the space management is limited or not. (optional)     - parameter thirdPartyProfile: (query) The serialized third party profile. (optional)     - parameter provider: (query) The type of authentication provider (e.g., internal, Google, Azure). (optional)     - parameter accessToken: (query) The access token used for authentication with external providers. (optional)     - parameter codeOAuth: (query) The authorization code used for obtaining OAuth tokens. (optional)     - parameter statistics: (query)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalListResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortals(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, statistics: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalListResponseDto {
        return try await getPortalsWithRequestBuilder(portalName: portalName, tenantId: tenantId, affiliateId: affiliateId, partnerId: partnerId, campaign: campaign, firstName: firstName, email: email, industry: industry, language: language, lastName: lastName, module: module, password: password, passwordHash: passwordHash, phone: phone, recaptchaResponse: recaptchaResponse, recaptchaType: recaptchaType, region: region, awsRegion: awsRegion, status: status, skipWelcome: skipWelcome, timeZoneName: timeZoneName, spam: spam, calls: calls, appKey: appKey, limitedAccessSpace: limitedAccessSpace, thirdPartyProfile: thirdPartyProfile, provider: provider, accessToken: accessToken, codeOAuth: codeOAuth, statistics: statistics, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get portals
     
     See also:
     REST API Reference for getPortals Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portals/
     
     - GET /apisystem/portal/get
     - Returns a list of all the portals registered for the user with the email address specified in the request.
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
     - parameter portalName: (query) The portal name. (optional)
     - parameter tenantId: (query) The tenant ID. (optional)
     - parameter affiliateId: (query) The affiliate ID. (optional)
     - parameter partnerId: (query) The partner ID. (optional)
     - parameter campaign: (query) The portal campaign. (optional)
     - parameter firstName: (query) The first name of the portal owner. (optional)
     - parameter email: (query) The email address of the portal owner. (optional)
     - parameter industry: (query) The tenant industry. (optional)
     - parameter language: (query) The portal language. (optional)
     - parameter lastName: (query) The last name of the portal owner. (optional)
     - parameter module: (query) The name for the storage module to be configured. (optional)
     - parameter password: (query) The password of the portal owner. (optional)
     - parameter passwordHash: (query) The password hash. (optional)
     - parameter phone: (query) The phone numberr of the portal owner. (optional)
     - parameter recaptchaResponse: (query) The user's response to the CAPTCHA challenge. (optional)
     - parameter recaptchaType: (query) The type of CAPTCHA validation used. (optional)
     - parameter region: (query) The portal region. (optional)
     - parameter awsRegion: (query) The portal AWS region. (optional)
     - parameter status: (query) The tenant status. (optional)
     - parameter skipWelcome: (query) Specifies whether to send the welcome email to the user or not. (optional)
     - parameter timeZoneName: (query) The portal time zone name. (optional)
     - parameter spam: (query) Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)
     - parameter calls: (query) Specifies if the calls are available for the current tenant or not. (optional)
     - parameter appKey: (query) The application key. (optional)
     - parameter limitedAccessSpace: (query) Specifies whether the access to the space management is limited or not. (optional)
     - parameter thirdPartyProfile: (query) The serialized third party profile. (optional)
     - parameter provider: (query) The type of authentication provider (e.g., internal, Google, Azure). (optional)
     - parameter accessToken: (query) The access token used for authentication with external providers. (optional)
     - parameter codeOAuth: (query) The authorization code used for obtaining OAuth tokens. (optional)
     - parameter statistics: (query)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalListResponseDto> 
     */
    open class func getPortalsWithRequestBuilder(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, statistics: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalListResponseDto> {
        let localVariablePath = "/apisystem/portal/get"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "portalName": (wrappedValue: portalName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "tenantId": (wrappedValue: tenantId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "affiliateId": (wrappedValue: affiliateId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "partnerId": (wrappedValue: partnerId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "campaign": (wrappedValue: campaign?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "firstName": (wrappedValue: firstName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "email": (wrappedValue: email?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "industry": (wrappedValue: industry?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "language": (wrappedValue: language?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "lastName": (wrappedValue: lastName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "module": (wrappedValue: module?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "password": (wrappedValue: password?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "passwordHash": (wrappedValue: passwordHash?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "phone": (wrappedValue: phone?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "recaptchaResponse": (wrappedValue: recaptchaResponse?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "recaptchaType": (wrappedValue: recaptchaType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "region": (wrappedValue: region?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "awsRegion": (wrappedValue: awsRegion?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "status": (wrappedValue: status?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "skipWelcome": (wrappedValue: skipWelcome?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "timeZoneName": (wrappedValue: timeZoneName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "spam": (wrappedValue: spam?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "calls": (wrappedValue: calls?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "appKey": (wrappedValue: appKey?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limitedAccessSpace": (wrappedValue: limitedAccessSpace?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "thirdPartyProfile": (wrappedValue: thirdPartyProfile?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "provider": (wrappedValue: provider?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "accessToken": (wrappedValue: accessToken?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "codeOAuth": (wrappedValue: codeOAuth?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "statistics": (wrappedValue: statistics?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalListResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Provision a portal with an OAuth provider
     
     See also:
     REST API Reference for provision Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/provision/
     - parameter provisionPortalRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalRegistrationResponseDto
     */
    @available(*, deprecated, message: "This operation is deprecated.")
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func provision(provisionPortalRequestDto: ProvisionPortalRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto {
        return try await provisionWithRequestBuilder(provisionPortalRequestDto: provisionPortalRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Provision a portal with an OAuth provider
     
     See also:
     REST API Reference for provision Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/provision/
     
     - POST /apisystem/portal/provision
     - Registers a new portal and immediately configures the specified OAuth provider, so the owner can sign in  without a password. Supports any provider registered in the system.  Provider keys are matched to the consumer's managed keys by conventional suffix (clientId, clientSecret,  baseUrl, redirectUrl/redirectUri).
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
     - parameter provisionPortalRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalRegistrationResponseDto> 
     */
    @available(*, deprecated, message: "This operation is deprecated.")
    open class func provisionWithRequestBuilder(provisionPortalRequestDto: ProvisionPortalRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalRegistrationResponseDto> {
        let localVariablePath = "/apisystem/portal/provision"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: provisionPortalRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalRegistrationResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Register a portal
     
     See also:
     REST API Reference for register Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalRegistrationResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func register(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto {
        return try await registerWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Register a portal
     
     See also:
     REST API Reference for register Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register/
     
     - POST /apisystem/portal/register
     - Creates a portal with its owner account from the request body. The answer has a sign-in link for the owner in  `reference` and the new portal in `tenant`. The call changes data. Do not repeat it. A repeated call with the  same `portalName` returns 400. The call returns 400 if a field is invalid or too long. A password that breaks  the password policy also returns 400. It also returns 400 for a taken portal name or a wrong reCAPTCHA  response. Too many registrations from one network address also return 400. If the server fails while saving  the portal or after it, the call returns 500. A portal saved before that failure stays registered.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalRegistrationResponseDto> 
     */
    open class func registerWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalRegistrationResponseDto> {
        let localVariablePath = "/apisystem/portal/register"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalRegistrationResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Register a portal by email
     
     See also:
     REST API Reference for registerByEmail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-email/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalRegistrationResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func registerByEmail(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto {
        return try await registerByEmailWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Register a portal by email
     
     See also:
     REST API Reference for registerByEmail Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-email/
     
     - POST /apisystem/portal/registerbyemail
     - Registers a new portal by email with the parameters specified in the request.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalRegistrationResponseDto> 
     */
    open class func registerByEmailWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalRegistrationResponseDto> {
        let localVariablePath = "/apisystem/portal/registerbyemail"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalRegistrationResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Register a portal by OAuth
     
     See also:
     REST API Reference for registerByOAuth Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-oauth/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalRegistrationResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func registerByOAuth(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRegistrationResponseDto {
        return try await registerByOAuthWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Register a portal by OAuth
     
     See also:
     REST API Reference for registerByOAuth Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/register-by-oauth/
     
     - POST /apisystem/portal/registerbyoauth
     - Registers a new portal by OAuth with the parameters specified in the request.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalRegistrationResponseDto> 
     */
    open class func registerByOAuthWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalRegistrationResponseDto> {
        let localVariablePath = "/apisystem/portal/registerbyoauth"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalRegistrationResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove a portal
     
     See also:
     REST API Reference for remove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/remove/
     - parameter portalName: (query) The portal name. (optional)     - parameter tenantId: (query) The tenant ID. (optional)     - parameter affiliateId: (query) The affiliate ID. (optional)     - parameter partnerId: (query) The partner ID. (optional)     - parameter campaign: (query) The portal campaign. (optional)     - parameter firstName: (query) The first name of the portal owner. (optional)     - parameter email: (query) The email address of the portal owner. (optional)     - parameter industry: (query) The tenant industry. (optional)     - parameter language: (query) The portal language. (optional)     - parameter lastName: (query) The last name of the portal owner. (optional)     - parameter module: (query) The name for the storage module to be configured. (optional)     - parameter password: (query) The password of the portal owner. (optional)     - parameter passwordHash: (query) The password hash. (optional)     - parameter phone: (query) The phone numberr of the portal owner. (optional)     - parameter recaptchaResponse: (query) The user's response to the CAPTCHA challenge. (optional)     - parameter recaptchaType: (query) The type of CAPTCHA validation used. (optional)     - parameter region: (query) The portal region. (optional)     - parameter awsRegion: (query) The portal AWS region. (optional)     - parameter status: (query) The tenant status. (optional)     - parameter skipWelcome: (query) Specifies whether to send the welcome email to the user or not. (optional)     - parameter timeZoneName: (query) The portal time zone name. (optional)     - parameter spam: (query) Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)     - parameter calls: (query) Specifies if the calls are available for the current tenant or not. (optional)     - parameter appKey: (query) The application key. (optional)     - parameter limitedAccessSpace: (query) Specifies whether the access to the space management is limited or not. (optional)     - parameter thirdPartyProfile: (query) The serialized third party profile. (optional)     - parameter provider: (query) The type of authentication provider (e.g., internal, Google, Azure). (optional)     - parameter accessToken: (query) The access token used for authentication with external providers. (optional)     - parameter codeOAuth: (query) The authorization code used for obtaining OAuth tokens. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalRemovalResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func remove(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalRemovalResponseDto {
        return try await removeWithRequestBuilder(portalName: portalName, tenantId: tenantId, affiliateId: affiliateId, partnerId: partnerId, campaign: campaign, firstName: firstName, email: email, industry: industry, language: language, lastName: lastName, module: module, password: password, passwordHash: passwordHash, phone: phone, recaptchaResponse: recaptchaResponse, recaptchaType: recaptchaType, region: region, awsRegion: awsRegion, status: status, skipWelcome: skipWelcome, timeZoneName: timeZoneName, spam: spam, calls: calls, appKey: appKey, limitedAccessSpace: limitedAccessSpace, thirdPartyProfile: thirdPartyProfile, provider: provider, accessToken: accessToken, codeOAuth: codeOAuth, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a portal
     
     See also:
     REST API Reference for remove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/remove/
     
     - DELETE /apisystem/portal/remove
     - Deletes a portal with a name specified in the request.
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
     - parameter portalName: (query) The portal name. (optional)
     - parameter tenantId: (query) The tenant ID. (optional)
     - parameter affiliateId: (query) The affiliate ID. (optional)
     - parameter partnerId: (query) The partner ID. (optional)
     - parameter campaign: (query) The portal campaign. (optional)
     - parameter firstName: (query) The first name of the portal owner. (optional)
     - parameter email: (query) The email address of the portal owner. (optional)
     - parameter industry: (query) The tenant industry. (optional)
     - parameter language: (query) The portal language. (optional)
     - parameter lastName: (query) The last name of the portal owner. (optional)
     - parameter module: (query) The name for the storage module to be configured. (optional)
     - parameter password: (query) The password of the portal owner. (optional)
     - parameter passwordHash: (query) The password hash. (optional)
     - parameter phone: (query) The phone numberr of the portal owner. (optional)
     - parameter recaptchaResponse: (query) The user's response to the CAPTCHA challenge. (optional)
     - parameter recaptchaType: (query) The type of CAPTCHA validation used. (optional)
     - parameter region: (query) The portal region. (optional)
     - parameter awsRegion: (query) The portal AWS region. (optional)
     - parameter status: (query) The tenant status. (optional)
     - parameter skipWelcome: (query) Specifies whether to send the welcome email to the user or not. (optional)
     - parameter timeZoneName: (query) The portal time zone name. (optional)
     - parameter spam: (query) Specifies if the ONLYOFFICE newsletter is allowed or not. (optional)
     - parameter calls: (query) Specifies if the calls are available for the current tenant or not. (optional)
     - parameter appKey: (query) The application key. (optional)
     - parameter limitedAccessSpace: (query) Specifies whether the access to the space management is limited or not. (optional)
     - parameter thirdPartyProfile: (query) The serialized third party profile. (optional)
     - parameter provider: (query) The type of authentication provider (e.g., internal, Google, Azure). (optional)
     - parameter accessToken: (query) The access token used for authentication with external providers. (optional)
     - parameter codeOAuth: (query) The authorization code used for obtaining OAuth tokens. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalRemovalResponseDto> 
     */
    open class func removeWithRequestBuilder(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalRemovalResponseDto> {
        let localVariablePath = "/apisystem/portal/remove"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "portalName": (wrappedValue: portalName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "tenantId": (wrappedValue: tenantId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "affiliateId": (wrappedValue: affiliateId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "partnerId": (wrappedValue: partnerId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "campaign": (wrappedValue: campaign?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "firstName": (wrappedValue: firstName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "email": (wrappedValue: email?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "industry": (wrappedValue: industry?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "language": (wrappedValue: language?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "lastName": (wrappedValue: lastName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "module": (wrappedValue: module?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "password": (wrappedValue: password?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "passwordHash": (wrappedValue: passwordHash?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "phone": (wrappedValue: phone?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "recaptchaResponse": (wrappedValue: recaptchaResponse?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "recaptchaType": (wrappedValue: recaptchaType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "region": (wrappedValue: region?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "awsRegion": (wrappedValue: awsRegion?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "status": (wrappedValue: status?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "skipWelcome": (wrappedValue: skipWelcome?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "timeZoneName": (wrappedValue: timeZoneName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "spam": (wrappedValue: spam?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "calls": (wrappedValue: calls?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "appKey": (wrappedValue: appKey?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "limitedAccessSpace": (wrappedValue: limitedAccessSpace?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "thirdPartyProfile": (wrappedValue: thirdPartyProfile?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "provider": (wrappedValue: provider?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "accessToken": (wrappedValue: accessToken?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "codeOAuth": (wrappedValue: codeOAuth?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalRemovalResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Sign in to the portal
     
     See also:
     REST API Reference for signInToPortal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/sign-in-to-portal/
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalSignInResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func signInToPortal(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSignInResponseDto {
        return try await signInToPortalWithRequestBuilder(tenantModel: tenantModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Sign in to the portal
     
     See also:
     REST API Reference for signInToPortal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/sign-in-to-portal/
     
     - POST /apisystem/portal/signin
     - Returns the portals of the installation where an account has the email address and password hash of the body.  Each item has a sign-in link for that portal. With a third-party profile in the body, the call lists the portals  of that profile instead. Anyone can call it without signing in. The call changes no data and does not sign the  caller in. It counts each call as an attempt of the network address. After too many attempts, the call needs a  reCAPTCHA response. Without  one, the call returns 403. With a wrong one, it returns 401. If no portal has an account with these  credentials, the call returns 401. If `email` or `passwordHash` is empty, the call returns 400.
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
     - parameter tenantModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalSignInResponseDto> 
     */
    open class func signInToPortalWithRequestBuilder(tenantModel: TenantModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalSignInResponseDto> {
        let localVariablePath = "/apisystem/portal/signin"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalSignInResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
