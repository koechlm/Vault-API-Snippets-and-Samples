#region disclaimer
	#===============================================================================
	# PowerShell script sample														
	# Author: Markus Koechl															
	# Copyright (c) Autodesk 2025													
	#																				
	# THIS SCRIPT/CODE IS PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER     
	# EXPRESSED OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES   
	# OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT.    
	#===============================================================================
#endregion

#region ConnectToVault

		# NOTE - click licensing v9 requires to copy AdskLicensingSDK_9.dll, AdskIdentitySDK.config, and AdskIdentitySDK.dll to PowerShell execution folder C:\Windows\System32\WindowsPowerShell\v1.0 before Powershell runtime starts

		# NOTE - validated for Vault 2026 with Windows PowerShell 5.1 (.NET Framework 4.8) only. Adjust the SDK location here (or set $VaultSdkBinPath before running).
		if (-not $VaultSdkBinPath) { $VaultSdkBinPath = "$env:ProgramFiles\Autodesk\Autodesk Vault 2026 SDK\bin\x64" }
		Add-Type -Path "$VaultSdkBinPath\Autodesk.Connectivity.WebServices.dll"
		Add-Type -Path "$VaultSdkBinPath\Autodesk.DataManagement.Client.Framework.Vault.Forms.dll"

		$settings = New-Object Autodesk.DataManagement.Client.Framework.Vault.Forms.Settings.LoginSettings 
		$settings.PersistenceKey = "AlwaysTheSameKey"
		$settings.AutoLoginMode = "RestoreAndExecute"
		$connection = [Autodesk.DataManagement.Client.Framework.Vault.Forms.Library]::Login($settings)
		
		$vault = $connection.WebServiceManager

		#region ExecuteInVault

			#query vault, download files, etc....		
			
		#endregion ExecuteInVault
		
		#don't forget to release the connection
		$logOff = [Autodesk.DataManagement.Client.Framework.Vault.Forms.Library]::Logout($connection)

#endregion ConnectToVault