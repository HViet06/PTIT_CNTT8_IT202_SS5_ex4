/*
	giải pháp:
    1. dùng or 
    SELECT order_id, cancel_reason, created_at
	FROM Orders
	WHERE cancel_reason = 'KHACH_HUY'
	OR cancel_reason = 'QUAN_DONG_CUA'
	OR cancel_reason = 'KHONG_CO_TAI_XE'
	OR cancel_reason = 'BOM_HANG'
	OR cancel_reason IS NULL;

	2. dùng in (giải pháp tốt nhát)
	SELECT order_id, cancel_reason, created_at
	FROM Orders
	WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
	OR cancel_reason IS NULL;


	So sánh:
    1. Dùng or liên tiếp gây dài dòng, lặp lại nhiều lần, rất cồng kềnh , dễ sai sót, hiệu năng không nhanh bằng in
    2. Dùng in thì dễ nhìn, dễ bảo trì, chỉ cần thêm vào danh sách, dễ mở rộng, hiệu năng xử lý nhanh 
    
    
    
    Bẫy dữ liệu với NULL
	Nếu viết IN ('KHACH_HUY', 'QUAN_DONG_CUA', ..., NULL) thì KHÔNG lấy được các bản ghi có cancel_reason IS NULL
	Lý do: Trong SQL, NULL không được coi là một giá trị cụ thể để so sánh. Biểu thức cancel_reason = NULL luôn trả về UNKNOWN, không phải TRUE
	Do đó, phải viết riêng điều kiện cancel_reason IS NULL
*/