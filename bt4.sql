-- cách 1:
select hotel_id
from bookings
group by hotel_id
having sum(case when status = 'COMPLETED' then 1 else 0 end) >= 50
and avg(case when status = 'COMPLETED' then total_price end) > 3000000;

-- cách 2:
select hotel_id
from bookings
where status = 'COMPLETED'
group by hotel_id
having count(*) >= 50
and avg(total_price) > 3000000;


-- so sánh:
-- cách 1 gom toàn bộ dữ liệu (cả đơn lỗi/hủy) rồi mới loại → tốn ram, cpu vì phải xử lý và tính toán trên tập dữ liệu lớn không cần thiết.
-- cách 2 lọc ngay từ đầu → giảm số dòng phải group by → truy vấn nhẹ hơn, nhanh hơn và dễ tối ưu index.