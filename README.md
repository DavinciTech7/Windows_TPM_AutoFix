# TPM AutoFix

A PowerShell-based automated troubleshooting tool designed to detect, repair, and optimize Trusted Platform Module (TPM) functionality on Windows 10 and Windows 11 devices.  
Supports Intune deployment, endpoint automation, and local execution.

---

##  Features

###  TPM Status Detection  
- Detects TPM presence, readiness, and health  
- Displays all TPM properties in a readable format

###  Automatic TPM Clearing (When Allowed)  
- Attempts TPM clear if TPM is not ready  
- Supports automatic owner auth detection  
- Skips clearing when BIOS/UEFI or user consent is required  
- Safe: does not force a destructive clear without conditions

###  TPM Attestation Check & Fix  
- Detects if attestation is supported but not activated  
- Attempts activation via `Initialize-Tpm`  
- Provides clear success/error messages

### Intune-Ready  
- Fully compatible with Microsoft Intune Proactive Remediations  
- Runs silently with clear output  
- Requires no user interaction

---

##  Script Included

### **Auto-Fix-TPM.ps1**
A full TPM repair automation tool that performs:

1. TPM presence and readiness validation  
2. TPM ownership & clearability checks  
3. Automatic TPM clearing when permitted  
4. Attestation activation  
5. Detailed reporting during each step  

---

##  Usage

### **Run locally**
```powershell
.\Auto-Fix-TPM.ps1
