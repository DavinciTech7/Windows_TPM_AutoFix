# ================================================
# Script: Auto-Fix-TPM.ps1
# Purpose: Detect and fix common TPM issues
# Compatible: Windows 10/11, Intune deployment
# ================================================

# Function: Check TPM status
Function Get-TPMStatus {
    Try {
        $TPM = Get-Tpm
        Return $TPM
    } Catch {
        Write-Output "No TPM detected on this device."
        Return $null
    }
}

# Function: Attempt TPM ownership reset / clear
Function Clear-TPMIfAllowed {
    param (
        [Parameter(Mandatory=$true)]
        [object]$TPM
    )

    If ($TPM.TpmReady -eq $false) {
        Write-Output "TPM is not ready. Attempting to clear TPM..."
        
        # Check if TPM can be cleared
        If ($TPM.ClearOwnerAuthDefault -eq $true -or $TPM.OwnerAuth) {
            Try {
                Write-Output "Clearing TPM..."
                Clear-Tpm -Confirm:$false
                Write-Output "TPM cleared successfully. A reboot may be required."
            } Catch {
                Write-Output "Failed to clear TPM automatically: $_"
            }
        } Else {
            Write-Output "TPM cannot be cleared automatically. Check BIOS / UEFI settings or user consent required."
        }
    } Else {
        Write-Output "TPM is ready. No clearing required."
    }
}

# Function: Check TPM attestation
Function Check-TPMAttestation {
    param (
        [Parameter(Mandatory=$true)]
        [object]$TPM
    )

    If ($TPM.AttestationSupported -eq $true -and $TPM.AttestationActivated -eq $false) {
        Write-Output "TPM attestation is supported but not activated. Attempting to activate..."
        Try {
            Initialize-Tpm -AllowClear:$true -Force
            Write-Output "TPM attestation activated successfully."
        } Catch {
            Write-Output "Failed to activate TPM attestation: $_"
        }
    } ElseIf ($TPM.AttestationSupported -eq $false) {
        Write-Output "TPM attestation not supported on this device."
    } Else {
        Write-Output "TPM attestation is already active."
    }
}

# ==============================
# Main Script Execution
# ==============================
Write-Output "Starting TPM auto-fix script..."

$TPM = Get-TPMStatus

If ($TPM) {
    Write-Output "TPM detected. Current status:"
    $TPM | Format-List

    Clear-TPMIfAllowed -TPM $TPM
    Check-TPMAttestation -TPM $TPM
} Else {
    Write-Output "No TPM available on this device. Exiting."
}

Write-Output "TPM auto-fix script completed."
