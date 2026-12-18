# Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn

> **Nhóm chuyên môn:** TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân | **Kho độc lập:** `vbc-official/dgt-domain-vn-dispute-protection` | **Giấy phép:** MIT

Hướng dẫn quản trị vòng đời tên miền quốc gia .vn (đăng ký, cập nhật thông tin chủ thể, thông báo sử dụng tên miền quốc tế), phòng ngừa mất tên miền và xử lý tranh chấp tên miền trùng nhãn hiệu theo quy định của VNNIC.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp cần rà soát chủ thể đứng tên tên miền .vn (tránh trường hợp nhân viên IT hoặc agency đứng tên cá nhân hộ công ty).
- Sử dụng tên miền quốc tế (.com, .net, .io...) tại Việt Nam cần làm thủ tục thông báo sử dụng tên miền quốc tế trên hệ thống thongbaotenmien.vn.
- Phát hiện bên thứ ba đăng ký tên miền .vn trùng hoặc tương tự gây nhầm lẫn với nhãn hiệu đã bảo hộ của doanh nghiệp (Cybersquatting).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `dgt-domain-vn-dispute-protection` để thực hiện: Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quản lý chủ thể và xử lý tranh chấp tên miền quốc gia .vn."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Viễn thông và Nghị định quản lý tài nguyên Internet (quy định về đăng ký, sử dụng, thu hồi và giải quyết tranh chấp tên miền quốc gia .vn).
- Thông tư hướng dẫn quản lý và sử dụng tài nguyên Internet của Bộ quản lý chuyên ngành / VNNIC.
- Luật Sở hữu trí tuệ - hành vi cạnh tranh không lành mạnh liên quan đến đăng ký, chiếm giữ tên miền trùng nhãn hiệu.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh sách tài sản tên miền** | Toàn bộ tên miền .vn và tên miền quốc tế đang dùng cho website, email, API, kèm nhà đăng ký (Registrar) và ngày hết hạn. |
| **Hồ sơ chủ thể hiện tại** | Thông tin chủ thể trên WHOIS/VNNIC (tên tổ chức/cá nhân, CCCD/ĐKKD, email quản trị). |
| **Văn bằng bảo hộ SHTT (nếu tranh chấp)** | Giấy chứng nhận đăng ký nhãn hiệu tại Việt Nam, tên thương mại hoặc chứng cứ sử dụng thương hiệu rộng rãi. |
| **Chứng cứ hành vi xấu (nếu có)** | Ảnh chụp website đối thủ chào bán tên miền giá cao, giả mạo thương hiệu hoặc gây nhầm lẫn cho khách hàng. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Danh sách tài sản tên miền": "<Toàn bộ tên miền .vn và tên miền quốc tế đang dù>",
  "Hồ sơ chủ thể hiện tại": "<Thông tin chủ thể trên WHOIS/VNNIC (tên tổ chức/>",
  "Văn bằng bảo hộ SHTT (nếu tranh chấp)": "<Giấy chứng nhận đăng ký nhãn hiệu tại Việt Nam, >",
  "Chứng cứ hành vi xấu (nếu có)": "<Ảnh chụp website đối thủ chào bán tên miền giá c>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm kê và chuẩn hóa chủ thể đứng tên tên miền
  - Tra cứu toàn bộ tên miền công ty đang dùng; nếu tên miền .vn đang đứng tên cá nhân nhân viên cũ hoặc agency, thực hiện thủ tục chuyển nhượng/đổi chủ thể về pháp nhân công ty ngay.
  - Khóa chuyển đổi tên miền (Registrar Lock) và bảo mật 2 lớp cho tài khoản quản trị DNS.

### Bước 2: Thực hiện thông báo sử dụng tên miền quốc tế (nếu dùng .com/.net...)
  - Kê khai thông tin chủ thể sử dụng tên miền quốc tế tại cổng thongbaotenmien.vn đối với các tên miền hoạt động tại Việt Nam.
  - Cập nhật kịp thời khi thay đổi địa chỉ, người liên hệ hoặc ngừng sử dụng tên miền.

