@echo off
:: Jadikan tanggal aman (ganti / jadi -)
set tanggal=%date:/=%

:: Lokasi sumber dan tujuan
set sumber=D:\Project1\Myfiles\Kuliah
set tujuan=D:\Project3\backup_file\%tanggal%

:: Membuat folder backup
mkdir "%tujuan%"

echo.
echo Membuat folder backup: %tujuan%
echo.

:: Proses penyalinan
echo Menyalin file penting...
xcopy "%sumber%\*" "%tujuan%\Kuliah\" /E /I /Y

:: Verifikasi
echo Backup selesai!
echo tersimoan di
echo "%tujuan%\Kuliah"
echo.

echo daftar hasil backup
dir "%tujuan%\Kuliah"
echo.
pause