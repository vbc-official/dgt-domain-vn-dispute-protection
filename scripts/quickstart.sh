#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="094"
SKILL_SLUG="dgt-domain-vn-dispute-protection"
REPO_URL="https://github.com/vbc-official/dgt-domain-vn-dispute-protection.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Danh sách tài sản tên miền" "Toàn bộ tên miền .vn và tên miền quốc tế đang dùng cho website, email, API, kèm nhà đăng ký (Registrar) và ngày hết hạn."
  printf '  - %s: %s\n' "Hồ sơ chủ thể hiện tại" "Thông tin chủ thể trên WHOIS/VNNIC (tên tổ chức/cá nhân, CCCD/ĐKKD, email quản trị)."
  printf '  - %s: %s\n' "Văn bằng bảo hộ SHTT (nếu tranh chấp)" "Giấy chứng nhận đăng ký nhãn hiệu tại Việt Nam, tên thương mại hoặc chứng cứ sử dụng thương hiệu rộng rãi."
  printf '  - %s: %s\n' "Chứng cứ hành vi xấu (nếu có)" "Ảnh chụp website đối thủ chào bán tên miền giá cao, giả mạo thương hiệu hoặc gây nhầm lẫn cho khách hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng kiểm kê tài sản tên miền (Domain Inventory) kèm thông tin chủ thể, Registrar và lịch gia hạn."
  printf '%s\n' "2. [ ] Hồ sơ chuyển đổi chủ thể tên miền .vn về pháp nhân doanh nghiệp (nếu đang đứng tên cá nhân)."
  printf '%s\n' "3. [ ] Biên nhận hoàn thành thông báo tên miền quốc tế trên thongbaotenmien.vn."
  printf '%s\n' "4. [ ] Hồ sơ thu thập chứng cứ và đơn đề nghị giải quyết tranh chấp tên miền (khi phát sinh vi phạm)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm kê và chuẩn hóa chủ thể đứng tên tên miền"
  printf '   - %s\n' "Tra cứu toàn bộ tên miền công ty đang dùng; nếu tên miền .vn đang đứng tên cá nhân nhân viên cũ hoặc agency, thực hiện thủ tục chuyển nhượng/đổi chủ thể về pháp nhân công ty ngay."
  printf '   - %s\n' "Khóa chuyển đổi tên miền (Registrar Lock) và bảo mật 2 lớp cho tài khoản quản trị DNS."
  printf '%s\n' "2. Thực hiện thông báo sử dụng tên miền quốc tế (nếu dùng .com/.net...)"
  printf '   - %s\n' "Kê khai thông tin chủ thể sử dụng tên miền quốc tế tại cổng thongbaotenmien.vn đối với các tên miền hoạt động tại Việt Nam."
  printf '   - %s\n' "Cập nhật kịp thời khi thay đổi địa chỉ, người liên hệ hoặc ngừng sử dụng tên miền."
  printf '%s\n' "3. Thiết lập cơ chế phòng vệ thương hiệu tên miền"
  printf '   - %s\n' "Đăng ký bao vây các đuôi tên miền .vn và .com.vn cho nhãn hiệu chính để ngăn chặn đầu cơ."
  printf '   - %s\n' "Thiết lập cảnh báo gia hạn tự động tối thiểu 60 ngày trước ngày hết hạn (lưu ý thời gian chờ xử lý gia hạn của .vn)."
  printf '%s\n' "4. Thu thập chứng cứ và chọn kênh xử lý tranh chấp tên miền .vn"
  printf '   - %s\n' "Lập vi bằng nội dung website vi phạm, chứng minh 3 yếu tố: (1) Tên miền trùng/tương tự gây nhầm lẫn nhãn hiệu, (2) Bị đơn không có quyền/lợi ích hợp pháp, (3) Bị đơn đăng ký/sử dụng với dụng ý xấu."
  printf '   - %s\n' "Chọn 1 trong 3 phương thức giải quyết tranh chấp theo luật định: Thương lượng hòa giải, Trọng tài thương mại, hoặc Khởi kiện tại Tòa án nhân dân."
  printf '%s\n' "5. Thi hành kết quả thu hồi hoặc chuyển giao quyền sử dụng tên miền"
  printf '   - %s\n' "Nộp bản án/quyết định có hiệu lực pháp luật hoặc biên bản hòa giải thành tới VNNIC/Nhà đăng ký để thu hồi và ưu tiên đăng ký lại tên miền."
  printf '   - %s\n' "Hoàn tất thủ tục đăng ký tên miền về pháp nhân doanh nghiệp trong thời hạn ưu tiên."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 3 điều kiện thắng tranh chấp tên miền: Trùng/tương tự gây nhầm lẫn + Không có quyền lợi hợp pháp + Có dụng ý xấu (Bad Faith)."
  printf '  * %s\n' "Quy tắc chủ thể: Tên miền doanh nghiệp phải do chính pháp nhân doanh nghiệp đứng tên chủ thể, tuyệt đối không để cá nhân đứng tên hộ."
  printf '  * %s\n' "Mốc vòng đời tên miền .vn: Khi hết hạn, tên miền có thời gian gia hạn ân hạn ngắn trước khi bị tạm ngừng và thu hồi về kho tự do."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
