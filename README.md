# Overview
Embedded Kermit Sliding Window enables file transfer using a sliding window over two-wire, half-duplex communication in embedded environments. While this program was built in a Unix environment, this project can be built and tested on Windows using mingw32. The test utilized network loopback communication between two USB to Serials. This communication protocol remains effective in unstable communication conditions. 

# Reference
https://www.kermitproject.org/ek.html

# Build & Test
If you installed mingw64 in the default directory c:\mingw64\bin, you can build and run it directly with the following script. If the path is different, change it in the PowerShell script below. Please, check com port number in make_run.ps1

./make_run.ps1
