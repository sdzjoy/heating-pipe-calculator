# 供暖管径计算器版本发布脚本
# 使用方法: .\release.ps1 -Version "0.1.6" -Message "新功能：添加XXX"

param(
    [Parameter(Mandatory=$true)]
    [string]$Version,
    
    [Parameter(Mandatory=$true)]
    [string]$Message
)

# 颜色输出函数
function Write-ColorOutput($ForegroundColor, $Message) {
    $originalColor = $Host.UI.RawUI.ForegroundColor
    $Host.UI.RawUI.ForegroundColor = $ForegroundColor
    Write-Output $Message
    $Host.UI.RawUI.ForegroundColor = $originalColor
}

# 检查版本格式
if (-not ($Version -match '^\d+\.\d+\.\d+$')) {
    Write-ColorOutput Red "❌ 错误：版本号格式应为 x.y.z (例如: 0.1.6)"
    exit 1
}

$TagName = "v$Version"
$HtmlFileName = "heating-pipe-calculator-v$Version.html"
$OldHtmlFile = Get-ChildItem -Name "heating-pipe-calculator-v*.html" | Select-Object -First 1

Write-ColorOutput Cyan "🚀 开始版本发布流程: $TagName"

# 1. 检查工作目录是否干净
Write-ColorOutput Yellow "📋 检查Git状态..."
$gitStatus = git status --porcelain
if ($gitStatus) {
    Write-ColorOutput Red "❌ 工作目录不干净，请先提交或暂存更改："
    git status
    exit 1
}

# 2. 检查是否是最新代码
Write-ColorOutput Yellow "🔄 检查远程更新..."
git fetch origin
$behindCommits = git rev-list --count HEAD..origin/main
if ($behindCommits -gt 0) {
    Write-ColorOutput Red "❌ 本地代码落后远程 $behindCommits 个提交，请先拉取最新代码"
    exit 1
}

# 3. 更新HTML文件中的版本号
if ($OldHtmlFile) {
    Write-ColorOutput Yellow "📝 更新版本号: $OldHtmlFile -> $HtmlFileName"
    
    # 读取文件内容并替换版本号
    $content = Get-Content $OldHtmlFile -Raw
    
    # 提取当前版本号
    $currentVersion = ($OldHtmlFile -split '-v')[1] -replace '\.html$', ''
    
    # 替换所有版本引用
    $content = $content -replace "v$currentVersion", "v$Version"
    $content = $content -replace "供暖管径计算器v$currentVersion", "供暖管径计算器v$Version"
    $content = $content -replace "heating-pipe-calculator-v$currentVersion\.html", "heating-pipe-calculator-v$Version.html"
    
    # 写入新文件
    $content | Out-File -FilePath $HtmlFileName -Encoding UTF8
    
    # 删除旧文件
    Remove-Item $OldHtmlFile
    
    Write-ColorOutput Green "✅ 版本号更新完成"
} else {
    Write-ColorOutput Red "❌ 未找到现有HTML文件"
    exit 1
}

# 4. 提交更改
Write-ColorOutput Yellow "💾 提交版本更改..."
git add .
git commit -m "🚀 v$Version`: $Message"

# 5. 创建标签
Write-ColorOutput Yellow "🏷️  创建Git标签: $TagName"
$tagMessage = @"
🚀 v$Version`: $Message

发布日期: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
文件名: $HtmlFileName
主要更新: $Message
"@

git tag -a $TagName -m $tagMessage

# 6. 推送到远程
Write-ColorOutput Yellow "📤 推送到GitHub..."
try {
    git push origin main
    git push origin $TagName
    Write-ColorOutput Green "✅ 推送成功"
} catch {
    Write-ColorOutput Red "❌ 推送失败: $_"
    Write-ColorOutput Yellow "💡 请检查网络连接或稍后手动推送："
    Write-ColorOutput White "   git push origin main"
    Write-ColorOutput White "   git push origin $TagName"
    exit 1
}

# 7. 更新README (如果需要)
Write-ColorOutput Yellow "📚 检查README更新..."
$readmeContent = Get-Content README.md -Raw
$needUpdate = $false

if ($readmeContent -match "Latest Version v[\d\.]+") {
    $readmeContent = $readmeContent -replace "Latest Version v[\d\.]+", "Latest Version v$Version"
    $needUpdate = $true
}

if ($readmeContent -match "heating-pipe-calculator-v[\d\.]+\.html") {
    $readmeContent = $readmeContent -replace "heating-pipe-calculator-v[\d\.]+\.html", $HtmlFileName
    $needUpdate = $true
}

if ($needUpdate) {
    $readmeContent | Out-File -FilePath README.md -Encoding UTF8
    git add README.md
    git commit -m "📝 更新README到v$Version版本"
    git push origin main
    Write-ColorOutput Green "✅ README已更新"
}

# 8. 显示成功信息
Write-ColorOutput Green @"

🎉 版本发布完成！

📋 发布信息:
   版本: $TagName
   文件: $HtmlFileName
   描述: $Message

🔗 GitHub链接:
   仓库: https://github.com/sdzjoy/heating-pipe-calculator
   标签: https://github.com/sdzjoy/heating-pipe-calculator/releases/tag/$TagName
   
📥 下载链接:
   直接下载: https://github.com/sdzjoy/heating-pipe-calculator/releases/latest/download/$HtmlFileName

⏰ GitHub Actions正在自动创建Release，请稍等几分钟后查看...
"@

Write-ColorOutput Cyan "💡 下次发布使用方法："
Write-ColorOutput White "   .\release.ps1 -Version `"0.1.7`" -Message `"新功能描述`""