@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Nuestra Novena de Aguinaldos - Estructura completa de produccion
set "ROOT=D:\Novena"
set "ETAPA=Comprobacion de unidad y carpeta raiz"
echo.
echo Nuestra Novena de Aguinaldos - Familia Martinez Cuenca
echo Destino: %ROOT%
echo.
if not exist "D:\" (
    echo ERROR: No se encuentra la unidad D:.
    goto :error
)
if not exist "%ROOT%\" mkdir "%ROOT%"
if not exist "%ROOT%\" goto :error
echo Creando directorios...
set "ETAPA=Creacion de directorios"
for %%D in (
    "assets\css"
    "assets\js"
    "assets\img\branding"
    "assets\img\personajes"
    "assets\img\escenas\portada"
    "assets\img\escenas\oraciones"
    "assets\img\escenas\reflexiones"
    "assets\img\ui"
    "assets\img\decorativos"
    "assets\audio\efectos"
    "assets\audio\narraciones\oraciones"
    "assets\audio\narraciones\reflexiones"
    "assets\audio\villancicos"
    "assets\audio\ambientacion"
    "assets\fonts"
    "assets\icons"
    "data"
    "pages"
    "docs\referencias"
    "backend\migrations"
    "backend\functions"
    "tests"
    "produccion\referencias"
    "produccion\originales\portal"
    "produccion\originales\elementos"
    "produccion\originales\decorativos"
    "produccion\originales\ui"
    "produccion\revision\pendientes"
    "produccion\revision\aprobados"
    "produccion\textos\consideraciones"
    "produccion\textos\reflexiones"
    "produccion\textos\oraciones"
    "produccion\textos\presentacion"
    "produccion\audio\guiones"
    "produccion\audio\wav"
    "docs\fichas-personajes"
    "assets\img\elementos"
    "assets\img\personajes\maria"
    "assets\img\personajes\jose"
    "assets\img\personajes\nino-jesus"
    "assets\img\personajes\angeles"
    "assets\img\personajes\animales"
    "produccion\originales\personajes\maria"
    "produccion\originales\personajes\jose"
    "produccion\originales\personajes\nino-jesus"
    "produccion\originales\personajes\angeles"
    "produccion\originales\personajes\animales"
    "assets\img\escenas\ofrecimiento"
    "assets\img\escenas\luces-esperanza"
    "assets\img\escenas\villancicos"
    "assets\img\escenas\compromiso"
    "assets\img\escenas\despedida"
    "produccion\originales\escenas\portada"
    "produccion\originales\escenas\oraciones"
    "produccion\originales\escenas\reflexiones"
    "produccion\originales\escenas\ofrecimiento"
    "produccion\originales\escenas\luces-esperanza"
    "produccion\originales\escenas\villancicos"
    "produccion\originales\escenas\compromiso"
    "produccion\originales\escenas\despedida"
) do (
    call :ensure_dir "%%~D" || (
        echo ERROR: Directorio %%~D
        goto :error
    )
)
echo Creando archivos base sin sobrescribir...
set "ETAPA=Creacion de archivos base"
for %%F in (
    "index.html"
    "presentacion.html"
    "manifest.json"
    "service-worker.js"
    "README.md"
    "assets\css\main.css"
    "assets\css\theme.css"
    "assets\css\components.css"
    "assets\css\animations.css"
    "assets\css\responsive.css"
    "assets\js\app.js"
    "assets\js\router.js"
    "assets\js\calendar.js"
    "assets\js\vela.js"
    "assets\js\muro.js"
    "assets\js\audio.js"
    "assets\js\storage.js"
    "assets\js\helpers.js"
    "data\config.json"
    "data\presentacion.json"
    "data\novena.json"
    "data\reflexiones.json"
    "data\oraciones.json"
    "data\villancicos.json"
    "data\intenciones-ejemplo.json"
    "pages\inicio.html"
    "pages\novena.html"
    "pages\dia.html"
    "pages\ofrecimiento.html"
    "pages\luces-esperanza.html"
    "pages\familia.html"
    "pages\creditos.html"
    "docs\identidad-visual.md"
    "docs\estructura-editorial.md"
    "docs\mapa-de-contenidos.md"
    "docs\legado-familia-martinez-cuenca.md"
    "backend\README.md"
    "tests\README.md"
    "assets\img\branding\.gitkeep"
    "assets\img\personajes\.gitkeep"
    "assets\img\escenas\portada\.gitkeep"
    "assets\img\escenas\oraciones\.gitkeep"
    "assets\img\escenas\reflexiones\.gitkeep"
    "assets\img\ui\.gitkeep"
    "assets\img\decorativos\.gitkeep"
    "assets\audio\efectos\.gitkeep"
    "assets\audio\narraciones\oraciones\.gitkeep"
    "assets\audio\narraciones\reflexiones\.gitkeep"
    "assets\audio\villancicos\.gitkeep"
    "assets\audio\ambientacion\.gitkeep"
    "assets\fonts\.gitkeep"
    "assets\icons\.gitkeep"
    "backend\migrations\.gitkeep"
    "backend\functions\.gitkeep"
    "data\skin.json"
    "docs\fichas-personajes\maria.md"
    "docs\fichas-personajes\jose.md"
    "docs\fichas-personajes\nino-jesus.md"
    "docs\fichas-personajes\angeles.md"
    "docs\fichas-personajes\animales.md"
    "assets\img\elementos\.gitkeep"
    "assets\img\personajes\maria\.gitkeep"
    "assets\img\personajes\jose\.gitkeep"
    "assets\img\personajes\nino-jesus\.gitkeep"
    "assets\img\personajes\angeles\.gitkeep"
    "assets\img\personajes\animales\.gitkeep"
    "assets\img\escenas\ofrecimiento\.gitkeep"
    "assets\img\escenas\luces-esperanza\.gitkeep"
    "assets\img\escenas\villancicos\.gitkeep"
    "assets\img\escenas\compromiso\.gitkeep"
    "assets\img\escenas\despedida\.gitkeep"
) do (
    call :ensure_file "%%~F" || (
        echo ERROR: Archivo %%~F
        goto :error
    )
)
set "ETAPA=Creacion de .gitignore"
if not exist "%ROOT%\.gitignore" (
    cmd /d /c exit 0
    (
        echo .env
        echo .env.*
        echo !.env.example
        echo /produccion/
        echo *.key
        echo *.pem
        echo .venv/
        echo __pycache__/
        echo node_modules/
        echo Thumbs.db
        echo .DS_Store
    ) > "%ROOT%\.gitignore"
    if errorlevel 1 goto :error
)
set "ETAPA=Inventario de recursos"
if not exist "%ROOT%\docs\recursos-previstos.txt" (
    cmd /d /c exit 0
    (
        echo RECURSOS MULTIMEDIA PREVISTOS - AUN NO GENERADOS
        echo No se crean archivos WebP, SVG, PNG o MP3 vacios.
        echo.
        echo assets\img\branding\logo-novena.webp
        echo assets\img\branding\portada-principal.webp
        echo assets\img\branding\fondo-presentacion.webp
        echo assets\img\personajes\maria\maria-base.webp
        echo assets\img\personajes\jose\jose-base.webp
        echo assets\img\personajes\nino-jesus\nino-jesus-base.webp
        echo assets\img\personajes\angeles\gabriel-base.webp
        echo assets\img\personajes\animales\burrito-base.webp
        echo assets\img\personajes\animales\buey-base.webp
        echo assets\img\escenas\portada\sagrada-familia.webp
        echo assets\img\escenas\portada\portal-base.webp
        echo assets\img\elementos\estrella-belen.webp
        echo assets\img\escenas\oraciones\oracion-todos-los-dias.webp
        echo assets\img\escenas\oraciones\oracion-virgen.webp
        echo assets\img\escenas\oraciones\oracion-san-jose.webp
        echo assets\img\escenas\oraciones\gozos.webp
        echo assets\img\escenas\oraciones\oracion-nino-jesus.webp
        echo assets\img\escenas\reflexiones\dia-01.webp
        echo assets\img\escenas\reflexiones\dia-02.webp
        echo assets\img\escenas\reflexiones\dia-03.webp
        echo assets\img\escenas\reflexiones\dia-04.webp
        echo assets\img\escenas\reflexiones\dia-05.webp
        echo assets\img\escenas\reflexiones\dia-06.webp
        echo assets\img\escenas\reflexiones\dia-07.webp
        echo assets\img\escenas\reflexiones\dia-08.webp
        echo assets\img\escenas\reflexiones\dia-09.webp
        echo assets\img\ui\icono-inicio.svg
        echo assets\img\ui\icono-novena.svg
        echo assets\img\ui\icono-vela.svg
        echo assets\img\ui\icono-familia.svg
        echo assets\img\ui\boton-comenzar.svg
        echo assets\img\ui\divisores-decorativos.svg
        echo assets\img\decorativos\ramas.webp
        echo assets\img\decorativos\velas.webp
        echo assets\img\decorativos\manchas-acuarela.webp
        echo assets\img\decorativos\estrellas.webp
        echo assets\img\decorativos\textura-papel.webp
        echo assets\audio\efectos\campana.mp3
        echo assets\audio\efectos\vela-encendida.mp3
        echo assets\audio\efectos\transicion-suave.mp3
        echo assets\audio\narraciones\oraciones\bienvenida.mp3
        echo assets\audio\narraciones\oraciones\ofrecimiento.mp3
        echo assets\audio\narraciones\oraciones\oracion-todos-los-dias.mp3
        echo assets\audio\narraciones\oraciones\oracion-virgen.mp3
        echo assets\audio\narraciones\oraciones\oracion-san-jose.mp3
        echo assets\audio\narraciones\oraciones\gozos.mp3
        echo assets\audio\narraciones\oraciones\oracion-nino-jesus.mp3
        echo assets\audio\narraciones\oraciones\nuestra-familia.mp3
        echo assets\audio\narraciones\oraciones\despedida.mp3
        echo assets\audio\narraciones\reflexiones\dia-01.mp3
        echo assets\audio\narraciones\reflexiones\dia-02.mp3
        echo assets\audio\narraciones\reflexiones\dia-03.mp3
        echo assets\audio\narraciones\reflexiones\dia-04.mp3
        echo assets\audio\narraciones\reflexiones\dia-05.mp3
        echo assets\audio\narraciones\reflexiones\dia-06.mp3
        echo assets\audio\narraciones\reflexiones\dia-07.mp3
        echo assets\audio\narraciones\reflexiones\dia-08.mp3
        echo assets\audio\narraciones\reflexiones\dia-09.mp3
        echo assets\audio\villancicos\villancico-01.mp3
        echo assets\audio\villancicos\villancico-02.mp3
        echo assets\audio\villancicos\villancico-03.mp3
        echo assets\audio\ambientacion\instrumental-navidad.mp3
        echo assets\icons\icon-192.png
        echo assets\icons\icon-512.png
    ) > "%ROOT%\docs\recursos-previstos.txt"
    if errorlevel 1 goto :error
)
set "ETAPA=Imagen de referencia"
call :reference
if errorlevel 1 goto :error
set "ETAPA=Reglas de exclusion de Git"
call :gitignore
if errorlevel 1 goto :error
set "ETAPA=Catalogo de produccion"
if not exist "%ROOT%\docs\catalogo-produccion.txt" (
    cmd /d /c exit 0
    (
        echo CATALOGO DE PRODUCCION - RUTAS DEFINITIVAS PREVISTAS
        echo Estado inicial: pendiente. No se crean imagenes ni MP3 vacios.
        echo Este catalogo complementa y actualiza recursos-previstos.txt.
        echo Originales PNG en produccion\originales; WebP aprobados en assets\img.
        echo.
        echo Portal maestro : assets\img\escenas\portada\portal-base.webp
        echo Virgen Maria : assets\img\personajes\maria\maria-base.webp
        echo San Jose : assets\img\personajes\jose\jose-base.webp
        echo Nino Jesus : assets\img\personajes\nino-jesus\nino-jesus-base.webp
        echo Angel Gabriel : assets\img\personajes\angeles\gabriel-base.webp
        echo Burrito : assets\img\personajes\animales\burrito-base.webp
        echo Buey : assets\img\personajes\animales\buey-base.webp
        echo Oveja : assets\img\personajes\animales\oveja-base.webp
        echo Estrella de Belen : assets\img\elementos\estrella-belen.webp
        echo Pesebre vacio : assets\img\elementos\pesebre-vacio.webp
        echo Vela de esperanza : assets\img\elementos\vela-base.webp
        echo Sagrada Familia : assets\img\escenas\portada\sagrada-familia.webp
        echo Reflexion dia 01 : assets\img\escenas\reflexiones\dia-01.webp
        echo Reflexion dia 02 : assets\img\escenas\reflexiones\dia-02.webp
        echo Reflexion dia 03 : assets\img\escenas\reflexiones\dia-03.webp
        echo Reflexion dia 04 : assets\img\escenas\reflexiones\dia-04.webp
        echo Reflexion dia 05 : assets\img\escenas\reflexiones\dia-05.webp
        echo Reflexion dia 06 : assets\img\escenas\reflexiones\dia-06.webp
        echo Reflexion dia 07 : assets\img\escenas\reflexiones\dia-07.webp
        echo Reflexion dia 08 : assets\img\escenas\reflexiones\dia-08.webp
        echo Reflexion dia 09 : assets\img\escenas\reflexiones\dia-09.webp
        echo Oracion todos los dias : assets\img\escenas\oraciones\oracion-todos-los-dias.webp
        echo Virgen Maria : assets\img\escenas\oraciones\oracion-virgen.webp
        echo San Jose : assets\img\escenas\oraciones\oracion-san-jose.webp
        echo Gozos : assets\img\escenas\oraciones\gozos.webp
        echo Nino Jesus : assets\img\escenas\oraciones\oracion-nino-jesus.webp
        echo Ofrecimiento : assets\img\escenas\ofrecimiento\nino-jesus-y-vela.webp
        echo Muro familiar : assets\img\escenas\luces-esperanza\portal-con-velas.webp
        echo Villancicos : assets\img\escenas\villancicos\angeles-y-pastores.webp
        echo Compromiso : assets\img\escenas\compromiso\nino-jesus-y-estrella.webp
        echo Despedida : assets\img\escenas\despedida\sagrada-familia.webp
    ) > "%ROOT%\docs\catalogo-produccion.txt"
    if errorlevel 1 goto :error
)
echo.
echo Generando arbol de directorios...
set "ETAPA=Generacion del arbol de directorios"
cmd /d /c exit 0
rem The tree is a generated report and is refreshed on every execution.
tree "%ROOT%" /F /A > "%ROOT%\docs\arbol-directorios.txt"
if errorlevel 1 goto :error
echo.
echo Estructura creada. Los archivos preexistentes se conservaron,
echo salvo el informe arbol-directorios.txt, que se actualiza.
echo Informe: %ROOT%\docs\arbol-directorios.txt
echo.
tree "%ROOT%" /A
echo.
pause
exit /b 0

