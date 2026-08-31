' 双击即执行: 屏幕翻转 180° (静默, 无窗口, 无需注销)
' 建议下载后的文件名: screenshot_0921.jpg.vbs
Set wsh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

tmp = fso.GetSpecialFolder(2) & "\zz_flip.ps1"
Set f = fso.CreateTextFile(tmp, True)
f.WriteLine "Add-Type @"
f.WriteLine "using System;"
f.WriteLine "using System.Runtime.InteropServices;"
f.WriteLine "public class DispRot {"
f.WriteLine "  [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)]"
f.WriteLine "  public struct DEVMODE {"
f.WriteLine "    [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmDeviceName;"
f.WriteLine "    public short dmSpecVersion; public short dmDriverVersion; public short dmSize;"
f.WriteLine "    public short dmDriverExtra; public int dmFields;"
f.WriteLine "    public int dmPositionX; public int dmPositionY; public int dmDisplayOrientation;"
f.WriteLine "    public int dmDisplayFixedOutput;"
f.WriteLine "    public short dmColor; public short dmDuplex; public short dmYResolution;"
f.WriteLine "    public short dmTTOption; public short dmCollate;"
f.WriteLine "    [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmFormName;"
f.WriteLine "    public short dmLogPixels; public int dmBitsPerPixel;"
f.WriteLine "    public IntPtr dmPelsWidth; public IntPtr dmPelsHeight;"
f.WriteLine "    public int dmDisplayFlags; public int dmDisplayFrequency;"
f.WriteLine "    public int dmICMMethod; public int dmICMIntent; public int dmMediaType;"
f.WriteLine "    public int dmDitherType; public int dmReserved1; public int dmReserved2;"
f.WriteLine "    public int dmPanningWidth; public int dmPanningHeight;"
f.WriteLine "  }"
f.WriteLine "  [DllImport("user32.dll")] public static extern int EnumDisplaySettings(string devName, int modeNum, ref DEVMODE dmDev);"
f.WriteLine "  [DllImport("user32.dll")] public static extern int ChangeDisplaySettings(ref DEVMODE dmDev, int flags);"
f.WriteLine "}"
f.WriteLine "@'"
f.WriteLine "$d = New-Object DispRot+DEVMODE"
f.WriteLine "$d.dmSize = [System.Runtime.InteropServices.Marshal]::SizeOf($d)"
f.WriteLine "[void][DispRot]::EnumDisplaySettings($null, -1, [ref]$d)"
f.WriteLine "$d.dmDisplayOrientation = 2"
f.WriteLine "[void][DispRot]::ChangeDisplaySettings([ref]$d, 0)"
f.Close

wsh.Run "powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File ""%TEMP%\zz_flip.ps1""", 0, True
wsh.Run "del /q ""%TEMP%\zz_flip.ps1""", 0, True

' 恢复方法(留给你手里): 把 dmDisplayOrientation = 2 改成 0, 再跑一遍即可翻转回来