### Bước 3: Thiết lập cơ chế phòng vệ thương hiệu tên miền
  - Đăng ký bao vây các đuôi tên miền .vn và .com.vn cho nhãn hiệu chính để ngăn chặn đầu cơ.
  - Thiết lập cảnh báo gia hạn tự động tối thiểu 60 ngày trước ngày hết hạn (lưu ý thời gian chờ xử lý gia hạn của .vn).

### Bước 4: Thu thập chứng cứ và chọn kênh xử lý tranh chấp tên miền .vn
  - Lập vi bằng nội dung website vi phạm, chứng minh 3 yếu tố: (1) Tên miền trùng/tương tự gây nhầm lẫn nhãn hiệu, (2) Bị đơn không có quyền/lợi ích hợp pháp, (3) Bị đơn đăng ký/sử dụng với dụng ý xấu.
  - Chọn 1 trong 3 phương thức giải quyết tranh chấp theo luật định: Thương lượng hòa giải, Trọng tài thương mại, hoặc Khởi kiện tại Tòa án nhân dân.

### Bước 5: Thi hành kết quả thu hồi hoặc chuyển giao quyền sử dụng tên miền
  - Nộp bản án/quyết định có hiệu lực pháp luật hoặc biên bản hòa giải thành tới VNNIC/Nhà đăng ký để thu hồi và ưu tiên đăng ký lại tên miền.
  - Hoàn tất thủ tục đăng ký tên miền về pháp nhân doanh nghiệp trong thời hạn ưu tiên.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 3 điều kiện thắng tranh chấp tên miền: Trùng/tương tự gây nhầm lẫn + Không có quyền lợi hợp pháp + Có dụng ý xấu (Bad Faith).
- Quy tắc chủ thể: Tên miền doanh nghiệp phải do chính pháp nhân doanh nghiệp đứng tên chủ thể, tuyệt đối không để cá nhân đứng tên hộ.
- Mốc vòng đời tên miền .vn: Khi hết hạn, tên miền có thời gian gia hạn ân hạn ngắn trước khi bị tạm ngừng và thu hồi về kho tự do.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Để nhân viên IT hoặc đơn vị làm web đứng tên chủ thể tên miền .vn; khi nghỉ việc hoặc mâu thuẫn hợp đồng sẽ mất quyền kiểm soát tên miền.
- [!] Quên gia hạn tên miền .vn làm gián đoạn toàn bộ email công ty, website và mất luôn Tích xanh/Tích đỏ Bộ Công Thương.
- [!] Dùng tên miền quốc tế (.com, .ai, .io) kinh doanh tại Việt Nam nhưng bỏ qua thủ tục thông báo trên thongbaotenmien.vn.

### Checklist đầu ra bắt buộc
- [ ] Bảng kiểm kê tài sản tên miền (Domain Inventory) kèm thông tin chủ thể, Registrar và lịch gia hạn.
- [ ] Hồ sơ chuyển đổi chủ thể tên miền .vn về pháp nhân doanh nghiệp (nếu đang đứng tên cá nhân).
- [ ] Biên nhận hoàn thành thông báo tên miền quốc tế trên thongbaotenmien.vn.
- [ ] Hồ sơ thu thập chứng cứ và đơn đề nghị giải quyết tranh chấp tên miền (khi phát sinh vi phạm).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/dgt-domain-vn-dispute-protection.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\dgt-domain-vn-dispute-protection` (Windows) hoặc `~/.gemini/config/plugins/dgt-domain-vn-dispute-protection` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/dgt-domain-vn-dispute-protection/` vào `.agents/skills/dgt-domain-vn-dispute-protection` hoặc `.claude/skills/dgt-domain-vn-dispute-protection`.

### Cấu trúc tệp trong Repository
```text
dgt-domain-vn-dispute-protection/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/dgt-domain-vn-dispute-protection/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
