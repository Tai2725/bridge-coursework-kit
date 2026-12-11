# Bridge Coursework Kit

Trợ lý tiếng Việt cho sinh viên làm đồ án cầu đường và kết cấu thép. Đưa đề, ảnh mẫu, bảng tính hoặc DWG rồi mô tả việc cần làm. Skill giúp đọc bối cảnh, hỏi lại, kiểm dữ kiện, vẽ trên bản sao và rà các tờ trước khi bàn giao. Dùng Codex CLI hoặc Claude Code trên Windows, không cần AgentKit.

## Cài lần đầu trên máy sinh viên

1. Cài Git và một CLI. Đăng nhập bằng tài khoản của người dùng. [Codex CLI](https://learn.chatgpt.com/docs/developer-commands?surface=cli) · [Claude Code](https://code.claude.com/docs/en/quickstart)
2. Mở PowerShell tại thư mục chứa bài tập và chạy các lệnh sau. Bạn cũng có thể chọn **Code → Download ZIP** trên GitHub, giải nén rồi mở PowerShell trong thư mục có `setup-skills.ps1` để chạy bước cài skill.

   ```powershell
   git clone https://github.com/Tai2725/bridge-coursework-kit.git
   Set-Location bridge-coursework-kit
   .\setup-skills.ps1 -Client Codex
   ```

   Thay `Codex` bằng `Claude` hoặc `Both` nếu cần. Setup cài cả `bridge-coursework` và `mechanical-drafting-gbt`. Nếu Windows chặn script, có thể chép thủ công cả hai thư mục trong `skills/` vào `.agents/skills/` cho Codex hoặc `.claude/skills/` cho Claude Code. Mở phiên CLI mới ngay trong repo bằng `codex` hoặc `claude`. Nếu PowerShell báo chặn `codex.ps1` của bản cài npm, dùng `codex.cmd` cho cả lệnh mở phiên và các lệnh MCP.
3. Tạo thư mục `inputs`, đặt đề, ảnh mẫu và các file được phép xử lý vào đó. Giữ bản gốc riêng. Đọc đề, rà số liệu và trao đổi phương án đã dùng được ở bước này. Muốn vẽ hoặc chỉnh file thì làm thêm bước [cài AutoCAD MCP](docs/setup-autocad-mcp.md).

## Dùng hằng ngày

Trong CLI, nhắn bằng tiếng Việt, ví dụ:

> Dùng skill bridge-coursework. Đọc đề và hình mẫu trong inputs. Hình mẫu chỉ để tham khảo cách trình bày. Hỏi tui nếu thiếu thông tin quan trọng, rồi vẽ bản nháp và kiểm lại các tờ trước khi xuất DWG/PDF.

Có thể gọi tường minh bằng `$bridge-coursework` trong Codex hoặc `/bridge-coursework` trong Claude Code. Khi sửa bài, nói tên DWG và mô tả lỗi. Skill làm trên bản sao trong `output` hoặc thư mục đầu ra được cấu hình. Chỉ mở một phiên có quyền ghi vào cùng bản vẽ tại một thời điểm.

Chỉ đưa vào CLI dữ liệu bạn có quyền xử lý với dịch vụ AI. MCP chạy cục bộ vẫn có thể trả thông tin trích từ bản vẽ cho phiên AI. Tệp trong `inputs` và `output` được Git bỏ qua.

- [Ví dụ cách đặt câu hỏi](skills/bridge-coursework/examples.md)
- [Quy trình từ đề bài đến bản vẽ và vòng sửa](skills/bridge-coursework/coursework-workflow.md)
- [Kiến thức và lỗi AutoCAD thường gặp](skills/bridge-coursework/autocad-knowledge.md)
- [Kết nối MCP, kiểm thử và xử lý lỗi](docs/setup-autocad-mcp.md)

## Nguồn và phạm vi

Gói kèm `mechanical-drafting-gbt` từ [AutoCAD-skills của beiming183-cloud](https://github.com/beiming183-cloud/AutoCAD-skills/tree/da9204d1e25d12dbb92a667bcf3e95c29a4a132c), cùng [giấy phép MIT và thông báo bản quyền](skills/mechanical-drafting-gbt/LICENSE). `bridge-coursework` điều phối đồ án và dùng tài liệu upstream cho thao tác, đọc lại và kiểm tra CAD. Quy ước bản vẽ lấy từ đề và mẫu môn học. [AutoCAD-MCP](https://github.com/beiming183-cloud/AutoCAD-MCP) là bridge cài riêng. Gói này phục vụ học tập. Hồ sơ công trình thực cần kỹ sư có thẩm quyền kiểm tra phần thiết kế và phát hành.
