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

open class SecurityAuditTrailDataApi {

    /**
     Start audit trail report
     
     See also:
     REST API Reference for createAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-audit-trail-report/
     - parameter format: (query) The format the report file is written in: a spreadsheet workbook, which is the default, or a comma-separated  text file. (optional)     - parameter from: (query) The earliest moment a reported event may have been recorded at, read as a UTC instant. (optional)     - parameter to: (query) The latest moment a reported event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createAuditTrailReport(format: AuditReportFormat? = nil, from: Date? = nil, to: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createAuditTrailReportWithRequestBuilder(format: format, from: from, to: to, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start audit trail report
     
     See also:
     REST API Reference for createAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-audit-trail-report/
     
     - POST /api/2.0/security/audit/events/report
     - Starts a background job that builds an audit trail report of the portal, and returns the job state. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. In  a cloud installation, the call returns 402 if the pricing plan has no audit option. It also returns 402 if the  login history and audit trail section is turned off. Without `from` and `to`, the report covers the audit trail  lifetime of `GET api/2.0/security/audit/settings/lifetime`, up to now. The  call moves an earlier `from` to the start of the lifetime and a future `to` to now. It ignores the other  filters of `GET api/2.0/security/audit/events/filter`. The call queues work. Repeat  `GET api/2.0/security/audit/events/report` until `isCompleted` is true. The portal saves the file in the  caller's My documents section. An XLSX report keeps at most 200,000 of the most recent events by default, and  fewer for long events. Its header says how many events it left out. A CSV report has every event of the  period. If a CSV file is too large for the editor, `resultFileUrl` downloads it instead of opening it. Each  caller has one job per report kind. While the job runs, a repeated call returns that job and starts no second  one. After the job ends, a repeated call builds a new file. To cancel the job, use  `DELETE api/2.0/security/audit/events/report`. The call returns 400 if the period ends before it starts or  lies entirely outside the lifetime.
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
     - parameter format: (query) The format the report file is written in: a spreadsheet workbook, which is the default, or a comma-separated  text file. (optional)
     - parameter from: (query) The earliest moment a reported event may have been recorded at, read as a UTC instant. (optional)
     - parameter to: (query) The latest moment a reported event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createAuditTrailReportWithRequestBuilder(format: AuditReportFormat? = nil, from: Date? = nil, to: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/security/audit/events/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "format": (wrappedValue: format?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "from": (wrappedValue: from?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "to": (wrappedValue: to?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get filtered audit events
     
     See also:
     REST API Reference for getAuditEventsByFilter Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-events-by-filter/
     - parameter userId: (query) The user who performed the action, given by portal user ID. Leave it at the empty GUID to keep the events of  every user. (optional)     - parameter moduleType: (query) The module the recorded action belongs to, spelled as `GET api/2.0/security/audit/types` lists it under  `moduleTypes`. `GET api/2.0/security/audit/mappers` shows which module records which action. The default  value keeps every module. (optional)     - parameter actionType: (query) The kind of change the action made, spelled as `GET api/2.0/security/audit/types` lists it under  `actionTypes`. The default value keeps every kind. (optional)     - parameter action: (query) The exact action recorded, spelled as the `messageAction` of `GET api/2.0/security/audit/mappers`. Naming  one narrows the answer to that single action and overrides `moduleType` and `actionType`, which stop  narrowing anything once it is set. (optional)     - parameter entryType: (query) The kind of object the action was performed on, spelled as `GET api/2.0/security/audit/types` lists it under  `entryTypes`. Pair it with `target` to filter by object without pinning a single action. (optional)     - parameter target: (query) The object the action was performed on, as the audit trail recorded it - a file name, a user account, a room  title. It is matched in full and exactly as stored, so it narrows the answer only when `action` or  `entryType` is set as well. (optional)     - parameter from: (query) The earliest moment an event may have been recorded at, read as a UTC instant. The `date` of the events that  come back is in the portal time zone instead, so the two do not line up on a portal that is not on UTC. (optional)     - parameter to: (query) The latest moment an event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)     - parameter count: (query) How many events one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; a full page means there may be further matches beyond it. (optional)     - parameter startIndex: (query) How many matching events to skip before the page begins, counting from the newest. Advance it by `count` to  walk backwards through the trail. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuditEventArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuditEventsByFilter(userId: UUID? = nil, moduleType: LocationType? = nil, actionType: ActionType? = nil, action: MessageAction? = nil, entryType: EntryType? = nil, target: String? = nil, from: Date? = nil, to: Date? = nil, count: Int? = nil, startIndex: Int? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditEventArrayWrapper {
        return try await getAuditEventsByFilterWithRequestBuilder(userId: userId, moduleType: moduleType, actionType: actionType, action: action, entryType: entryType, target: target, from: from, to: to, count: count, startIndex: startIndex, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get filtered audit events
     
     See also:
     REST API Reference for getAuditEventsByFilter Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-events-by-filter/
     
     - GET /api/2.0/security/audit/events/filter
     - Returns the audit events of the portal that match the query filters, newest first. You can filter by user,  module, action, action type, entry type, target, and period. An omitted filter matches everything. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  Without the audit option of the pricing plan, the call ignores the filters. It then returns the 20 most  recent events. In a cloud installation, the call returns 402 if the login history and audit trail section is turned  off. The call is read-only. To get the filter values, use `GET api/2.0/security/audit/types` and  `GET api/2.0/security/audit/mappers`. If `action` is set, the call matches only that action and ignores  `moduleType` and `actionType`. With `action`, the call matches `target` exactly. With `entryType`, it keeps  the events whose `target` contains the value. It ignores `entryType` without `target`, and `target` without  `action` or `entryType`. The call applies the filters first and the page  window after them. So a full page means more matching events may exist, and there is no total count. The audit  trail lifetime does not limit this call. Without `from`, it returns events back to the oldest one the portal  stores. The call returns 400 for a parameter of the wrong type, a `count` out of range, or an invalid date.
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
     - parameter userId: (query) The user who performed the action, given by portal user ID. Leave it at the empty GUID to keep the events of  every user. (optional)
     - parameter moduleType: (query) The module the recorded action belongs to, spelled as `GET api/2.0/security/audit/types` lists it under  `moduleTypes`. `GET api/2.0/security/audit/mappers` shows which module records which action. The default  value keeps every module. (optional)
     - parameter actionType: (query) The kind of change the action made, spelled as `GET api/2.0/security/audit/types` lists it under  `actionTypes`. The default value keeps every kind. (optional)
     - parameter action: (query) The exact action recorded, spelled as the `messageAction` of `GET api/2.0/security/audit/mappers`. Naming  one narrows the answer to that single action and overrides `moduleType` and `actionType`, which stop  narrowing anything once it is set. (optional)
     - parameter entryType: (query) The kind of object the action was performed on, spelled as `GET api/2.0/security/audit/types` lists it under  `entryTypes`. Pair it with `target` to filter by object without pinning a single action. (optional)
     - parameter target: (query) The object the action was performed on, as the audit trail recorded it - a file name, a user account, a room  title. It is matched in full and exactly as stored, so it narrows the answer only when `action` or  `entryType` is set as well. (optional)
     - parameter from: (query) The earliest moment an event may have been recorded at, read as a UTC instant. The `date` of the events that  come back is in the portal time zone instead, so the two do not line up on a portal that is not on UTC. (optional)
     - parameter to: (query) The latest moment an event may have been recorded at, read as a UTC instant in the same way as `from`. (optional)
     - parameter count: (query) How many events one page may hold. The maximum is also the default, so a client that wants shorter pages has  to ask for them; a full page means there may be further matches beyond it. (optional)
     - parameter startIndex: (query) How many matching events to skip before the page begins, counting from the newest. Advance it by `count` to  walk backwards through the trail. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuditEventArrayWrapper> 
     */
    open class func getAuditEventsByFilterWithRequestBuilder(userId: UUID? = nil, moduleType: LocationType? = nil, actionType: ActionType? = nil, action: MessageAction? = nil, entryType: EntryType? = nil, target: String? = nil, from: Date? = nil, to: Date? = nil, count: Int? = nil, startIndex: Int? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuditEventArrayWrapper> {
        let localVariablePath = "/api/2.0/security/audit/events/filter"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userId": (wrappedValue: userId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "moduleType": (wrappedValue: moduleType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "actionType": (wrappedValue: actionType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "action": (wrappedValue: action?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "entryType": (wrappedValue: entryType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "target": (wrappedValue: target?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "from": (wrappedValue: from?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "to": (wrappedValue: to?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "fields": fields,
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuditEventArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get audit lifetime settings
     
     See also:
     REST API Reference for getAuditSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantAuditSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuditSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAuditSettingsWrapper {
        return try await getAuditSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get audit lifetime settings
     
     See also:
     REST API Reference for getAuditSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-settings/
     
     - GET /api/2.0/security/audit/settings/lifetime
     - Returns the lifetimes of the login history and the audit trail, in days. The portal deletes login events older  than the login history lifetime. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. In a cloud installation, the call returns 402 if the login history  and audit trail section is turned off. The call does not need the audit option of the pricing plan. The call  is read-only. The audit trail lifetime sets how far `GET api/2.0/security/audit/events/last` and the audit  trail report look back. The login history lifetime does the same for the login history report. The audit  trail lifetime deletes no events and does not limit `GET api/2.0/security/audit/events/filter`. The  installation decides how long it stores audit events. To change the lifetimes, use  `POST api/2.0/security/audit/settings/lifetime`.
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
     - returns: RequestBuilder<TenantAuditSettingsWrapper> 
     */
    open class func getAuditSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantAuditSettingsWrapper> {
        let localVariablePath = "/api/2.0/security/audit/settings/lifetime"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantAuditSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get audit trail mappers
     
     See also:
     REST API Reference for getAuditTrailMappers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-mappers/
     - parameter productType: (query) The product to keep, spelled as `GET api/2.0/security/audit/types` lists it under `productTypes`. Omitting  it keeps every product; a value no product matches yields an empty list rather than an error. (optional)     - parameter moduleType: (query) The module to keep inside the products that survive `productType`, spelled as  `GET api/2.0/security/audit/types` lists it under `moduleTypes`. Omitting it keeps every module of those  products. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuditTrailProductArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuditTrailMappers(productType: ProductType? = nil, moduleType: LocationType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditTrailProductArrayWrapper {
        return try await getAuditTrailMappersWithRequestBuilder(productType: productType, moduleType: moduleType, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get audit trail mappers
     
     See also:
     REST API Reference for getAuditTrailMappers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-mappers/
     
     - GET /api/2.0/security/audit/mappers
     - Returns the audit actions as a tree of products, their modules, and the actions each module records. Pass  `productType` to keep one product, and `moduleType` to keep one module in each product. Omit both to get the  whole tree. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. The call needs neither the audit option of the pricing plan nor the login history and audit  trail section. The call is read-only. Each action has `messageAction`, the value of the `action` filter of  `GET api/2.0/security/audit/events/filter`. Its `actionType` and `entity` are the values of the `actionType`  and `entryType` filters there. If no product matches `productType`, the call returns an empty list, not an  error. If no module matches `moduleType`, the call returns the products with empty module lists. For flat  lists of the same names, use `GET api/2.0/security/audit/types`.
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
     - parameter productType: (query) The product to keep, spelled as `GET api/2.0/security/audit/types` lists it under `productTypes`. Omitting  it keeps every product; a value no product matches yields an empty list rather than an error. (optional)
     - parameter moduleType: (query) The module to keep inside the products that survive `productType`, spelled as  `GET api/2.0/security/audit/types` lists it under `moduleTypes`. Omitting it keeps every module of those  products. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AuditTrailProductArrayWrapper> 
     */
    open class func getAuditTrailMappersWithRequestBuilder(productType: ProductType? = nil, moduleType: LocationType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuditTrailProductArrayWrapper> {
        let localVariablePath = "/api/2.0/security/audit/mappers"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "productType": (wrappedValue: productType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "moduleType": (wrappedValue: moduleType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuditTrailProductArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get audit trail report status
     
     See also:
     REST API Reference for getAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuditTrailReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getAuditTrailReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get audit trail report status
     
     See also:
     REST API Reference for getAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-report/
     
     - GET /api/2.0/security/audit/events/report
     - Returns the state of the caller's audit trail report job. This is the call to poll after  `POST api/2.0/security/audit/events/report`. Repeat it until `isCompleted` is true. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. In a  cloud installation, the call returns 402 if the pricing plan has no audit option. It also returns 402 if the  login history and audit trail section is turned off. The call is read-only and shows only the caller's own  job, never the report of another admin. The login history report has its own status call,  `GET api/2.0/security/audit/login/report`. An empty answer means the caller has no audit trail report job.  After a failed build, `error` holds the failure message. After a successful build, `resultFileId`,  `resultFileName`, and `resultFileUrl` describe the file. The portal saves the file in the caller's My  documents section. After the next report of this kind starts, the call no longer shows the finished job.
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
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getAuditTrailReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/security/audit/events/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get audit trail types
     
     See also:
     REST API Reference for getAuditTrailTypes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-types/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuditTrailTypesWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuditTrailTypes(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditTrailTypesWrapper {
        return try await getAuditTrailTypesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get audit trail types
     
     See also:
     REST API Reference for getAuditTrailTypes Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-audit-trail-types/
     
     - GET /api/2.0/security/audit/types
     - Returns the names that the audit filters accept, as five flat lists. The lists are `actions`, `actionTypes`,  `productTypes`, `moduleTypes`, and `entryTypes`. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. The call needs neither the audit option of the pricing  plan nor the login history and audit trail section. The call is read-only and takes no parameters. The names  change only with the portal version, so you can read them once and reuse them. Send them as the filter values  of `GET api/2.0/security/audit/events/filter` and `GET api/2.0/security/audit/login/filter`. To see which  module records which action, use `GET api/2.0/security/audit/mappers`.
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
     - returns: RequestBuilder<AuditTrailTypesWrapper> 
     */
    open class func getAuditTrailTypesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuditTrailTypesWrapper> {
        let localVariablePath = "/api/2.0/security/audit/types"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuditTrailTypesWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get recent audit events
     
     See also:
     REST API Reference for getLastAuditEvents Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-last-audit-events/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuditEventArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getLastAuditEvents(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuditEventArrayWrapper {
        return try await getLastAuditEventsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get recent audit events
     
     See also:
     REST API Reference for getLastAuditEvents Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-last-audit-events/
     
     - GET /api/2.0/security/audit/events/last
     - Returns the 20 most recent audit events of the portal, newest first. Audit events record what members created,  changed, deleted, shared, or set. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. In a cloud installation, the call returns 402 if the login  history and audit trail section is turned off. The call is read-only. It looks back  only as far as the audit trail lifetime of `GET api/2.0/security/audit/settings/lifetime`. In `actionText`,  the call cuts every inserted value to 50 characters. An empty list means the portal recorded no audit events  in that period. To filter by user, module, action, or period, use `GET api/2.0/security/audit/events/filter`.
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
     - returns: RequestBuilder<AuditEventArrayWrapper> 
     */
    open class func getLastAuditEventsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuditEventArrayWrapper> {
        let localVariablePath = "/api/2.0/security/audit/events/last"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuditEventArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set audit lifetime settings
     
     See also:
     REST API Reference for setAuditSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-audit-settings/
     - parameter tenantAuditSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantAuditSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setAuditSettings(tenantAuditSettingsRequestDto: TenantAuditSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAuditSettingsWrapper {
        return try await setAuditSettingsWithRequestBuilder(tenantAuditSettingsRequestDto: tenantAuditSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set audit lifetime settings
     
     See also:
     REST API Reference for setAuditSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-audit-settings/
     
     - POST /api/2.0/security/audit/settings/lifetime
     - Sets the lifetimes of the login history and the audit trail, in days, and returns the stored values.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. In a cloud installation, the call returns 402 if the pricing plan has no audit option. It also  returns 402 if the login history and audit trail section is turned off. The call changes data and replaces  both values. So send both in `settings`, with the current value for the one that stays. To read the current  values, use `GET api/2.0/security/audit/settings/lifetime`. You can repeat the call with the same body. The  change takes effect immediately for `GET api/2.0/security/audit/events/last` and for both reports. A shorter  login history lifetime lets the daily cleanup permanently delete older login events. A shorter audit trail  lifetime deletes nothing. Older audit events stay in `GET api/2.0/security/audit/events/filter`. They return  to the recent events and the report when the lifetime grows. The call  returns 400 if the body has no `settings` or a lifetime is outside 1 to 180 days. It then saves neither value.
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
     - parameter tenantAuditSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantAuditSettingsWrapper> 
     */
    open class func setAuditSettingsWithRequestBuilder(tenantAuditSettingsRequestDto: TenantAuditSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantAuditSettingsWrapper> {
        let localVariablePath = "/api/2.0/security/audit/settings/lifetime"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantAuditSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantAuditSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate audit trail report
     
     See also:
     REST API Reference for terminateAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-audit-trail-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateAuditTrailReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateAuditTrailReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate audit trail report
     
     See also:
     REST API Reference for terminateAuditTrailReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-audit-trail-report/
     
     - DELETE /api/2.0/security/audit/events/report
     - Cancels the caller's audit trail report job and removes it from the queue. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. In a cloud installation,  the call returns 402 if the pricing plan has no audit option. It also returns 402 if the login history and  audit trail section is turned off. The call queues the cancellation for the service that builds reports. So a  200 response means that the service got the request, not that the job has stopped. To check, repeat  `GET api/2.0/security/audit/events/report` until it returns an empty answer. The call affects only the  caller's own audit trail report. To cancel the login history report, use  `DELETE api/2.0/security/audit/login/report`. You can repeat the call, and a call with no running job is not  an error. A job cancelled before it saved the file leaves nothing in My documents. To build the report again,  use `POST api/2.0/security/audit/events/report`.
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
    open class func terminateAuditTrailReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/security/audit/events/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
