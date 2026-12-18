@echo off
rem run_tests.bat
rem Runs all the PROLOG tests and saves what PROLOG prints in the test_output folder.
rem It has to be run from the PROLOG folder.

rem swipl is not always in the PATH after the installation of SWI-Prolog.
rem If it is not, the place where SWI-Prolog is normally installed is used.
set SWIPL=swipl
where swipl >nul 2>nul
if errorlevel 1 set SWIPL="C:\Program Files\swipl\bin\swipl.exe"

if not exist test_output mkdir test_output

rem -g halt makes PROLOG stop after the file is loaded
for %%f in (*_test.pl) do (
	echo Running %%f
	%SWIPL% -g halt %%f > test_output\%%~nf.txt 2>&1
)

echo.
echo Results:
findstr /R /C:"^[a-z_]*_test: " test_output\*.txt
