| Domain | Metric | Type | Query |
|--|--|--|--|
| Application | [Application - Code repositories kept scanned and free of old alerts](#application_code_scanning) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Projects without open blocker or critical vulnerabilities](#application_code_vulnerabilities) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Container image repositories with immutable tags](#application_image_immutable) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Container image repositories kept private](#application_image_private) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Projects passing the SonarCloud quality gate](#application_quality_gate) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Repositories with a protected default branch](#application_repository_branch_protection) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Repositories kept private](#application_repository_private) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Projects with a software bill of materials imported in the last 30 days](#application_sbom_current) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Code libraries free of strong copyleft licences](#application_sbom_licence) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Web hosts sending browser security headers](#application_webapp_headers) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Web applications scanned for vulnerabilities](#application_webapp_scanned) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Repositories with SAST and DAST scanning](#sd_repository_coverage) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![No](https://img.shields.io/badge/NO-00F) |
|  | [Application - Repositories without exploitable vulnerabilities](#sd_vulnerabilities) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Application - Repositories without overdue exploitable vulnerabilities](#sd_vulnerabilities_performance) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Assets | [Assets - Discovered computers recorded in the asset register](#am_known_assets) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Assets - Computers seen by CrowdStrike that are enrolled in device management](#asset_inventory_enrolled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Assets - Hosts seen in the last 30 days](#asset_inventory_hosts_freshness) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Assets - Leaver laptops returned or disposed of](#asset_ownership_leavers_returned) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Backup | [Backup - Systems with backups configured](#dr_backup_coverage) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![No](https://img.shields.io/badge/NO-00F) |
|  | [Backup - Backups that succeeded](#dr_backup_performance) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Cloud | [Cloud - Resources not publicly accessible](#cloud_exposure_private) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Cloud - Resources without critical or high issues open for over 30 days](#cloud_issues_aged) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Cloud - Resources without unhealthy high severity assessments](#cloud_misconfiguration) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Configuration | [Configuration - Computers with a good CrowdStrike Zero Trust Assessment score](#endpoint_zta_score) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Configuration - Approved Slack apps that are internal or Marketplace reviewed](#software_apps_vetted) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Data | [Data - Computers with encrypted volumes](#dp_volume_encrypted) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Data - Macs with the FileVault recovery key escrowed](#encryption_disk_recovery_key) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Data - Sending domains that require TLS](#encryption_transit_email) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Data - Hosts that enforce HTTPS with HSTS](#encryption_transit_hsts) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Data - Hosts serving HTTPS with a valid certificate](#encryption_transit_tls) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Data - Boards not shared by public link](#sharing_private) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Email | [Email - Domains with DKIM configured](#email_authentication_dkim) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Email - Domains enforcing a DMARC policy](#email_authentication_dmarc_enforced) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Email - Mail domains with DMARC configured](#ns_domains_with_dmarc) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Email - Mail domains with SPF configured](#ns_domains_with_spf) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Endpoint | [Endpoint - Devices with anti-malware installed](#endpoint_antivirus) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Devices with up to date anti-malware signatures](#endpoint_antivirus_signatures) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Devices with the firewall enabled](#endpoint_firewall) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Windows devices running Credential Guard](#endpoint_hardening_credential_guard) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs with guest access disabled](#endpoint_hardening_guest_disabled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Computers with the operating system exploit protections enabled](#endpoint_hardening_os) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs with System Integrity Protection enabled](#endpoint_hardening_sip) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs setting date and time automatically](#endpoint_hardening_time_sync) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Mobile devices that are not jailbroken or rooted](#endpoint_integrity_jailbreak) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs supervised for remote lock and wipe](#endpoint_mdm_supervised) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Endpoints with a device password set](#endpoint_passcode) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Computers with CrowdStrike exploit prevention switched on](#endpoint_prevention_exploit) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Computers with CrowdStrike malware prevention switched on](#endpoint_prevention_malware) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Computers with CrowdStrike ransomware behaviour prevention switched on](#endpoint_prevention_ransomware) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Devices with a screen lock](#endpoint_screenlock) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs with sharing services disabled](#endpoint_services_sharing) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Macs with unnecessary sharing services disabled](#endpoint_services_unnecessary) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Threats resolved on devices](#endpoint_threats_resolved) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Endpoints trusted for access to applications](#endpoint_trusted) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Endpoint - Computers with a reporting anti-malware agent](#mp_coverage) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Governance | [Governance - Policies reviewed in the last 12 months](#governance_policy_reviewed) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Hygiene | [Hygiene - Devices checked in within 30 days](#asset_inventory_checkin) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Identity | [Identity - Okta accounts deactivated in good time](#ac_access_revoking) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Leavers with disabled accounts](#ac_leavers_disabled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Active staff with an assigned fixed asset on record](#asset_ownership_staff) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - WorkspaceOne devices compliant and uncompromised](#endpoint_mdm_enrolment_compliance) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Active user accounts](#identity_account_active) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Active Duo administrators](#identity_account_admin_active) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Accounts linked to a known identity](#identity_account_correlated) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Privileged accounts under automatic management](#identity_account_managed) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Teams with at least two owners](#identity_group_owners) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Administrators enrolled in MFA](#identity_mfa_admin_enrolled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - MFA enforced](#identity_mfa_enforced) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Slack users that sign in with single sign-on](#identity_sso_enforced) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Access tokens that expire and are in use](#identity_token_expiring) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Safes that keep a history of credentials](#identity_vault_retention) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Users with multi-factor authentication](#im_authentication_mfa) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Accounts with passwords rotated on time](#im_credentials) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Accounts that have been used recently](#im_dormant) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Users with phishing-resistant MFA](#im_phishing_resistant_mfa) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Identity - Privileged accounts under control](#im_privileges) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![No](https://img.shields.io/badge/NO-00F) |
| Monitoring | [Monitoring - Audit log events received in the last 48 hours](#logging_audit_current) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Monitoring - Macs with security auditing enabled](#logging_audit_enabled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Monitoring - Sign-in events received in the last 48 hours](#logging_signin_current) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Network | [Network - Domains not about to expire](#ns_domains_expiring) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Network - External endpoints without insecure ports exposed](#ns_insecure_ports) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Network - External endpoints protected by a WAF](#ns_waf) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Operations | [Operations - Monitors actively checking their service](#availability_monitors_active) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Operations - Monitored services with a 7 day uptime of 99.9 or better](#availability_uptime) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Operations - Devices managed](#endpoint_mdm_managed) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Operations - Jamf policies actively enabled](#endpoint_mdm_policy_enabled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Operations - MDE devices at low or no risk](#endpoint_risk_low) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Third Party | [Third Party - Vendors assessed in the last 12 months](#vendor_assessment_freshness) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors with a security review](#vendor_assessment_security_review) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors classified by criticality](#vendor_classification_criticality) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors classified by tier](#vendor_classification_tier) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors with a data processing agreement](#vendor_contract_dpa) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors under continuous monitoring](#vendor_monitoring_enabled) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors with a named internal contact](#vendor_ownership_contact) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Monitored vendors without a stale open critical questionnaire risk](#vendor_questionnaire_aging) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Monitored vendors without an open critical/high questionnaire risk](#vendor_questionnaire_critical_risks) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Open questionnaire risks actively in remediation](#vendor_questionnaire_remediation) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Waived questionnaire risks with a documented approver](#vendor_questionnaire_waiver_approver) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors rated A or B](#vendor_rating_grade) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Monitored vendors without an open critical risk](#vendor_risk_critical) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Monitored vendors not flagged critical by both automated scan and questionnaire](#vendor_risk_dual_source_critical) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Third Party - Vendors without a high residual risk](#vendor_risk_residual_high) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
| User Security | [User Security - Phishing simulations reported by users](#awareness_phishing_reported) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Attack simulation participants not compromised](#awareness_phishing_simulation) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Users who completed Security Awareness training in the last 12 months](#awareness_training_12months) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Users who completed security awareness training in the last 12 months](#awareness_training_completed) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Users with no overdue security awareness training](#awareness_training_overdue) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Monitored identities without an unresolved breach](#identity_account_breached) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Users who have completed awareness training](#us_awareness) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [User Security - Users who resisted phishing simulations](#us_phishing_simulation) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
| Vulnerability | [Software - Macs on the latest macOS release](#software_os_patched_macos) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Computers with a reporting vulnerability agent](#vm_coverage) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Systems running vendor-supported software](#vm_eol_software) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Macs without actively exploited macOS vulnerabilities](#vm_macos_exploited_cves) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Systems without overdue normal vulnerabilities](#vm_performance_normal) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Systems without overdue urgent vulnerabilities](#vm_performance_urgent) | ![performance](https://img.shields.io/badge/PERFORMANCE-0F00) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Normal vulnerabilities not yet aged](#vm_posture_aged_normal) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Urgent vulnerabilities not yet aged](#vm_posture_aged_urgent) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Systems without urgent vulnerabilities](#vm_posture_urgent) | ![risk](https://img.shields.io/badge/RISK-c00000) | ![yes](https://img.shields.io/badge/YES-00F0) |
|  | [Vulnerability - Hosts scanned with credentials in the last 30 days](#vulnerability_scan_authenticated) | ![control](https://img.shields.io/badge/CONTROL-0000F0) | ![yes](https://img.shields.io/badge/YES-00F0) |


## List of metrics

<a id="application_code_scanning"></a>

### Application - Code repositories kept scanned and free of old alerts

The percentage of code repositories where code scanning is keeping up: the
repository has been scanned recently, or has no old critical or high alert
waiting. Code that is not scanned, or whose findings are left open, carries
vulnerabilities into production.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_code_scanning`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_code_scanning_aikido.sql`, `application_code_scanning_github.sql`|


<a id="application_code_vulnerabilities"></a>

### Application - Projects without open blocker or critical vulnerabilities

Static analysis finds flaws such as injection and unsafe handling of data before they reach production, and an issue that stays open is a flaw that was found and left. Measures the percentage of SonarCloud projects with no open vulnerability issue of blocker or critical severity.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_code_vulnerabilities`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.7|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_code_vulnerabilities_sonarcloud.sql`|


<a id="application_image_immutable"></a>

### Application - Container image repositories with immutable tags

A tag that can be moved lets a different image be shipped under a version that was already tested. Measures Docker Hub repositories. Compliant means immutable tags are turned on. It does not check which tags the rules cover.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_image_immutable`|
|**Domain**|Application|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_image_immutable_docker.sql`|


<a id="application_image_private"></a>

### Application - Container image repositories kept private

A public image can hand out code, configuration and secrets to anyone who pulls it. Measures Docker Hub repositories. Compliant means the repository is private. A repository that is public on purpose also counts against the score.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_image_private`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_image_private_docker.sql`|


<a id="application_quality_gate"></a>

### Application - Projects passing the SonarCloud quality gate

A quality gate is the agreed bar for new code, covering vulnerabilities, bugs and coverage, and a project that fails it is shipping code that does not meet that bar. Measures the percentage of SonarCloud projects whose quality gate status is passing. Compliant means the status is OK.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_quality_gate`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_quality_gate_sonarcloud.sql`|


<a id="application_repository_branch_protection"></a>

### Application - Repositories with a protected default branch

An unprotected default branch lets anyone with write access change production code without review. Measures the percentage of active GitHub repositories (not archived, disabled or forks) whose default branch is protected. Compliant means GitHub reports the default branch as protected.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_repository_branch_protection`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_repository_branch_protection_github.sql`|


<a id="application_repository_private"></a>

### Application - Repositories kept private

Source code published by mistake can expose secrets and design to anyone. Measures active GitHub repositories (not archived, disabled or forks). Compliant means the repository is not public. A repository that is public on purpose also counts against the score.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_repository_private`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_repository_private_github.sql`|


<a id="application_sbom_current"></a>

### Application - Projects with a software bill of materials imported in the last 30 days

A software bill of materials is the inventory of third-party components an application is built from, and it only helps if it is current. Measures the percentage of active Dependency-Track projects that have had a bill of materials imported in the last 30 days. Compliant means the last import is within 30 days.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_sbom_current`|
|**Domain**|Application|
|**SLO**|80.00% - 90.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_sbom_current_dependency_track.sql`|


<a id="application_sbom_licence"></a>

### Application - Code libraries free of strong copyleft licences

A strong copyleft licence in a dependency can oblige the organisation to publish its own source code. Measures code libraries in the Wiz software bill of materials that have a known licence. Compliant means no GPL, AGPL or SSPL licence is listed. A library offered under a choice of licences is flagged if any of them is one of these, so review before acting.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_sbom_licence`|
|**Domain**|Application|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_sbom_licence_wiz.sql`|


<a id="application_webapp_headers"></a>

### Application - Web hosts sending browser security headers

Browser security headers limit script injection, content type confusion and clickjacking. Measures monitored hosts that answered. Compliant means the response carries a Content-Security-Policy, X-Content-Type-Options, and protection against framing (X-Frame-Options or a frame-ancestors directive).

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_webapp_headers`|
|**Domain**|Application|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_webapp_headers_http.sql`|


<a id="application_webapp_scanned"></a>

### Application - Web applications scanned for vulnerabilities

A web application that is never scanned is never tested for the flaws attackers look for first, such as injection and cross-site scripting. Measures the percentage of web applications registered in Qualys that have been scanned. Compliant means Qualys reports the application as scanned.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`application_webapp_scanned`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`application_webapp_scanned_qualys.sql`|


<a id="sd_repository_coverage"></a>

### Application - Repositories with SAST and DAST scanning

The percentage of code repositories with Static Application
Security Testing (SAST) and Dynamic Application Security Testing (DAST)
scanning enabled, ensuring early detection of vulnerabilities during
development and reducing the risk of security breaches before code is
deployed.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`sd_repository_coverage`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`sd_repository_coverage.sql`|


<a id="sd_vulnerabilities"></a>

### Application - Repositories without exploitable vulnerabilities

The percentage of code repositories or projects with no open critical or high
vulnerability. A published flaw in the code or one of its components is a way
into the application.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`sd_vulnerabilities`|
|**Domain**|Application|
|**SLO**|98.00% - 99.00%|
|**Weight**|0.8|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`sd_vulnerabilities_dependency_track.sql`, `sd_vulnerabilities_github.sql`, `sd_vulnerabilities_snyk.sql`|


<a id="sd_vulnerabilities_performance"></a>

### Application - Repositories without overdue exploitable vulnerabilities

The percentage of code repositories in the development pipeline
that have resolved critical security vulnerabilities within the established
service level objective (SLO), ensuring that potential threats are mitigated
in a timely manner to reduce exposure to security risks and maintain
compliance with security standards.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`sd_vulnerabilities_performance`|
|**Domain**|Application|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`sd_vulnerabilities_performance_github.sql`|


<a id="am_known_assets"></a>

### Assets - Discovered computers recorded in the asset register

Using our scanning tools, we identify systems that may exist in the environment that may not have been recorded in the asset management system.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`am_known_assets`|
|**Domain**|Assets|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`am_known_assets_salesforce.sql`|


<a id="asset_inventory_enrolled"></a>

### Assets - Computers seen by CrowdStrike that are enrolled in device management

Measures the percentage of Mac and Windows computers seen by CrowdStrike in the last 30 days (excluding cloud instances) that are also enrolled in a device management platform (Kandji, Jamf, WorkspaceOne or Okta Device Management), matched on serial number. A computer that runs the sensor but is not enrolled is an unmanaged asset that nobody has authorised or is configuring. Compliant means the serial number is found in at least one management platform.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`asset_inventory_enrolled`|
|**Domain**|Assets|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`asset_inventory_enrolled_crowdstrike.sql`|


<a id="asset_inventory_hosts_freshness"></a>

### Assets - Hosts seen in the last 30 days

The percentage of known hosts that have been seen or scanned in the last 30
days. A host that has not been looked at recently is a blind spot, and makes
the inventory less trustworthy.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`asset_inventory_hosts_freshness`|
|**Domain**|Assets|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`asset_inventory_hosts_freshness_qualys.sql`, `asset_inventory_hosts_freshness_runzero.sql`, `asset_inventory_hosts_freshness_tenable.sql`|


<a id="asset_ownership_leavers_returned"></a>

### Assets - Leaver laptops returned or disposed of

A laptop still held by someone who has left carries company data outside its control. Measures active laptop records in Salesforce assigned to a person whose employment ended more than 14 days ago. Compliant means the asset status records a return or disposal (In Office, To Be Given To Compnow, Disposed to Compnow, To Be Auctioned, Donated or End of Life Team Member Donation). Any other status, or none, is not compliant. A laptop already unlinked from the person is not assessed.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`asset_ownership_leavers_returned`|
|**Domain**|Assets|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`asset_ownership_leavers_returned_salesforce.sql`|


<a id="dr_backup_coverage"></a>

### Backup - Systems with backups configured

The percentage of systems with backups configured in accordance with their Service Level Objectives (SLO), ensuring critical data can be restored in the event of a failure, which is essential for maintaining business continuity and mitigating the impact of data loss.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`dr_backup_coverage`|
|**Domain**|Backup|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`dr_backup_coverage.sql`|


<a id="dr_backup_performance"></a>

### Backup - Backups that succeeded

The percentage of backups that are succeeding on schedule. A backup that has
stopped working is often only discovered when a restore is needed.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`dr_backup_performance`|
|**Domain**|Backup|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`dr_backup_performance.sql`, `dr_backup_performance_healthchecks.sql`|


<a id="cloud_exposure_private"></a>

### Cloud - Resources not publicly accessible

A resource reachable by anyone on the internet is the first thing an attacker finds. Measures cloud resources for which Cortex Cloud reports public accessibility, leaving out inactive ones. Compliant means the resource is not publicly accessible. A resource that is public on purpose also counts against the score.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`cloud_exposure_private`|
|**Domain**|Cloud|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`cloud_exposure_private_cortex.sql`|


<a id="cloud_issues_aged"></a>

### Cloud - Resources without critical or high issues open for over 30 days

The percentage of cloud resources with no critical or high severity issue left
open for more than 30 days. These issues are misconfigurations and exposures,
so one that lingers is a known weakness left in place.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`cloud_issues_aged`|
|**Domain**|Cloud|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.7|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`cloud_issues_aged_cortex.sql`, `cloud_issues_aged_wiz.sql`|


<a id="cloud_misconfiguration"></a>

### Cloud - Resources without unhealthy high severity assessments

Measures the percentage of cloud resources assessed by Microsoft Defender for Cloud that have no high severity assessment in an unhealthy state. Each assessment checks one secure configuration recommendation, such as a storage account open to the internet, so an unhealthy high severity one is a known weak configuration left in place. Compliant means no unhealthy high severity assessment on the resource.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`cloud_misconfiguration`|
|**Domain**|Cloud|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.7|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`cloud_misconfiguration_defender_for_cloud.sql`|


<a id="endpoint_zta_score"></a>

### Configuration - Computers with a good CrowdStrike Zero Trust Assessment score

Measures the percentage of computers whose CrowdStrike Zero Trust Assessment overall score is at least 80 out of 99. The score combines the operating system and sensor configuration signals into one number, so a low score points to a computer that is not set up to the standard the rest of the fleet is. Compliant means an overall score of 80 or more. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_zta_score`|
|**Domain**|Configuration|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_zta_score_crowdstrike.sql`|


<a id="software_apps_vetted"></a>

### Configuration - Approved Slack apps that are internal or Marketplace reviewed

An app added to Slack can read messages and files. Measures the apps approved for the Slack organisation. Compliant means the app was built internally or is listed in the Slack Marketplace, so someone other than its author has reviewed it.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`software_apps_vetted`|
|**Domain**|Configuration|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`software_apps_vetted_slack.sql`|


<a id="dp_volume_encrypted"></a>

### Data - Computers with encrypted volumes

The percentage of computers whose disk is encrypted, so that a lost or stolen
device does not expose its data.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`dp_volume_encrypted`|
|**Domain**|Data|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`dp_volume_encrypted_crowdstrike.sql`, `dp_volume_encrypted_drata.sql`, `dp_volume_encrypted_duo.sql`, `dp_volume_encrypted_intune.sql`, `dp_volume_encrypted_jamf.sql`, `dp_volume_encrypted_kandji.sql`, `dp_volume_encrypted_okta.sql`|


<a id="encryption_disk_recovery_key"></a>

### Data - Macs with the FileVault recovery key escrowed

An encrypted disk whose recovery key is not held centrally can be lost for good when a password is forgotten or a person leaves. Measures Macs managed by Kandji that checked in within 30 days with FileVault enabled. Compliant means Kandji holds the recovery key. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`encryption_disk_recovery_key`|
|**Domain**|Data|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`encryption_disk_recovery_key_kandji.sql`|


<a id="encryption_transit_email"></a>

### Data - Sending domains that require TLS

Without required TLS an email can cross the internet unencrypted. Measures enabled Mailgun sending domains. Compliant means the domain requires TLS and does not skip certificate verification.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`encryption_transit_email`|
|**Domain**|Data|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`encryption_transit_email_mailgun.sql`|


<a id="encryption_transit_hsts"></a>

### Data - Hosts that enforce HTTPS with HSTS

Measures the percentage of monitored hosts that answered and send the Strict-Transport-Security header, which tells browsers to use HTTPS only and defeats downgrade and interception attacks on later visits. Compliant means the response carries the header. A host that did not respond is not assessed. Each host is assessed once, however many headers were collected for it.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`encryption_transit_hsts`|
|**Domain**|Data|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`encryption_transit_hsts_http.sql`|


<a id="encryption_transit_tls"></a>

### Data - Hosts serving HTTPS with a valid certificate

Measures the percentage of monitored hosts that answer over HTTPS with a certificate the client trusts, so that data sent to them is encrypted in transit and the host is who it claims to be. Compliant means the host responded and the TLS connection was secure, and a host that did not respond, or failed certificate validation, is not compliant. Each host is assessed once, however many headers were collected for it.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`encryption_transit_tls`|
|**Domain**|Data|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`encryption_transit_tls_http.sql`|


<a id="sharing_private"></a>

### Data - Boards not shared by public link

A board anyone with the link can open is company information published without a sign-in. Measures Miro boards that report a link sharing setting. Compliant means link access is private. Sharing within the organisation is not counted against a board.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`sharing_private`|
|**Domain**|Data|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`sharing_private_miro.sql`|


<a id="email_authentication_dkim"></a>

### Email - Domains with DKIM configured

The percentage of domains that publish a DKIM key, or cannot receive email.
DKIM lets receivers check that a message was signed by the domain and not
altered on the way. A domain with no MX record is assumed not to send email
and passes.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`email_authentication_dkim`|
|**Domain**|Email|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`email_authentication_dkim_cloudflare.sql`, `email_authentication_dkim_dnsimple.sql`|


<a id="email_authentication_dmarc_enforced"></a>

### Email - Domains enforcing a DMARC policy

The percentage of domains with a DMARC policy of quarantine or reject, or that
cannot receive email. A policy of none only reports spoofing and does nothing
to stop it. A domain with no MX record is assumed not to send email and
passes.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`email_authentication_dmarc_enforced`|
|**Domain**|Email|
|**SLO**|80.00% - 90.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`email_authentication_dmarc_enforced_cloudflare.sql`, `email_authentication_dmarc_enforced_dnsimple.sql`|


<a id="ns_domains_with_dmarc"></a>

### Email - Mail domains with DMARC configured

The percentage of domains with a DMARC record, or that cannot receive email. A
domain with no MX record is assumed not to send email and passes.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ns_domains_with_dmarc`|
|**Domain**|Email|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`ns_domains_with_dmarc_cloudflare.sql`, `ns_domains_with_dmarc_dnsimple.sql`|


<a id="ns_domains_with_spf"></a>

### Email - Mail domains with SPF configured

The percentage of domains with an SPF record, or that cannot receive email.
SPF lists the servers allowed to send for the domain. A domain with no MX
record is assumed not to send email and passes.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ns_domains_with_spf`|
|**Domain**|Email|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`ns_domains_with_spf_cloudflare.sql`, `ns_domains_with_spf_dnsimple.sql`|


<a id="endpoint_antivirus"></a>

### Endpoint - Devices with anti-malware installed

Measures the percentage of devices monitored by Drata, and checked in the last 30 days, that have anti-malware software installed. A device without it has nothing to detect or stop malware that reaches it. Compliant means Drata reports an antivirus as installed. Devices are identified by serial number, so one without a serial number is not assessed, and a serial with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_antivirus`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_antivirus_drata.sql`|


<a id="endpoint_antivirus_signatures"></a>

### Endpoint - Devices with up to date anti-malware signatures

Measures the percentage of devices reporting to Microsoft Defender for Endpoint, and seen in the last 30 days, whose antivirus signatures are up to date. Out of date signatures miss recent malware. Compliant means Defender reports the signature version as up to date. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_antivirus_signatures`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_antivirus_signatures_mde.sql`|


<a id="endpoint_firewall"></a>

### Endpoint - Devices with the firewall enabled

The percentage of computers with a firewall switched on, which blocks unwanted
inbound connections to the device.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_firewall`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_firewall_crowdstrike.sql`, `endpoint_firewall_duo.sql`, `endpoint_firewall_jamf.sql`, `endpoint_firewall_kandji.sql`|


<a id="endpoint_hardening_credential_guard"></a>

### Endpoint - Windows devices running Credential Guard

Credential Guard keeps sign-in secrets where malware on the device cannot read them. Measures Windows devices that synced with Intune in the last 30 days and report a Credential Guard state, leaving out those not licensed for it. Compliant means it is running. Devices are identified by name, and a name with several records is assessed on its most recent sync.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_hardening_credential_guard`|
|**Domain**|Endpoint|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_hardening_credential_guard_intune.sql`|


<a id="endpoint_hardening_guest_disabled"></a>

### Endpoint - Macs with guest access disabled

A guest account lets someone use a computer or its shares without an identity of their own. Measures Macs managed by Kandji that checked in within 30 days and report on a guest access check. Compliant means every guest login and guest shared folder check reported for the Mac is passed or remediated. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_hardening_guest_disabled`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_hardening_guest_disabled_kandji.sql`|


<a id="endpoint_hardening_os"></a>

### Endpoint - Computers with the operating system exploit protections enabled

Measures the percentage of computers assessed by CrowdStrike that have the operating system's own exploit protections switched on, which are Gatekeeper and System Integrity Protection on a Mac, and Credential Guard, Hypervisor Code Integrity, Kernel Mode Code Integrity and Secure Boot on Windows. These make common attacks harder to run. Compliant means the Zero Trust Assessment reports every one that applies as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_hardening_os`|
|**Domain**|Endpoint|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_hardening_os_crowdstrike.sql`|


<a id="endpoint_hardening_sip"></a>

### Endpoint - Macs with System Integrity Protection enabled

System Integrity Protection stops malware, even running as an administrator, from changing protected parts of macOS. Measures Macs managed by Kandji that checked in within 30 days and report on the System Integrity Protection check. Compliant means Kandji reports the check as passed or remediated. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_hardening_sip`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_hardening_sip_kandji.sql`|


<a id="endpoint_hardening_time_sync"></a>

### Endpoint - Macs setting date and time automatically

Logs can only be lined up across systems when device clocks agree. Measures Macs managed by Kandji that checked in within 30 days and report on the automatic date and time check. Compliant means Kandji reports the check as passed or remediated. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_hardening_time_sync`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_hardening_time_sync_kandji.sql`|


<a id="endpoint_integrity_jailbreak"></a>

### Endpoint - Mobile devices that are not jailbroken or rooted

Measures the percentage of iOS and Android devices registered in Okta, and seen in the last 30 days, that Okta reports as not jailbroken or rooted. A compromised device can bypass the operating system's own protections, so it cannot be trusted with corporate data. Devices that do not report an integrity state are not assessed. Okta holds no serial number for most phones, so devices are identified by device name, and a name with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_integrity_jailbreak`|
|**Domain**|Endpoint|
|**SLO**|99.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_integrity_jailbreak_okta.sql`|


<a id="endpoint_mdm_supervised"></a>

### Endpoint - Macs supervised for remote lock and wipe

A lost or stolen laptop has to be lockable and erasable from a distance, and supervision gives device management that control. Measures Macs managed by Kandji that checked in within 30 days. Compliant means Kandji reports the Mac as supervised. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_mdm_supervised`|
|**Domain**|Endpoint|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_mdm_supervised_kandji.sql`|


<a id="endpoint_passcode"></a>

### Endpoint - Endpoints with a device password set

Measures the percentage of endpoints seen by Duo in the last 30 days that are protected by a password or passcode, so that a lost or unattended device cannot be opened by anyone. Compliant means Duo reports the password status as set. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_passcode`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_passcode_duo.sql`|


<a id="endpoint_prevention_exploit"></a>

### Endpoint - Computers with CrowdStrike exploit prevention switched on

Measures the percentage of computers assessed by CrowdStrike whose sensor policy has exploit mitigation and exploitation behaviour prevention enabled, which blocks techniques such as code injection, heap spraying and webshells. Compliant means the Zero Trust Assessment reports every such setting that applies to the device as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_prevention_exploit`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_prevention_exploit_crowdstrike.sql`|


<a id="endpoint_prevention_malware"></a>

### Endpoint - Computers with CrowdStrike malware prevention switched on

Measures the percentage of computers assessed by CrowdStrike whose sensor policy has machine learning anti-malware prevention enabled, which is what stops malware as it runs rather than only reporting it. Compliant means the Zero Trust Assessment reports every anti-malware prevention setting that applies to the device as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_prevention_malware`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.7|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_prevention_malware_crowdstrike.sql`|


<a id="endpoint_prevention_ransomware"></a>

### Endpoint - Computers with CrowdStrike ransomware behaviour prevention switched on

Measures the percentage of computers assessed by CrowdStrike whose sensor policy has ransomware behaviour prevention enabled, which stops file encryption, backup deletion and similar ransomware activity as it happens. Compliant means the Zero Trust Assessment reports every ransomware setting that applies to the device as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_prevention_ransomware`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_prevention_ransomware_crowdstrike.sql`|


<a id="endpoint_screenlock"></a>

### Endpoint - Devices with a screen lock

The percentage of devices that are locked when unattended, so that someone
else cannot use them.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_screenlock`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_screenlock_drata.sql`, `endpoint_screenlock_kandji.sql`, `endpoint_screenlock_okta.sql`|


<a id="endpoint_services_sharing"></a>

### Endpoint - Macs with sharing services disabled

Sharing services such as file, printer, internet and remote login open a way into a laptop that it rarely needs. Measures Macs managed by Kandji that checked in within 30 days and report on the sharing checks. Compliant means every sharing check reported for the Mac is passed or remediated. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_services_sharing`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_services_sharing_kandji.sql`|


<a id="endpoint_services_unnecessary"></a>

### Endpoint - Macs with unnecessary sharing services disabled

The percentage of Macs with remote access and sharing services turned off. A
service a laptop does not need only widens what an attacker can reach.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_services_unnecessary`|
|**Domain**|Endpoint|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_services_unnecessary_crowdstrike.sql`, `endpoint_services_unnecessary_kandji.sql`|


<a id="endpoint_threats_resolved"></a>

### Endpoint - Threats resolved on devices

The percentage of devices or detections with no malware threat left to deal
with. Malware still active on a device is an incident that has not been
handled.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_threats_resolved`|
|**Domain**|Endpoint|
|**SLO**|98.00% - 100.00%|
|**Weight**|0.8|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_threats_resolved_intune.sql`, `endpoint_threats_resolved_sentinelone.sql`|


<a id="endpoint_trusted"></a>

### Endpoint - Endpoints trusted for access to applications

Measures the percentage of endpoints seen by Duo in the last 30 days that Duo can vouch for as managed and healthy before they are allowed to reach applications. An endpoint that is not trusted gives corporate resources to a device nobody controls. Compliant means Duo reports the endpoint as trusted. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_trusted`|
|**Domain**|Endpoint|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_trusted_duo.sql`|


<a id="mp_coverage"></a>

### Endpoint - Computers with a reporting anti-malware agent

The percentage of computers with an anti-malware agent that is healthy and
reporting. A computer with a missing or silent agent has no working malware
protection or detection.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`mp_coverage`|
|**Domain**|Endpoint|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`mp_coverage_crowdstrike.sql`, `mp_coverage_mde.sql`, `mp_coverage_sentinelone.sql`|


<a id="governance_policy_reviewed"></a>

### Governance - Policies reviewed in the last 12 months

A policy that is not reviewed drifts away from how the organisation works and what it must comply with. Measures the policies recorded in Drata. Compliant means the policy was reviewed, or approved, in the last 365 days.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`governance_policy_reviewed`|
|**Domain**|Governance|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`governance_policy_reviewed_drata.sql`|


<a id="asset_inventory_checkin"></a>

### Hygiene - Devices checked in within 30 days

The percentage of devices that have been in contact with the tool that manages
or monitors them in the last 30 days. A device that has gone quiet has been
retired or lost, or is no longer managed, so the tool cannot be trusted to
report or enforce anything on it.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`asset_inventory_checkin`|
|**Domain**|Hygiene|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`asset_inventory_checkin_crowdstrike.sql`, `asset_inventory_checkin_intune.sql`, `asset_inventory_checkin_jamf.sql`, `asset_inventory_checkin_kandji.sql`, `asset_inventory_checkin_mde.sql`, `asset_inventory_checkin_okta.sql`, `asset_inventory_checkin_sentinelone.sql`, `asset_inventory_checkin_workspaceone.sql`|


<a id="ac_access_revoking"></a>

### Identity - Okta accounts deactivated in good time

This metric tracks the percentage of terminated user accounts that are 
disabled within defined timeframes, ensuring that departing employees 
or contractors do not retain unauthorized access to enterprise systems 
and data.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ac_access_revoking`|
|**Domain**|Identity|
|**SLO**|98.00% - 99.00%|
|**Weight**|0.9|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`ac_access_revoking_okta.sql`|


<a id="ac_leavers_disabled"></a>

### Identity - Leavers with disabled accounts

The percentage of people whose employment has ended who no longer have an
active account. A leaver who keeps a working account can still reach company
systems and data.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ac_leavers_disabled`|
|**Domain**|Identity|
|**SLO**|98.00% - 100.00%|
|**Weight**|0.8|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`ac_leavers_disabled_duo.sql`, `ac_leavers_disabled_entra.sql`, `ac_leavers_disabled_google_workspace.sql`, `ac_leavers_disabled_okta.sql`, `ac_leavers_disabled_slack.sql`|


<a id="asset_ownership_staff"></a>

### Identity - Active staff with an assigned fixed asset on record

Measures the percentage of currently active project resources (staff) in Salesforce with at least one fixed asset recorded against them. An active person with no asset on record is either an accountability gap (an issued device that was never logged) or a provisioning gap - both are asset-register hygiene risks. Assumption - "assigned" is treated as any linked fixed_asset__c row, regardless of its status__c value; revisit if a specific in-use/returned status distinction is wanted.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`asset_ownership_staff`|
|**Domain**|Identity|
|**SLO**|85.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`asset_ownership_staff_salesforce.sql`|


<a id="endpoint_mdm_enrolment_compliance"></a>

### Identity - WorkspaceOne devices compliant and uncompromised

Measures the percentage of WorkspaceOne-enrolled devices reporting a compliant policy status and no jailbreak/root compromise. Non-compliant or compromised devices bypass the security baseline enforced through MDM and represent an unmanaged access path to corporate resources. Devices are identified by serial number, so a device without one is not assessed, and a serial enrolled more than once is assessed on its most recently seen record.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_mdm_enrolment_compliance`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_mdm_enrolment_compliance_workspaceone.sql`|


<a id="identity_account_active"></a>

### Identity - Active user accounts

The percentage of enabled accounts that have been created or used in the last
90 days. A dormant account is an unmonitored way in, because nobody notices
when it is misused.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_account_active`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_account_active_duo.sql`, `identity_account_active_entra.sql`, `identity_account_active_google_workspace.sql`, `identity_account_active_okta.sql`|


<a id="identity_account_admin_active"></a>

### Identity - Active Duo administrators

An administrator account nobody uses can change who gets in without anyone noticing. Measures Duo administrators with an active status. Compliant means the administrator signed in, or was created, in the last 90 days.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_account_admin_active`|
|**Domain**|Identity|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_account_admin_active_duo.sql`|


<a id="identity_account_correlated"></a>

### Identity - Accounts linked to a known identity

An account that belongs to nobody has no owner to answer for it, review it or remove it. Measures the percentage of enabled SailPoint accounts that are correlated to an identity. Compliant means the account is linked to a person or other known identity. Service and system accounts are included, so an uncorrelated one is one that has no recorded owner.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_account_correlated`|
|**Domain**|Identity|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_account_correlated_sailpoint.sql`|


<a id="identity_account_managed"></a>

### Identity - Privileged accounts under automatic management

A privileged account whose password nobody rotates keeps the same secret for as long as it exists, so anyone who has ever seen it can use it. Measures the percentage of privileged accounts held in CyberArk that have automatic password management switched on. Compliant means automatic management is enabled.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_account_managed`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.7|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`identity_account_managed_cyberark.sql`|


<a id="identity_group_owners"></a>

### Identity - Teams with at least two owners

A team with one owner, or none, is left without anyone to manage its members when that person leaves. Measures teams in Microsoft Teams that are not archived. Compliant means the team has two or more owners.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_group_owners`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_group_owners_teams.sql`|


<a id="identity_mfa_admin_enrolled"></a>

### Identity - Administrators enrolled in MFA

The percentage of administrator accounts enrolled in multi-factor
authentication. An administrator is the highest value target, and a stolen
password alone must not be enough.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_mfa_admin_enrolled`|
|**Domain**|Identity|
|**SLO**|99.00% - 100.00%|
|**Weight**|0.9|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_mfa_admin_enrolled_google_workspace.sql`, `identity_mfa_admin_enrolled_okta.sql`, `identity_mfa_admin_enrolled_slack.sql`|


<a id="identity_mfa_enforced"></a>

### Identity - MFA enforced

The percentage of users or applications where multi-factor authentication is
required, not merely available. Where it is optional, a password alone may be
enough to get in.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_mfa_enforced`|
|**Domain**|Identity|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.7|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_mfa_enforced_duo.sql`, `identity_mfa_enforced_google_workspace.sql`|


<a id="identity_sso_enforced"></a>

### Identity - Slack users that sign in with single sign-on

Accounts that sign in with their own Slack password sit outside central account management, so a leaver or a password policy change in the identity provider does not reach them. Measures the percentage of active, non-bot Slack users that sign in with single sign-on. Compliant means Slack reports the user as using SSO.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_sso_enforced`|
|**Domain**|Identity|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.6|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_sso_enforced_slack.sql`|


<a id="identity_token_expiring"></a>

### Identity - Access tokens that expire and are in use

A token that never expires, or that nobody uses, is a standing way in that is easily forgotten. Measures access tokens in JFrog that have not already expired. Compliant means the token has an expiry date and was used, or issued, in the last 90 days.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_token_expiring`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_token_expiring_jfrog.sql`|


<a id="identity_vault_retention"></a>

### Identity - Safes that keep a history of credentials

A safe that keeps no history cannot recover a credential after a bad change, or show what it was. Measures CyberArk safes, leaving out the vault's own system safes. Compliant means the safe retains at least 5 versions or 7 days.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_vault_retention`|
|**Domain**|Identity|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_vault_retention_cyberark.sql`|


<a id="im_authentication_mfa"></a>

### Identity - Users with multi-factor authentication

The percentage of active user accounts with a second factor enrolled. A
password on its own is easily phished, reused or guessed, so an account
without a second factor is the most likely route to an account takeover.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`im_authentication_mfa`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`im_authentication_mfa_duo.sql`, `im_authentication_mfa_google_workspace.sql`, `im_authentication_mfa_okta.sql`, `im_authentication_mfa_slack.sql`|


<a id="im_credentials"></a>

### Identity - Accounts with passwords rotated on time

The percentage of active accounts whose password has been changed, or whose
account was created, within the last 365 days. An old password has had longer
to be exposed or reused.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`im_credentials`|
|**Domain**|Identity|
|**SLO**|98.00% - 99.00%|
|**Weight**|0.8|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`im_credentials_entra.sql`, `im_credentials_okta.sql`|


<a id="im_dormant"></a>

### Identity - Accounts that have been used recently

Dormant Identities tracks the number of unused or inactive accounts within
the organization, providing critical insight into potential security risks
as dormant accounts are prime targets for unauthorized access and
exploitation, making their identification and timely deactivation essential
for reducing the attack surface and maintaining robust access controls.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`im_dormant`|
|**Domain**|Identity|
|**SLO**|98.00% - 99.00%|
|**Weight**|0.8|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`im_dormant_okta.sql`|


<a id="im_phishing_resistant_mfa"></a>

### Identity - Users with phishing-resistant MFA

The percentage of active user accounts with a phishing-resistant
multi-factor authentication method enrolled, protecting accounts against
adversary-in-the-middle phishing and push fatigue attacks that defeat
one-time codes and push notifications.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`im_phishing_resistant_mfa`|
|**Domain**|Identity|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`im_phishing_resistant_mfa_okta.sql`|


<a id="im_privileges"></a>

### Identity - Privileged accounts under control

The percentage of user accounts configured without administrative rights, which is critical for reducing the attack surface, limiting the potential impact of compromised credentials, and aligning with least-privilege security principles to protect organizational systems and data.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`im_privileges`|
|**Domain**|Identity|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`im_privileges.sql`|


<a id="logging_audit_current"></a>

### Monitoring - Audit log events received in the last 48 hours

Checks that audit log events are still arriving. Audit logs are the evidence
needed to investigate a breach, and activity during a gap cannot be reviewed.
Each source is a single check, on whether its latest event is no more than 2
days old.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`logging_audit_current`|
|**Domain**|Monitoring|
|**SLO**|100.00% - 100.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`logging_audit_current_entra.sql`, `logging_audit_current_miro.sql`|


<a id="logging_audit_enabled"></a>

### Monitoring - Macs with security auditing enabled

Without an audit log there is no record to investigate after an incident. Measures Macs managed by Kandji that checked in within 30 days and report on the security auditing checks. Compliant means both enabling security auditing and setting its retention are passed or remediated, for whichever of the two the Mac reports. A serial number with several records is assessed on its most recent one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`logging_audit_enabled`|
|**Domain**|Monitoring|
|**SLO**|95.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`logging_audit_enabled_kandji.sql`|


<a id="logging_signin_current"></a>

### Monitoring - Sign-in events received in the last 48 hours

Sign-in logs record who accessed what and from where, and are the evidence needed to investigate an account takeover. Measures whether Entra ID sign-in events are still being collected. Compliant means the most recent event is no more than 2 days old. A log that has gone quiet means events are no longer reaching the platform, so activity during the gap cannot be reviewed. Nothing is assessed until the source has collected events. This is a single check on the log source, so the metric scores 0 or 100.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`logging_signin_current`|
|**Domain**|Monitoring|
|**SLO**|100.00% - 100.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`logging_signin_current_entra.sql`|


<a id="ns_domains_expiring"></a>

### Network - Domains not about to expire

The percentage of DNS domains that are set to expire within the next month, which could lead to service disruptions if not renewed in time.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ns_domains_expiring`|
|**Domain**|Network|
|**SLO**|99.00% - 100.00%|
|**Weight**|0.2|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`ns_domains_expiring_dnsimple.sql`|


<a id="ns_insecure_ports"></a>

### Network - External endpoints without insecure ports exposed

The percentage of endpoints that expose no insecure port, such as Telnet or
FTP. These services send data or sign-ins with little or no protection.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ns_insecure_ports`|
|**Domain**|Network|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`ns_insecure_ports.sql`, `ns_insecure_ports_qualys.sql`|


<a id="ns_waf"></a>

### Network - External endpoints protected by a WAF

The metric measures the proportion of external-facing endpoints shielded by a Web Application Firewall (WAF), highlighting an organization's ability to prevent unauthorized access, mitigate threats like SQL injection and cross-site scripting, and safeguard critical systems from cyberattacks, making it a key indicator of external-facing application security.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`ns_waf`|
|**Domain**|Network|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`ns_waf_cloudflare.sql`|


<a id="availability_monitors_active"></a>

### Operations - Monitors actively checking their service

Measures the percentage of UptimeRobot monitors that are running checks. A paused monitor, or one that has not yet made a check, watches nothing, so an outage goes unseen. Compliant means the monitor is checking (up, seems down or down), not paused and not waiting for its first check.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`availability_monitors_active`|
|**Domain**|Operations|
|**SLO**|95.00% - 99.00%|
|**Weight**|0.4|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`availability_monitors_active_uptimerobot.sql`|


<a id="availability_uptime"></a>

### Operations - Monitored services with a 7 day uptime of 99.9 or better

Measures the percentage of services watched by UptimeRobot that were up for at least 99.9% of the last 7 days. A service that keeps dropping is not holding the availability it was built for, which is evidence about capacity and resilience. Compliant means the 7 day uptime reported by UptimeRobot is 99.9% or better.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`availability_uptime`|
|**Domain**|Operations|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`availability_uptime_uptimerobot.sql`|


<a id="endpoint_mdm_managed"></a>

### Operations - Devices managed

Measures the percentage of active devices (seen within the last 30 days) that are under management and security controls via Okta Device Management. Okta records management status per user of a device, so a device counts as managed when any of its users' links is managed. Devices are identified by serial number, so a device without one is not assessed, and a serial with several Okta records is assessed on the most recently updated one. Unmanaged devices represent significant blind spots since they lack enforced security policies, verified configurations, and cannot be remotely monitored or remediated if compromised.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_mdm_managed`|
|**Domain**|Operations|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`endpoint_mdm_managed_okta.sql`|


<a id="endpoint_mdm_policy_enabled"></a>

### Operations - Jamf policies actively enabled

Measures the percentage of configured Jamf computer management policies that are enabled. Jamf's catalog exposes no per-device compliance status, so policy enablement is used as the best available proxy for management hygiene - a large share of disabled policies suggests stale, abandoned, or incompletely rolled-out configuration rather than a deliberately maintained baseline. Assumption - "compliant" is read from the policy's own is_enabled flag; revisit if per-device policy-application data becomes available in posture.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_mdm_policy_enabled`|
|**Domain**|Operations|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`endpoint_mdm_policy_enabled_jamf.sql`|


<a id="endpoint_risk_low"></a>

### Operations - MDE devices at low or no risk

Measures the percentage of active Microsoft Defender for Endpoint devices reporting a risk score of "Low" or "None". A high or medium risk score indicates unresolved active alerts or vulnerable software on the device, which represents an unmanaged exposure if left unaddressed. MDE holds no serial number, so devices are identified by hostname, and a hostname with several records is assessed on the most recently seen one.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`endpoint_risk_low`|
|**Domain**|Operations|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`endpoint_risk_low_mde.sql`|


<a id="vendor_assessment_freshness"></a>

### Third Party - Vendors assessed in the last 12 months

The percentage of vendors with a security assessment in the last 12 months. A
vendor that has not been reassessed may have changed its risk without anyone
noticing.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_assessment_freshness`|
|**Domain**|Third Party|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_assessment_freshness_upguard.sql`, `vendor_assessment_freshness_whistic.sql`|


<a id="vendor_assessment_security_review"></a>

### Third Party - Vendors with a security review

A vendor is only as safe as the evidence that it has been looked at. Measures the percentage of vendors in Drata that have had a security review recorded. Compliant means Drata reports a security review.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_assessment_security_review`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_assessment_security_review_drata.sql`|


<a id="vendor_classification_criticality"></a>

### Third Party - Vendors classified by criticality

The percentage of vendors with a criticality recorded. How closely a vendor is
managed should follow how much damage it could do.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_classification_criticality`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_classification_criticality_drata.sql`, `vendor_classification_criticality_whistic.sql`|


<a id="vendor_classification_tier"></a>

### Third Party - Vendors classified by tier

How closely a vendor is managed should follow how much damage it could do, and that needs a recorded classification. Measures the percentage of vendors in UpGuard that have a tier assigned. Compliant means the vendor has a tier.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_classification_tier`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_classification_tier_upguard.sql`|


<a id="vendor_contract_dpa"></a>

### Third Party - Vendors with a data processing agreement

A vendor that handles company data without a signed data processing agreement has no contractual duty to protect it. Measures the percentage of vendors in Drata that have a data processing agreement on record. Compliant means Drata reports a DPA.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_contract_dpa`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_contract_dpa_drata.sql`|


<a id="vendor_monitoring_enabled"></a>

### Third Party - Vendors under continuous monitoring

A vendor's security posture changes between assessments, so one that is not monitored can degrade without anyone noticing. Measures the percentage of vendors in UpGuard that are monitored. Compliant means monitoring is switched on for the vendor.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_monitoring_enabled`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_monitoring_enabled_upguard.sql`|


<a id="vendor_ownership_contact"></a>

### Third Party - Vendors with a named internal contact

A vendor nobody owns is not reviewed, renewed or removed. Measures active vendors in Whistic. Compliant means at least one internal contact is recorded against the vendor.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_ownership_contact`|
|**Domain**|Third Party|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_ownership_contact_whistic.sql`|


<a id="vendor_questionnaire_aging"></a>

### Third Party - Monitored vendors without a stale open critical questionnaire risk

Measures the percentage of UpGuard-monitored vendors with no critical-severity questionnaire risk that has been open more than 90 days without remediation or a documented waiver. Flags risks that exist but nobody appears to be acting on, which raw severity counts alone would miss.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_questionnaire_aging`|
|**Domain**|Third Party|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_questionnaire_aging_upguard.sql`|


<a id="vendor_questionnaire_critical_risks"></a>

### Third Party - Monitored vendors without an open critical/high questionnaire risk

Measures the percentage of UpGuard-monitored vendors with no open critical- or high-severity risk raised by a security questionnaire, that isn't already being remediated or covered by a documented waiver. Complements tpr02 (automated scan risk) with the human-assessed risk population, which the automated scanner cannot see.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_questionnaire_critical_risks`|
|**Domain**|Third Party|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vendor_questionnaire_critical_risks_upguard.sql`|


<a id="vendor_questionnaire_remediation"></a>

### Third Party - Open questionnaire risks actively in remediation

Measures the percentage of currently open (non-waived) questionnaire-derived risk findings that are marked as actively being remediated. This is a process/hygiene signal distinct from tpr03 - it asks whether known risks are being worked, not just how many exist.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_questionnaire_remediation`|
|**Domain**|Third Party|
|**SLO**|50.00% - 90.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_questionnaire_remediation_upguard.sql`|


<a id="vendor_questionnaire_waiver_approver"></a>

### Third Party - Waived questionnaire risks with a documented approver

Measures the percentage of waived questionnaire-derived risks that record an approver, rather than only a justification from whoever created the waiver. A waiver with no approver is effectively self-signed risk acceptance, undermining the control the waiver process exists to enforce.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_questionnaire_waiver_approver`|
|**Domain**|Third Party|
|**SLO**|80.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_questionnaire_waiver_approver_upguard.sql`|


<a id="vendor_rating_grade"></a>

### Third Party - Vendors rated A or B

An externally observed security rating shows how a vendor looks to an attacker, between formal assessments. Measures the percentage of companies in SecurityScorecard portfolios that hold a grade of A or B. Compliant means the grade is A or B, and a C, D or F is not.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_rating_grade`|
|**Domain**|Third Party|
|**SLO**|80.00% - 90.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vendor_rating_grade_securityscorecard.sql`|


<a id="vendor_risk_critical"></a>

### Third Party - Monitored vendors without an open critical risk

Measures the percentage of UpGuard-monitored vendors with no open critical-severity risk finding. A critical finding on a vendor's external surface is a strong signal of exploitable exposure that could be inherited through the relationship.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_risk_critical`|
|**Domain**|Third Party|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vendor_risk_critical_upguard.sql`|


<a id="vendor_risk_dual_source_critical"></a>

### Third Party - Monitored vendors not flagged critical by both automated scan and questionnaire

Measures the percentage of UpGuard-monitored vendors that are not simultaneously flagged with an open critical risk from the automated external scan (tpr02's source) and an open critical/high risk from a questionnaire (tpr03's source). A vendor flagged by both independent signals is the highest-confidence risk in the portfolio.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_risk_dual_source_critical`|
|**Domain**|Third Party|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.25|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vendor_risk_dual_source_critical_upguard.sql`|


<a id="vendor_risk_residual_high"></a>

### Third Party - Vendors without a high residual risk

Measures the percentage of risk-rated Whistic vendors whose residual risk, the risk left after the vendor's controls are taken into account, is below High. A vendor still rated High has an exposure that has not been reduced to an acceptable level. Vendors with no residual risk rating yet are not in scope, since they have not been assessed.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vendor_risk_residual_high`|
|**Domain**|Third Party|
|**SLO**|90.00% - 100.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vendor_risk_residual_high_whistic.sql`|


<a id="awareness_phishing_reported"></a>

### User Security - Phishing simulations reported by users

The share of simulated phishing emails from the last 90 days that users
reported. A user who reports a phishing email gives the security team early
warning for everyone else.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`awareness_phishing_reported`|
|**Domain**|User Security|
|**SLO**|50.00% - 80.00%|
|**Weight**|0.3|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`awareness_phishing_reported_knowbe4.sql`, `awareness_phishing_reported_phriendly.sql`|


<a id="awareness_phishing_simulation"></a>

### User Security - Attack simulation participants not compromised

Measures the percentage of users targeted by Microsoft 365 Attack Simulation Training (surfaced via the Intune collector) who did not fall for the simulated attack. Intune's device catalog carries no per-device compliance-state resource, so attack-simulation resilience - a genuine user-security signal with a clear pass/fail column - is used as this source's representative metric instead.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`awareness_phishing_simulation`|
|**Domain**|User Security|
|**SLO**|85.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`awareness_phishing_simulation_intune.sql`|


<a id="awareness_training_12months"></a>

### User Security - Users who completed Security Awareness training in the last 12 months

Regular security awareness training will reduce the risk of human error by providing awareness of security issues to your team.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`awareness_training_12months`|
|**Domain**|User Security|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`awareness_training_12months.sql`|


<a id="awareness_training_completed"></a>

### User Security - Users who completed security awareness training in the last 12 months

Regular security awareness training reduces the risk of human error by making people aware of security issues. Measures the percentage of users assigned training in Phriendly Phishing who completed a course in the last 12 months. Compliant means a completion date within the last 12 months.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`awareness_training_completed`|
|**Domain**|User Security|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`awareness_training_completed_phriendly.sql`|


<a id="awareness_training_overdue"></a>

### User Security - Users with no overdue security awareness training

Training that is assigned but not done does nothing for the risk it was meant to reduce. Measures the percentage of active Okta users who have no KnowBe4 training enrolment that is past due. A user with no enrolment at all is not overdue. Compliant means no enrolment is past due.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`awareness_training_overdue`|
|**Domain**|User Security|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`awareness_training_overdue_knowbe4.sql`|


<a id="identity_account_breached"></a>

### User Security - Monitored identities without an unresolved breach

Measures the percentage of UpGuard-monitored identities with no breach recorded in the last 12 months (or already triaged/ignored). Credentials surfaced in a data breach are a common initial-access vector for account takeover, so unresolved breached identities represent standing exposure.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`identity_account_breached`|
|**Domain**|User Security|
|**SLO**|90.00% - 98.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`identity_account_breached_upguard.sql`|


<a id="us_awareness"></a>

### User Security - Users who have completed awareness training

The percentage of users who have completed security awareness training in the last 12 months, ensuring that employees are equipped with the latest knowledge to identify and mitigate cyber threats, which is critical for reducing organizational vulnerabilities and enhancing overall security posture.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`us_awareness`|
|**Domain**|User Security|
|**SLO**|80.00% - 90.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`us_awareness_knowbe4.sql`|


<a id="us_phishing_simulation"></a>

### User Security - Users who resisted phishing simulations

The percentage of users who did not fall for any simulated phishing email in
the last 12 months. Staff who recognise social engineering are a defence
against it.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`us_phishing_simulation`|
|**Domain**|User Security|
|**SLO**|80.00% - 90.00%|
|**Weight**|0.5|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`us_phishing_simulation_knowbe4.sql`, `us_phishing_simulation_phriendly.sql`|


<a id="software_os_patched_macos"></a>

### Software - Macs on the latest macOS release

The percentage of Macs seen in the last 30 days that run the latest macOS
release for their major version, allowing 30 days from a release for it to be
rolled out. Apple fixes vulnerabilities, many already exploited, in every
point release.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`software_os_patched_macos`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.6|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`software_os_patched_macos_jamf.sql`, `software_os_patched_macos_kandji.sql`, `software_os_patched_macos_okta.sql`|


<a id="vm_coverage"></a>

### Vulnerability - Computers with a reporting vulnerability agent

The percentage of systems with up-to-date vulnerability management agents
deployed, providing critical visibility into security gaps and enabling swift
action to protect the organization from exploitable weaknesses.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_coverage`|
|**Domain**|Vulnerability|
|**SLO**|80.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vm_coverage_crowdstrike.sql`|


<a id="vm_eol_software"></a>

### Vulnerability - Systems running vendor-supported software

The percentage of Macs running a macOS version that is still supported. An
unsupported version no longer receives fixes for new vulnerabilities. Windows
and installed applications are not covered yet.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_eol_software`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.8|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vm_eol_software_jamf.sql`, `vm_eol_software_kandji.sql`, `vm_eol_software_okta.sql`|


<a id="vm_macos_exploited_cves"></a>

### Vulnerability - Macs without actively exploited macOS vulnerabilities

The percentage of Macs running a macOS version with no known actively
exploited vulnerabilities that a later release has already fixed, measuring
how quickly critical operating system updates reach the fleet.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_macos_exploited_cves`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 98.00%|
|**Weight**|0.8|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vm_macos_exploited_cves_kandji.sql`|


<a id="vm_performance_normal"></a>

### Vulnerability - Systems without overdue normal vulnerabilities

Systems seen in the last 30 days that have no normal vulnerability detected on them more than 90 days ago (VM_NORMAL_SLA_DAYS).
Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_performance_normal`|
|**Domain**|Vulnerability|
|**SLO**|85.00% - 95.00%|
|**Weight**|0.4|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`vm_performance_normal_crowdstrike.sql`, `vm_performance_normal_mde.sql`, `vm_performance_normal_qualys.sql`, `vm_performance_normal_tenable.sql`, `vm_performance_normal_wiz.sql`|


<a id="vm_performance_urgent"></a>

### Vulnerability - Systems without overdue urgent vulnerabilities

Systems seen in the last 30 days that have no urgent vulnerability detected on them more than 14 days ago (VM_URGENT_SLA_DAYS). Urgent ones should still be patched straight away: this is the outer limit.
Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_performance_urgent`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.9|
|**Type**|![performance](https://img.shields.io/badge/PERFORMANCE-0F00)|
|**Files**|`vm_performance_urgent_crowdstrike.sql`, `vm_performance_urgent_mde.sql`, `vm_performance_urgent_qualys.sql`, `vm_performance_urgent_tenable.sql`, `vm_performance_urgent_wiz.sql`|


<a id="vm_posture_aged_normal"></a>

### Vulnerability - Normal vulnerabilities not yet aged

Open normal vulnerabilities, one row per system and CVE, that are not aged. A vulnerability is aged when its CVE has been public for more than 30 days (VM_NORMAL_AGED_DAYS). The rows that fail are the aged count.
Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_posture_aged_normal`|
|**Domain**|Vulnerability|
|**SLO**|75.00% - 90.00%|
|**Weight**|0.4|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vm_posture_aged_normal_crowdstrike.sql`, `vm_posture_aged_normal_mde.sql`, `vm_posture_aged_normal_qualys.sql`, `vm_posture_aged_normal_tenable.sql`, `vm_posture_aged_normal_wiz.sql`|


<a id="vm_posture_aged_urgent"></a>

### Vulnerability - Urgent vulnerabilities not yet aged

Open urgent vulnerabilities, one row per system and CVE, that are not aged. A vulnerability is aged when its CVE has been public for more than 14 days (VM_URGENT_AGED_DAYS). The rows that fail are the aged count.
Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_posture_aged_urgent`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 98.00%|
|**Weight**|0.8|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vm_posture_aged_urgent_crowdstrike.sql`, `vm_posture_aged_urgent_mde.sql`, `vm_posture_aged_urgent_qualys.sql`, `vm_posture_aged_urgent_tenable.sql`, `vm_posture_aged_urgent_wiz.sql`|


<a id="vm_posture_urgent"></a>

### Vulnerability - Systems without urgent vulnerabilities

Systems seen in the last 30 days that have no urgent vulnerability open.
Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vm_posture_urgent`|
|**Domain**|Vulnerability|
|**SLO**|85.00% - 95.00%|
|**Weight**|0.8|
|**Type**|![risk](https://img.shields.io/badge/RISK-c00000)|
|**Files**|`vm_posture_urgent_crowdstrike.sql`, `vm_posture_urgent_mde.sql`, `vm_posture_urgent_qualys.sql`, `vm_posture_urgent_tenable.sql`, `vm_posture_urgent_wiz.sql`|


<a id="vulnerability_scan_authenticated"></a>

### Vulnerability - Hosts scanned with credentials in the last 30 days

A scan that cannot sign in sees only what the network exposes, and misses missing patches and weak settings on the host itself. Measures the percentage of hosts known to Qualys that had an authenticated vulnerability scan in the last 30 days. Qualys holds no serial number, so hosts are identified by DNS name, falling back to IP address, and a host with several records is assessed on its most recent authenticated scan.

| Attribute | Value |
|-----------|-------|
|**Metric id**|`vulnerability_scan_authenticated`|
|**Domain**|Vulnerability|
|**SLO**|90.00% - 95.00%|
|**Weight**|0.5|
|**Type**|![control](https://img.shields.io/badge/CONTROL-0000F0)|
|**Files**|`vulnerability_scan_authenticated_qualys.sql`|


