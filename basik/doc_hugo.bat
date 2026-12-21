@echo off
echo off

pushd hugo
call hugo -e development -d ../dev_doc || goto error
popd

goto end

:error
echo.
pause
exit /b 1

:end
echo.
pause