#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="004"
SKILL_SLUG="ent-hkd-to-company-conversion"
REPO_URL="https://github.com/vbc-official/ent-hkd-to-company-conversion.git"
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
  printf '  - %s: %s\n' "Hồ sơ Hộ kinh doanh hiện tại" "Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh, mã số thuế HKD và tình trạng nghĩa vụ thuế tại Chi cục Thuế."
  printf '  - %s: %s\n' "Loại hình doanh nghiệp đích" "Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2TV trở lên hoặc Công ty Cổ phần (nếu thêm thành viên/cổ đông)."
  printf '  - %s: %s\n' "Danh sách thành viên/cổ đông" "CCCD của chủ hộ và các bên cùng góp vốn mới (nếu có), dự kiến vốn điều lệ và trụ sở."
  printf '  - %s: %s\n' "Tình trạng tài sản & lao động" "Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp đồng thuê mặt bằng và lao động cần kế thừa."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ hồ sơ đăng ký thành lập doanh nghiệp chuyển đổi từ Hộ kinh doanh."
  printf '%s\n' "2. [ ] Biên bản bàn giao tài sản, hàng tồn kho và lao động từ HKD sang Công ty."
  printf '%s\n' "3. [ ] Checklist thủ tục khóa mã số thuế HKD và hủy hóa đơn cũ."
  printf '%s\n' "4. [ ] Bảng tóm tắt điều kiện áp dụng ưu đãi thuế TNDN và lệ phí theo NQ 198/2025/QH15."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Rà soát nghĩa vụ thuế và tài sản của Hộ kinh doanh"
  printf '   - %s\n' "Kiểm tra tình trạng hoàn thành nghĩa vụ thuế, hóa đơn chứng từ của Hộ kinh doanh trước khi chuyển đổi."
  printf '   - %s\n' "Lựa chọn loại hình doanh nghiệp phù hợp và xác định chủ sở hữu/thành viên góp vốn."
  printf '%s\n' "2. Chuẩn bị hồ sơ chuyển đổi HKD lên Doanh nghiệp"
  printf '   - %s\n' "Chuẩn bị bộ hồ sơ thành lập doanh nghiệp tương ứng với loại hình (TNHH 1TV/2TV hoặc Cổ phần)."
  printf '   - %s\n' "Đính kèm bản sao Giấy chứng nhận đăng ký Hộ kinh doanh và bản sao Giấy chứng nhận đăng ký thuế (nếu tách rời) theo quy định chuyển đổi."
  printf '%s\n' "3. Nộp hồ sơ và nhận Giấy chứng nhận ĐKDN mới"
  printf '   - %s\n' "Nộp hồ sơ trực tuyến tại Phòng Đăng ký kinh doanh nơi doanh nghiệp đặt trụ sở."
  printf '   - %s\n' "Nhận Giấy chứng nhận ĐKDN; Phòng ĐKKD thông báo cho cơ quan đăng ký kinh doanh cấp dưới để thực hiện chấm dứt hoạt động HKD."
  printf '%s\n' "4. Hoàn tất chấm dứt HKD và chuyển tiếp kế toán, hóa đơn"
  printf '   - %s\n' "Thực hiện thủ tục hủy hóa đơn điện tử cũ của HKD (nếu có) và nộp hồ sơ quyết toán/chấm dứt hiệu lực mã số thuế HKD với cơ quan thuế."
  printf '   - %s\n' "Đăng ký sử dụng hóa đơn điện tử, phần mềm kế toán cho doanh nghiệp mới thành lập."
  printf '%s\n' "5. Áp dụng ưu đãi thuế và hỗ trợ theo Nghị quyết 198/2025/QH15"
  printf '   - %s\n' "Kiểm tra điều kiện miễn thuế thu nhập doanh nghiệp (trong 03 năm đầu kể từ ngày cấp Giấy chứng nhận ĐKDN lần đầu cho DNNVV theo quy định hiện hành) và miễn lệ phí môn bài."
  printf '   - %s\n' "Khai thác các gói hỗ trợ miễn phí nền tảng số, phần mềm kế toán dùng chung và tư vấn pháp lý dành cho doanh nghiệp chuyển đổi từ HKD."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc kế thừa: Doanh nghiệp chuyển đổi kế thừa toàn bộ quyền và lợi ích hợp pháp, chịu trách nhiệm về các khoản nợ (kể cả nợ thuế), hợp đồng lao động và các nghĩa vụ khác của Hộ kinh doanh."
  printf '  * %s\n' "Điều kiện hưởng ưu đãi miễn thuế TNDN theo NQ 198/2025/QH15: Doanh nghiệp nhỏ và vừa đăng ký kinh doanh lần đầu (bao gồm trường hợp chuyển đổi từ HKD đáp ứng điều kiện pháp luật) không thuộc diện chia, tách, sáp nhập, hợp nhất từ doanh nghiệp đã có."
  printf '  * %s\n' "Kể từ ngày doanh nghiệp được cấp Giấy chứng nhận ĐKDN, Hộ kinh doanh chấm dứt hoạt động."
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
