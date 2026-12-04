$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio 9.0'
$proj = Join-Path $root 'CvGameCoreDLL_Expansion2\CvGameCoreDLL_Expansion2.vs2013.vcxproj'
$srcDir = Join-Path $root 'CvGameCoreDLL_Expansion2'
$obj = Join-Path $root 'BuildTemp\VS2008_Exp2'
$out = Join-Path $root 'BuildOutput\VS2008_ModWin32'
New-Item -ItemType Directory -Force $obj, $out | Out-Null

# Environment from vcvarsall
cmd /c "`"$vs\VC\vcvarsall.bat`" x86 >nul && set" | ForEach-Object {
	if ($_ -match '^(.*?)=(.*)$') { Set-Item -Path "env:$($Matches[1])" -Value $Matches[2] }
}

$x = [xml](Get-Content $proj)
$ns = New-Object Xml.XmlNamespaceManager($x.NameTable)
$ns.AddNamespace('m', 'http://schemas.microsoft.com/developer/msbuild/2003')
$files = $x.SelectNodes('//m:ClCompile[@Include]', $ns) | ForEach-Object { $_.Include } | Where-Object { $_ -ne '_precompile.cpp' }

$inc = @('CvWorldBuilderMap', 'CvGameCoreDLLUtil', 'CvLocalization', 'CvGameDatabase', 'FirePlace', 'FirePlace\FireWorks', 'ThirdPartyLibs\Lua51') |
	ForEach-Object { if ($_ -eq 'FirePlace\FireWorks') { "/I`"$root\FirePlace\include\FireWorks`""  } else { "/I`"$root\$_\include`"" } }
$common = @('/nologo', '/c', '/EHsc', '/Ox', '/Ob2', '/Oi', '/Oy', '/GS-', '/Gy', '/fp:strict', '/MD', '/W3', '/Zi', '/wd4800', '/wd4355',
	'/DFXS_IS_DLL', '/DWIN32', '/DNDEBUG', '/D_WINDOWS', '/D_USRDLL', '/DCVGAMECOREDLL_EXPORTS', '/DFINAL_RELEASE', '/D_CRT_SECURE_NO_WARNINGS',
	"/Fd`"$obj\vc90.pdb`"", "/Fp`"$obj\pch.pch`"") + $inc

Push-Location $srcDir
try {
	Write-Host 'PCH...'
	Set-Content "$obj\pch.rsp" (($common + @('/Yc"CvGameCoreDLLPCH.h"', "/Fo`"$obj\_precompile.obj`"", '_precompile.cpp')) -join "`r`n") -Encoding ASCII; & cl.exe "@$obj\pch.rsp"
	if ($LASTEXITCODE) { throw 'PCH failed' }

	Write-Host "Compiling $($files.Count) files..."
	$failed = $false
	$batch = 8
	for ($i = 0; $i -lt $files.Count; $i += $batch) {
		$chunk = $files[$i..([Math]::Min($i + $batch, $files.Count) - 1)]
		$chunk = $chunk | Sort-Object -Unique
		# /Fo with trailing backslash puts objs in dir; duplicate names across folders handled below
		Set-Content "$obj\c.rsp" (($common + @('/Yu"CvGameCoreDLLPCH.h"', "/Fo$obj\") + $chunk) -join "`r`n") -Encoding ASCII; & cl.exe "@$obj\c.rsp"
		if ($LASTEXITCODE) { $failed = $true }
	}
	if ($failed) { throw 'Compile failed' }

	Write-Host 'Resources...'
	& rc.exe /I"$vs\VC\atlmfc\include" /fo "$obj\CvGameCoreDLL.res" CvGameCoreDLL.rc
	if ($LASTEXITCODE) { throw 'RC failed' }

	Write-Host 'Link...'
	$libs = @('CvWorldBuilderMap', 'CvGameCoreDLLUtil', 'CvLocalization', 'CvGameDatabase', 'FirePlace', 'ThirdPartyLibs\Lua51') |
		ForEach-Object { "/LIBPATH:`"$root\$_\lib`"" }
	$objs = Get-ChildItem $obj -Filter *.obj | ForEach-Object { $_.FullName }
	$dll = "$out\CvGameCoreDLL_Expansion2Win32Mod.dll"
	$la = @('/nologo', '/DLL', "/OUT:`"$dll`"", "/PDB:`"$out\CvGameCoreDLL_Expansion2Win32Mod.pdb`"", "/IMPLIB:`"$out\CvGameCoreDLL_Expansion2Win32Mod.lib`"", "/DEF:`"$srcDir\CvGameCoreDLL.def`"", '/DEBUG', '/SUBSYSTEM:WINDOWS', '/LARGEADDRESSAWARE', '/OPT:REF', '/OPT:ICF', '/MACHINE:X86', '/FIXED:NO') + $libs + ($objs | ForEach-Object { "`"$_`"" }) + @("`"$obj\CvGameCoreDLL.res`"", 'CvWorldBuilderMapWin32.lib', 'CvGameCoreDLLUtilWin32.lib', 'CvLocalizationWin32.lib', 'CvGameDatabaseWin32.lib', 'FireWorksWin32.lib', 'FLuaWin32.lib', 'lua51_Win32.lib', 'winmm.lib')
	Set-Content "$obj\link.rsp" ($la -join "`r`n") -Encoding ASCII
	& link.exe "@$obj\link.rsp"
	if ($LASTEXITCODE) { throw 'Link failed' }
	Write-Host "OK: $dll"
}
finally { Pop-Location }




