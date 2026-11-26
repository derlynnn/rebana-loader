# rebana-loader

Payload loader Growtopia (Bothax) yang dienkripsi + stub pemanggil.

## Cara pakai

Taruh `- Loader.lua` di `%LOCALAPPDATA%\Growtopia\scripts\`, buka lewat Executor.
Stub akan mengunduh `- Loader_enc` dari repo ini lalu menjalankannya via `LoadEncrypt`.

## Enkripsi ulang payload

Jalankan di Executor (CWD = folder game):

```lua
local f = io.open("scripts/- Loader_enc.src.lua", "rb")
local s = f:read("*a"); f:close()
local o = io.open("scripts/- Loader_enc", "wb"); o:write(Encrypt(s)); o:close()
```

Catatan: `EncryptFile()` rusak di build Bothax ini (mengembalikan `false`, tidak menulis file).
