@echo off
rem run_tests.bat
rem Runs all the SML tests and saves what SML prints in the test_output folder.
rem It has to be run from the SML folder.

if not exist test_output mkdir test_output

rem The echo gives an empty line to SML so that it stops after the file
for %%f in (*_test.sml) do (
	echo Running %%f
	echo. | call sml %%f > test_output\%%~nf.txt 2>&1
)

echo.
echo Results:
findstr /R /C:"^[a-z_]*_test: " test_output\*.txt
