# SAP security settings extract

Read-only OData V4 service for the profile parameters shown by report RSPFPAR, plus the settings that sit beside that report and change an IT general control conclusion: security policies, client settings, system change options, and parameter history. The same service returns the system status, the kernel, the installed software components, the customizing and catalog tables, and the transport configuration in [System identity](#system-identity), [Customizing and catalogs](#customizing-and-catalogs), and [Transports](#transports).

The service returns raw values and, where a value is derived, the derivation. The caller compares a policy with the application server and decides whether a production client is locked.

Activate this package on S/4HANA 2025 (ABAP Platform 2025), on-premise or private cloud. It is not ABAP Cloud. `CL_SPFL_PROFILE_PARAMETER` is the class RSPFPAR uses, and it is not a released Cloud API.

The same repository contains a second service, `ZEVO_SEC_ACCESS`, for the account and assignment population. That service is documented under [Security access extract](#security-access-extract).

## Pull and activate

### Prerequisite

Pull this repository with abapGit v1.133.0 (17 February 2026) or later. v1.134.0 (10 July 2026) is the current release. From that release on, the pull publishes the service bindings. An older abapGit creates the bindings and leaves them unpublished. Open the repository list and read the version under About. Upgrade abapGit before the pull when the version is older.

Standalone abapGit is report `ZABAPGIT_STANDALONE`. Copy it, keep the copy, and run the copy for the upgrade. Pull [https://github.com/abapGit/build.git](https://github.com/abapGit/build) into a local package that already exists. The build repository contains `PROG ZABAPGIT_STANDALONE`. When that program already lives in another package, move it into the pull package (SE38, Goto, Object Directory Entry) and pull again. Activate the report. About shows v1.133.0 or later.

The report is about 37,000 lines. Loading that source through the SAP GUI editor, or pasting it into ABAP Development Tools, fails. The pull writes the report on the server. The [abapGit upgrade page](https://docs.abapgit.org/user-guide/getting-started/upgrade.html) describes an SE38 upload of `zabapgit_standalone.prog.abap`. Use that upload only when no abapGit program runs, and switch the editor to the back-end editor first (SE38, Utilities, Settings, ABAP Editor; on newer systems the label is Text-Based Editor).

The developer version is the package of classes started with transaction `ZABAPGIT`. Pull [https://github.com/abapGit/abapGit](https://github.com/abapGit/abapGit) into that package.

### Pull

One abapGit pull loads both services into package `$ZEVOLVER_SEC2F` from branch `main`. The master language is English. The package object stored in the repository is `ZEVO_SETTINGS`; this installation assigns the pulled objects to `$ZEVOLVER_SEC2F`.

1. Open abapGit (transaction `ZABAPGIT`, or report `ZABAPGIT_STANDALONE`).
2. Add the GitHub repository `https://github.com/aleo25672/sap-sec-extract.git` as an online repository, or open it if it is already linked. The same commits are on the Cursor remote `evolver/sap-sec-extract`.
3. Select branch `main`.
4. Set the package to `$ZEVOLVER_SEC2F` and the master language to English.
5. On a system where an earlier pull left `ZEVO_SEC_ACCESS` as a header with no source, delete `R3TR SRVD ZEVO_SEC_ACCESS` before pulling. Delete it in ABAP Development Tools or SE80 when the object opens. When it does not open, delete that directory entry in SE03, Change Object Directory Entries. A new system has no such object. A definition that already has its source is updated by the pull.
6. Pull, then activate the imported objects.

The interface views `ZI_ZEVO_USER`, `ZI_ZEVO_ROLE_ASSIGN`, `ZI_ZEVO_PROF_ASSIGN`, `ZI_ZEVO_ROLE`, `ZI_ZEVO_ROLE_HIER`, `ZI_ZEVO_ROLE_PROFILE`, `ZI_ZEVO_ROLE_AUTH`, `ZI_ZEVO_ROLE_ORG`, `ZI_ZEVO_PROFILE`, `ZI_ZEVO_PROF_AUTH`, `ZI_ZEVO_AUTH_VALUE`, `ZI_ZEVO_CRIT_AUTH`, `ZI_ZEVO_CRIT_VAR`, `ZI_ZEVO_USR_CHG`, and `ZI_ZEVO_ROLE_CHG` activate with a warning. Their tables (`USR02`, `UST04`, `AGR_USERS`, `AGR_DEFINE`, `AGR_AGRS`, `AGR_1016`, `AGR_1251`, `AGR_1252`, `USR10`, `USR11`, `UST10S`, `UST12`, `USCRAUTH`, `USCRAUTHID`, `USCRAUIDT`, `USRVARID`, `CDHDR`, `CDPOS`) are client-dependent, and the logon client is applied by the session. The warning leaves the views active.

The pull imports both service definitions. `ZEVO_SEC_ACCESS` is stored the same way as `ZEVO_SEC_SETTINGS`: a header file and the CDS source in `zevo_sec_access.srvd.srvdsrv`. abapGit writes that definition after the views and classes it exposes, which is the create that produced `ZEVO_SEC_SETTINGS`. The source is:

```cds
@EndUserText.label: 'Security access'
define service ZEVO_SEC_ACCESS {
  expose ZC_ZEVO_USER         as Users;
  expose ZC_ZEVO_USRADDR      as UserAddresses;
  expose ZC_ZEVO_ROLE_ASSIGN  as RoleAssignments;
  expose ZC_ZEVO_PROF_ASSIGN  as ProfileAssignments;
  expose ZC_ZEVO_ROLE         as Roles;
  expose ZC_ZEVO_ROLE_HIER    as RoleHierarchy;
  expose ZC_ZEVO_ROLE_PROFILE as RoleProfiles;
  expose ZC_ZEVO_ROLE_AUTH    as RoleAuthorizations;
  expose ZC_ZEVO_ROLE_ORG     as RoleOrgLevels;
  expose ZC_ZEVO_PROFILE      as Profiles;
  expose ZC_ZEVO_PROF_AUTH    as ProfileAuthorizations;
  expose ZC_ZEVO_AUTH_VALUE   as AuthorizationValues;
  expose ZC_ZEVO_CRIT_AUTH    as CriticalAuthorizations;
  expose ZC_ZEVO_CRIT_VAR     as CriticalAuthorizationVariants;
  expose ZC_ZEVO_USR_CHG      as UserChangeDocuments;
  expose ZC_ZEVO_ROLE_CHG     as RoleChangeDocuments;
  expose ZC_ZEVO_TCODE_USAGE  as TransactionUsage;
  expose ZC_ZEVO_DEVKEY       as DeveloperKeys;
  expose ZC_ZEVO_SNC          as SncNames;
  expose ZC_ZEVO_OBJKEY       as ObjectAccessRegistrations;
  expose ZC_ZEVO_USH04        as ProfileAssignmentHistory;
  expose ZC_ZEVO_USH10        as ProfileChangeDocuments;
  expose ZC_ZEVO_UST10C       as CompositeProfiles;
  expose ZC_ZEVO_SALCFG       as AuditConfiguration;
  expose ZC_ZEVO_SALFLT       as AuditFilterEvents;
  expose ZC_ZEVO_SALEVT       as AuditEvents;
  expose ZC_ZEVO_SYSLOG       as SystemLog;
}
```

`Client` on these entities is a 3-character client id, including `ClientSettings`. A custom entity does not use `abap.clnt`.

The pull also imports both service bindings. Each binding is OData V4, Web API, version `0001`, and the pull publishes it. abapGit writes the binding after its service definition. The version that publishes during the pull is in [Prerequisite](#prerequisite). The published paths are:

`/sap/opu/odata4/sap/zevo_sec_settings/srvd_a2x/sap/zevo_sec_settings/0001/`

`/sap/opu/odata4/sap/zevo_sec_access/srvd_a2x/sap/zevo_sec_access/0001/`

The OData `$metadata` for those paths is in [metadata/zevo_sec_settings.xml](metadata/zevo_sec_settings.xml) and [metadata/zevo_sec_access.xml](metadata/zevo_sec_access.xml). Each file is produced from the service definition and the custom entities in this repository. An entity set uses the name from `expose ... as`. Its entity type is that name with the suffix `Type`. `python3 metadata/build.py` writes the files again after an entity changes. abapGit ignores `metadata/`, so the pull does not import these files into the package.

A binding that is already published is unpublished, updated, and published again. The path stays the same. Reload `$metadata` after the pull. When an entity set from this repository is absent from the entity container, unpublish that binding at version `0001` and publish it again. Do this for `ZEVO_SEC_SETTINGS` after a pull that adds entity sets, and for `ZEVO_SEC_ACCESS` as well.

The service definitions and the bindings are in the repository, so a later pull updates them.

Run ABAP Unit on package `$ZEVOLVER_SEC2F`. The tests cover security classification, policy value origin, domain-text fallbacks, filter and paging, lock-flag bits, password state, blanking of password and address values on a user or role change, role-change filters, workload period bounds, component and program type texts, batch session status text, closed date bounds, transport and request texts, and an authorization failure that does not read profile parameters, system status, kernel information, access rows, workload aggregates, developer keys, composite profiles, object registrations, transport domains, transport requests, the audit configuration, or the system log. They do not read the kernel or the database.

`examples/` holds one contract sample per entity set. The values are illustrative.

## Entity sets

Published service:

`/sap/opu/odata4/sap/zevo_sec_settings/srvd_a2x/sap/zevo_sec_settings/0001/`

| Entity set | Source | What a row is |
| --- | --- | --- |
| `SecurityProfileParameters` | RSPFPAR, current application server | Kernel default and the user-defined value, side by side |
| `SecurityPolicies` | SECPOL, logon client | Policy header and assigned-user count |
| `SecurityPolicyAttributes` | SECPOL attributes | Effective value and whether it was stored on the policy or taken from the kernel default |
| `ClientSettings` | SCC4 / `T000` | One row per client |
| `SystemChangeOptions` | SE06 | Global row, software components, and namespaces |
| `ProfileParameterChanges` | TU02 / `PAHI` | Parameter history for a host and a date |
| `SystemStatus` | System, Status | One row for the application server that answered |
| `KernelInformation` | System, Status, Shift+F5 | Kernel release, patch, and compilation of that server |
| `SoftwareComponents` | `CVERS` | Installed component, release, and support package level |
| `CompanyCodes` | `T001` | Company code, including the productive flag |
| `TableLogging` | `DD09L` | Logging flag for every active table, or for the tables the caller names |
| `TableChangeLogs` | `DBTABLOG` | One logged change of a named table in a closed period |
| `Se16nChangeDocuments` | `SE16N_CD_KEY` | Header of an SE16N change, for a table or a date |
| `RoleCustomizing` | `PRGN_CUST` | One PFCG customizing switch and its stored value |
| `ForbiddenPasswords` | `USR40` | One forbidden password pattern |
| `BatchInputSessions` | SM35 / `APQI` | Session header, without the queue password |
| `Programs` | `TRDIR` | Change facts for the programs the caller names |
| `ProgramIncludes` | `D010INC` | Includes of those programs |
| `TransportDomains` | `TMSCDOM`, `TMSCDOMT` | One transport domain and its controller |
| `TransportSystems` | `TMSCSYS`, `TMSCSYST` | One system in that domain |
| `TransportRoutes` | `TCERELE`, `TCEDELI` | One consolidation or delivery route of the newest configuration |
| `ImportHistory` | `TPALOG` | One import step in a closed period |
| `TpParameters` | `TMSPCONF` | One tp parameter of the newest profile version |
| `TransportRequests` | `E070`, `E07T` | One request or task whose last change falls in a closed period |
| `TransportRequestObjects` | `E071` joined to `E070` | One object of those requests |

`SecurityProfileParameters` keeps three value fields:

- `KernelDefaultValueRaw` is the RSPFPAR column "System Default Value (Unsubstituted Form)".
- `KernelDefaultValue` is the substituted kernel default.
- `InstanceProfileValue` is the RSPFPAR column "User-Defined Value". It is filled from `DEFAULT.PFL`, the instance profile, or a dynamic RZ11 change. It is empty when this server is still on the kernel default.

The service does not choose which of those is in force.

`SecurityPolicyAttributes.ValueOrigin` is `Policy` when `SEC_POLICY_RT` stores the attribute, and `KernelDefault` when it does not. `EffectiveValue` is the stored value or `SEC_POLICY_ATTR-DEFAULT_VALUE`. `ProfileParameter` is the join key to `SecurityProfileParameters.ParameterName`. An attribute the policy does not store applies the kernel default to assigned users, not the instance profile value. SAP documents that as the designed behavior (KBA 3636563, KBA 3075533). Users with no policy still use the instance profile. Parameters with no SECPOL attribute, such as `login/no_automatic_user_sapstar`, also stay on the instance profile.

`DISABLE_PASSWORD_LOGON` also supersedes `login/password_logon_usergroup`. The payload carries the single profile parameter name stored on `SEC_POLICY_ATTR`.

A landscape pull is one call per application server. Policy and client data are for the logon client (`sap-client`) or, for `T000`, every client. `SystemStatus` and `KernelInformation` are the application server that answered the request. There is no RFC to other instances.

## IT general controls

[docs/controls.md](docs/controls.md) reads each PBC control in four parts: the purpose, the data the purpose needs, a plain-language description of each field, and the logic that joins the raw rows. The same guide explains the transactions, tables, authorization objects, and programs those controls name.

RSPFPAR is the current profile of this application server. These four entity sets are the settings that report does not show. Read together, they are the evidence for two SOX IT general controls: access to programs and data, and change management. The accounts, the roles, and the profiles for that access control are the [security access extract](#security-access-extract). The test that ties a profile on a user back to the role that generated it is under [Role profiles](#role-profiles).

| Entity sets | IT general control | What it adds to RSPFPAR |
| --- | --- | --- |
| `SecurityPolicies`, `SecurityPolicyAttributes` | Access to programs and data | Password and logon rules for users who have a security policy |
| `ClientSettings` | Change management | Whether this client allows customizing, repository changes, a client copy, or eCATT |
| `SystemChangeOptions` | Change management | Whether the system as a whole allows repository and cross-client changes |
| `ProfileParameterChanges` | Change management, and access to programs and data | Which security parameters changed, on which host, and on which date |
| `SystemStatus`, `KernelInformation`, `SoftwareComponents` | Change management | Which system, kernel, and component version the extract was taken from |
| `CompanyCodes`, `TableLogging`, `TableChangeLogs`, `Programs`, `ProgramIncludes` | Change management | Productive company codes, table logging, the logged changes, and the last change of named programs |
| `Se16nChangeDocuments`, `RoleCustomizing`, `ForbiddenPasswords` | Access to programs and data | SE16N change headers, PFCG switches, and forbidden password patterns |
| `BatchInputSessions` | Change management | Which batch input sessions are not finished |
| `TransportDomains`, `TransportSystems`, `TransportRoutes`, `TpParameters` | Change management | The transport landscape and the tp parameters in force |
| `ImportHistory`, `TransportRequests`, `TransportRequestObjects` | Change management | What was imported, and which requests and objects changed in the period |

### Security policies

`SecurityPolicies` and `SecurityPolicyAttributes` are transaction SECPOL for the logon client. A policy is assigned to a user in SU01. For every attribute that policy covers, the user follows the policy instead of the `login/*` profile parameters.

`EffectiveValue` is the stored attribute when `ValueOrigin` is `Policy`. It is the kernel default when `ValueOrigin` is `KernelDefault`. An attribute the policy does not store applies that kernel default, including when this server has a stricter instance profile. SAP documents that as the designed behavior (KBA 3636563, KBA 3075533). Parameters with no SECPOL attribute, such as `login/no_automatic_user_sapstar`, stay on the instance profile for those users. Users with no policy stay on the instance profile.

The access-control test joins `SecurityPolicyAttributes.ProfileParameter` to `SecurityProfileParameters.ParameterName`. On the profile row, the value in force on this server is `InstanceProfileValue` when that field is filled, and `KernelDefaultValue` when it is empty. The caller compares that value with `EffectiveValue`. `AssignedUserCount` shows how many users in this client have the policy. User ids are not in the extract.

### Client settings

`ClientSettings` is transaction SCC4, one row per client in `T000`.

The row says whether the client allows client-specific customizing, cross-client customizing, repository changes, a client copy, and eCATT. `LastChangedBy` and `LastChangedOn` are the last time those switches were saved, which is the evidence that a production client was opened. They are not a history of every open and close.

A production client is usually role `P`, client-specific changes `2` (no changes allowed), cross-client changes `3` (no repository and no cross-client customizing), copy protection `X` or `L`, and eCATT not allowed. The service returns the codes and the texts.

Table logging of the client record is `TableChangeLogging` together with profile parameter `rec/client` on `SecurityProfileParameters`. The logging flag is the same on every client row. `rec/client` stays on the profile entity.

### System change options

`SystemChangeOptions` is transaction SE06. It is one setting for the whole system, shared by every client. SCC4 cannot close it.

The `Global` row is modifiable or not modifiable. While it is not modifiable, software components and namespaces cannot be changed. The service still returns those component and namespace rows as they are stored. The caller reads the global `ChangeOption` and applies that lock.

A production client can be closed in SCC4 while this global row is still modifiable. The change-management conclusion uses `ClientSettings` and `SystemChangeOptions` together.

### Profile parameter changes

`ProfileParameterChanges` is transaction TU02, table `PAHI`. A row is a parameter value on a host on a date. `SecurityRelevant` uses the same classification as RSPFPAR, so a change to `login/*` or another security prefix is marked on the history row. Join `ParameterName` to `SecurityProfileParameters` for the current value on this server.

This is the population of security-parameter changes in the audit period. The store keeps a day and a 64-character value. It does not keep the user or the time. The account that saved an RZ10 change is in the profile comment. A dynamic RZ11 change is system log message Q19. The newest day appears after the TU02 changelog update.

### System identity

`SystemStatus` is the System, Status screen for the application server that answered. `ApplicationServer` is `sy-host`. `DatabaseSystem`, `DatabaseHost`, `OperatingSystem`, `MachineType`, `IpAddress`, and `SapRelease` come from `RFC_SYSTEM_INFO`. `SapRelease` is the basis release, four characters. The product version is `SoftwareComponents`. `DatabaseRelease` is the first database line from `TH_SAPREL`. `InstallationNumber` comes from `SLIC_GET_LICENCE_NUMBER`. A blank installation number means that function returned nothing. `UnicodeSystem` is `X` when the character size is greater than one.

`KernelInformation` is the same server, Shift+F5. `TH_SAPREL` supplies `KernelRelease`, `KernelPatchLevel`, `CompiledOn`, `CompiledAt`, and `DatabaseLibrary`. Join it to `SystemStatus` on `SystemId` and `ApplicationServer`.

`SoftwareComponents` is `CVERS`, one row per installed component. `ComponentRelease` is `CVERS-RELEASE`. `SupportPackageLevel` is `CVERS-EXTRELEASE`. The support package name is not on the row. `ComponentTypeText` is the `RELC_TYPE` text.

### Customizing and catalogs

`CompanyCodes` is `T001` for the logon client. `Productive` is `XPROD`. The row keeps the code, the name, the country, the currency, the chart of accounts, the fiscal-year variant, and the language. Address numbers and tax numbers stay out.

`TableLogging` is the active `DD09L` row. `LogDataChanges` is `PROTOKOLL`. A request with no `TableName` returns every active row. The caller follows `@odata.nextLink` for the full table. `TableName` still limits the read when it is passed.

`TableChangeLogs` is `DBTABLOG`, the same online log report RSTBHIST reads. `LogDate` is `LOGDATE`, `LogTime` is `LOGTIME`, and `LogId` is `LOGID`. `TableName` is `TABNAME` and `RecordKey` is `LOGKEY`. `Operation` is `OPTYPE`: `I` insert, `U` update, and `D` delete. `OperationText` is that word. `VersionNumber` is `VERSNO`. `LOGDATA` is the binary image of the changed row and is not selected. `DATALN` is not selected. Archived log records are not in this table, so they are not in the set. Pass `TableName` and a closed `LogDate` (`eq`, `bt`, or `ge` together with `le`). A missing table or a missing date is an error (message 005). A date with no end is an error (message 004). The authorization check is `S_TABU_NAM` activity 03 for each concrete table in the filter, such as `T000`.

`Se16nChangeDocuments` is the header in `SE16N_CD_KEY`: the table, the user, and the date of an SE16N change. The changed values stay in `SE16N_CD_DATA` and are not returned. Pass `TableName` or `ChangedOn`. A request with neither is an error.

`RoleCustomizing` is `PRGN_CUST`. `CustomizingId` is `ID` and `CustomizingValue` is `PATH`. `CHECK_S_USER_SAS` is a filter the caller applies.

`ForbiddenPasswords` is `USR40`. `PasswordPattern` is the forbidden pattern in `BCODE`, and `CaseSensitive` is the flag beside it. This is the password rule, not a user's password hash. User password hashes stay out of the extract.

`BatchInputSessions` is the SM35 header in `APQI`. `QueueState` is the session status: blank is to be processed, `C` creating, `E` incorrect, `F` finished, `R` processing, and `S` in background. Failed and unfinished sessions are filters the caller applies. `ErrorCount` is `TRANSCNTE`. `StartedOn` and `StartedAt` are blank when the session has not started, because an empty `STARTDATE` is not a valid date. When the session has started, `StartedOn` is `YYYY-MM-DD` and `StartedAt` is `HH:MM:SS`. The queue password in `APQI-PASSWD` is not selected.

`Programs` is `TRDIR` for the names in `ProgramName`. A request without that filter is an error. The row is the program type, the created and changed user and date, the version, and the authorization group. The source is not returned. `ProgramIncludes` is `D010INC` for the same program names.

### Transports

`TransportDomains` is `TMSCDOM`. `DomainName` is `DOMNAM` and `ControllerSystem` is `DOMCTL`. `Description` is `TMSCDOMT-DOMTXT` in the logon language, or English when that language is missing.

`TransportSystems` is `TMSCSYS`. `SystemType` is `SYSTYP`: `S` is an SAP system, `V` is virtual, and `E` is external. `TransportGroup` is `NFSGRP`. A row with `LIMBO` set is a system waiting to be deleted, and the read skips it. `Description` is `TMSCSYST-SYSTXT`, with the same language fallback.

`TransportRoutes` is the STMS route graphic, not the RFC routing table `TMSCROUTE`. A consolidation row comes from `TCERELE`. `SourceSystem` is `INTSYS`, `TargetSystem` is `CONSYS`, `TransportLayer` is `TRANSLAYER`, and `ConsolidationSystem` is `ORICON`. A delivery row comes from `TCEDELI`. `SourceSystem` is `FROMSYSTEM` and `TargetSystem` is `TOSYSTEM`. `FROMCLIENT` is the source client and is not a separate property. `RouteKind` is `Consolidation` or `Delivery`. `ConfigVersion` is the newest version in `TCEVERS`. When that version has no rows in one of the route tables, the read uses the newest version stored in that table. A delivery row leaves `TransportLayer` and `ConsolidationSystem` blank.

`TpParameters` is `TMSPCONF`, the tp profile. The read keeps the newest `VERSION`. `ParameterName` is `NAME` and `ParameterValue` is `VALUE`. A blank `SystemName` is a global parameter. `OperatingSystem` is `OPSYS` and `DatabaseSystem` is `DBSYS`.

`ImportHistory` is `TPALOG`, the buffer behind the STMS import history. `TPALOGHDR` is the file header and is not a separate row. `ImportTimestamp` is `TRTIME`. `ImportOn` is the first eight digits of that timestamp, so the caller filters a date. `Request` is `TRKORR`, `TargetSystem` is `TARSYSTEM`, `SourceClient` is `TRCLI`, and `Step` is `TRSTEP`. `ReturnCode` is `RETCODE`. `0000` is success, `0004` is a warning, `0008` is an error, and `0012` or `0016` is fatal. `UserName` is `TRUSER` and `Administrator` is `ADMIN`. Pass `ImportOn` with both a start and an end (`eq`, `bt`, or `ge` together with `le`). A missing date is an error (message 005). A date with no end is an error (message 004).

`TransportRequests` is `E070` for requests and tasks in this system. It is not the import history. `ChangedOn` is `AS4DATE` and `ChangedAt` is `AS4TIME`, the last change stored on the request. `RequestFunction` is `TRFUNCTION`. `K` is a workbench request and `W` is a customizing request. `RequestStatus` is `TRSTATUS`. `D` is modifiable and `R` is released. `Category` is `KORRDEV`. `CUST` is customizing and `SYST` is workbench. `Owner` is `AS4USER`. `ParentRequest` is `STRKORR`. `Description` is `E07T-AS4TEXT`, with the same language fallback. The same closed `ChangedOn` filter is required.

`TransportRequestObjects` is `E071` joined to that `E070` header, so the same `ChangedOn` filter selects the objects. `ObjectPosition` is `AS4POS`. `ProgramId` is `PGMID`, `ObjectType` is `OBJECT`, and `ObjectName` is `OBJ_NAME`. `ObjectFunction` is `OBJFUNC`. `Owner`, `ChangedOn`, `TargetSystem`, `RequestStatus`, and `Description` come from the header.

## Authorization

| Entity sets | Check |
| --- | --- |
| `SecurityProfileParameters`, `ProfileParameterChanges` | `S_ADMI_FCD` / `PADM` |
| `SecurityPolicies`, `SecurityPolicyAttributes` | `S_SECPOL` activity 03 |
| `ClientSettings` | `S_TABU_NAM` for `T000`, activity 03 |
| `SystemChangeOptions` | `S_CTS_ADMI` function `TABL`. Report `RSWBO004` uses that function for the SE06 display. Confirm it on the target system. |
| `SystemStatus`, `KernelInformation` | `S_RZL_ADM` activity 03 |
| `SoftwareComponents` | `S_TABU_NAM` for `CVERS`, activity 03 |
| `CompanyCodes` | `S_TABU_NAM` for `T001`, activity 03 |
| `TableLogging` | `S_TABU_NAM` for `DD09L`, activity 03 |
| `TableChangeLogs` | `S_TABU_NAM` activity 03 for each table named in `TableName` |
| `Se16nChangeDocuments` | `S_TABU_NAM` for `SE16N_CD_KEY`, activity 03 |
| `RoleCustomizing` | `S_TABU_NAM` for `PRGN_CUST`, activity 03 |
| `ForbiddenPasswords` | `S_TABU_NAM` for `USR40`, activity 03 |
| `BatchInputSessions` | `S_BDC_MONI` activity `ANAL` for group `*` |
| `Programs` | `S_TABU_NAM` for `TRDIR`, activity 03 |
| `ProgramIncludes` | `S_TABU_NAM` for `D010INC`, activity 03 |
| `TransportDomains`, `TransportSystems`, `TransportRoutes`, `TpParameters` | `S_CTS_ADMI` function `TADM`. A display-only role may not have `TADM`. |
| `ImportHistory`, `TransportRequests`, `TransportRequestObjects` | `S_TRANSPRT` field `TTYPE` = `*`, activity 03 |

A failed check is an OData error. The response is not an empty list.

`AssignedUserCount` is filled only when `S_USER_GRP` activity 03 is granted for user group `*`. Otherwise `UsersCounted` is blank and the count is empty. User ids are not returned.

## Filters

Range filters, `$select`, `$orderby`, `$top`, `$skip`, and `$count`. Every property of an entity accepts a range filter. A filter on an unknown property is an error (message 004). A missing filter on `Programs`, `ProgramIncludes`, `Se16nChangeDocuments`, or `TableChangeLogs` is an error (message 005). `TableLogging` returns every active row when `TableName` is omitted. `TableChangeLogs` requires `TableName` and `LogDate`. `ImportHistory` requires `ImportOn`, and `TransportRequests` and `TransportRequestObjects` require `ChangedOn`. The date needs both a start and an end: `eq`, `bt`, or `ge` together with `le`. A missing date is message 005. A date with no end is message 004. Character comparisons are case-insensitive, and a blank flag matches an empty value. `gt`, `ge`, `lt`, `le`, and `bt` compare integers numerically when both sides are integers, so 10 is greater than 2.

```http
GET .../SecurityProfileParameters?$filter=SecurityRelevant eq 'X'&$count=true
GET .../SecurityProfileParameters?$filter=startswith(ParameterName,'login/')
GET .../SecurityPolicyAttributes?$filter=ValueOrigin eq 'KernelDefault'
GET .../ClientSettings?$filter=ClientRole eq 'P'
GET .../SystemChangeOptions?$filter=SettingScope eq 'Global'
GET .../ProfileParameterChanges?$filter=ChangeDate ge 2026-01-01 and ParameterName eq 'login/min_password_lng'
GET .../SystemStatus
GET .../KernelInformation
GET .../SoftwareComponents?$filter=Component eq 'S4CORE'
GET .../CompanyCodes?$filter=Productive eq 'X'
GET .../TableLogging?$count=true&$top=1000
GET .../TableLogging?$filter=TableName eq 'T000'
GET .../TableChangeLogs?$count=true&$top=1000&$filter=TableName eq 'T000' and LogDate ge 2026-01-01 and LogDate le 2026-12-31
GET .../Se16nChangeDocuments?$filter=TableName eq 'T000' and ChangedOn ge 2026-01-01
GET .../RoleCustomizing?$filter=CustomizingId eq 'CHECK_S_USER_SAS'
GET .../ForbiddenPasswords
GET .../BatchInputSessions?$filter=QueueState eq 'E'
GET .../Programs?$filter=ProgramName eq 'ZFI_POST'
GET .../ProgramIncludes?$filter=ProgramName eq 'ZFI_POST'
GET .../TransportDomains
GET .../TransportSystems?$filter=SystemType eq 'V'
GET .../TransportRoutes?$filter=RouteKind eq 'Consolidation'
GET .../TpParameters?$filter=ParameterName eq 'CTC'
GET .../ImportHistory?$filter=ImportOn ge 2026-01-01 and ImportOn le 2026-01-31
GET .../TransportRequests?$filter=ChangedOn ge 2026-01-01 and ChangedOn le 2026-01-31 and RequestFunction eq 'K'
GET .../TransportRequestObjects?$filter=ChangedOn ge 2026-01-01 and ChangedOn le 2026-01-31
```

`ProfileParameterChanges` pushes the host, parameter name, date, and parameter type filters into the `PAHI` select. Character filters are applied with `upper`, so the name match is case-insensitive. An empty range does not restrict the select. Pass a date or name filter. The table also holds database and operating-system parameters. The entity key is host, parameter name, date, parameter type, and system id, which is the `PAHI` key. `PAHI-SYSTEMID` is CHAR 2; the property is 8 characters so the value is not clipped. `ParameterValue` is 64 characters. The row has a date and no time, and it has no user. The newest day appears only after the TU02 changelog update.

`ParameterStatus` and `StatusText` repeat the raw `SPFL_PARAMETER_LIST-STATE`. The numeric legend is release-specific, so the service does not translate it.

The gateway returns 100 rows in one response. `@odata.count` is the size of the filtered set when the request includes `$count=true`. `@odata.nextLink` is the following page, relative to the service root. Call that URL as the server wrote it, including `top` without a `$`. The last page has no `@odata.nextLink`. The header `Prefer: odata.maxpagesize=1683` asks for a larger page, and the response header `Preference-Applied` shows the size the server used. The same paging applies to both services.

## Security access extract

Read-only OData V4 service for the accounts in the logon client, the roles and profiles assigned to them, the authorization values stored on those roles and profiles, the change documents of the user master, and the access records in [Access records](#access-records). The caller decides which accounts, objects, profiles, and changes are in scope. The service returns the stored rows. It does not classify an object, a profile, or a change as critical.

Published service:

`/sap/opu/odata4/sap/zevo_sec_access/srvd_a2x/sap/zevo_sec_access/0001/`

| Entity set | Source | What a row is |
| --- | --- | --- |
| `Users` | `USR02`, `USREFUS` | One user in the logon client |
| `UserAddresses` | `USER_ADDR`, `ADR6` | The current address and email of one user |
| `RoleAssignments` | `AGR_USERS` | One role on one user, with validity dates |
| `ProfileAssignments` | `UST04`, and the reference user's profiles | One profile on one user |
| `Roles` | `AGR_DEFINE`, `AGR_TEXTS` line `00000` | The role header and its first description line |
| `RoleHierarchy` | `AGR_AGRS` | One composite role and one single role |
| `RoleProfiles` | `AGR_1016` | One generated profile of one single role |
| `RoleAuthorizations` | `AGR_1251` | One authorization field value of one role |
| `RoleOrgLevels` | `AGR_1252` | One organizational value of one role |
| `Profiles` | `USR10`, `USR11` | One profile header, active or maintenance |
| `ProfileAuthorizations` | `UST10S` | One authorization object inside one single profile |
| `AuthorizationValues` | `UST12` | One field value of one authorization |
| `CriticalAuthorizations` | `USCRAUTH`, `USCRAUTHID`, `USCRAUIDT` | One SUIM critical-authorization rule |
| `CriticalAuthorizationVariants` | `USRVARID` | One critical authorization assigned to one SUIM variant |
| `UserChangeDocuments` | `CDHDR`, `CDPOS` object `IDENTITY` | One changed field of one user-master change document |
| `RoleChangeDocuments` | `CDHDR`, `CDPOS` object `PFCG` | One changed field of one role change document |
| `TransactionUsage` | ST03 aggregate `USERTCODE`, component `TOTAL` | One user and one workload entry for one task type and one period |
| `DeveloperKeys` | `DEVACCESS` | One user who holds a developer key. The key value is not in the row |
| `SncNames` | `USRACL` | The printable SNC name of one user |
| `ObjectAccessRegistrations` | `ADIRACCESS` | One object that has an access registration. The key value is not in the row |
| `ProfileAssignmentHistory` | `USH04` | One saved list of profiles on one user |
| `ProfileChangeDocuments` | `USH10` | One saved change of a profile header |
| `CompositeProfiles` | `UST10C` | One single profile inside one composite profile |
| `AuditConfiguration` | `RSAUPROF` | One static security-audit profile slot |
| `AuditFilterEvents` | `RSAUPROF`, `RSAUPROFEX`, `RSAU_GET_AUDIT_CONFIG` | One selected event or class of one static or dynamic filter |
| `AuditEvents` | `RSAU_READ_FILE`, `RSAU_BUF_DATA` | One security-audit event from the audit files or the database buffer |
| `SystemLog` | SM21 local file | One system-log record on this application server |

`Users` carries the user type, user group, validity, the raw `USR02-UFLAG`, the three lock bits, the password state, the password-hash version, the last logon, who created the user, the security policy, and the reference user. `SecurityPolicy` joins to `SecurityPolicies.PolicyName` on the settings service. `Client` is the logon client on every row and joins to `ClientSettings`.

The password hash is not in the extract. The current name, email, and address are `UserAddresses`. `I_User` is not a source: a normal read of that view returns no rows, and the account fields the review uses are on `USR02`.

`UserAddresses` is the SE16 view `USER_ADDR` for the logon client, one row per user. `FirstName`, `LastName`, and `FullName` are `NAME_FIRST`, `NAME_LAST`, and `NAME_TEXTC`. `Department`, `PhoneExtension`, `Building`, `Room`, `InternalMail`, `CostCenter`, `CompanyName`, `City`, `PostalCode`, and `Company` are the other address columns on that view. The uppercase search copies are omitted. `EmailAddress` is `ADR6-SMTP_ADDR`, joined through `USR21`. The standard address (`FLGDEFAULT` = `X`) is kept. When a user has no standard address, the newest current address is kept. A user with no `USER_ADDR` row is absent, which is the same population SE16 shows. Follow `@odata.nextLink` for the full list.

`UserType` is `A` dialog, `B` system, `C` communications, `L` reference, or `S` service. `UserTypeText` is the domain text, with those English names when the domain text is missing.

`LockFlag` is the raw `USR02-UFLAG`. The three flags are the bits inside it: `32` globally locked by the administrator, `64` locally locked by the administrator, and `128` locked by failed logons. A stored value can combine those bits. A stray `+1` left by a maintenance lock does not change them, so `33` is still globally locked.

`PasswordState` is the stored integer. `0` can be changed and does not have to be. `1` is an initial password. `2` has expired. `3` no longer meets the current rules. `254` and `255` are the stored forms of `-2` and `-1`: the password cannot be changed, or it cannot be changed until the wait period ends. `PasswordHashVersion` is `USR02-CODVN`. `H` is the generic hash. `X` means the password is deactivated. Older codes stay on the row so the caller can see them. The hash value itself is not returned.

`ProfileSource` is `Assigned` for a row in `UST04` and `ReferenceUser` for a profile of the user named in `ReferenceUser`. The same profile can appear twice when the user has it directly and also inherits it. `RoleAssignments` already contains the single roles that came from a composite: `FromCompositeRole` is `AGR_USERS-COL_FLAG`, and `FromOrgManagement` is `AGR_USERS-ORG_FLAG`. `Excluded` is `AGR_USERS-EXCLUDE`. `RoleHierarchy` is how the caller finds which composite contains a single role. Two composites can contain the same single role. The same user and role can also appear on two rows when `AGR_USERS` stores two validity intervals. The entity key is `UserId` and `RoleName`, so those rows share a key, and both intervals stay in the payload.

`Roles.Description` is `AGR_TEXTS` line `00000` in the logon language. When that line is missing, the English line is used. `ParentRole` is `AGR_DEFINE-PARENT_AGR`.

`RoleProfiles` reads `AGR_1016`. `RoleName` and `Counter` are the key. `Counter` is a 6-character numeric string, such as `000001`. `ProfileName` is 12 characters. `Variant` is the profile-generator variant. `Generated` is `X` when generation wrote the row. `Version` is `AGR_1016-PSTATE`: `A` is the active profile, and `P` is the maintenance copy.

`RoleAuthorizations` is every field value stored on the role in PFCG. `Counter` is the line key. `Object`, `AuthName`, `Field`, `Low`, and `High` are the stored authorization. `AuthName` is the authorization name because `Authorization` is a reserved CDS word. `Modified`, `Deleted`, `Copied`, and `NewEntry` are the PFCG status flags. A composite role has no rows. `RoleOrgLevels` is the organizational value stored for the same role. `OrgLevel` is the organizational field, such as `$BUKRS`.

`Profiles` is the profile header. `Version` is `USR10-AKTPS`: `A` is active and `P` is the maintenance copy. `ProfileType` is `USR10-TYP`: `C` is a composite profile, `G` is a profile generated from a role, and `S` is a single profile maintained outside the profile generator. `SAP_ALL` and `SAP_NEW` are stored with the type the system gave them. The service does not add a further flag. `Description` is `USR11` in the logon language, or the English text when that language is missing. The authorization blob on `USR10` is not returned.

`ProfileAuthorizations` is `UST10S`: which authorization object and authorization name a single profile contains. `AuthorizationValues` is `UST12`: the field values of that authorization. The caller joins `Object`, `AuthName`, and `Version`. A generated profile and a single profile use the same two sets.

`CriticalAuthorizations` is the SUIM rule table `USCRAUTH`, with the color and transaction from `USCRAUTHID` and the text from `USCRAUIDT`. `SearchType` is the stored `AND` or `OR`. `CriticalGroup` is `USCRAUTH-CR_AUTH`. `CriticalAuthorizationVariants` is which rule id belongs to which variant in `USRVARID`. An empty SUIM customizing returns no rows. The service does not compare these rules with roles or profiles.

### How the caller uses the rows

The service returns every stored value. The caller chooses the objects and the profiles that matter for a review. Those names are not constants in the extract. `RoleAuthorizations` and `AuthorizationValues` are large. Request `$count=true` and `$top`, and follow `@odata.nextLink`. The service reads the whole table before it returns the page.

**Objects of interest.** Filter `RoleAuthorizations` on `Object`. The same filter on `AuthorizationValues` reads the value inside a profile. A prefix such as `S_USER_` is several object names. The caller lists the names it cares about.

```http
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_TCODE' and Field eq 'TCD'
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_DEVELOP'
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_USER_AGR'
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_TABU_DIS'
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_TABU_NAM'
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq 'S_RZL_ADM'
```

`Low` and `High` are the stored range. `AuthName` is the authorization name on that role. Join `RoleName` to `RoleAssignments.RoleName` for the accounts that have the role, and to `RoleOrgLevels.RoleName` for the organizational value. An empty `RoleOrgLevels` result means that role has no organizational level stored.

**Profiles that were not generated.** `Profiles.ProfileType` is the stored code. `G` was generated from a role and is already matched through `RoleProfiles`. `C` is a composite profile. `S` is a single profile maintained outside the profile generator. `SAP_ALL` and `SAP_NEW` are in that single-profile set when the system stored them with type `S`. Any other single profile is in the same set. Join `ProfileName` to `ProfileAssignments.ProfileName` for the accounts that have it.

```http
GET .../Profiles?$count=true&$filter=ProfileType eq 'S' and Version eq 'A'&$select=ProfileName,ProfileType,Version,Description
GET .../Profiles?$filter=ProfileName eq 'SAP_ALL' and Version eq 'A'
GET .../Profiles?$filter=ProfileName eq 'SAP_NEW' and Version eq 'A'
```

The contents of one profile are two calls. The first returns `AuthName` for an object. The second returns the field values for that name.

```http
GET .../ProfileAuthorizations?$filter=ProfileName eq 'SAP_ALL' and Version eq 'A' and Object eq 'S_TCODE'
GET .../AuthorizationValues?$filter=Object eq 'S_TCODE' and AuthName eq '<AuthName from the previous row>' and Version eq 'A'
```

A full-authorization value is `Low` `*` on field `TCD`. The same pair of calls works for `S_DEVELOP`, `S_USER_AGR`, `S_TABU_DIS`, `S_RZL_ADM`, or any other object, and for any other profile name.

**SUIM rules.** `CriticalAuthorizations` is the rule list maintained for report `RSUSR008_009_NEW`. Maintain it with transaction `SU_VCUSRVAR_CHANGE` (view cluster `VCUSRVAR`), or from `SUIM`, Users, With Critical Authorizations. Each rule is an authorization id, an object, a field, and a from/to value. `SearchType` is `AND` or `OR` for the rows of that id. `CriticalAuthorizationVariants` says which ids belong to the variant the report runs. The delivered variant `SAP_RSUSR009` is not a usable rule set. When nothing has been saved, both entity sets are empty.

The caller may use those rules as its list of objects of interest. The service does not apply them. A new object is a new row in `VCUSRVAR`, saved in a customizing request. The object name in the rule is the full name, so `S_USER_AGR` and `S_USER_GRP` are separate rows under one id, linked with `OR`. An asterisk in the from-value means full authorization for that field. A stored asterisk is entered as `#*`.

```http
GET .../CriticalAuthorizations?$count=true&$top=20
GET .../CriticalAuthorizationVariants?$count=true
GET .../RoleAuthorizations?$count=true&$top=5&$filter=Object eq '<Object from a CriticalAuthorizations row>'
```

**User change documents.** `UserChangeDocuments` is one changed field of change document object `IDENTITY`. Report `RSUSR100N` reads that object. `UserId` is `CDHDR-OBJECTID`. `ChangeNumber` is `CDHDR-CHANGENR`. `ChangedBy`, `ChangeDate`, `ChangeTime`, and `TransactionCode` are who made the change, when, and from which transaction. `HeaderChange` is `CDHDR-CHANGE_IND`. `TableName`, `TableKey`, `FieldName`, and `ItemChange` are the `CDPOS` item. `ItemChange` is `CDPOS-CHNGIND`. The stored codes on both indicators are `I` and `J` for insert, `U` for update, and `D` and `E` for delete.

An insert document records creation of the user. `ChangedBy` and `ChangeDate` are who created it and when. `Users.CreatedBy` and `Users.CreatedOn` are that same creation stored on the user master.

A lock is a change whose `FieldName` is `UFLAG`. `ValueOld` and `ValueNew` are the flag before and after. The bits are the ones on `Users.LockFlag`: `32` global administrator lock, `64` local administrator lock, and `128` failed logons. `TableName` is the structure stored on the change document. A profile assignment on this system is `SUSR_UST04` with `FieldName` `KEY`, and the profile name is in `TableKey`. An inserted line stores empty `ValueOld` and `ValueNew`. A user that was never locked has no `UFLAG` row.

`ValueOld` and `ValueNew` are empty when the field is a password hash (`BCODE`, `PASSCODE`, `PWDSALTEDHASH`, `PASSWORD`, `OCOD1` through `OCOD5`). The field name stays, so the caller can see that the hash changed. `CODVN` keeps its value. `Users.PasswordHashVersion` is the current hash version on the user.

`ValueOld` and `ValueNew` are empty for the person, address, telephone, and email tables `ADRP`, `ADRC`, `ADR2`, `ADR3`, `ADR6`, `ADCP`, `ADRT`, and `USR03`. The same empty value is used, on any table, for `NAME_FIRST`, `NAME_LAST`, `NAME_TEXT`, `NAME_LAST2`, `NICKNAME`, `MC_NAMEFIR`, `MC_NAMELAS`, `NAME1`, `NAME2`, `NAME3`, `NAME4`, `SMTP_ADDR`, `SMTP_SRCH`, `INTAD`, `FIRSTNAME`, `LASTNAME`, `TEL_NUMBER`, `TELNR`, `TELNR_LONG`, `TEL_EXTENS`, and `MOB_NUMBER`. The field name stays.

`UserId`, `ChangeDate`, and `ChangedBy` are applied in the database read. A read with none of those filters returns the whole identity history before the page. Request `$count=true` and `$top`, and follow `@odata.nextLink`.

```http
GET .../UserChangeDocuments?$count=true&$top=20&$filter=UserId eq 'JSMITH' and ChangeDate ge 2026-01-01
GET .../UserChangeDocuments?$filter=UserId eq 'JSMITH' and FieldName eq 'UFLAG'
GET .../UserChangeDocuments?$filter=ChangedBy eq 'ADMIN' and ChangeDate eq 2026-10-27
```

**Role change documents.** `RoleChangeDocuments` is one changed field of change document object `PFCG`. Report `RSSCD100_PFCG` reads that object. `RoleName` is `CDHDR-OBJECTID`. `ChangeNumber`, `ChangedBy`, `ChangeDate`, `ChangeTime`, `TransactionCode`, `HeaderChange`, `TableName`, `TableKey`, `FieldName`, `ItemChange`, `ValueOld`, and `ValueNew` are the same fields as `UserChangeDocuments`. `HeaderChange` `I` is creation of the role. `HeaderChange` `D` or `E` is deletion.

The service returns every changed field of that object. It does not keep a list of tables. `TableName` is whatever `CDPOS` stored. User assignment is often `AGR_USERS`. Authorization values are often `AGR_1251`. Organizational values are often `AGR_1252`. Composite membership is often `AGR_AGRS`. The generated profile is often `AGR_1016`. The role header and its text are often `AGR_DEFINE` and `AGR_TEXTS`. Menu and transaction changes are other stored structures. Read `TableName` from the result, the same way a profile assignment on a user change is `SUSR_UST04`.

`ItemChange` `I` or `J` is a line inserted. That is how a user assignment and a new authorization are stored. `D` or `E` is a line removed. `U` is a changed field, with `ValueOld` and `ValueNew`. An inserted key often has empty values, and the user id or the authorization value is then in `TableKey`. `FieldName` `UNAME` and `KEY` keep their values. Password hashes are blanked with the same rules as `UserChangeDocuments`. The old and new values of a name or an email stay blank on the change document. The current address is `UserAddresses`.

`RoleName`, `ChangeDate`, and `ChangedBy` are applied in the database read. A read with none of those filters returns the whole PFCG history before the page. Request `$count=true` and `$top`, and follow `@odata.nextLink`.

```http
GET .../RoleChangeDocuments?$count=true&$top=20&$filter=RoleName eq 'Z_FI_DISPLAY' and ChangeDate ge 2026-01-01
GET .../RoleChangeDocuments?$filter=RoleName eq 'Z_FI_DISPLAY' and TableName eq 'AGR_USERS'
GET .../RoleChangeDocuments?$filter=ChangedBy eq 'ADMIN' and ChangeDate eq 2026-10-27
```

**Transaction usage.** `TransactionUsage` is one user and one workload entry for one task type and one period. The read calls function `SWNC_COLLECTOR_GET_AGGREGATES` for component `TOTAL` and table `USERTCODE`. `TOTAL` is every application server. `EntryId` is the value ST03 stored: a transaction code, a report, or a report and job name. `TaskType` is the collector task-type byte as two hexadecimal characters. `01` is dialog. The service does not keep a list of critical transactions. The caller filters `EntryId`.

`PeriodType` selects the aggregate. `PeriodStart` selects which one. A date in the filter names the period that contains it. The `PeriodStart` on each returned row is the start SAP stored for that period, and the counts cover the whole period.

| `PeriodType` | The date names | Returned `PeriodStart` | The counts cover |
| --- | --- | --- | --- |
| `M` | the month that contains the date | the first day of that month | that whole month |
| `W` | the week that contains the date | the Monday of that week | Monday through Sunday |
| `D` | that day | that same day | that day |

When the filter omits `PeriodType`, the read uses `M`. `PeriodType` is one `eq`. `PeriodStart` is required. Pass one date (`eq`), or a start and an end (`ge` and `le`, or `bt`). The read asks for at most 31 days, 16 weeks, or 24 months. A wider range, or a range with no end, is an error. A date literal is unquoted.

`2026-10-01` and `2026-10-15` with `PeriodType` `M` both name October. Every row comes back with `PeriodStart` `2026-10-01`. The counts run from 1 October through 31 October.

`2026-10-01` is a Thursday, so with `PeriodType` `W` it names the week that starts on Monday `2026-09-28` and ends on Sunday `2026-10-04`. The returned `PeriodStart` is `2026-09-28`. `2026-10-28` is a Wednesday, so it names the week that starts on Monday `2026-10-26`.

The collector keeps months longer than days. Days are often kept for about a week, and the retention is set in ST03, expert mode, under Collector and Performance DB, in the reorganization of the performance database. A day outside that window adds no rows. The month that contains it remains on `PeriodType` `M`. On 29 October 2026, `PeriodType` `D` and `PeriodStart` `2026-10-01` is already outside that window, while `2026-10-28` is still inside it.

The collector often stores the month and does not store the week. When the weekly aggregate is missing, the service adds the daily aggregates from that Monday through Sunday. A day the collector has not stored is left out of the sum. When none of those days is stored either, the week adds no rows. The week of `2026-09-28` is empty once those days have been dropped. The week of `2026-10-26` can still be built from the days that remain.

`UserId` is the collector field `ACCOUNT`. `StepCount` is `COUNT`, the steps on that row. `DialogStepCount` is `DCOUNT`. `TransactionCallCount` is `LUW_COUNT`, the count of transaction calls. `UserId`, `PeriodType`, and `PeriodStart` are applied in the read. `EntryId` and `TaskType` then filter those rows.

The aggregate has no client column. `Client` is the logon client, so the same system total is returned in every client.

Display requires authorization object `S_TOOLS_EX`, field `AUTH` = `S_TOOLS_EX_A`. Without that value, ST03 replaces other users' names with a hash. The service rejects the call.

```http
GET .../TransactionUsage?$count=true&$top=20&$filter=PeriodType eq 'M' and PeriodStart eq 2026-10-15 and UserId eq 'JSMITH'
GET .../TransactionUsage?$count=true&$top=20&$filter=PeriodType eq 'W' and PeriodStart eq 2026-10-28
GET .../TransactionUsage?$count=true&$top=20&$filter=PeriodType eq 'D' and PeriodStart eq 2026-10-28
GET .../TransactionUsage?$filter=PeriodType eq 'D' and PeriodStart ge 2026-10-26 and PeriodStart le 2026-10-28 and EntryId eq 'FB03'
```

### Access records

`DeveloperKeys` is `DEVACCESS`. `UserName` is `UNAME`. The table is client-independent, so the row is the user who holds a developer key in this system. `ACCESSKEY` is not selected.

`SncNames` is `USRACL` for the logon client. `SncName` is `PNAME`, the printable SNC name. `GuiPasswordLogon` is `GUIFLAG`. `X` means a password logon is also allowed. `SecuritySystem` is `SNC_SID`. `CreatedBy`, `CreatedOn`, and `CreatedAt` are `CNAME`, `CDATE`, and `CTIME`. `ChangedBy`, `ChangedOn`, and `ChangedAt` are `MNAME`, `MDATE`, and `MTIME`. `HNAME`, `CHKVAL`, and `KNAME` are not selected.

`ObjectAccessRegistrations` is `ADIRACCESS`. `ProgramId` is `PGMID`, `ObjectType` is `OBJECT`, and `ObjectName` is `OBJ_NAME`. The table is client-independent. `ACCESSKEY` is not selected. The row exists because a key was entered for that object.

`ProfileAssignmentHistory` is `USH04`, the history of the profile list on a user. `ChangedOn` is `MODDA`, `ChangedAt` is `MODTI`, and `ChangedBy` is `MODBE`. `ProfileCount` is `NRPRO`. `ProfileList` is `PROFS`, the profile names stored on that change. Pass `ChangedOn` with both a start and an end. A missing date is an error (message 005 of `ZEVO_ACCESS`). A date with no end is an error (message 002).

`ProfileChangeDocuments` is `USH10`, the profile history header that report `RSUSR101` reads. `ProfileName` is `PROFN` and `Version` is `AKTPS`. `ChangedOn`, `ChangedAt`, and `ChangedBy` are `MODDA`, `MODTI`, and `MODBE`. The same closed `ChangedOn` filter is required. The added and removed authorization values are `USH12` and are not on this row.

`CompositeProfiles` is `UST10C`. `ProfileName` is the composite, `Version` is `AKTPS`, and `SubProfile` is the single profile inside it. `ProfileAuthorizations` stays `UST10S` and is not mixed into this set. `A` is the active version and `P` is the maintenance copy.

`AuditConfiguration` is `RSAUPROF`, the static SM19 profile. `ProfileName` is `PROFNAME` and `SlotNumber` is `SLOTNO`. The row named `$CURPROF$` stores the profile the server loaded in `ActiveProfile` (`CURRPROF`). A slot number above `0000` on any other profile is one filter. `Client` is `CLIENT` and `UserName` is `UNAME`. `SlotStatus` is `STATUS`. `X` means the slot is active. `AuditClasses` is the class bitmask: `1` other, `2` logon, `4` transaction start, `8` report, `16` RFC logon, `32` user master, `64` system, and `128` RFC call. `AuditClassText` lists the bits that are set. `Severity` is `2` low, `5` medium, or `9` high. When both `AuditClasses` and `Severity` are `0`, the filter uses detailed events and `AuditClassText` is `Detailed events`. Rows of profile `$KERNEL$` are recording parameters, not event filters, so the bitmask text is left blank.

`AuditFilterEvents` is the selected content of each filter, which is the detail behind an SM19 filter screenshot. `Source` `Static` reads `RSAUPROF` for slots above `0000`, and uses `RSAUPROFEX-MSGVECT` when that extended vector is filled. `ProfileName` and `SlotNumber` match `AuditConfiguration`. Profiles `$KERNEL$`, `$CURPROF$`, `$FLAG$`, and `$CONFIG$` are not filters. `LineKind` `Event` is one selected message id in `LineValue`, such as `EUH` or `FU2`. The id is decoded from `MSGVECT`: one byte per subid in the order `0`–`9` then `A`–`Z`, and eight area bits `AU`, `BU`, `CU`, `DU`, `EU`, `FU`, `GU`, and `HU`. The message text shown on the SM19 screen is not in the row. `LineKind` `Class` is a filter that records a whole audit class, and `LineValue` is `Logon`, `Transaction start`, `Report`, `RFC logon`, `User master`, `RFC call`, `Other`, or `System`. `LineKind` `Filter` is a slot with no selected event and no selected class. `Source` `Dynamic` calls `RSAU_GET_AUDIT_CONFIG` on the application server that answered. `HostName` is that server and `ProfileName` is empty. `SlotNumber` is the position returned by the function. A dynamic change on another server is not in this response. When the shared-memory read fails, the static rows are still returned.

`AuditEvents` is the SM20 evaluation on the application server that answered. `RSAU_READ_FILE` reads the audit files, which is the `RB_FILE` branch of report `RSAU_READ_LOG`. `RSAU_BUF_DATA` is the database buffer, the `RB_TBUF` branch. A row present in both is returned once, from the database. The local-directory option is not read, and there is no RFC to another server. `MessageId` is `AREA` and `SUBID` joined, three characters. `EventTimestamp` is `SLGDATTIM`, 16 characters. `EventOn` is the first eight digits of that stamp, so the caller filters a date. `ProcessId` is `SLGPROC`, `Client` is `SLGMAND`, and `UserName` is `SLGUSER`. On a database row, `SystemId` is `SID`, `InstanceName` is `INSTANCE`, `Counter` is the key counter, `Terminal` is `SLGLTRM2`, `TransactionCode` is `SLGTC`, `ProgramName` is `SLGREPNA`, `TerminalAddress` is `TERM_IPV6`, and `EventData` is `SAL_DATA`. On a file row, `SystemId` is the local system, `InstanceName` is the sender, `Counter` is `0`, `Terminal` is `SLGLTRM2`, and `EventData` is `SLGDATA`. The message text shown by SM20 is not in the row. Pass `EventOn` with both a start and an end. A missing date is an error (message 005 of `ZEVO_ACCESS`). A date with no end is an error (message 002). `Client` and `UserName` are optional. Omit them to read every client and every user. The files on the server may start later than the requested period.

`SystemLog` is the local SM21 file on the application server that answered. The read uses `RSLG_FILEINFO_INIT` and `RSLG_READ_FILE` for the local log. `InstanceName` is the sender. `FileNumber` and `FilePosition` are the file key. `MessageId` is `AREA` and `SUBID` joined, so the caller filters message ids such as `A14`, `A19`, and `A23`. The service does not hardcode those ids. `EventOn` and `EventAt` come from the log timestamp. `Client`, `UserName`, `TransactionCode`, `ProgramName`, `Terminal`, and `MessageData` come from the log entry. Pass a closed `EventOn`. The same messages apply: a missing date is message 005, and a date with no end is message 002. `Client`, `UserName`, and `MessageId` are optional filters applied after the file is read. The local file often does not keep a full fiscal year. There is no RFC to the logs of other application servers.

### Access to programs and data

A reviewer authorizes roles. The kernel checks profiles. A generated profile is the collection of authorizations of one single role. The profile name is 12 characters and the role name is 30, so `RoleProfiles` is the match between them. The service returns the populations. The caller applies the test.

| Population | Entity sets | Control question |
| --- | --- | --- |
| Accounts and their roles | `Users`, `RoleAssignments`, `RoleHierarchy` | Which roles does this account have, including a role received through a composite or through organizational management? |
| User addresses | `UserAddresses` | What name, email, and address are stored for this user? |
| Profiles on the account | `ProfileAssignments` | Which profiles will the kernel check, including a profile typed directly on the user and a profile inherited from a reference user? |
| Generated profile of a single role | `RoleProfiles` | Was each of those profiles generated by a role the account still has? |
| Values inside a role or a profile | `RoleAuthorizations`, `RoleOrgLevels`, `Profiles`, `ProfileAuthorizations`, `AuthorizationValues` | Which authorization objects and values are stored, and which profiles were not generated from a role? |
| SUIM rules | `CriticalAuthorizations`, `CriticalAuthorizationVariants` | Which object, field, and value rules are maintained for report `RSUSR008_009_NEW`? |
| User master changes | `UserChangeDocuments` | Who created, locked, or changed this user, and which field changed? |
| Role changes | `RoleChangeDocuments` | Who created, changed, assigned, or removed this role, and which field changed? |
| Transaction usage | `TransactionUsage` | Which transactions, reports, and jobs did this user run in this period, and how many steps? |
| Developer keys and SNC | `DeveloperKeys`, `SncNames` | Which users hold a developer key, and which SNC name is stored for this user? |
| Object registrations | `ObjectAccessRegistrations` | Which repository objects have an access key registered? |
| Profile history | `ProfileAssignmentHistory`, `ProfileChangeDocuments`, `CompositeProfiles` | Which profiles were assigned, which profiles changed, and which single profiles sit inside a composite? |
| Audit log | `AuditConfiguration`, `AuditFilterEvents`, `AuditEvents` | Which SM19 filters are stored, which events each static or dynamic filter records, and which audit events were written in this period? |
| System log | `SystemLog` | Which SM21 messages were written on this application server in this period? |

`RoleAssignments` is the review population. `ValidFrom` and `ValidTo` are the interval stored on `AGR_USERS`. `Excluded` means the role was removed from the composite for this user. `FromCompositeRole` means the single role arrived through a composite, and `RoleHierarchy` names that composite. `FromOrgManagement` means HR organizational management assigned the role. `Users.SecurityPolicy` joins to `SecurityPolicies.PolicyName` on the settings service for the password and logon rules that apply to the account.

`ProfileAssignments` is what the check uses. `ProfileSource` `Assigned` is stored on the user in `UST04`. `ProfileSource` `ReferenceUser` is a profile of `Users.ReferenceUser`. The dialog account does not hold that profile in its own `UST04`, and the service does not copy the reference user's roles onto the dialog account. `SAP_ALL` is a profile in this set.

### Role profiles

Keep `RoleProfiles` rows with `Version` `A`. User comparison, transaction PFUD, writes that active profile into `UST04`. `Version` `P` is the copy still open in PFCG. A composite role has no `AGR_1016` row. The single roles inside it do. `SAP_ALL` has no row, because it was not generated from a role.

For each `ProfileAssignments` row with `ProfileSource` `Assigned`:

1. Join `ProfileName` to `RoleProfiles.ProfileName` where `Version` is `A`.
2. Join that `RoleName` to `RoleAssignments.RoleName` for the same `UserId`.

A profile that finds both rows was generated by a role the user still has. When `FromCompositeRole` is `X`, `RoleHierarchy` names the composite the reviewer authorized.

A profile that finds no active `RoleProfiles` row has no generating role left in PFCG. `SAP_ALL`, a profile typed on the user in SU01, and a profile whose role has been deleted from the system are in this group.

A profile that finds a role in `RoleProfiles` and finds no `RoleAssignments` row for that user remained in `UST04` after the role was removed. User comparison did not delete it.

A `RoleAssignments` row whose active `RoleProfiles` profile is missing from `ProfileAssignments` for that user is the opposite gap. The role is assigned, and user comparison has not copied the generated profile into the user master.

`Version` `P` without a current `Version` `A` row for the same role means the role was changed in PFCG and the profile has not been generated again.

A reference-user profile uses the same two joins against the reference user's own `RoleAssignments`. The profile is inherited. The role is not.

### Authorization

A failed check is an OData error. The response is not an empty list. Each check requires the authorization for value `*`, so a caller who can display only some user groups or some roles does not receive a partial population.

| Entity sets | Check |
| --- | --- |
| `Users`, `UserAddresses`, `UserChangeDocuments` | `S_USER_GRP` field `CLASS` = `*`, activity 03 |
| `RoleAssignments` | `S_USER_GRP` field `CLASS` = `*` activity 03, and `S_USER_AGR` field `ACT_GROUP` = `*` activity 03 |
| `ProfileAssignments` | `S_USER_GRP` field `CLASS` = `*` activity 03, and `S_USER_PRO` field `PROFILE` = `*` activity 03 |
| `Roles`, `RoleHierarchy`, `RoleProfiles`, `RoleAuthorizations`, `RoleOrgLevels`, `RoleChangeDocuments`, `CriticalAuthorizations`, `CriticalAuthorizationVariants` | `S_USER_AGR` field `ACT_GROUP` = `*` activity 03 |
| `Profiles`, `ProfileAuthorizations`, `AuthorizationValues`, `ProfileChangeDocuments`, `CompositeProfiles` | `S_USER_PRO` field `PROFILE` = `*` activity 03 |
| `DeveloperKeys`, `SncNames`, `ProfileAssignmentHistory` | `S_USER_GRP` field `CLASS` = `*`, activity 03 |
| `ObjectAccessRegistrations` | `S_TABU_NAM` for `ADIRACCESS`, activity 03 |
| `TransactionUsage` | `S_TOOLS_EX` field `AUTH` = `S_TOOLS_EX_A` |
| `AuditConfiguration`, `AuditFilterEvents`, `AuditEvents` | `S_ADMI_FCD` value `AUDD` |
| `SystemLog` | `S_ADMI_FCD` value `SM21` |

`S_USER_AGR` stores the role name in `ACT_GROUP`. `AGR_NAME` is the column on `AGR_USERS` and `AGR_DEFINE`. SU53 lists `ACTVT` and `ACT_GROUP` for this object. Profile `SAP_ALL` grants both fields as `*`.

### Filters

The same range filters, `$select`, `$orderby`, `$top`, `$skip`, and `$count` as the settings service. A filter on an unknown property is an error (message 002 of `ZEVO_ACCESS`). `ProfileAssignmentHistory` and `ProfileChangeDocuments` require `ChangedOn` with both a start and an end. `AuditEvents` and `SystemLog` require `EventOn` with both a start and an end. A missing date is message 005. A date with no end is message 002.

```http
GET .../Users?$filter=UserType eq 'A' and GloballyLocked eq 'X'
GET .../UserAddresses?$count=true&$top=1000
GET .../RoleAssignments?$filter=UserId eq 'JSMITH' and FromCompositeRole eq 'X'
GET .../ProfileAssignments?$filter=ProfileSource eq 'ReferenceUser'
GET .../Roles?$filter=ParentRole eq 'Z_FI_TEMPLATE'
GET .../RoleHierarchy?$filter=CompositeRole eq 'Z_FI_COMPOSITE'
GET .../RoleProfiles?$filter=RoleName eq 'Z_FI_DISPLAY' and Version eq 'A'
GET .../RoleAuthorizations?$filter=Object eq 'S_TCODE' and Low eq 'FB03'
GET .../Profiles?$filter=ProfileType eq 'S' and Version eq 'A'
GET .../ProfileAuthorizations?$filter=ProfileName eq 'SAP_ALL'
GET .../AuthorizationValues?$filter=Object eq 'S_TCODE' and AuthName eq '&_SAP_ALL'
GET .../CriticalAuthorizations?$filter=AuthorizationId eq 'ZTCD'
GET .../UserChangeDocuments?$filter=UserId eq 'JSMITH' and ChangeDate ge 2026-01-01 and FieldName eq 'UFLAG'
GET .../RoleChangeDocuments?$filter=RoleName eq 'Z_FI_DISPLAY' and ChangeDate ge 2026-01-01 and TableName eq 'AGR_USERS'
GET .../TransactionUsage?$filter=PeriodType eq 'M' and PeriodStart eq 2026-10-15 and UserId eq 'JSMITH' and EntryId eq 'FB03'
GET .../DeveloperKeys
GET .../SncNames?$filter=UserName eq 'JSMITH'
GET .../ObjectAccessRegistrations?$filter=ObjectName eq 'ZFI_POST'
GET .../ProfileAssignmentHistory?$filter=ChangedOn ge 2026-01-01 and ChangedOn le 2026-01-31 and UserName eq 'JSMITH'
GET .../ProfileChangeDocuments?$filter=ChangedOn ge 2026-01-01 and ChangedOn le 2026-01-31 and ProfileName eq 'Z_FI_DISPLAY'
GET .../CompositeProfiles?$filter=ProfileName eq 'Z_FI_COMPOSITE' and Version eq 'A'
GET .../AuditConfiguration
GET .../AuditFilterEvents?$count=true&$filter=Source eq 'Static' and ProfileName eq '!DISPLAY'
GET .../AuditFilterEvents?$count=true&$filter=Source eq 'Dynamic'
GET .../AuditEvents?$count=true&$top=1000&$filter=EventOn ge 2026-01-01 and EventOn le 2026-12-31
GET .../SystemLog?$count=true&$top=1000&$filter=EventOn ge 2026-01-01 and EventOn le 2026-12-31 and MessageId eq 'A14'
```

A read is the logon client. There is no RFC to other clients or other application servers.

### Install

The abapGit pull for this service is in [Pull and activate](#pull-and-activate). The pull imports service definition `ZEVO_SEC_ACCESS` and binding `ZEVO_SEC_ACCESS`, and it publishes the binding.

## Repositories

- Cursor: [evolver/sap-sec-extract](https://cursor.com/codebase/evolver/sap-sec-extract)
- GitHub: [aleo25672/sap-sec-extract](https://github.com/aleo25672/sap-sec-extract)

The GitHub repository is public. The Cursor remote stays `origin`. GitHub is remote `github`.
