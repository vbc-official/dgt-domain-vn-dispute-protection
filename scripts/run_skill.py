#!/usr/bin/env python3
"""Python runner and input validator for dgt-domain-vn-dispute-protection."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "094",
  "slug": "dgt-domain-vn-dispute-protection",
  "title": "Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn",
  "description": "Hướng dẫn quản trị vòng đời tên miền quốc gia .vn (đăng ký, cập nhật thông tin chủ thể, thông báo sử dụng tên miền quốc tế), phòng ngừa mất tên miền và xử lý tranh chấp tên miền trùng nhãn hiệu theo quy định của VNNIC.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Danh sách tài sản tên miền",
      "detail": "Toàn bộ tên miền .vn và tên miền quốc tế đang dùng cho website, email, API, kèm nhà đăng ký (Registrar) và ngày hết hạn."
    },
    {
      "field": "Hồ sơ chủ thể hiện tại",
      "detail": "Thông tin chủ thể trên WHOIS/VNNIC (tên tổ chức/cá nhân, CCCD/ĐKKD, email quản trị)."
    },
    {
      "field": "Văn bằng bảo hộ SHTT (nếu tranh chấp)",
      "detail": "Giấy chứng nhận đăng ký nhãn hiệu tại Việt Nam, tên thương mại hoặc chứng cứ sử dụng thương hiệu rộng rãi."
    },
    {
      "field": "Chứng cứ hành vi xấu (nếu có)",
      "detail": "Ảnh chụp website đối thủ chào bán tên miền giá cao, giả mạo thương hiệu hoặc gây nhầm lẫn cho khách hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm kê và chuẩn hóa chủ thể đứng tên tên miền",
      "actions": [
        "Tra cứu toàn bộ tên miền công ty đang dùng; nếu tên miền .vn đang đứng tên cá nhân nhân viên cũ hoặc agency, thực hiện thủ tục chuyển nhượng/đổi chủ thể về pháp nhân công ty ngay.",
        "Khóa chuyển đổi tên miền (Registrar Lock) và bảo mật 2 lớp cho tài khoản quản trị DNS."
      ]
    },
    {
      "stepTitle": "Thực hiện thông báo sử dụng tên miền quốc tế (nếu dùng .com/.net...)",
      "actions": [
        "Kê khai thông tin chủ thể sử dụng tên miền quốc tế tại cổng thongbaotenmien.vn đối với các tên miền hoạt động tại Việt Nam.",
        "Cập nhật kịp thời khi thay đổi địa chỉ, người liên hệ hoặc ngừng sử dụng tên miền."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế phòng vệ thương hiệu tên miền",
      "actions": [
        "Đăng ký bao vây các đuôi tên miền .vn và .com.vn cho nhãn hiệu chính để ngăn chặn đầu cơ.",
        "Thiết lập cảnh báo gia hạn tự động tối thiểu 60 ngày trước ngày hết hạn (lưu ý thời gian chờ xử lý gia hạn của .vn)."
      ]
    },
    {
      "stepTitle": "Thu thập chứng cứ và chọn kênh xử lý tranh chấp tên miền .vn",
      "actions": [
        "Lập vi bằng nội dung website vi phạm, chứng minh 3 yếu tố: (1) Tên miền trùng/tương tự gây nhầm lẫn nhãn hiệu, (2) Bị đơn không có quyền/lợi ích hợp pháp, (3) Bị đơn đăng ký/sử dụng với dụng ý xấu.",
        "Chọn 1 trong 3 phương thức giải quyết tranh chấp theo luật định: Thương lượng hòa giải, Trọng tài thương mại, hoặc Khởi kiện tại Tòa án nhân dân."
      ]
    },
    {
      "stepTitle": "Thi hành kết quả thu hồi hoặc chuyển giao quyền sử dụng tên miền",
      "actions": [
        "Nộp bản án/quyết định có hiệu lực pháp luật hoặc biên bản hòa giải thành tới VNNIC/Nhà đăng ký để thu hồi và ưu tiên đăng ký lại tên miền.",
        "Hoàn tất thủ tục đăng ký tên miền về pháp nhân doanh nghiệp trong thời hạn ưu tiên."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 3 điều kiện thắng tranh chấp tên miền: Trùng/tương tự gây nhầm lẫn + Không có quyền lợi hợp pháp + Có dụng ý xấu (Bad Faith).",
    "Quy tắc chủ thể: Tên miền doanh nghiệp phải do chính pháp nhân doanh nghiệp đứng tên chủ thể, tuyệt đối không để cá nhân đứng tên hộ.",
    "Mốc vòng đời tên miền .vn: Khi hết hạn, tên miền có thời gian gia hạn ân hạn ngắn trước khi bị tạm ngừng và thu hồi về kho tự do."
  ],
  "pitfalls": [
    "Để nhân viên IT hoặc đơn vị làm web đứng tên chủ thể tên miền .vn; khi nghỉ việc hoặc mâu thuẫn hợp đồng sẽ mất quyền kiểm soát tên miền.",
    "Quên gia hạn tên miền .vn làm gián đoạn toàn bộ email công ty, website và mất luôn Tích xanh/Tích đỏ Bộ Công Thương.",
    "Dùng tên miền quốc tế (.com, .ai, .io) kinh doanh tại Việt Nam nhưng bỏ qua thủ tục thông báo trên thongbaotenmien.vn."
  ],
  "checklist": [
    "Bảng kiểm kê tài sản tên miền (Domain Inventory) kèm thông tin chủ thể, Registrar và lịch gia hạn.",
    "Hồ sơ chuyển đổi chủ thể tên miền .vn về pháp nhân doanh nghiệp (nếu đang đứng tên cá nhân).",
    "Biên nhận hoàn thành thông báo tên miền quốc tế trên thongbaotenmien.vn.",
    "Hồ sơ thu thập chứng cứ và đơn đề nghị giải quyết tranh chấp tên miền (khi phát sinh vi phạm)."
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
