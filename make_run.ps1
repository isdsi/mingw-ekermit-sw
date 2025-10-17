$CMakePath = "C:\\mingw64\\bin"
$Env:Path += ";" + $CMakePath

if (!(Test-Path ($CMakePath + "\\make.exe")))
{
    New-Item -ItemType SymbolicLink -Path $CMakePath + "\\make.exe" -Target $CMakePath + "\\mingw32-make.exe"
}   

Remove-Item -Path *.o -Force

make gccwin

function FileTransfer{
    param (
        $fileName,
        $baudRate
    )
    cd receiver
    $resultReceiver = Start-Process -FilePath "powershell.exe" -ArgumentList ("../ekswwin.exe COM20", $baudRate, " -w 3 -l 150 -r") -PassThru
    cd ..
    cd sender
    $resultSender = Start-Process -FilePath "powershell.exe" -ArgumentList ("../ekswwin.exe COM10", $baudRate, " -w 3 -l 150 -s", $fileName) -PassThru
    cd ..
    $resultReceiver | Wait-Process
    $resultSender | Wait-Process
    Write-Host "receiver exitCode " $resultReceiver.exitCode
    Write-Host "sender exitCode" $resultSender.exitCode
}

Write-Host "Test file.txt"
FileTransfer -fileName "file.txt" -baudRate 9600
 
Write-Host "Test file1024_r.bin"
FileTransfer -fileName "file1024_r.bin" -baudRate 115200

Write-Host "Press a key:"
Read-Host



