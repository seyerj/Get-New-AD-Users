######################
# Get users in an OU created after a specific date
# Josh Seyer/Copilot
# 12/30/2025
#####################
# Variables update these
$OU = "OU=Users,OU=Group,OU=Division,DC=domain,DC=org,DC=com"  # <-- replace with your OU's distinguished name
$CutoffDate = Get-Date '2025-08-11'               # <-- adjust year if needed

# Get users in the OU created after the cutoff date
Get-ADUser -SearchBase $OU -SearchScope Subtree -Filter * -Properties whenCreated |
  Where-Object { $_.whenCreated -ge $CutoffDate } |
  Select-Object Name, SamAccountName, DistinguishedName, whenCreated |
  Sort-Object whenCreated