@echo off
title Talenta-ID Localhost Launcher
color 0B
echo =======================================================
echo            WELCOME TO TALENTA-ID LAUNCHER
echo =======================================================
echo.
echo Sedang menyiapkan aplikasi...
echo Memeriksa dependensi Node.js...
echo.

if not exist node_modules (
    echo [INFO] Folder node_modules tidak ditemukan.
    echo [INFO] Menginstal dependensi Vite...
    call npm.cmd install
) else (
    echo [INFO] Dependensi sudah siap.
)

echo.
echo [SUCCESS] Menjalankan server local...
echo [INFO] Membuka web browser ke http://localhost:5173
echo.
echo Tekan [Ctrl + C] di jendela ini untuk mematikan server.
echo =======================================================
echo.
call npm.cmd run dev
pause
