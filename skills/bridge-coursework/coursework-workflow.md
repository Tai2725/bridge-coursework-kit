# Quy trình cho yêu cầu làm hoặc sửa cả bài AutoCAD

Dùng tài liệu này khi người dùng giao cả đề, muốn tự dựng nhiều tờ hoặc muốn rà và sửa một DWG. Với câu hỏi thuật ngữ, trả lời trực tiếp.

## Hỏi vừa đủ

1. Đọc tệp được chỉ định, tóm tắt mục tiêu, danh sách tờ và đầu ra tìm thấy. Xác nhận hình mẫu để xem bố cục, lấy dữ kiện hay cả hai. Nếu OCR, tỷ lệ ảnh hoặc nguồn kích thước còn mơ hồ, ghi vị trí và độ tin cậy. Hình chưa có mốc đáng tin chỉ dùng minh họa.
2. Hỏi gộp các dữ kiện ảnh hưởng hình vẽ như nhịp, tim gối, mặt cắt, cao độ, đơn vị, quy ước, template và mâu thuẫn giữa các nguồn. Nếu tài liệu đã có đủ, tiếp tục. Phương án trình bày dễ đổi có thể tự chọn. Đối với dữ kiện quan trọng chưa rõ, tiếp tục các phần độc lập và ghi mục bị chặn.
3. Chỉ hỏi vòng ba nếu còn quyết định đáng kể. Có thể đưa một sơ đồ hoặc bố cục nháp để người dùng nhận ra phương án. Khi đã đủ dữ kiện cho phần được giao, tiến hành luôn.

## Dựng, tự kiểm và sửa

1. Trong thư mục đầu ra, ghi brief tóm tắt hoặc nhật ký job gồm nguồn và phiên bản, dữ kiện, giả định, các tờ cần nộp và cách kiểm từng tờ. Với yêu cầu sửa bài, ghi file nguồn, lỗi quan sát được và phạm vi sửa.
2. Lấy [kiến thức AutoCAD](autocad-knowledge.md) để chọn phép kiểm. Dùng đúng schema server đã discovery. Làm việc trên file mới hoặc bản sao được xác nhận, dùng chung bộ kích thước, trục và cao độ có nguồn giữa các hình chiếu. Sau mỗi nhóm thay đổi, đọc lại identity bản vẽ, đối tượng và giá trị thực.
3. Kiểm hình học, kích thước, ghi chú, các hình chiếu, đủ tờ, Xref, nét in, font và tỷ lệ PDF theo đầu ra đã yêu cầu. Phân biệt kết quả đo được với nhận xét từ ảnh preview. Mỗi lỗi ghi tờ hoặc handle, tiêu chí, kết quả thực tế và bằng chứng.
4. Sửa nguyên nhân trong phạm vi được giao, đo lại mục lỗi và các mục phụ thuộc. Ví dụ, sửa tim gối phải kiểm lại các hình chiếu và dim dùng tim gối đó. Mặc định thử tối đa hai lần sửa tự động cho cùng lỗi. Dừng sớm khi không có tiến triển, thiếu dữ kiện hoặc chưa biết thao tác trước đã ghi hay chưa. Sau timeout thì đọc lại trạng thái trước khi retry.
5. Mở lại tệp xuất nếu backend hỗ trợ. Trả đường dẫn, lỗi đã sửa, những phần đã đo và những phần chưa kiểm được. Báo đủ theo đề khi danh sách đầu ra và các kiểm tra bắt buộc có bằng chứng. Đối với phần tính chịu lực, nêu nguồn bài tính và giới hạn kiểm tra.