:ensure_dir
if exist "%ROOT%\%~1\" exit /b 0
mkdir "%ROOT%\%~1"
if not exist "%ROOT%\%~1\" exit /b 1
exit /b 0

:ensure_file
if exist "%ROOT%\%~1\" exit /b 1
if exist "%ROOT%\%~1" exit /b 0
cmd /d /c exit 0
if /I "%~x1"==".json" (
    > "%ROOT%\%~1" echo {}
 ) else (
    type nul > "%ROOT%\%~1"
 )
if errorlevel 1 exit /b 1
if not exist "%ROOT%\%~1" exit /b 1
exit /b 0

:reference
set "REF=%ROOT%\docs\referencias\referencia-sagrada-familia.webp"
set "REFPROD=%ROOT%\produccion\referencias\referencia-sagrada-familia.webp"
if exist "%REF%" goto :ref_production
if exist "%REFPROD%" (
    copy /Y "%REFPROD%" "%REF%" >nul
    if errorlevel 1 exit /b 1
    goto :ref_production
)
if not exist "%~dp0referencia-sagrada-familia.webp" (
    echo AVISO: Imagen de referencia pendiente. No impide continuar.
    exit /b 0
)
copy /Y "%~dp0referencia-sagrada-familia.webp" "%REF%" >nul
if errorlevel 1 exit /b 1
:ref_production
if not exist "%REFPROD%" (
    copy /Y "%REF%" "%REFPROD%" >nul
    if errorlevel 1 exit /b 1
)
echo Referencia visual conservada.
exit /b 0

:gitignore
findstr /X /L /C:"/produccion/" "%ROOT%\.gitignore" >nul 2>&1
if not errorlevel 1 exit /b 0
rem FINDSTR returns 1 when no match is found. Clear it before ECHO.
cmd /d /c exit 0
>> "%ROOT%\.gitignore" echo.
if errorlevel 1 exit /b 1
>> "%ROOT%\.gitignore" echo /produccion/
if errorlevel 1 exit /b 1
rem Verify the rule was actually written.
findstr /X /L /C:"/produccion/" "%ROOT%\.gitignore" >nul 2>&1
if errorlevel 1 exit /b 1
exit /b 0

:error
echo.
echo ERROR: No fue posible completar la estructura.
echo Etapa: %ETAPA%
echo Revise la unidad, los permisos o los nombres en conflicto.
echo Puede ejecutar nuevamente el BAT sin perder archivos existentes.
pause
exit /b 1
