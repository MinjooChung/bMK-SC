$source = 'C:\Users\16001578\Downloads\2026 IND sell in forecast_AS OF Dec07.xlsx'
$output = 'C:\Users\16001578\Downloads\2026 IND sell in forecast_variance.html'

$excel = New-Object -ComObject Excel.Application -ErrorAction Stop
$excel.Visible = $false
$excel.DisplayAlerts = $false
$workbook = $excel.Workbooks.Open($source)
$sheet = $workbook.Worksheets.Item('Summary')
$range = $sheet.UsedRange

function Text($row, $column) {
    $value = $range.Cells.Item($row, $column).Text
    if ($null -eq $value) { return '' }
    return [string]$value
}

$rows = @()
foreach ($rowIndex in @(10,11,12,13)) {
    $name = if ($rowIndex -eq 13) { 'TOTAL' } else { Text $rowIndex 3 }
    $rows += [pscustomobject]@{
        Name = $name
        MTD = Text $rowIndex 4
        MonthBudget = Text $rowIndex 5
        MTDPct = Text $rowIndex 6
        MonthForecast = Text $rowIndex 8
        MonthPct = Text $rowIndex 10
        YTDActual = Text $rowIndex 11
        YTDBudget = Text $rowIndex 12
        YTDPct = Text $rowIndex 13
        YTGVariance = Text $rowIndex 17
    }
}

$tableRows = ''
foreach ($row in $rows) {
    $signClass = if (($row.MonthPct -replace '%','') -as [double] -ge 100) { 'positive' } else { 'negative' }
    $ytdClass = if (($row.YTDPct -replace '%','') -as [double] -ge 100) { 'positive' } else { 'negative' }
    $tableRows += "<tr><td><b>$([Net.WebUtility]::HtmlEncode($row.Name))</b></td><td>$([Net.WebUtility]::HtmlEncode($row.MTD))</td><td>$([Net.WebUtility]::HtmlEncode($row.MonthBudget))</td><td>$([Net.WebUtility]::HtmlEncode($row.MTDPct))</td><td>$([Net.WebUtility]::HtmlEncode($row.MonthForecast))</td><td class='$signClass'><b>$([Net.WebUtility]::HtmlEncode($row.MonthPct))</b></td><td>$([Net.WebUtility]::HtmlEncode($row.YTDActual))</td><td>$([Net.WebUtility]::HtmlEncode($row.YTDBudget))</td><td class='$ytdClass'><b>$([Net.WebUtility]::HtmlEncode($row.YTDPct))</b></td></tr>"
}

