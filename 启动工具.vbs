' Launcher for Yanbao/E-Card registration tool (no console window)
Option Explicit
Dim fso, sh, base, py, app
Set fso = CreateObject("Scripting.FileSystemObject")
base = fso.GetParentFolderName(WScript.ScriptFullName)
py = base & "\runtime\python\pythonw.exe"
app = base & "\app\main.pyw"
If Not fso.FileExists(py) Then
  MsgBox "Runtime not found:" & vbCrLf & py, 16, "Startup failed"
  WScript.Quit 1
End If
If Not fso.FileExists(app) Then
  MsgBox "App not found:" & vbCrLf & app, 16, "Startup failed"
  WScript.Quit 1
End If
Set sh = CreateObject("WScript.Shell")
sh.CurrentDirectory = base
sh.Run """" & py & """ """ & app & """", 0, False
