# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".csv"

# Получение списка процессов и сохранение в CSV-файл
Get-Process | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"