$html = @"
<!doctype html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>2026 IND Sell-in Variance Analysis</title>
<style>
:root{--navy:#17233c;--blue:#3867d6;--green:#16866a;--red:#c84a4a;--amber:#d88a20;--bg:#f4f6fa;--line:#dde3ed;--text:#1d2939}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--text);font-family:"Malgun Gothic","Segoe UI",Arial,sans-serif}
.header{background:var(--navy);color:white;padding:20px 32px;display:flex;justify-content:space-between;align-items:center}.header h1{margin:0;font-size:19px}.header p{margin:5px 0 0;color:#bcc9dd;font-size:12px}.period{background:#263656;padding:8px 12px;border-radius:8px;font-size:12px}
.main{max-width:1500px;margin:auto;padding:24px 28px 44px}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}.card,.panel{background:white;border:1px solid var(--line);border-radius:12px;box-shadow:0 3px 10px rgba(23,35,60,.05)}.card{padding:16px}.card-label{font-size:12px;color:#667085}.card-value{font-size:23px;font-weight:800;margin:7px 0}.positive{color:var(--green)!important}.negative{color:var(--red)!important}.neutral{color:#667085}.card-sub{font-size:12px}
.section-title{margin:22px 0 10px;font-size:13px;color:#667085;text-transform:uppercase;font-weight:800}.panel{padding:18px}.panel h2{font-size:15px;margin:0 0 14px}.tablewrap{overflow:auto}.table{width:100%;border-collapse:collapse;font-size:12px}.table th{background:#eef2f8;color:#667085;text-align:right;padding:9px 8px;border-bottom:1px solid var(--line);white-space:nowrap}.table th:first-child,.table td:first-child{text-align:left}.table td{text-align:right;padding:10px 8px;border-bottom:1px solid #edf0f5;white-space:nowrap}.table tr:last-child td{background:#f8fafc;font-weight:800}
.analysis-grid{display:grid;grid-template-columns:1.25fr .75fr;gap:16px}.bars{display:flex;flex-direction:column;gap:13px}.barline{display:grid;grid-template-columns:100px 1fr 82px;align-items:center;gap:10px;font-size:12px}.track{height:22px;background:#edf1f7;border-radius:6px;overflow:hidden}.fill{height:100%;display:flex;align-items:center;padding-left:8px;color:white;font-weight:800}.fill.green{background:var(--green)}.fill.red{background:var(--red)}.pct{text-align:right;font-weight:800}
.driver{border-left:4px solid var(--amber);background:#fffaf1;border-radius:8px;padding:12px;margin-bottom:10px}.driver strong{display:block;font-size:13px}.driver span{display:block;font-size:11px;color:#667085;margin-top:4px}.insight{padding:10px 12px;border-bottom:1px solid #edf0f5;font-size:12px}.insight:last-child{border-bottom:0}.insight b{color:var(--red)}
.summary-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-top:16px}
@media(max-width:1000px){.grid{grid-template-columns:repeat(2,1fr)}.analysis-grid,.summary-grid{grid-template-columns:1fr}}
@media(max-width:560px){.grid{grid-template-columns:1fr}.header{padding:16px}.period{display:none}.main{padding:18px 12px}.barline{grid-template-columns:70px 1fr 70px}}
</style>
</head>
<body>
<header class="header"><div><h1>2026 Sell-in Forecast · Variance Analysis</h1><p>예산 대비 월간·누적 차이 분석</p></div><div class="period">AS OF Dec 07 · 2026-12</div></header>
<main class="main">
<p class="section-title">Executive Variance</p>
<section class="grid">
<article class="card"><div class="card-label">월간 예산 대비 예상 매출</div><div class="card-value positive">+410.243M</div><div class="card-sub">2.652B vs 2.241B</div></article>
<article class="card"><div class="card-label">월간 달성률</div><div class="card-value positive">118.3%</div><div class="card-sub">예산 초과 18.3%p</div></article>
<article class="card"><div class="card-label">YTD 예산 대비 차이</div><div class="card-value negative">-4.039B</div><div class="card-sub">18.866B vs 21.904B 예상</div></article>
<article class="card"><div class="card-label">연간 예산 달성률</div><div class="card-value negative">86.1%</div><div class="card-sub">예산 대비 13.9%p 부족</div></article>
</section>
<p class="section-title">BU Variance Detail</p>
<section class="panel"><div class="tablewrap"><table class="table"><thead><tr><th>BU</th><th>MTD Actual</th><th>Month Budget</th><th>MTD A/B</th><th>Estimated Revenue</th><th>Month A/B</th><th>YTD Actual</th><th>YTD Budget</th><th>YTD A/B</th></tr></thead><tbody>$tableRows</tbody></table></div></section>
<div class="summary-grid">
<section class="panel"><h2>월간 예산 대비 차이</h2><div class="bars">
<div class="barline"><b>Equipment</b><div class="track"><div class="fill green" style="width:108.8%">50.231M 초과</div></div><div class="pct positive">108.8%</div></div>
<div class="barline"><b>Reagent</b><div class="track"><div class="fill green" style="width:124.7%">386.000M 초과</div></div><div class="pct positive">124.7%</div></div>
<div class="barline"><b>Services</b><div class="track"><div class="fill red" style="width:74.9%">-25.989M 부족</div></div><div class="pct negative">74.9%</div></div>
</div></section>
<section class="panel"><h2>YTD 예산 대비 차이</h2><div class="bars">
<div class="barline"><b>Equipment</b><div class="track"><div class="fill red" style="width:52.9%">-1.162B 부족</div></div><div class="pct negative">52.9%</div></div>
<div class="barline"><b>Reagent</b><div class="track"><div class="fill red" style="width:89.0%">-2.887B 부족</div></div><div class="pct negative">89.0%</div></div>
<div class="barline"><b>Services</b><div class="track"><div class="fill green" style="width:101.0%">+10.0M 초과</div></div><div class="pct positive">101.0%</div></div>
</div></section>
</div>
<p class="section-title">Variance Drivers</p>
<section class="analysis-grid">
<div class="panel"><h2>차이 발생 요인</h2>
<div class="driver"><strong>월간 Reagent 초과 · 약 386M</strong><span>예상 매출 1.950B가 월 예산 1.564B 대비 24.7% 초과</span></div>
<div class="driver"><strong>YTD Equipment 부족 · 약 1.162B</strong><span>예상 누적 매출 2.629B가 연간 예산 3.790B 대비 47.1% 부족</span></div>
<div class="driver"><strong>YTD Reagent 부족 · 약 2.887B</strong><span>예상 누적 매출 15.228B가 연간 예산 17.115B 대비 11.0% 부족</span></div>
</div>
<div class="panel"><h2>Management Insight</h2>
<div class="insight"><b>긍정:</b> 12월 전체 매출은 예산을 약 410M 초과 예상</div>
<div class="insight"><b>주의:</b> 연간 누적은 약 4.039B 부족으로 마감이 필요</div>
<div class="insight"><b>기회:</b> Reagent가 월간 초과분의 약 94%를 견인</div>
<div class="insight"><b>집중:</b> Equipment은 YTD 부족폭이 가장 넓은 구간</div>
</div>
</section>
</main>
</body>
</html>
"@

[IO.File]::WriteAllText($output, $html, [Text.UTF8Encoding]::new($false))
$workbook.Close($false)
$excel.Quit()
[Runtime.Interopservices.Marshal]::ReleaseComObject($excel) | Out-Null
Write-Output $output
