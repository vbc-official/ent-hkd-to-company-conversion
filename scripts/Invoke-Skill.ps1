<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-hkd-to-company-conversion.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-hkd-to-company-conversion'
)

$ErrorActionPreference = 'Stop'
$SkillId = '004'
$SkillSlug = 'ent-hkd-to-company-conversion'
$RepoUrl = 'https://github.com/vbc-official/ent-hkd-to-company-conversion.git'

$RequiredInputs = @(
    @{ Field = 'Hồ sơ Hộ kinh doanh hiện tại'; Detail = 'Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh, mã số thuế HKD và tình trạng nghĩa vụ thuế tại Chi cục Thuế.' },
    @{ Field = 'Loại hình doanh nghiệp đích'; Detail = 'Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2TV trở lên hoặc Công ty Cổ phần (nếu thêm thành viên/cổ đông).' },
    @{ Field = 'Danh sách thành viên/cổ đông'; Detail = 'CCCD của chủ hộ và các bên cùng góp vốn mới (nếu có), dự kiến vốn điều lệ và trụ sở.' },
    @{ Field = 'Tình trạng tài sản & lao động'; Detail = 'Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp đồng thuê mặt bằng và lao động cần kế thừa.' }
)
$Checklist = @(
    'Bộ hồ sơ đăng ký thành lập doanh nghiệp chuyển đổi từ Hộ kinh doanh.',
    'Biên bản bàn giao tài sản, hàng tồn kho và lao động từ HKD sang Công ty.',
    'Checklist thủ tục khóa mã số thuế HKD và hủy hóa đơn cũ.',
    'Bảng tóm tắt điều kiện áp dụng ưu đãi thuế TNDN và lệ phí theo NQ 198/2025/QH15.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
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
