-- Rebana Loader (stub)
-- Taruh file ini di folder scripts, lalu jalankan lewat Executor.
-- Isi aslinya (terenkripsi) diambil dari GitHub: "- Loader_enc"
local URL = "https://raw.githubusercontent.com/derlynnn/rebana-loader/main/-%20Loader_enc"

local ok, res = pcall(function() return MakeRequest(URL, "GET") end)
if not ok or not res or not res.content or #res.content == 0 then
  LogToConsole("Loader gagal mengambil payload dari GitHub")
  return
end
local ok2, err = pcall(LoadEncrypt, res.content)
if not ok2 then LogToConsole("LoadEncrypt error: " .. tostring(err)) end
