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
        $fileName
    )
    cd receiver
    $resultReceiver = Start-Process -FilePath "powershell.exe" -ArgumentList "../ekswwin.exe COM20 9600 -w 3 -l 150 -d -d -r" -PassThru
    cd ..
    cd sender
    $resultSender = Start-Process -FilePath "powershell.exe" -ArgumentList ("../ekswwin.exe COM10 9600 -w 3 -l 150 -d -d -s", $fileName) -PassThru
    cd ..
    $resultReceiver | Wait-Process
    $resultSender | Wait-Process
    Write-Host "receiver exitCode " $resultReceiver.exitCode
    Write-Host "sender exitCode" $resultSender.exitCode
}

FileTransfer("file.txt")

Write-Host "Press a key:"
Read-Host



