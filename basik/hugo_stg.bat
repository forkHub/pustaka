@echo off
echo off

set io_folder=D:\xampp4\htdocs\io\basik

pushd hugo
call hugo build || goto error
xcopy public\*.* %io_folder% /s /i /y || goto error
popd

call doc_hugo || goto error

goto end

:error
echo.
pause
exit /b 1

:end
echo.
pause