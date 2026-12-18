#!/usr/bin/env python3
"""Python runner and input validator for ent-hkd-to-company-conversion."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "004",
  "slug": "ent-hkd-to-company-conversion",
  "title": "Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)",
  "description": "Hướng dẫn quy trình chuyển đổi Hộ kinh doanh thành doanh nghiệp (TNHH hoặc Cổ phần), xử lý chấm dứt mã số thuế HKD, kế thừa quyền nghĩa vụ và tận dụng gói ưu đãi thuế, lệ phí theo Nghị quyết 198/2025/QH15.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hồ sơ Hộ kinh doanh hiện tại",
      "detail": "Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh, mã số thuế HKD và tình trạng nghĩa vụ thuế tại Chi cục Thuế."
    },
    {
      "field": "Loại hình doanh nghiệp đích",
      "detail": "Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2TV trở lên hoặc Công ty Cổ phần (nếu thêm thành viên/cổ đông)."
    },
    {
      "field": "Danh sách thành viên/cổ đông",
      "detail": "CCCD của chủ hộ và các bên cùng góp vốn mới (nếu có), dự kiến vốn điều lệ và trụ sở."
    },
    {
      "field": "Tình trạng tài sản & lao động",
      "detail": "Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp đồng thuê mặt bằng và lao động cần kế thừa."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Rà soát nghĩa vụ thuế và tài sản của Hộ kinh doanh",
      "actions": [
        "Kiểm tra tình trạng hoàn thành nghĩa vụ thuế, hóa đơn chứng từ của Hộ kinh doanh trước khi chuyển đổi.",
        "Lựa chọn loại hình doanh nghiệp phù hợp và xác định chủ sở hữu/thành viên góp vốn."
      ]
    },
    {
      "stepTitle": "Chuẩn bị hồ sơ chuyển đổi HKD lên Doanh nghiệp",
      "actions": [
        "Chuẩn bị bộ hồ sơ thành lập doanh nghiệp tương ứng với loại hình (TNHH 1TV/2TV hoặc Cổ phần).",
        "Đính kèm bản sao Giấy chứng nhận đăng ký Hộ kinh doanh và bản sao Giấy chứng nhận đăng ký thuế (nếu tách rời) theo quy định chuyển đổi."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ và nhận Giấy chứng nhận ĐKDN mới",
      "actions": [
        "Nộp hồ sơ trực tuyến tại Phòng Đăng ký kinh doanh nơi doanh nghiệp đặt trụ sở.",
        "Nhận Giấy chứng nhận ĐKDN; Phòng ĐKKD thông báo cho cơ quan đăng ký kinh doanh cấp dưới để thực hiện chấm dứt hoạt động HKD."
      ]
    },
    {
      "stepTitle": "Hoàn tất chấm dứt HKD và chuyển tiếp kế toán, hóa đơn",
      "actions": [
        "Thực hiện thủ tục hủy hóa đơn điện tử cũ của HKD (nếu có) và nộp hồ sơ quyết toán/chấm dứt hiệu lực mã số thuế HKD với cơ quan thuế.",
        "Đăng ký sử dụng hóa đơn điện tử, phần mềm kế toán cho doanh nghiệp mới thành lập."
      ]
    },
    {
      "stepTitle": "Áp dụng ưu đãi thuế và hỗ trợ theo Nghị quyết 198/2025/QH15",
      "actions": [
        "Kiểm tra điều kiện miễn thuế thu nhập doanh nghiệp (trong 03 năm đầu kể từ ngày cấp Giấy chứng nhận ĐKDN lần đầu cho DNNVV theo quy định hiện hành) và miễn lệ phí môn bài.",
        "Khai thác các gói hỗ trợ miễn phí nền tảng số, phần mềm kế toán dùng chung và tư vấn pháp lý dành cho doanh nghiệp chuyển đổi từ HKD."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc kế thừa: Doanh nghiệp chuyển đổi kế thừa toàn bộ quyền và lợi ích hợp pháp, chịu trách nhiệm về các khoản nợ (kể cả nợ thuế), hợp đồng lao động và các nghĩa vụ khác của Hộ kinh doanh.",
    "Điều kiện hưởng ưu đãi miễn thuế TNDN theo NQ 198/2025/QH15: Doanh nghiệp nhỏ và vừa đăng ký kinh doanh lần đầu (bao gồm trường hợp chuyển đổi từ HKD đáp ứng điều kiện pháp luật) không thuộc diện chia, tách, sáp nhập, hợp nhất từ doanh nghiệp đã có.",
    "Kể từ ngày doanh nghiệp được cấp Giấy chứng nhận ĐKDN, Hộ kinh doanh chấm dứt hoạt động."
  ],
  "pitfalls": [
    "Chưa xử lý dứt điểm nợ thuế khoán hoặc chưa chốt hóa đơn của Hộ kinh doanh dẫn đến vướng mắc khi mở mã số thuế doanh nghiệp mới.",
    "Nhầm lẫn hàng tồn kho của HKD tự động thành chi phí hợp lệ của công ty mới mà không lập biên bản bàn giao/chuyển giao tài sản hợp lệ.",
    "Không tách bạch tài khoản ngân hàng cá nhân của chủ hộ và tài khoản công ty mới sau khi chuyển đổi."
  ],
  "checklist": [
    "Bộ hồ sơ đăng ký thành lập doanh nghiệp chuyển đổi từ Hộ kinh doanh.",
    "Biên bản bàn giao tài sản, hàng tồn kho và lao động từ HKD sang Công ty.",
    "Checklist thủ tục khóa mã số thuế HKD và hủy hóa đơn cũ.",
    "Bảng tóm tắt điều kiện áp dụng ưu đãi thuế TNDN và lệ phí theo NQ 198/2025/QH15."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
