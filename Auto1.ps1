#Path
$excelFiles = @("F:\Pars Royal\Data\ParsRoyal Excel\Sp&Exe.xlsx", 
"F:\Pars Royal\Data\ParsRoyal Excel\Special Sp.xlsx")                         #Excels
$firefoxPath = "C:\Program Files\Mozilla Firefox\firefox.exe"                 #FireFox
$targetUrl = "https://srv-hconn.parsroyal.net/portal/webclient/index.html#/"  #ParsRoyal
$folderPath = "F:\Pars Royal\Data\Last exe"                                   #Folder Exe
$kerioPath = "C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Kerio\VPN Client\Kerio Control VPN Client.lnk"                                     #Kerio

#Write
Write-Host "Excels"
$excelFiles | ForEach-Object { Invoke-Item $_ }

Write-Host "Fire Fox"
Start-Process -FilePath $firefoxPath -ArgumentList $targetUrl

Write-Host "Folder"
Invoke-Item $folderPath

Write-Host "Opening Kerio VPN Client"   
Start-Process -FilePath $kerioPath    

Write-Host "All tasks completed successfully."