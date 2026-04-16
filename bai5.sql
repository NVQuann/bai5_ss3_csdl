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