# Network-Drive
Network Drive Mapping Script
This PowerShell script automates the cleanup and persistent mapping of a network drive to a Windows endpoint using the current signed-in domain user’s credentials. It is designed for use in enterprise environments and is commonly deployed via Intune, Group Policy, or other endpoint management tools, to ensure a consistent and reliable mapping of a network file share by:

* Removing stale or conflicting drive mappings
* Clearing cached SMB sessions to the target server
* Re-mapping the drive persistently for the user

This helps prevent common issues such as:

* Incorrect credentials being reused
* Drive letter conflicts
* Broken or unavailable mapped drives after logon

🔍 What the Script Does

1) Temporarily bypasses execution policy for the current PowerShell process
2) Defines the desired Drive letter (e.g., Q:)
3) Remote UNC path (e.g., \\qnap1\nsf)
4) Removes any existing mapping for the specified drive letter
5) Deletes active SMB sessions to the target server
6) Maps the network drive persistently using the current user context

🧩 Deployment Scenarios
This script is suitable for:

- Intune PowerShell scripts (User context)
- Intune Detection & Remediation (Remediation script)
- Logon scripts
- Manual execution for troubleshooting access issues

🛠 Requirements

- Windows 10 / 11
- Network connectivity to the file server
- User has permission to access the SMB share
- Script runs in user context (not SYSTEM)

⚠️ Important Notes

- The drive mapping uses the currently logged-on user’s credentials and No credentials are stored or hard-coded in the script.
- Existing mappings and sessions are cleared to avoid authentication conflicts
- The /persistent:yes flag ensures the drive reconnects after reboot

👤 Intended Audience

Endpoint & Intune Administrators - Infrastructure & File Services Teams - Enterprise IT Support

📌 Use Case Example
Ideal for environments where:

- File shares are hosted on NAS devices (e.g., QNAP)
- Users frequently experience broken or duplicate drive mappings
- Consistent drive letter assignments are required across devices
- Reducing Human error and IT workload
