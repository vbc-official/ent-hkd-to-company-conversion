# Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Kho độc lập:** `vbc-official/ent-hkd-to-company-conversion` | **Giấy phép:** MIT

Hướng dẫn quy trình chuyển đổi Hộ kinh doanh thành doanh nghiệp (TNHH hoặc Cổ phần), xử lý chấm dứt mã số thuế HKD, kế thừa quyền nghĩa vụ và tận dụng gói ưu đãi thuế, lệ phí theo Nghị quyết 198/2025/QH15.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hộ kinh doanh có quy mô lớn hoặc doanh thu vượt ngưỡng cần chuyển đổi lên loại hình doanh nghiệp để xuất hóa đơn GTGT khấu trừ và mở rộng quy mô.
- Chủ hộ kinh doanh muốn tận dụng chính sách miễn thuế thu nhập doanh nghiệp trong những năm đầu và miễn lệ phí môn bài theo Nghị quyết 198/2025/QH15.
- Cần hướng dẫn đồng bộ giữa thủ tục đăng ký doanh nghiệp tại Sở Tài chính và thủ tục chấm dứt HKD tại UBND cấp huyện/Thuế.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ent-hkd-to-company-conversion` để thực hiện: Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Chuyển đổi Hộ kinh doanh lên Doanh nghiệp (ưu đãi NQ 198/2025)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị quyết số 198/2025/QH15 của Quốc hội về một số cơ chế, chính sách đặc biệt phát triển kinh tế tư nhân (miễn thuế TNDN cho DNNVV thành lập mới từ HKD, bãi bỏ thuế khoán, hỗ trợ kế toán số).
- Luật Doanh nghiệp số 59/2020/QH14 và Luật Hỗ trợ doanh nghiệp nhỏ và vừa số 04/2017/QH14.
- Nghị định hướng dẫn về đăng ký doanh nghiệp hiện hành (quy trình đăng ký thành lập doanh nghiệp trên cơ sở chuyển đổi từ Hộ kinh doanh).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hồ sơ Hộ kinh doanh hiện tại** | Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh, mã số thuế HKD và tình trạng nghĩa vụ thuế tại Chi cục Thuế. |
| **Loại hình doanh nghiệp đích** | Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2TV trở lên hoặc Công ty Cổ phần (nếu thêm thành viên/cổ đông). |
| **Danh sách thành viên/cổ đông** | CCCD của chủ hộ và các bên cùng góp vốn mới (nếu có), dự kiến vốn điều lệ và trụ sở. |
| **Tình trạng tài sản & lao động** | Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp đồng thuê mặt bằng và lao động cần kế thừa. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Hồ sơ Hộ kinh doanh hiện tại": "<Bản chính Giấy chứng nhận đăng ký Hộ kinh doanh,>",
  "Loại hình doanh nghiệp đích": "<Công ty TNHH 1TV (nếu giữ nguyên chủ hộ), TNHH 2>",
  "Danh sách thành viên/cổ đông": "<CCCD của chủ hộ và các bên cùng góp vốn mới (nếu>",
  "Tình trạng tài sản & lao động": "<Danh mục hàng tồn kho, hóa đơn chưa sử dụng, hợp>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Rà soát nghĩa vụ thuế và tài sản của Hộ kinh doanh
  - Kiểm tra tình trạng hoàn thành nghĩa vụ thuế, hóa đơn chứng từ của Hộ kinh doanh trước khi chuyển đổi.
  - Lựa chọn loại hình doanh nghiệp phù hợp và xác định chủ sở hữu/thành viên góp vốn.

### Bước 2: Chuẩn bị hồ sơ chuyển đổi HKD lên Doanh nghiệp
  - Chuẩn bị bộ hồ sơ thành lập doanh nghiệp tương ứng với loại hình (TNHH 1TV/2TV hoặc Cổ phần).
  - Đính kèm bản sao Giấy chứng nhận đăng ký Hộ kinh doanh và bản sao Giấy chứng nhận đăng ký thuế (nếu tách rời) theo quy định chuyển đổi.

### Bước 3: Nộp hồ sơ và nhận Giấy chứng nhận ĐKDN mới
  - Nộp hồ sơ trực tuyến tại Phòng Đăng ký kinh doanh nơi doanh nghiệp đặt trụ sở.
  - Nhận Giấy chứng nhận ĐKDN; Phòng ĐKKD thông báo cho cơ quan đăng ký kinh doanh cấp dưới để thực hiện chấm dứt hoạt động HKD.

### Bước 4: Hoàn tất chấm dứt HKD và chuyển tiếp kế toán, hóa đơn
  - Thực hiện thủ tục hủy hóa đơn điện tử cũ của HKD (nếu có) và nộp hồ sơ quyết toán/chấm dứt hiệu lực mã số thuế HKD với cơ quan thuế.
  - Đăng ký sử dụng hóa đơn điện tử, phần mềm kế toán cho doanh nghiệp mới thành lập.

### Bước 5: Áp dụng ưu đãi thuế và hỗ trợ theo Nghị quyết 198/2025/QH15
  - Kiểm tra điều kiện miễn thuế thu nhập doanh nghiệp (trong 03 năm đầu kể từ ngày cấp Giấy chứng nhận ĐKDN lần đầu cho DNNVV theo quy định hiện hành) và miễn lệ phí môn bài.
  - Khai thác các gói hỗ trợ miễn phí nền tảng số, phần mềm kế toán dùng chung và tư vấn pháp lý dành cho doanh nghiệp chuyển đổi từ HKD.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc kế thừa: Doanh nghiệp chuyển đổi kế thừa toàn bộ quyền và lợi ích hợp pháp, chịu trách nhiệm về các khoản nợ (kể cả nợ thuế), hợp đồng lao động và các nghĩa vụ khác của Hộ kinh doanh.
- Điều kiện hưởng ưu đãi miễn thuế TNDN theo NQ 198/2025/QH15: Doanh nghiệp nhỏ và vừa đăng ký kinh doanh lần đầu (bao gồm trường hợp chuyển đổi từ HKD đáp ứng điều kiện pháp luật) không thuộc diện chia, tách, sáp nhập, hợp nhất từ doanh nghiệp đã có.
- Kể từ ngày doanh nghiệp được cấp Giấy chứng nhận ĐKDN, Hộ kinh doanh chấm dứt hoạt động.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chưa xử lý dứt điểm nợ thuế khoán hoặc chưa chốt hóa đơn của Hộ kinh doanh dẫn đến vướng mắc khi mở mã số thuế doanh nghiệp mới.
- [!] Nhầm lẫn hàng tồn kho của HKD tự động thành chi phí hợp lệ của công ty mới mà không lập biên bản bàn giao/chuyển giao tài sản hợp lệ.
- [!] Không tách bạch tài khoản ngân hàng cá nhân của chủ hộ và tài khoản công ty mới sau khi chuyển đổi.

### Checklist đầu ra bắt buộc
- [ ] Bộ hồ sơ đăng ký thành lập doanh nghiệp chuyển đổi từ Hộ kinh doanh.
- [ ] Biên bản bàn giao tài sản, hàng tồn kho và lao động từ HKD sang Công ty.
- [ ] Checklist thủ tục khóa mã số thuế HKD và hủy hóa đơn cũ.
- [ ] Bảng tóm tắt điều kiện áp dụng ưu đãi thuế TNDN và lệ phí theo NQ 198/2025/QH15.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ent-hkd-to-company-conversion.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ent-hkd-to-company-conversion` (Windows) hoặc `~/.gemini/config/plugins/ent-hkd-to-company-conversion` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ent-hkd-to-company-conversion/` vào `.agents/skills/ent-hkd-to-company-conversion` hoặc `.claude/skills/ent-hkd-to-company-conversion`.

### Cấu trúc tệp trong Repository
```text
ent-hkd-to-company-conversion/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ent-hkd-to-company-conversion/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
