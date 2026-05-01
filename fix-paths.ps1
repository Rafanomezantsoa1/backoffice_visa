# Script de correction des chemins CSS/JS dans les JSP
$viewsDir = "d:\S6\MrNaina\visa\src\main\webapp\WEB-INF\views"

# Lister tous les fichiers JSP
$jspFiles = Get-ChildItem -Path $viewsDir -Filter "*.jsp" -File

Write-Host "Correction des chemins CSS/JS dans les JSP..."
Write-Host ""

foreach ($file in $jspFiles) {
    $content = Get-Content $file.FullName -Raw
    $originalContent = $content
    
    # Corriger les chemins CSS
    $content = $content -replace 'href="/WEB-INF/views/css/style\.css"', 'href="/css/style.css"'
    $content = $content -replace 'href="\.\./css/style\.css"', 'href="/css/style.css"'
    $content = $content -replace 'href="css/style\.css"', 'href="/css/style.css"'
    
    # Corriger les chemins JS
    $content = $content -replace 'src="/WEB-INF/views/js/main\.js"', 'src="/js/main.js"'
    $content = $content -replace 'src="\.\./js/main\.js"', 'src="/js/main.js"'
    $content = $content -replace 'src="js/main\.js"', 'src="/js/main.js"'
    
    # Ecrire si change
    if ($content -ne $originalContent) {
        Set-Content $file.FullName -Value $content -Encoding UTF8
        Write-Host "[OK] $($file.Name)"
    }
}

Write-Host ""
Write-Host "Correction terminee"
