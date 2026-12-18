<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-domain-vn-dispute-protection.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-domain-vn-dispute-protection'
)

$ErrorActionPreference = 'Stop'
$SkillId = '094'
$SkillSlug = 'dgt-domain-vn-dispute-protection'
$RepoUrl = 'https://github.com/vbc-official/dgt-domain-vn-dispute-protection.git'

$RequiredInputs = @(
    @{ Field = 'Danh sách tài sản tên miền'; Detail = 'Toàn bộ tên miền .vn và tên miền quốc tế đang dùng cho website, email, API, kèm nhà đăng ký (Registrar) và ngày hết hạn.' },
    @{ Field = 'Hồ sơ chủ thể hiện tại'; Detail = 'Thông tin chủ thể trên WHOIS/VNNIC (tên tổ chức/cá nhân, CCCD/ĐKKD, email quản trị).' },
    @{ Field = 'Văn bằng bảo hộ SHTT (nếu tranh chấp)'; Detail = 'Giấy chứng nhận đăng ký nhãn hiệu tại Việt Nam, tên thương mại hoặc chứng cứ sử dụng thương hiệu rộng rãi.' },
    @{ Field = 'Chứng cứ hành vi xấu (nếu có)'; Detail = 'Ảnh chụp website đối thủ chào bán tên miền giá cao, giả mạo thương hiệu hoặc gây nhầm lẫn cho khách hàng.' }
)
$Checklist = @(
    'Bảng kiểm kê tài sản tên miền (Domain Inventory) kèm thông tin chủ thể, Registrar và lịch gia hạn.',
    'Hồ sơ chuyển đổi chủ thể tên miền .vn về pháp nhân doanh nghiệp (nếu đang đứng tên cá nhân).',
    'Biên nhận hoàn thành thông báo tên miền quốc tế trên thongbaotenmien.vn.',
    'Hồ sơ thu thập chứng cứ và đơn đề nghị giải quyết tranh chấp tên miền (khi phát sinh vi phạm).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
