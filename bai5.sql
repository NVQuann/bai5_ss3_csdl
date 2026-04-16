CREATE DATABASE CART_ITEMS_DB;

use CART_ITEMS_DB;

-- 1. Cầu trúc bằng Giỏ hàng (Tạm thời)
CREATE TABLE CART_ITEMS (
CartItemID INT PRIMARY KEY AUTO_INCREMENT,
UserID INT, -- ID của người mua hàng
ProductID INT, -- ID sản phẩm
Quantity INT, -- Số lượng
AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP -- THAY CHO AddedDate DATETIME DEFAULT GETDATE( ) 
);

-- Thiết kế luồng xử lý "Bẫy dữ liệu" (Edge Cases) 
-- Quantity âm hoặc = 0
-- Không hợp lệ → chặn bằng ràng buộc:
ALTER TABLE CART_ITEMS
ADD CONSTRAINT chk_quantity CHECK (Quantity > 0);
-- Add trùng sản phẩm
-- Nếu sản phẩm đã có trong giỏ:
-- Không thêm dòng mới
-- Cộng dồn số lượng (UPDATE)

-- Sản phẩm hoàn chỉnh (Source Code DML) 
-- 1. Add to cart
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 101, 1)
ON DUPLICATE KEY UPDATE -- Nếu bị trùng key thì không thêm dòng mới 
Quantity = Quantity + 1; -- Cộng thêm số lượng 
-- 2. View cart
SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;
-- 3. Update quantity
UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1 AND ProductID = 101;
-- 4. Remove item
DELETE FROM CART_ITEMS
WHERE UserID = 1 AND ProductID = 101;
