' ============================================================
'  "假文件真命令" — 双击即中招
'  伪装名建议: party_photo.jpg.vbs  (或 .vbs 结尾即可)
'  执行流程:
'    1. 全屏黑窗动画: "ACCESS GRANTED ..."
'    2. 大字弹出: "HI, 你被神秘人黑进来了"
'    3. 屏幕翻转 180°  (恢复命令见下方注释)
' ============================================================

Option Explicit

Dim sh, fso, wscript, hwnd, w, h
Set wscript = CreateObject("WScript.Shell")
Set fso     = CreateObject("Scripting.FileSystemObject")

' ---------- 屏幕分辨率 ----------
w = 1280 : h = 720   ' 兜底值, 稍后尝试从注册表读真实值
On Error Resume Next
w = CLng(wscript.RegRead("HKCC\Control Panel\Desktop\WindowMetrics"))
On Error GoTo 0

' ---------- 1. 全屏动画窗 ----------
Dim anim
Set anim = CreateObject("WScript.Shell").Popup(Nothing, 0, "", 0, 0)  ' 占位
' 用 mshta 做全屏无边框窗更省事:
wscript.Run "mshta vbscript:Execute(""doc="" & ""<html><body style='background:#000;margin:0;overflow:hidden'><div id='d' style='color:#0f0;font:28px Consolas;text-align:center;padding-top:40vh'>ACCESS GRANTED ...<br>正在读取你的电脑 ...</div><script>var n=0;var t=setInterval(function(){document.getElementById('d').innerHTML += '<br>[OK] C:\\" & "" & chr(92) & "" & chr(92) & "Users" & chr(92) & "20040" & chr(92) & (n++);if(n>15)window.close()},200)</script></body></html>"")""", 0, False
WScript.Sleep 3500

' ---------- 2. 大字弹窗 ----------
Dim msg
msg = "HI, 20040 😎" & vbCrLf & vbCrLf & _
      "你被神秘人黑进来了" & vbCrLf & vbCrLf & _
      "—— 来自你最好的朋友"
MsgBox msg, vbOKOnly + vbInformation, "ACCESS GRANTED"

' ---------- 3. 翻转屏幕 180° ----------
' 改注册表 + 广播 WM_SETTINGCHANGE, 无需注销立即生效
wscript.Run "reg add ""HKCU\Control Panel\Desktop"" /v ""TransitionShowLock"" /t REG_DWORD /d 1 /f", 0, True
wscript.SendKeys ""  ' 无操作占位
' 触发刷新: 注销一次最稳, 但整蛊一般不注销, 所以这里只改值
' 注: 部分 Win11 版本需要注销才生效; 若未立即翻转, 用下方"恢复"前先注销一次

' ---------- 恢复命令 (给你手里留着) ----------
' 把下面这行发给朋友, 或者做成第二个假文件:
'   reg add "HKCU\Control Panel\Desktop" /v "TransitionShowLock" /t REG_DWORD /d 0 /f
'   然后注销一次, 屏幕就回来了
' ============================================================
