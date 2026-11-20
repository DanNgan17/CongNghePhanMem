param(
    [string]$SqlServer = '.\SQLEXPRESS',
    [ValidatePattern('^[A-Za-z][A-Za-z0-9_]{0,63}$')][string]$Database = 'QLBanGiay',
    [switch]$SuDungDuLieuHienCo
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Data
$configPath = Join-Path $PSScriptRoot 'WebsiteGiay\WebsiteGiay\appsettings.Local.json'
$builder = New-Object System.Data.SqlClient.SqlConnectionStringBuilder
$builder['Data Source'] = $SqlServer
$builder['Initial Catalog'] = 'master'
$builder['Integrated Security'] = $true
$builder['TrustServerCertificate'] = $true
$builder['Connect Timeout'] = 10
$connection = New-Object System.Data.SqlClient.SqlConnection($builder.ConnectionString)
$transaction = $null
function Invoke-Sql([string]$Text, [hashtable]$Values = @{}, [switch]$Scalar) {
    $command=$connection.CreateCommand(); $command.CommandText=$Text; $command.CommandTimeout=120
    if($null -ne $transaction){$command.Transaction=$transaction}
    foreach($key in $Values.Keys){[void]$command.Parameters.AddWithValue('@'+$key,$Values[$key])}
    try { if($Scalar){return $command.ExecuteScalar()};[void]$command.ExecuteNonQuery() }
    finally {$command.Dispose()}
}
try {
    $connection.Open()
    $exists=Invoke-Sql 'SELECT COUNT(*) FROM sys.databases WHERE name=@name' @{name=$Database} -Scalar
    if($exists -and -not $SuDungDuLieuHienCo){throw "Database $Database da ton tai. Khong ghi de. Chi them -SuDungDuLieuHienCo neu dung dung database cua ban website nay."}
    if(-not $exists){
        Invoke-Sql "CREATE DATABASE [$Database]"
        $connection.ChangeDatabase($Database)
        Invoke-Sql 'SET QUOTED_IDENTIFIER ON; SET ANSI_NULLS ON; SET ANSI_PADDING ON; SET ANSI_WARNINGS ON; SET ARITHABORT ON; SET CONCAT_NULL_YIELDS_NULL ON; SET NUMERIC_ROUNDABORT OFF; SET XACT_ABORT ON;'
        $transaction=$connection.BeginTransaction()
        foreach($filename in @('01_CauTruc.sql','02_DuLieuMau.sql','03_DongBoWebsite.sql','04_ThuTuc.sql')){
            $raw=[IO.File]::ReadAllText((Join-Path $PSScriptRoot ('database\'+$filename)))
            foreach($batch in [regex]::Split($raw,'(?im)^\s*GO\s*(?:--[^\r\n]*)?\r?$')){
                if(-not [string]::IsNullOrWhiteSpace($batch)){Invoke-Sql $batch}
            }
        }
        $transaction.Commit()
        $transaction.Dispose()
        $transaction=$null
        Write-Host "Da tao du lieu mau: $Database."
    } else {
        $connection.ChangeDatabase($Database)
        foreach($field in @(@('SanPham','HinhAnh'),@('ChiTietGioHang','DonGia'),@('NguoiDung','SoLanMua'),@('DanhGia','MaSanPham'))){
            $present=Invoke-Sql 'SELECT COUNT(*) FROM sys.columns WHERE object_id=OBJECT_ID(@table) AND name=@column' @{table=('dbo.'+$field[0]);column=$field[1]} -Scalar
            if(-not $present){throw 'Database cu chua khop ban website da khoi phuc. Giu nguyen du lieu; dung -Database TenMoi de tao bo mau rieng.'}
        }
        Write-Host "Giu nguyen du lieu hien co: $Database."
    }
    $builder['Initial Catalog']=$Database
    @{ConnectionStrings=@{DefaultConnection=$builder.ConnectionString}} | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $configPath -Encoding UTF8
    Write-Host 'Da luu cau hinh. Chay: dotnet run --project .\WebsiteGiay\WebsiteGiay --launch-profile http'
} catch {
    if($null -ne $transaction){try{$transaction.Rollback()}catch{};$transaction.Dispose();$transaction=$null}
    throw
} finally {$connection.Dispose()}
