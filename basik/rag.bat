echo create rag
echo ===========

set io_folder=D:\xampp4\htdocs\io\basik\
copy /b .\hugo\content\teknikal\*.md %io_folder%\rag.md || goto error
set io_folder=

:error
echo.
pause
exit /b 1

:end
echo.
pause
