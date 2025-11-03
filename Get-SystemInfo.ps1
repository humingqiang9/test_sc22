function Get-SystemInfo {
    # Obter informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance Win32_Processor).Name -join ", "
        TotalVisibleMemorySize = (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-CimInstance Win32_OperatingSystem).LocalDateTime
        DiskInfo = Get-CimInstance Win32_LogicalDisk | Where-Object {$_.DriveType -eq 3} | ForEach-Object {
            [PSCustomObject]@{
                Drive = $_.DeviceID
                Size = $_.Size
                FreeSpace = $_.FreeSpace
                FileSystem = $_.FileSystem
            }
        }
    }

    # Gerar um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Random -Maximum 999999) + ".txt"
    
    # Converter as informações para string
    $output = "System Information Report`n"
    $output += "=" * 50 + "`n"
    foreach ($key in $systemInfo.Keys) {
        if ($key -eq "DiskInfo") {
            $output += "$key :`n"
            foreach ($disk in $systemInfo[$key]) {
                $output += "  Drive: $($disk.Drive), Size: $([math]::Round($disk.Size/1GB, 2)) GB, Free: $([math]::Round($disk.FreeSpace/1GB, 2)) GB, FileSystem: $($disk.FileSystem)`n"
            }
        } else {
            $output += "$key : $($systemInfo[$key])`n"
        }
    }

    # Salvar as informações no arquivo
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "System information saved to: $randomFileName"
    
    # Retornar o nome do arquivo para referência
    return $randomFileName
}

# Chamar a função
Get-SystemInfo