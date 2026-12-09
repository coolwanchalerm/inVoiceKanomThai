-- แก้ปัญหา: new row violates row-level security policy for table "products"
-- ตาราง products เปิด RLS ไว้ แต่ไม่มี policy อนุญาต INSERT/UPDATE/DELETE

-- ลบ policy เก่าก่อน (กรณีมีอยู่แล้ว) เพื่อป้องกัน error ซ้ำ
DROP POLICY IF EXISTS "Allow public read access for products" ON public.products;
DROP POLICY IF EXISTS "Allow public insert for products" ON public.products;
DROP POLICY IF EXISTS "Allow public update for products" ON public.products;
DROP POLICY IF EXISTS "Allow public delete for products" ON public.products;

-- สร้าง policy ใหม่ อนุญาตทุก operation สำหรับ anon key
CREATE POLICY "Allow public read access for products" ON public.products FOR SELECT USING (true);
CREATE POLICY "Allow public insert for products" ON public.products FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow public update for products" ON public.products FOR UPDATE USING (true);
CREATE POLICY "Allow public delete for products" ON public.products FOR DELETE USING (true);
