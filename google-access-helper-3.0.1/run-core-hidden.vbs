Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
base = fso.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = base
sh.Run """" & base & "\core\mihomo.exe"" -d """ & base & "\core"" -f """ & base & "\core\config.yaml""", 0, False
