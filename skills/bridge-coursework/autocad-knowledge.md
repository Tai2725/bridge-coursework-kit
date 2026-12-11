# Kiến thức AutoCAD cho đồ án cầu đường và kết cấu

Tổng hợp ngày 2026-12-11. Dùng cho bản vẽ 2D và cho agent đọc khi dựng hoặc sửa DWG. Thảo luận cộng đồng giúp nhận diện triệu chứng. Tài liệu Autodesk xác nhận cơ chế. Đề bài, tài liệu môn học và DWT đã duyệt quyết định yêu cầu riêng của đồ án. Các phép thử dưới đây là cách nghiệm thu đề xuất, chưa chạy AutoCAD trong phiên rà soát.

## 1. Hình học theo kích thước thật, tỷ lệ nằm ở cách trình bày

Model space chứa hình học theo đơn vị dự án. Layout chứa tờ giấy và viewport hiển thị model ở tỷ lệ đã chọn. Bản vẽ dùng mét và bản vẽ dùng milimét có thể hiển thị cùng tỷ lệ vật lý nhưng cần hệ số viewport khác nhau. Mẹo “thu nhỏ cả model để vừa khung” dễ làm sai số đo và các hình chiếu. Khi dùng layout chuẩn, cấu hình viewport, khóa sau khi căn khung, xuất layout với thiết lập phù hợp để giữ tỷ lệ. Tùy chọn Fit to Paper có thể thay đổi tỷ lệ khi khả dụng. Kiểm bằng đoạn chuẩn trong PDF. Ví dụ hình dài 10.000 mm ở tỷ lệ 1:100 phải dài 100 mm trên giấy theo hình chiếu tương ứng. Đo PDF bằng đơn vị giấy, kiểm khổ trang và chọn Actual Size nếu in vật lý. [Viewport scale](https://help.autodesk.com/cloudhelp/2022/ENU/AutoCAD-Core/files/GUID-9929178F-64E4-4B76-BDE2-00BFDAEFC8B6.htm) · [Khóa viewport](https://help.autodesk.com/cloudhelp/2020/ENG/AutoCAD-Core/files/GUID-F9A37755-68A8-489D-B508-253EDD88F356.htm) · [Ví dụ plot từ cộng đồng](https://forums.autodesk.com/autodesk/attachments/autodesk/autocad-lt-forum-en/25917/1/A%20Plot%20-%20Layout.pdf#page=1)

## 2. Block hoặc Xref đến sai kích thước

Nếu chênh hệ số 25,4 hoặc 1.000, đo một đoạn có kích thước được xác nhận, kiểm đơn vị nguồn/đích rồi xem hệ số chèn thực tế. `INSUNITS` tham gia quy đổi tự động khi chèn hay gắn tham chiếu phù hợp. Đổi biến này không tự biến đổi toàn bộ hình học đã có. Khi bản vẽ hoặc nội dung là unitless, kiểm thiết lập đơn vị mặc định được dùng khi chèn. Chỉ sửa đối tượng hoặc tham chiếu đã xác định, sau đó đo lại. [Ca block hệ inch/mm](https://forums.autodesk.com/t5/dynamic-blocks-forum/block-library-defaults-to-imperial-dimensions-not-metric/m-p/13667581) · [INSUNITS](https://help.autodesk.com/cloudhelp/2022/ENU/AutoCAD-Core/files/GUID-A58A87BB-482B-4042-A00A-EEF55A2B4FD8.htm)

## 3. Bắt điểm đúng trên màn hình nhưng tọa độ hoặc cao độ sai

WCS là hệ tọa độ thế giới. UCS xác định hệ tọa độ làm việc, hướng trục và mặt phẳng thao tác. Osnap bắt điểm đặc trưng của đối tượng. `OSNAPZ=1` thay Z lấy từ osnap bằng elevation của UCS hiện hành, nên đổi biến này bừa có thể làm sai cao độ. Khi vẽ chi tiết 2D, xác nhận mặt phẳng đích. Với dữ liệu trắc địa, trắc dọc hoặc mô hình có cao độ, bảo toàn datum và giá trị Z theo hồ sơ. Dùng điểm khống chế và đọc lại tọa độ, tránh đưa toàn bộ dữ liệu về Z=0 để xử lý triệu chứng. [UCS](https://help.autodesk.com/cloudhelp/2021/ENU/AutoCAD-Core/files/GUID-E658D5E7-EE5C-4A06-BF34-F71CDB363A71.htm) · [OSNAPZ](https://help.autodesk.com/cloudhelp/2025/ENU/AutoCAD-Core/files/GUID-5A49F08E-C0FD-4B38-9253-BC60197E1A60.htm)

## 4. Kích thước nhìn đúng nhưng hình học sai

Tách ba thứ khi rà dim gồm số đo hình học theo hướng ghi kích thước, liên kết dim với đối tượng, và trị số/chuỗi chữ hiển thị. Text override hoặc `DIMLFAC` có thể làm chữ hiển thị khác số đo trực tiếp. Dim mất liên kết có thể giữ thông tin cũ sau sửa hình. Kiểm hai điểm gốc và số đo trước, rồi kiểm style, factor, liên kết và nội dung override. Tiền tố hoặc hậu tố có chủ đích vẫn có thể hợp lệ. Khi lỗi nằm ở hình học, sửa hình học trước rồi cập nhật hoặc gắn lại dim. Đối chiếu bản vẽ sau sửa với giá trị có nguồn. [Phân tích lỗi từ Autodesk Community](https://forums.autodesk.com/t5/community-blog-aec-english/autocad-dimensions-trust-but-verify/ba-p/11130392) · [Associative Dimensions](https://help.autodesk.com/cloudhelp/2026/ENU/AutoCAD-LT-DidYouKnow/files/GUID-7C7B6F58-2E17-4A77-9579-D42E205800BF.htm) · [DIMLFAC](https://help.autodesk.com/cloudhelp/2020/ENU/AutoCAD-Core/files/GUID-B6063785-B199-4A9A-8BD7-2108EB0AB7ED.htm)

## 5. Hatch không kín, bị rò hoặc tràn

Đo khe hở và kiểm biên, đảo bên trong, cao độ và vùng pick trước khi chỉnh. `HPGAPTOL` cho phép cơ chế nhận diện biên hatch bỏ qua khe hở tới ngưỡng được đặt, tính theo đơn vị bản vẽ. Việc hatch thành công không chứng minh các đầu nét đã nối. Nếu biên phải kín, sửa đúng endpoint và kiểm vòng biên, rồi dựng lại hatch. Nếu khe hở có chủ đích, giữ hình học nguồn và xác minh vùng hatch thực tế. [Ca thực tế CADTutor](https://www.cadtutor.net/forum/topic/99278-why-does-my-hatch-sometimes-leave-gaps-or-not-fill-the-area/) · [HPGAPTOL](https://help.autodesk.com/cloudhelp/2021/ENU/AutoCAD-LT/files/GUID-E58FDE75-CDB6-4625-83A8-D0BA4CF6A96A.htm) · [Xử lý vấn đề hatch](https://help.autodesk.com/cloudhelp/2022/ENU/AutoCAD-Product-Insights/files/GUID-F29DB6A0-F772-4768-B4EA-089933E386A9.htm)

## 6. Nét đứt nhìn thành nét liền hoặc khác nhau giữa các viewport

Kiểm đối tượng có dùng đúng linetype, thuộc tính kế thừa ByLayer hay override, độ dài đoạn và tỷ lệ nét. `PSLTSCALE` điều khiển cách tỷ lệ viewport ảnh hưởng đến linetype trên layout. Sau khi đổi, tái tạo hiển thị bằng `REGENALL` nếu cần, xem các viewport rồi xem PDF. Giá trị chung phải theo DWT và kiểu bản vẽ. Tránh sửa tất cả layer hoặc vẽ từng đoạn đứt thủ công để chữa lỗi trình bày. [Tài liệu cộng đồng về linetype](https://forums.autodesk.com/autodesk/attachments/autodesk/civil-3d-forum-en/37613/1/ClassHandoutBES225032LeveragingLinetypesinAutoCADSamLucido.pdf#page=50) · [PSLTSCALE](https://help.autodesk.com/view/ACD/2026/ENU/?caas=caas%2Fdocumentation%2FCIV3D%2F2014%2FENU%2FfilesACD%2FGUID-23EA4D64-AE7D-41E5-A8D0-20F060313D62-htm.html)

## 7. Đủ đối tượng trong model nhưng thiếu khi lên layout hoặc in

Kiểm lần lượt layer visibility, VP Freeze và override riêng viewport, thuộc tính Plot của layer, biên viewport và trạng thái annotation scale nếu dùng đối tượng annotative. CTB chọn kiểu in theo màu, còn STB dùng tên plot style. Màu thấy trên model và độ đậm trên PDF có thể khác do các thiết lập này. Đối chiếu preview và PDF thực tế, xem cả các dòng tiếng Việt, ký hiệu và kích thước nhỏ. [Mất đối tượng trong viewport](https://help.autodesk.com/view/ACADWEB/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2Fdrawing-elements-do-not-show-within-a-viewport.html) · [Mất đối tượng khi in](https://help.autodesk.com/view/ACADWEB/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FDrawing-elements-do-not-plot-and-are-missing-from-print-preview-in-AutoCAD.html) · [Plot style tables](https://help.autodesk.com/cloudhelp/2022/ENU/AutoCAD-LT/files/GUID-2FD01085-DDD8-49D2-A910-E63EA45A7FED.htm)

## 8. Mở ở máy khác mất nền, chữ hoặc bảng nét

Xref và các underlay có thể là tệp ngoài. Đường dẫn tương đối giúp chuyển thư mục khi cấu trúc tương đối được giữ. Khi cần bàn giao, xem danh sách phụ thuộc và báo cáo `ETRANSMIT`, gồm Xref, ảnh, PDF, font và bảng nét theo hồ sơ thực tế và khả năng phân phối. Mở gói ở thư mục khác, xác nhận đường dẫn resolve và plot lại. Giữ dạng tham chiếu khi quy trình cần chỉnh sửa độc lập. [Mẹo eTransmit của cộng đồng](https://forums.autodesk.com/t5/autodesk-community-tips-autocad/references-not-found-files-use-etransmit/ta-p/11853006) · [Xref paths](https://help.autodesk.com/cloudhelp/2027/ENG/AutoCAD-Core/files/GUID-97F90017-E17A-4209-A6BD-1E205BF892E1.htm) · [Thành phần gói eTransmit](https://help.autodesk.com/cloudhelp/2026/ENU/AutoCAD-LT/files/GUID-C32FA153-88D6-41D9-B868-0DFF59509CD2.htm)

## 9. Ảnh và PDF mẫu phục vụ hai mục đích khác nhau

Một hình có thể là mẫu trình bày hoặc nguồn dữ kiện. Xác định vai trò trước khi vẽ. PDF vector có thể nhập thành đối tượng nhưng xuất và nhập PDF làm mất một phần độ chính xác và ngữ nghĩa DWG. PDF scan có thể được nhập dưới dạng ảnh, AutoCAD không tự chuyển raster thành vector CAD. Đọc kích thước ghi trên hình và kiểm lại với đề. Nếu cần suy hình từ ảnh, cần mốc đáng tin để hiệu chuẩn và kiểm thêm một mốc độc lập khi có thể. Ảnh nghiêng, biến dạng hoặc thiếu mốc chỉ đủ để bố trí minh họa. [Giới hạn nhập PDF](https://help.autodesk.com/cloudhelp/2026/ENU/AutoCAD-Core/files/GUID-1202CC8A-364F-4E93-8E86-6F476CD83C72.htm) · [Ca PDFIMPORT lệch tỷ lệ](https://help.autodesk.com/view/ACD/2022/ENU/?caas=caas%2Fsfdcarticles%2Fsfdcarticles%2FPDFIMPORT-generates-incorrect-scale-upon-importing-PDF-in-AutoCAD.html)

## 10. File nặng, crash hoặc có nét chồng

`AUDIT` kiểm tính toàn vẹn của bản vẽ và có chế độ sửa lỗi. `RECOVER` thử mở và sửa tệp lỗi. `PURGE` dọn định nghĩa không dùng theo tùy chọn. `OVERKILL` thay đổi hình học khi xóa/gộp nét theo tập chọn, dung sai và thuộc tính. Khi xử lý đồ án, thực hiện trên bản sao. Chạy cleanup có phạm vi, so sánh trước/sau theo layer, loại đối tượng và khu vực. Giữ nét trùng hình học nếu chúng có vai trò khác nhau và cần giữ theo yêu cầu. DWG Compare hỗ trợ nhìn thay đổi trong phạm vi tính năng của nó, còn xác minh lỗi cần đo hoặc kiểm tra thuộc tính cụ thể. [Repairing damaged drawings](https://help.autodesk.com/cloudhelp/2020/ENU/AutoCAD-Core/files/GUID-353D7074-378B-401E-A983-B2E6C1930264.htm) · [Purge/Overkill](https://help.autodesk.com/cloudhelp/2024/ENU/AutoCAD-DidYouKnow/files/GUID-5150F6AD-3FEC-4BA0-8905-5154ABBB6E9A.htm) · [DWG Compare](https://help.autodesk.com/cloudhelp/2025/ENU/AutoCAD-Core/files/GUID-2D69E78D-5C82-464F-B864-CD29D5720EB9.htm)

## Kiểm trước khi gọi bài vẽ đã đủ

1. Đối chiếu danh sách tờ và góc nhìn theo đề. Những điểm dùng chung như tim gối, trục, cao độ và kích thước chính phải khớp giữa các tờ.
2. Đo trực tiếp và đối chiếu dim, chữ, hatch, layer, Xref và bản vẽ nguồn. Phân loại lỗi theo nguyên nhân và ghi vị trí lỗi.
3. Đọc preview và PDF thực từ từng tờ. Xác nhận khổ, đoạn đo chuẩn, bảng nét, khung tên và các ghi chú nằm trong vùng in.
4. Mở lại DWG và kiểm tệp phụ thuộc. Khi sửa, chạy lại phép kiểm thất bại và các tờ/đối tượng dùng chung dữ kiện vừa thay đổi.
5. Ghi các phần đã đo, phần chưa đánh giá và dữ kiện thiếu. Dùng tài liệu môn học và bài tính được kiểm tra để đánh giá kết cấu. Các phép kiểm hình học, file và trình bày chỉ kết luận trong phạm vi bản vẽ.
