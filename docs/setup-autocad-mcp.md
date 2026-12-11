# Kết nối AutoCAD MCP trên Windows

Đọc [hướng dẫn dùng](../README.md) và cài skill trước. Dùng một backend cho mỗi lần kiểm thử. Thử DXF để xác nhận kết nối trước khi mở bản vẽ thật.

## 1. Chuẩn bị bridge

Cài [uv](https://docs.astral.sh/uv/getting-started/installation/) và dùng Python Windows. Từ thư mục gốc của kit chạy trong cùng cửa sổ PowerShell:

```powershell
git clone https://github.com/beiming183-cloud/AutoCAD-MCP.git ..\AutoCAD-MCP
$bridge = (Resolve-Path ..\AutoCAD-MCP).Path
git -C $bridge rev-parse HEAD
Push-Location $bridge
try { uv sync --locked } finally { Pop-Location }
$python = Join-Path $bridge '.venv\Scripts\python.exe'
$src = Join-Path $bridge 'src'
$output = Join-Path (Get-Location).Path 'output'
New-Item -ItemType Directory -Force -Path $output | Out-Null
Test-Path -LiteralPath $python
```

Ghi lại SHA đã kiểm thử. Nếu cài lại cho máy khác, checkout SHA đó trước `uv sync --locked`. Nếu clone đã tồn tại, dùng đường dẫn bản đã duyệt. Nếu cài phụ thuộc lỗi hoặc dòng cuối trả `False`, xử lý lỗi trước khi đăng ký MCP.

## 2. Chọn backend và đăng ký

Khối dưới đăng ký chế độ DXF thử nghiệm. Chạy dòng tương ứng CLI đang dùng, tại thư mục kit và trong phiên PowerShell có các biến của bước 1.

Với Codex cài qua npm trên Windows, nếu PowerShell báo chặn `codex.ps1`, dùng `codex.cmd mcp add` và `codex.cmd mcp remove` thay cho các lệnh tương ứng.

```powershell
$bridgeArgs = @(
    '--env', "PYTHONPATH=$src",
    '--env', 'AUTOCAD_MCP_BACKEND=ezdxf',
    '--env', 'AUTOCAD_MCP_AUTOSTART=false',
    '--env', "AUTOCAD_MCP_OUTPUT_ROOT=$output"
)
codex mcp add bridge-autocad @bridgeArgs -- $python -m autocad_mcp
claude mcp add @bridgeArgs --transport stdio --scope local bridge-autocad -- $python -m autocad_mcp
```

Codex ghi mục đăng ký ở cấu hình người dùng. Claude lưu mục local của dự án. Mở lại CLI, dùng `/mcp` và yêu cầu gọi thao tác status ở chế độ chỉ đọc, báo backend và workspace. [Codex MCP](https://learn.chatgpt.com/docs/extend/mcp?surface=cli) · [Claude Code MCP](https://code.claude.com/docs/en/mcp)

Để dùng DWG/PDF, mở AutoCAD thủ công và chỉ giữ bản vẽ thử làm đích. Chọn một đường kết nối theo [README AutoCAD-MCP](https://github.com/beiming183-cloud/AutoCAD-MCP#quick-start).

| Máy đích | Thiết lập trước khi đăng ký lại |
| --- | --- |
| Full AutoCAD 2025/2026 có native worker đã ký | Làm theo mục native worker, dùng backend `file_ipc` và thêm `AUTOCAD_MCP_NATIVE_PLUGIN=required` để yêu cầu native worker |
| Full AutoCAD hoặc AutoCAD LT 2024+ chạy File IPC | Làm theo mục nạp dispatcher của bridge cho đúng phiên bản, dùng backend `file_ipc` và truyền đường dẫn tuyệt đối `AUTOCAD_MCP_LISP_PATH` tới `lisp-code/mcp_dispatch.lsp`. Giữ cơ chế trusted paths của AutoCAD |
| Chưa có AutoCAD hoặc chỉ cần DXF thử | Giữ `ezdxf`. Dùng DXF và preview PNG nếu backend hỗ trợ |

Để đổi cấu hình, gỡ mục hiện tại bằng `codex mcp remove bridge-autocad` hoặc `claude mcp remove bridge-autocad -s local`. Trong khối đăng ký, thay giá trị backend và thêm các cặp `'--env', 'TÊN_BIẾN=giá_trị'` tương ứng vào `$bridgeArgs` trước khi chạy lệnh. Giữ `AUTOCAD_MCP_AUTOSTART=false`. Nếu bridge cung cấp tuỳ chọn giới hạn tool ghi, áp dụng ở cấu hình bridge/client. Đường dẫn output và chỉ dẫn trong skill cần được kiểm chứng bằng bản vẽ thử trước khi dùng trên hồ sơ.

## 3. Kiểm tra trước khi bàn giao

1. Hỏi CLI đọc status và danh mục tool để xác nhận đúng backend và đúng bản vẽ đích. ezdxf thử tạo một DXF mới. Backend AutoCAD thử trên DWG riêng.
2. Yêu cầu tạo một đoạn dài 1.000 mm và nhãn tiếng Việt trên bản vẽ thử. Yêu cầu đọc lại layer, điểm đầu/cuối và kích thước thực. Mở lại file xuất để đối chiếu.
3. Với DWG thật, thử plot layout có đoạn đo chuẩn và kiểm tỷ lệ trên PDF. Thử chỉnh sai một kích thước trên **bản sao** và kiểm kết quả ở các hình chiếu liên quan. Thử yêu cầu mở nhầm DWG hoặc sai đích và kiểm bước ghi đã bị chặn. Chạy lại cho từng CLI sẽ bàn giao.
4. Lưu phiên bản AutoCAD, SHA bridge, CLI, đường dẫn output và kết quả từng phép thử. Một bộ đồ án thật gồm đề, ảnh, bản nháp và đầu ra mong đợi là ca nghiệm thu cuối.

## Khi gặp lỗi

| Triệu chứng | Kiểm tra |
| --- | --- |
| Skill không hiện | Khởi động lại CLI từ thư mục kit, kiểm mục skill của đúng client có `SKILL.md` và đã chấp nhận trust của workspace |
| MCP không kết nối | Kiểm đường dẫn Python Windows, cài phụ thuộc, đường dẫn trong env, và kết quả `mcp list` hoặc `/mcp` |
| Có MCP nhưng chưa thấy AutoCAD | Kiểm phiên bản/edition, document đang mở, backend và native worker/dispatcher. Dùng status trước khi thử ghi |
| Chỉ xuất được DXF | Kiểm backend có đang là ezdxf. Chuyển sang backend AutoCAD đã xác minh nếu cần DWG/PDF |
| Timeout sau khi ghi | Dùng thao tác chỉ đọc kiểm document/revision và handle trước khi thử lại |
| Lỗi font, Xref hoặc sai tỷ lệ | Mở file xuất, kiểm các tệp phụ thuộc và dùng [checklist kiến thức](../skills/bridge-coursework/autocad-knowledge.md) |

Gỡ tích hợp bằng lệnh MCP remove tương ứng và di chuyển hai thư mục skill đã cài (`bridge-coursework` và `mechanical-drafting-gbt`) của client ra khỏi workspace. Giữ bản gốc và các file đầu ra bạn muốn lưu. Gỡ worker/dispatcher bằng quy trình của bridge nếu đã cài riêng.
