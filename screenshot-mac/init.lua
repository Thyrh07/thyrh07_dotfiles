-- Screenshot (pengganti screenshot.ahk)
local python = "/opt/homebrew/bin/python3"
local script = os.getenv("HOME") .. "/Tools/mac-screenshot.py"

local function screenshot(args)
  hs.task.new(python, function(exitCode, stdout, stderr)
    if exitCode == 0 then
      hs.notify.new({title = "✅ Screenshot", informativeText = "Tersimpan & sudah di-copy ke clipboard!"}):send()
    elseif exitCode == 2 then
      -- User cancel / abort — diam saja
    else
      hs.alert.show("❌ Screenshot gagal! Exit code: " .. exitCode .. "\n" .. (stderr or ""), 5)
    end
  end, {script, table.unpack(args)}):start()
end

-- ⌘⇧2 : pilih area (seperti Ctrl+Shift+PrintScreen di AHK)
hs.hotkey.bind({"cmd", "shift"}, "2", function() screenshot({"-s"}) end)
-- ⌃⌥F : full screen monitor tempat cursor berada
hs.hotkey.bind({"ctrl", "alt"}, "F", function() screenshot({"-m", "auto"}) end)
