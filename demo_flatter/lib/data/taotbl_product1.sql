CREATE TABLE IF NOT EXISTS public.product1 (
    id BIGINT PRIMARY KEY,
    title TEXT NOT NULL,
    price NUMERIC(12, 2),
    description TEXT,
    category TEXT,
    image TEXT,
    rating_rate NUMERIC(3, 1),
    rating_count INTEGER
);

-- Bật RLS để kiểm soát quyền truy cập dữ liệu.
ALTER TABLE public.product1 ENABLE ROW LEVEL SECURITY;

-- Ứng dụng chỉ cần quyền đọc danh sách sản phẩm.
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT ON TABLE public.product1 TO anon, authenticated;

-- Cho phép người dùng chưa đăng nhập đọc danh sách sản phẩm công khai.
DROP POLICY IF EXISTS "Allow public read products" ON public.product1;
CREATE POLICY "Allow public read products"
ON public.product1
FOR SELECT
TO anon, authenticated
USING (true);
