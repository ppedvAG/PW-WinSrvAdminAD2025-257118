param(
    $Name
    )
New-ADGroup -Description:"Read Gruppe der Freigabe: $Name" -GroupCategory:"Security" -GroupScope:"DomainLocal" -Name:"DL-$Name-R" -Path:"OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -SamAccountName:"DL-$Name-R" -Server:"Server1.ppedv.test"
New-ADGroup -Description:"Write Gruppe der Freigabe: $Name" -GroupCategory:"Security" -GroupScope:"DomainLocal" -Name:"DL-$Name-W" -Path:"OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -SamAccountName:"DL-$Name-W" -Server:"Server1.ppedv.test"
New-ADGroup -Description:"Full Gruppe der Freigabe: $Name" -GroupCategory:"Security" -GroupScope:"DomainLocal" -Name:"DL-$Name-F" -Path:"OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -SamAccountName:"DL-$Name-F" -Server:"Server1.ppedv.test"
Add-ADPrincipalGroupMembership -Identity:"CN=DL-$Name-W,OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -MemberOf:"CN=DL-$Name-R,OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -Server:"Server1.ppedv.test"
Set-ADGroup -Add:@{'Member'="CN=DL-$Name-F,OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test"} -Identity:"CN=DL-$Name-W,OU=Berechtigungsgruppen,OU=!Infrastruktur,OU=Struktur,DC=ppedv,DC=test" -Server:"Server1.ppedv.test"
