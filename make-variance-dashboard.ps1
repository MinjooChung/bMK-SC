$output = 'C:\Users\16001578\Downloads\2026 IND sell in forecast_variance.html'

$html = @'
<!doctype html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>2026 IND Sell-in Forecast Summary</title>
<style>
*{box-sizing:border-box}
body{margin:20px 26px;background:#fff;color:#111;font-family:"Malgun Gothic","Segoe UI",Arial,sans-serif;font-size:14px}
.charts{display:grid;grid-template-columns:1.15fr .85fr;gap:14px;margin:0 0 16px}
.chart-card{border:1px solid #cbd2dc;border-radius:8px;background:#f8fafc;padding:12px 14px}
.chart-card h3{margin:0 0 10px;font-size:14px}
.bar-chart{display:flex;flex-direction:column;gap:8px}
.bar-row{display:grid;grid-template-columns:72px 1fr 88px;align-items:center;gap:8px;font-size:12px}
.bar-track{height:22px;border-radius:4px;background:#e8edf5;overflow:hidden;position:relative}
.bar-track:after{content:"";position:absolute;left:50%;top:0;bottom:0;border-left:1px dashed #9aa4b5}
.bar-budget,.bar-forecast{height:50%;font-size:11px;color:#fff;display:flex;align-items:center;padding-left:5px;min-width:2px}
.bar-budget{background:#233a94}.bar-forecast{background:#dc3bb3;margin-top:1px}
.bar-amount{text-align:right;font-size:11px;font-variant-numeric:tabular-nums}
.progress-row{display:grid;grid-template-columns:84px 1fr 48px;align-items:center;gap:8px;margin:8px 0;font-size:12px}
.progress-track{height:18px;border-radius:4px;background:#edf0f5;overflow:hidden}
.progress-fill{height:100%;background:#233a94}.progress-fill.bad{background:#dc3bb3}
.progress-pct{text-align:right;font-weight:800}
.automation{margin:0 0 18px;border:1px solid #cbd2dc;border-radius:8px;background:#fbfcff;padding:14px 16px}
.automation h3{margin:0 0 10px;font-size:15px}
.automation-grid{display:grid;grid-template-columns:1.35fr .65fr;gap:16px}
.workflow{display:grid;grid-template-columns:repeat(4,1fr);gap:8px}
.workflow-step{position:relative;border:1px solid #d7dde7;border-radius:7px;background:#fff;padding:10px 10px 9px;min-height:82px}
.workflow-step:not(:last-child):after{content:"›";position:absolute;right:-9px;top:27px;width:12px;height:20px;text-align:center;color:#233a94;font-size:22px;font-weight:800;z-index:1}
.workflow-step b{display:block;margin-bottom:5px;color:#233a94;font-size:12px}
.workflow-step span{display:block;font-size:11px;line-height:1.45}
.impact-chart{display:flex;flex-direction:column;gap:8px}
.impact-row{display:grid;grid-template-columns:68px 1fr 42px;align-items:center;gap:7px;font-size:11px}
.impact-track{height:16px;border-radius:4px;background:#edf0f5;overflow:hidden}
.impact-manual,.impact-auto{height:100%;background:#7b8494}
.impact-auto{background:#233a94}
.impact-value{text-align:right;font-weight:800}
.report{min-width:1420px;max-width:1800px;margin:0 auto}
.business-title{font-size:18px;font-weight:800;font-style:italic;margin:12px 0 7px;color:#111}
.table-wrap{overflow-x:auto}
table{width:100%;border-collapse:collapse;table-layout:fixed;border:1px solid #6b7280}
col.label{width:11%}col.y2026{width:16.1%}col.mid{width:7.5%}col.dec{width:9.1%}col.decPct{width:5.8%}col.q4{width:10.2%}col.q4Pct{width:5.8%}
th,td{border:1px solid #7b828c;padding:7px 9px;height:38px;vertical-align:middle}
th{font-weight:800}
td{background:#fff}
td:not(.label){text-align:right;font-variant-numeric:tabular-nums}
td.label{font-weight:800;text-align:left}
.top th{background:#233a94;color:#fff;text-align:center;border-color:#e5e7eb}
.top th.q4{background:#dc3bb3}
.sub th{background:#233a94;color:#fff;text-align:center;border-color:#e5e7eb}
.sub th.q4{background:#dc3bb3}
.total td{background:#edf3fb;font-weight:800}
.blue td{background:#233a94;color:#fff;font-weight:800;text-align:center;border-color:#fff}
.gap td{height:34px}
.negative{color:#c43f3f!important;font-weight:800}
.no-border td{border-left:0;border-right:0}
@media(max-width:900px){body{margin:8px}.report{overflow-x:auto}.automation-grid{grid-template-columns:1fr}.workflow{grid-template-columns:1fr 1fr}}
</style>
</head>
<body>
<main class="report">

<div class="charts">
<section class="chart-card">
<h3>2026 Budget vs Sales Projection</h3>
<div class="bar-chart">
<div class="bar-row"><b>Clinical E</b><div class="bar-track"><div class="bar-budget" style="width:100%">5.337B</div><div class="bar-forecast" style="width:84.9%">4.532B</div></div><div class="bar-amount">84.9%</div></div>
<div class="bar-row"><b>Clinical R</b><div class="bar-track"><div class="bar-budget" style="width:100%">62.833B</div><div class="bar-forecast" style="width:113.0%">71.035B</div></div><div class="bar-amount">113.0%</div></div>
<div class="bar-row"><b>Industrial E</b><div class="bar-track"><div class="bar-budget" style="width:100%">3.790B</div><div class="bar-forecast" style="width:69.8%">2.644B</div></div><div class="bar-amount">69.8%</div></div>
<div class="bar-row"><b>Industrial R</b><div class="bar-track"><div class="bar-budget" style="width:100%">17.115B</div><div class="bar-forecast" style="width:89.3%">15.283B</div></div><div class="bar-amount">89.3%</div></div>
</div>
</section>
<section class="chart-card">
<h3>2026 달성률 / 예상 달성률</h3>
<div class="progress-row"><b>Clinical</b><div class="progress-track"><div class="progress-fill" style="width:100%"></div></div><div class="progress-pct">110.8%</div></div>
<div class="progress-row"><b>Industrial</b><div class="progress-track"><div class="progress-fill bad" style="width:87.3%"></div></div><div class="progress-pct">87.3%</div></div>
<div class="progress-row"><b>Industrial Eq.</b><div class="progress-track"><div class="progress-fill bad" style="width:69.8%"></div></div><div class="progress-pct">69.8%</div></div>
<div class="progress-row"><b>Industrial Svc.</b><div class="progress-track"><div class="progress-fill" style="width:100%"></div></div><div class="progress-pct">119.3%</div></div>
</section>
</div>

<section class="automation">
<h3>업무 자동화 제안 - 월간 Sell-in Forecast 업데이트</h3>
<div class="automation-grid">
<div class="workflow">
<div class="workflow-step"><b>1. 자료 수집</b><span>Excel / ERP 원본을 지정 폴더에서 자동 수집</span></div>
<div class="workflow-step"><b>2. 정제 및 검증</b><span>계정·사업부 매핑과 누락·중복 값을 자동 점검</span></div>
<div class="workflow-step"><b>3. 대시보드 생성</b><span>월별 버전 생성 후 Budget 대비 결과와 GAP 계산</span></div>
<div class="workflow-step"><b>4. 공유 및 알림</b><span>HTML 리포트 공유와 예외 항목을 담당자에게 알림</span></div>
</div>
<div class="impact-chart">
<b style="font-size:12px">월간 반복업무 추정 소요시간</b>
<div class="impact-row"><b>자료 수집</b><div class="impact-track"><div class="impact-manual" style="width:100%"></div></div><div class="impact-value">8h</div></div>
<div class="impact-row"><b>데이터 검증</b><div class="impact-track"><div class="impact-manual" style="width:62.5%"></div></div><div class="impact-value">5h</div></div>
<div class="impact-row"><b>리포트 생성</b><div class="impact-track"><div class="impact-auto" style="width:31.25%"></div></div><div class="impact-value">2.5h</div></div>
<div class="impact-row"><b>예상 절감</b><div class="impact-track"><div class="impact-auto" style="width:78%"></div></div><div class="impact-value">~50%</div></div>
</div>
</div>
</section>

<h2 class="business-title">bioMerieux Korea_Clinical</h2>
<div class="table-wrap">
<table>
<colgroup><col class="label"><col class="y2026"><col class="y2026"><col class="y2026"><col class="y2026"><col class="mid"><col class="dec"><col class="decPct"><col class="q4"><col class="q4"><col class="q4Pct"></colgroup>
<thead>
<tr class="top"><th rowspan="2"></th><th colspan="5">2026</th><th colspan="2">Dec</th><th colspan="3" class="q4">Q4</th></tr>
<tr class="sub"><th>Bud</th><th>Sales Projection</th><th>YTD</th><th>YTG</th><th>%</th><th>Sales Projection</th><th>%</th><th>Bud</th><th>Sales Projection</th><th>%</th></tr>
</thead>
<tbody>
<tr><td class="label">Equipment</td><td>5,336,503,218</td><td>4,531,508,996</td><td>3,893,501,200</td><td>638,007,796</td><td>85%</td><td>276,907,980</td><td>77.9%</td><td>1,098,402,610</td><td>1,216,488,716</td><td></td></tr>
<tr><td class="label">Reagent</td><td>62,832,929,439</td><td>71,035,137,514</td><td>58,042,734,950</td><td>12,992,402,564</td><td>113%</td><td>6,700,000,000</td><td>119.2%</td><td>16,373,764,561</td><td>19,492,349,248</td><td></td></tr>
<tr><td class="label">Service</td><td>1,974,642,072</td><td>2,140,311,015</td><td>1,770,974,157</td><td>369,336,858</td><td>108%</td><td>179,032,303</td><td>98.6%</td><td>488,010,141</td><td>559,348,868</td><td></td></tr>
<tr><td class="label">Surcharge</td><td></td><td>700,000</td><td>650,000</td><td>50,000</td><td></td><td></td><td></td><td>-</td><td>50,000</td><td></td></tr>
<tr class="total"><td class="label">Total</td><td>70,144,074,729</td><td>77,707,657,525</td><td>63,707,860,307</td><td>13,999,797,218</td><td>110.8%</td><td>7,155,940,283</td><td>116.2%</td><td>17,960,177,312</td><td>21,268,236,832</td><td>118%</td></tr>
</tbody>
</table>
</div>

<div class="table-wrap">
<table style="margin-top:-1px">
<colgroup><col class="label"><col class="y2026"><col class="y2026"><col class="y2026"><col class="y2026"><col class="mid"><col class="dec"><col class="decPct"><col class="q4"><col class="q4"><col class="q4Pct"></colgroup>
<tbody>
<tr class="gap"><td></td><td></td><td></td><td>90.8%</td><td></td><td></td><td>141,415,517,832</td><td>110.2%</td><td></td><td></td><td></td></tr>
</tbody>
</table>
</div>

<h2 class="business-title">bioMerieux Korea_Industrial</h2>
<div class="table-wrap">
<table>
<colgroup><col class="label"><col class="y2026"><col class="y2026"><col class="y2026"><col class="y2026"><col class="mid"><col class="dec"><col class="decPct"><col class="q4"><col class="q4"><col class="q4Pct"></colgroup>
<thead>
<tr class="top"><th rowspan="2"></th><th colspan="5">2026</th><th colspan="2">Dec</th><th colspan="3" class="q4">Q4</th></tr>
<tr class="sub"><th>Bud</th><th>Sales Projection</th><th>YTD</th><th>YTG</th><th>%</th><th>Sales Projection</th><th>%</th><th>Bud</th><th>Sales Projection</th><th>%</th></tr>
</thead>
<tbody>
<tr><td class="label">Equipment</td><td>3,789,988,230</td><td>2,643,538,630</td><td>2,115,195,337</td><td>1,674,792,893</td><td>69.8%</td><td>528,343,293</td><td>92.1%</td><td>971,931,818</td><td>1,084,841,367</td><td>111.6%</td></tr>
<tr><td class="label">Reagent</td><td>17,114,917,844</td><td>15,283,114,153</td><td>13,279,405,884</td><td>3,835,511,960</td><td>89.3%</td><td>2,003,708,269</td><td>128.1%</td><td>4,873,301,155</td><td>4,652,130,401</td><td>95.5%</td></tr>
<tr><td class="label">Service</td><td>999,386,237</td><td>1,192,605,485</td><td>1,106,227,992</td><td class="negative">-106,841,755</td><td>119.3%</td><td>86,377,493</td><td>83.5%</td><td>232,720,646</td><td>422,938,222</td><td>181.7%</td></tr>
<tr><td class="label">Surcharge</td><td></td><td>50,000</td><td>50,000</td><td></td><td></td><td></td><td></td><td></td><td>-</td><td></td></tr>
<tr class="total"><td class="label">Total</td><td>21,904,292,311</td><td>19,119,308,268</td><td>16,500,879,213</td><td>5,403,463,098</td><td>87.3%</td><td>2,618,429,055</td><td>116.8%</td><td>6,077,953,619</td><td>6,159,909,990</td><td>101.3%</td></tr>
</tbody>
</table>
</div>

<div class="table-wrap">
<table style="margin-top:-1px">
<colgroup><col class="label"><col class="y2026"><col class="y2026"><col class="y2026"><col class="y2026"><col class="mid"><col class="dec"><col class="decPct"><col class="q4"><col class="q4"><col class="q4Pct"></colgroup>
<tbody>
<tr class="blue"><td>LBE</td><td>Sales Projection</td><td>GAP(LBE-FCST)</td><td>%</td><td></td><td></td><td>19,119,308,268</td><td>87.3%</td><td>21,904,292,311</td><td>19,119,308,268</td><td>87.3%</td></tr>
<tr class="gap"><td></td><td>19,319,585,818</td><td>19,119,308,268</td><td>200,277,550</td><td>87.3%</td><td colspan="6"></td></tr>
</tbody>
</table>
</div>

</main>
</body>
</html>
'@

[IO.File]::WriteAllText($output, $html, [Text.UTF8Encoding]::new($false))
Write-Output $output
