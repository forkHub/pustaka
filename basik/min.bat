echo ("minify")
node .\minify.js .\build\basik.js .\build\basik.min.js || goto error

goto end

:error
echo error
pause
exit /b 1

:end