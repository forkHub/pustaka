@echo off
echo off

echo.
echo update pg
echo ==============
pushd contoh || goto error
call node packager.js || goto error
popd
copy assets\*.* playground\web\asset || goto error
copy build\*.* playground\web\editor\lib || goto error
xcopy contoh\packager\*.* playground\web\demoData /s /i /y || goto error
del playground\web\demoData\packager.js || goto error

echo.

echo minify
echo ======
cd basik
call min.bat || goto error
cd ..

echo =================================
echo update library 
echo =================================
copy build\*.* playground\web\editor\lib || goto error
echo ==============
echo.

echo publikasi pg ke stg
echo ===================
set io_folder=D:\xampp4\htdocs\io\basik\pg
xcopy playground\web\*.* %io_folder% /s /i /y || goto error
del %io_folder%\.gitIgnore /s /q || goto error
set io_folder=

echo =========
echo.

goto end

:error
pause
exit /b 1

:end
pause
