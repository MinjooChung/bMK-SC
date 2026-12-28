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
body{margin:24px;background:#fff;color:#111;font-family:"Malgun Gothic","Segoe UI",Arial,sans-serif;font-size:14px}
.report{min-width:1500px}
.report-title{font-size:20px;font-weight:800;font-style:italic;margin:0 0 8px}
.business-title{font-size:18px;font-weight:800;font-style:italic;margin:18px 0 8px}
table{width:100%;border-collapse:collapse;table-layout:fixed}
th,td{border:1px solid #6b7280;padding:7px 10px;height:38px;vertical-align:middle}
thead tr:first-child th,.subhead th{background:#233a94;color:#fff;text-align:center;font-weight:800}
.group2026{background:#233a94!important}
.groupDec{background:#233a94!important}
.groupQ4{background:#dc3bb3!important}
td:not(.label){text-align:right}
td.label{font-weight:700;text-align:left}
tbody tr.group-row td{background:#eaf2fb}
tbody tr.total-row td{background:#eaf2fb;font-weight:800}
.blue-band td{background:#233a94;color:#fff;font-weight:800;text-align:center}
.green{color:#16866a}
.negative{color:#c84a4a}
.spacer{height:10px;border:0;padding:0}
@media(max-width:900px){body{margin:10px}.report{overflow-x:auto}}
</style>
</head>
<body>
<main class="report">
<h1 class="report-title" style="color:transparent">bioMerieux Korea_Clinical</h1>
<h2 class="business-title">bioMerieux Korea_Clinical</h2>
<table>
<thead>
<tr>
<th rowspan="2" style="width:11%"></th>
<th rowspan="2" class="group2026" style="width:16%">2026</th>
<th rowspan="2" class="group2026" style="width:16%">2026</th>
<th rowspan="2" class="group2026" style="width:16%">2026</th>
<th rowspan="2" class="group2026" style="width:16%">2026</th>
<th rowspan="2" class="group2026" style="width:7%">2026</th>
<th colspan="2" class="groupDec">Dec</th>
<th colspan="3" class="groupQ4">Q4</th>
</tr>
<tr class="subhead">
<th style="width:8%">Sales Projection</th><th style="width:5%">%</th>
<th style="width:10%">Bud</th><th style="width:10%">Sales Projection</th><th style="width:5%">%</th>
</tr>
</thead>
</table>
<table style="margin-top:-1px">
<thead><tr><th style="width:11%"></th><th style="width:16%;background:#233a94;color:#fff">Bud</th><th style="width:16%;background:#233a94;color:#fff">Sales Projection</th><th style="width:16%;background:#233a94;color:#fff">YTD</th><th style="width:16%;background:#233a94;color:#fff">YTG</th><th style="width:7%;background:#233a94;color:#fff">%</th><th style="width:8%;background:#233a94;color:#fff"></th><th style="width:5%;background:#233a94;color:#fff"></th><th style="width:10%;background:#dc3bb3;color:#fff"></th><th style="width:10%;background:#dc3bb3;color:#fff"></th><th style="width:5%;background:#dc3bb3;color:#fff"></th></tr></thead>
<tbody>
<tr><td class="label">Equipment</td><td>5,336,503,218</td><td>4,531,508,996</td><td>3,893,501,200</td><td>638,007,796</td><td>85%</td><td>276,907,980</td><td>77.9%</td><td>1,098,402,610</td><td>1,216,488,716</td><td></td></tr>
<tr><td class="label">Reagent</td><td>62,832,929,439</td><td>71,035,137,514</td><td>58,042,734,950</td><td>12,992,402,564</td><td>113%</td><td>6,700,000,000</td><td>119.2%</td><td>16,373,764,561</td><td>19,492,349,248</td><td></td></tr>
<tr><td class="label">Service</td><td>1,974,642,072</td><td>2,140,311,015</td><td>1,770,974,157</td><td>369,336,858</td><td>108%</td><td>179,032,303</td><td>98.6%</td><td>488,010,141</td><td>559,348,868</td><td></td></tr>
<tr><td class="label">Surcharge</td><td></td><td>700,000</td><td>650,000</td><td>50,000</td><td></td><td></td><td></td><td>-</td><td>50,000</td><td></td></tr>
<tr class="total-row"><td class="label">Total</td><td>70,144,074,729</td><td>77,707,657,525</td><td>63,707,860,307</td><td>13,999,797,218</td><td>110.8%</td><td>7,155,940,283</td><td>116.2%</td><td>17,960,177,312</td><td>21,268,236,832</td><td>118%</td></tr>
</tbody>
</table>
<table style="margin-top:-1px">
<tbody>
<tr><td style="width:11%"></td><td style="width:16%"></td><td style="width:16%"></td><td style="width:16%;text-align:right">90.8%</td><td style="width:16%"></td><td style="width:7%"></td><td style="width:8%;text-align:right">141,415,517,832</td><td style="width:5%;text-align:right">110.2%</td><td style="width:10%"></td><td style="width:10%"></td><td style="width:5%"></td></tr>
</tbody>
</table>

<h2 class="business-title">bioMerieux Korea_Industrial</h2>
<table>
<thead>
<tr>
<th rowspan="2" style="width:11%"></th>
<th colspan="5" class="group2026" style="width:71%">2026</th>
<th colspan="2" class="groupDec">Dec</th>
<th colspan="3" class="groupQ4">Q4</th>
</tr>
<tr class="subhead">
<th style="width:16%">Bud</th><th style="width:16%">Sales Projection</th><th style="width:16%">YTD</th><th style="width:16%">YTG</th><th style="width:7%">%</th>
<th style="width:8%">Sales Projection</th><th style="width:5%">%</th>
<th style="width:10%">Bud</th><th style="width:10%">Sales Projection</th><th style="width:5%">%</th>
</tr>
</thead>
<tbody>
<tr><td class="label">Equipment</td><td>3,789,988,230</td><td>2,643,538,630</td><td>2,115,195,337</td><td>1,674,792,893</td><td>69.8%</td><td>528,343,293</td><td>92.1%</td><td>971,931,818</td><td>1,084,841,367</td><td>111.6%</td></tr>
<tr><td class="label">Reagent</td><td>17,114,917,844</td><td>15,283,114,153</td><td>13,279,405,884</td><td>3,835,511,960</td><td>89.3%</td><td>2,003,708,269</td><td>128.1%</td><td>4,873,301,155</td><td>4,652,130,401</td><td>95.5%</td></tr>
<tr><td class="label">Service</td><td>999,386,237</td><td>1,192,605,485</td><td>1,106,227,992</td><td class="negative">-106,841,755</td><td>119.3%</td><td>86,377,493</td><td>83.5%</td><td>232,720,646</td><td>422,938,222</td><td>181.7%</td></tr>
<tr><td class="label">Surcharge</td><td></td><td>50,000</td><td>50,000</td><td></td><td></td><td></td><td></td><td></td><td>-</td><td></td></tr>
<tr class="total-row"><td class="label">Total</td><td>21,904,292,311</td><td>19,119,308,268</td><td>16,500,879,213</td><td>5,403,463,098</td><td>87.3%</td><td>2,618,429,055</td><td>116.8%</td><td>6,077,953,619</td><td>6,159,909,990</td><td>101.3%</td></tr>
</tbody>
</table>
<table style="margin-top:-1px">
<tbody>
<tr class="blue-band"><td style="width:11%">LBE</td><td style="width:16%">Sales Projection</td><td style="width:16%">GAP(LBE-FCST)</td><td style="width:16%">%</td><td style="width:16%"></td><td style="width:7%"></td><td style="width:8%;text-align:right">19,119,308,268</td><td style="width:5%;text-align:right">87.3%</td><td style="width:10%;text-align:right">21,904,292,311</td><td style="width:10%;text-align:right">19,119,308,268</td><td style="width:5%;text-align:right">87.3%</td></tr>
<tr><td style="width:11%"></td><td style="width:16%;text-align:right">19,319,585,818</td><td style="width:16%;text-align:right">19,119,308,268</td><td style="width:16%;text-align:right">200,277,550</td><td style="width:16%;text-align:right">87.3%</td><td colspan="6"></td></tr>
</tbody>
</table>
</main>
</body>
</html>
'@

[IO.File]::WriteAllText($output, $html, [Text.UTF8Encoding]::new($false))
Write-Output $output
