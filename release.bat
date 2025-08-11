@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

:: 供暖管径计算器版本发布脚本
:: 使用方法: release.bat

echo.
echo 🚀 供暖管径计算器版本发布工具
echo ================================

:: 获取版本号
set /p VERSION="请输入版本号 (格式: 0.1.6): "
if "%VERSION%"=="" (
    echo ❌ 版本号不能为空
    pause
    exit /b 1
)

:: 获取更新描述
set /p MESSAGE="请输入更新描述: "
if "%MESSAGE%"=="" (
    echo ❌ 更新描述不能为空  
    pause
    exit /b 1
)

:: 检查版本号格式
echo %VERSION% | findstr /R "^[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$" >nul
if errorlevel 1 (
    echo ❌ 版本号格式错误，应为 x.y.z 格式
    pause
    exit /b 1
)

set TAG_NAME=v%VERSION%
set HTML_FILE=heating-pipe-calculator-v%VERSION%.html

echo.
echo 📋 发布信息:
echo    版本: %TAG_NAME%
echo    描述: %MESSAGE%
echo    文件: %HTML_FILE%
echo.

:: 确认发布
set /p CONFIRM="确认发布? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo 取消发布
    pause
    exit /b 0
)

echo.
echo 🔄 开始发布流程...

:: 检查Git状态
echo 📋 检查Git状态...
git status --porcelain > temp_status.txt
set /p GIT_STATUS=<temp_status.txt
del temp_status.txt

if not "!GIT_STATUS!"=="" (
    echo ❌ 工作目录不干净，请先提交更改
    git status
    pause
    exit /b 1
)

:: 查找当前HTML文件
for %%f in (heating-pipe-calculator-v*.html) do (
    set OLD_HTML=%%f
    goto :found_html
)

echo ❌ 未找到现有HTML文件
pause
exit /b 1

:found_html
echo 📝 重命名文件: %OLD_HTML% -> %HTML_FILE%

:: 使用PowerShell进行文件内容替换（处理UTF-8编码）
powershell -Command ^
  "$content = Get-Content '%OLD_HTML%' -Raw -Encoding UTF8; " ^
  "$oldVersion = ('%OLD_HTML%' -split '-v')[1] -replace '\.html$', ''; " ^
  "$content = $content -replace \"v$oldVersion\", \"v%VERSION%\"; " ^
  "$content = $content -replace \"供暖管径计算器v$oldVersion\", \"供暖管径计算器v%VERSION%\"; " ^
  "$content = $content -replace \"heating-pipe-calculator-v$oldVersion\.html\", \"heating-pipe-calculator-v%VERSION%.html\"; " ^
  "$content | Out-File -FilePath '%HTML_FILE%' -Encoding UTF8"

if errorlevel 1 (
    echo ❌ 文件处理失败
    pause
    exit /b 1
)

:: 删除旧文件
del "%OLD_HTML%"

:: 提交更改
echo 💾 提交更改...
git add .
git commit -m "🚀 v%VERSION%: %MESSAGE%"

:: 创建标签
echo 🏷️  创建标签...
git tag -a %TAG_NAME% -m "🚀 v%VERSION%: %MESSAGE%"

:: 推送到GitHub
echo 📤 推送到GitHub...
git push origin main
if errorlevel 1 (
    echo ❌ 推送main分支失败
    goto :push_error
)

git push origin %TAG_NAME%
if errorlevel 1 (
    echo ❌ 推送标签失败
    goto :push_error
)

echo.
echo ✅ 发布成功！
echo.
echo 🎉 版本 %TAG_NAME% 已发布
echo 📁 文件: %HTML_FILE%
echo 🔗 GitHub: https://github.com/sdzjoy/heating-pipe-calculator
echo 📥 Release: https://github.com/sdzjoy/heating-pipe-calculator/releases/tag/%TAG_NAME%
echo.
echo ⏰ GitHub Actions正在自动创建Release，请稍等几分钟...
echo.
pause
exit /b 0

:push_error
echo.
echo ❌ 推送失败，请检查网络连接或稍后手动推送：
echo    git push origin main
echo    git push origin %TAG_NAME%
echo.
pause
exit /b 1