-- 1.1 Bảng danh mục sản phẩm
CREATE TABLE DANH_MUC (
    ma_danh_muc   NUMBER(5)       NOT NULL,
    ten_danh_muc  VARCHAR2(100)   NOT NULL,
    mo_ta         VARCHAR2(200),
    CONSTRAINT pk_danh_muc PRIMARY KEY (ma_danh_muc)
);
 
-- 1.2 Bảng nhà cung cấp
CREATE TABLE NHA_CUNG_CAP (
    ma_ncc        NUMBER(5)       NOT NULL,
    ten_ncc       VARCHAR2(150)   NOT NULL,
    dia_chi       VARCHAR2(200),
    tinh_thanh    VARCHAR2(50),
    so_dien_thoai VARCHAR2(15),
    email         VARCHAR2(100),
    CONSTRAINT pk_ncc PRIMARY KEY (ma_ncc)
);
 
-- 1.3 Bảng sản phẩm
CREATE TABLE SAN_PHAM (
    ma_sp         NUMBER(8)       NOT NULL,
    ten_sp        VARCHAR2(200)   NOT NULL,
    ma_danh_muc   NUMBER(5)       NOT NULL,
    ma_ncc        NUMBER(5)       NOT NULL,
    don_vi_tinh   VARCHAR2(20),
    gia_ban       NUMBER(12,0)    NOT NULL,
    gia_nhap      NUMBER(12,0)    NOT NULL,
    so_luong_ton  NUMBER(8,0)     DEFAULT 0,
    CONSTRAINT pk_san_pham    PRIMARY KEY (ma_sp),
    CONSTRAINT fk_sp_danhmuc  FOREIGN KEY (ma_danh_muc) REFERENCES DANH_MUC(ma_danh_muc),
    CONSTRAINT fk_sp_ncc      FOREIGN KEY (ma_ncc)      REFERENCES NHA_CUNG_CAP(ma_ncc),
    CONSTRAINT ck_gia_ban     CHECK (gia_ban > 0),
    CONSTRAINT ck_gia_nhap    CHECK (gia_nhap > 0)
);
 
-- 1.4 Bảng khách hàng
CREATE TABLE KHACH_HANG (
    ma_kh         NUMBER(8)       NOT NULL,
    ho_ten        VARCHAR2(100)   NOT NULL,
    so_dien_thoai VARCHAR2(15),
    dia_chi       VARCHAR2(200),
    tinh_thanh    VARCHAR2(50),
    ngay_sinh     DATE,
    gioi_tinh     VARCHAR2(3)     DEFAULT 'Nam',
    diem_tich_luy NUMBER(8,0)     DEFAULT 0,
    CONSTRAINT pk_khach_hang  PRIMARY KEY (ma_kh),
    CONSTRAINT ck_gioi_tinh   CHECK (gioi_tinh IN ('Nam', 'Nữ'))
);
 
-- 1.5 Bảng nhân viên
CREATE TABLE NHAN_VIEN (
    ma_nv         NUMBER(8)       NOT NULL,
    ho_ten        VARCHAR2(100)   NOT NULL,
    chuc_vu       VARCHAR2(50),
    so_dien_thoai VARCHAR2(15),
    luong_co_ban  NUMBER(12,0),
    ngay_vao_lam  DATE,
    CONSTRAINT pk_nhan_vien PRIMARY KEY (ma_nv)
);
 
-- 1.6 Bảng đơn hàng
CREATE TABLE DON_HANG (
    ma_dh         NUMBER(10)      NOT NULL,
    ma_kh         NUMBER(8),
    ma_nv         NUMBER(8)       NOT NULL,
    ngay_dat      DATE            DEFAULT SYSDATE,
    tong_tien     NUMBER(15,0)    DEFAULT 0,
    phuong_thuc_tt VARCHAR2(30)   DEFAULT 'Tiền mặt',
    ghi_chu       VARCHAR2(300),
    CONSTRAINT pk_don_hang  PRIMARY KEY (ma_dh),
    CONSTRAINT fk_dh_kh     FOREIGN KEY (ma_kh) REFERENCES KHACH_HANG(ma_kh),
    CONSTRAINT fk_dh_nv     FOREIGN KEY (ma_nv) REFERENCES NHAN_VIEN(ma_nv),
    CONSTRAINT ck_pttt       CHECK (phuong_thuc_tt IN ('Tiền mặt', 'Chuyển khoản', 'Thẻ', 'Ví điện tử'))
);
 
-- 1.7 Bảng chi tiết đơn hàng
CREATE TABLE CHI_TIET_DON_HANG (
    ma_dh         NUMBER(10)      NOT NULL,
    ma_sp         NUMBER(8)       NOT NULL,
    so_luong      NUMBER(5,0)     NOT NULL,
    don_gia       NUMBER(12,0)    NOT NULL,
    giam_gia_pct  NUMBER(3,0)     DEFAULT 0,
    thanh_tien    NUMBER(15,0),
    CONSTRAINT pk_ctdh    PRIMARY KEY (ma_dh, ma_sp),
    CONSTRAINT fk_ctdh_dh FOREIGN KEY (ma_dh) REFERENCES DON_HANG(ma_dh),
    CONSTRAINT fk_ctdh_sp FOREIGN KEY (ma_sp) REFERENCES SAN_PHAM(ma_sp),
    CONSTRAINT ck_sl      CHECK (so_luong > 0),
    CONSTRAINT ck_gg      CHECK (giam_gia_pct BETWEEN 0 AND 100)
);
 
-- 1.8 Bảng nhập kho
CREATE TABLE NHAP_KHO (
    ma_phieu_nhap NUMBER(10)      NOT NULL,
    ma_sp         NUMBER(8)       NOT NULL,
    ma_ncc        NUMBER(5)       NOT NULL,
    so_luong_nhap NUMBER(8,0)     NOT NULL,
    gia_nhap      NUMBER(12,0)    NOT NULL,
    ngay_nhap     DATE            DEFAULT SYSDATE,
    nguoi_nhap    VARCHAR2(100),
    CONSTRAINT pk_nhap_kho  PRIMARY KEY (ma_phieu_nhap, ma_sp),
    CONSTRAINT fk_nk_sp     FOREIGN KEY (ma_sp)  REFERENCES SAN_PHAM(ma_sp),
    CONSTRAINT fk_nk_ncc    FOREIGN KEY (ma_ncc) REFERENCES NHA_CUNG_CAP(ma_ncc)
);

CREATE SEQUENCE seq_danh_muc    START WITH 1  INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_ncc         START WITH 1  INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_san_pham    START WITH 101 INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_khach_hang  START WITH 1001 INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_nhan_vien   START WITH 1  INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_don_hang    START WITH 10001 INCREMENT BY 1  NOCACHE;
CREATE SEQUENCE seq_phieu_nhap  START WITH 1  INCREMENT BY 1  NOCACHE;

-- 3.1 Danh mục sản phẩm
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Đồ uống',          'Nước ngọt, nước suối, bia, cà phê đóng hộp');
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Thực phẩm khô',    'Mì gói, cháo ăn liền, bánh kẹo');
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Rau củ quả',       'Rau sạch, củ quả tươi nội địa');
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Gia vị – Nước mắm','Nước mắm, tương ớt, mắm tôm, muối');
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Chăm sóc cá nhân', 'Xà phòng, kem đánh răng, dầu gội');
INSERT INTO DANH_MUC VALUES (seq_danh_muc.NEXTVAL, 'Bánh mì – Bánh ngọt','Bánh mì, bánh bao, bánh kem tươi');
 
-- 3.2 Nhà cung cấp
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'Công ty TNHH Vinamilk',           '10 Tân Trào, Tân Phú, TP.HCM',        'TP.HCM',       '0283 8408 082', 'kinhdoanh@vinamilk.com.vn');
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'Công ty CP Masan Consumer',        '12 Nguyễn Đình Chiểu, Q.1, TP.HCM',   'TP.HCM',       '0283 5404 888', 'cskh@masan.com.vn');
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'Công ty CP Acecook Việt Nam',      'KCN Tân Bình, TP.HCM',                'TP.HCM',       '0283 8160 999', 'info@acecook.com.vn');
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'Nhà máy Nước mắm Phú Quốc Khải Hoàn','Phú Quốc, Kiên Giang',             'Kiên Giang',   '0297 3994 456', 'nm.phuquoc@gmail.com');
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'HTX Rau sạch Đà Lạt Xanh',        '123 Trần Phú, Đà Lạt',               'Lâm Đồng',     '0263 3822 111', 'rausach.dalat@gmail.com');
INSERT INTO NHA_CUNG_CAP VALUES (seq_ncc.NEXTVAL, 'Công ty Unilever Việt Nam',        'KCN Biên Hoà 2, Đồng Nai',           'Đồng Nai',     '0251 3834 567', 'vn.info@unilever.com');
 
-- 3.3 Sản phẩm
-- Đồ uống (danh_muc=1, ncc=1)
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Sữa tươi Vinamilk 100% nguyên chất 1L',      1, 1, 'Hộp',   38000, 30000, 150);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Nước tăng lực Sting đỏ 330ml',              1, 2, 'Lon',    10000,  7000, 200);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Cà phê đóng hộp Highlands 235ml',           1, 2, 'Lon',    15000, 11000, 180);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Nước suối Aquafina 500ml',                  1, 2, 'Chai',    5000,  3000, 500);
-- Thực phẩm khô (danh_muc=2, ncc=3)
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Mì Hảo Hảo tôm chua cay gói 75g',          2, 3, 'Gói',    5000,  3500, 400);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Cháo Gà ăn liền Acecook bát 65g',           2, 3, 'Bát',   12000,  9000, 250);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Bánh quy Cosy Marie gói 400g',              2, 3, 'Gói',   35000, 27000, 120);
-- Rau củ quả (danh_muc=3, ncc=5)
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Rau muống sạch Đà Lạt bó 300g',            3, 5, 'Bó',     8000,  5000,  80);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Cà chua bi Đà Lạt 500g',                   3, 5, 'Túi',   18000, 12000,  60);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Khoai lang Đà Lạt 1kg',                    3, 5, 'Túi',   25000, 16000, 100);
-- Gia vị (danh_muc=4, ncc=4)
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Nước mắm Phú Quốc Khải Hoàn 40 độ đạm 500ml', 4, 4, 'Chai', 55000, 40000, 200);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Tương ớt Chin-su 250g',                    4, 2, 'Chai',  22000, 15000, 180);
-- Chăm sóc cá nhân (danh_muc=5, ncc=6)
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Kem đánh răng P/S muối hương thảo 230g',   5, 6, 'Tuýp',  35000, 26000, 130);
INSERT INTO SAN_PHAM VALUES (seq_san_pham.NEXTVAL, 'Dầu gội Sunsilk bồ kết đen mượt 320g',    5, 6, 'Chai',  65000, 48000,  90);
 
-- 3.4 Nhân viên
INSERT INTO NHAN_VIEN VALUES (seq_nhan_vien.NEXTVAL, 'Nguyễn Thị Lan Anh',  'Quản lý cửa hàng', '0901 234 567', 12000000, TO_DATE('2020-03-15','YYYY-MM-DD'));
INSERT INTO NHAN_VIEN VALUES (seq_nhan_vien.NEXTVAL, 'Trần Văn Hùng',       'Thu ngân',          '0912 345 678',  7500000, TO_DATE('2021-06-01','YYYY-MM-DD'));
INSERT INTO NHAN_VIEN VALUES (seq_nhan_vien.NEXTVAL, 'Lê Thị Bích Ngọc',    'Thu ngân',          '0923 456 789',  7500000, TO_DATE('2022-01-10','YYYY-MM-DD'));
INSERT INTO NHAN_VIEN VALUES (seq_nhan_vien.NEXTVAL, 'Phạm Minh Tuấn',      'Nhân viên kho',     '0934 567 890',  6800000, TO_DATE('2021-09-20','YYYY-MM-DD'));
INSERT INTO NHAN_VIEN VALUES (seq_nhan_vien.NEXTVAL, 'Hoàng Thị Thu Hương', 'Nhân viên bán hàng','0945 678 901',  6800000, TO_DATE('2023-02-14','YYYY-MM-DD'));
 
-- 3.5 Khách hàng
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Nguyễn Văn An',       '0987 111 222', '45 Lê Lợi, Q.1, TP.HCM',             'TP.HCM',    TO_DATE('1990-05-10','YYYY-MM-DD'), 'Nam', 1500);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Trần Thị Mai',        '0976 222 333', '78 Hai Bà Trưng, Q.3, TP.HCM',        'TP.HCM',    TO_DATE('1995-08-22','YYYY-MM-DD'), 'Nữ',  2300);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Lê Quốc Bảo',         '0965 333 444', '12 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội','Hà Nội',    TO_DATE('1988-12-01','YYYY-MM-DD'), 'Nam',  800);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Phạm Thị Hồng Nhung', '0954 444 555', '56 Nguyễn Văn Linh, Q.7, TP.HCM',    'TP.HCM',    TO_DATE('2000-03-18','YYYY-MM-DD'), 'Nữ',  5100);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Võ Thanh Long',        '0943 555 666', '90 Điện Biên Phủ, Q.Bình Thạnh',     'TP.HCM',    TO_DATE('1985-07-30','YYYY-MM-DD'), 'Nam',  320);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Đặng Thị Mỹ Linh',    '0932 666 777', '34 Lý Tự Trọng, Q.1, TP.HCM',        'TP.HCM',    TO_DATE('1993-11-05','YYYY-MM-DD'), 'Nữ',    0);
INSERT INTO KHACH_HANG VALUES (seq_khach_hang.NEXTVAL, 'Bùi Văn Đức',          '0921 777 888', '15 Cách Mạng Tháng 8, Đà Nẵng',      'Đà Nẵng',   TO_DATE('1997-04-14','YYYY-MM-DD'), 'Nam', 4200);
 
-- 3.6 Đơn hàng
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1001, 2, TO_DATE('2024-10-05','YYYY-MM-DD'), 0, 'Tiền mặt',     NULL);
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1002, 3, TO_DATE('2024-10-06','YYYY-MM-DD'), 0, 'Chuyển khoản', 'Khách quen – tích điểm');
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1004, 2, TO_DATE('2024-10-07','YYYY-MM-DD'), 0, 'Ví điện tử',   'MoMo');
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1001, 5, TO_DATE('2024-10-08','YYYY-MM-DD'), 0, 'Tiền mặt',     NULL);
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1003, 3, TO_DATE('2024-10-09','YYYY-MM-DD'), 0, 'Thẻ',          'Visa Vietcombank');
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, 1007, 2, TO_DATE('2024-10-10','YYYY-MM-DD'), 0, 'Chuyển khoản', NULL);
INSERT INTO DON_HANG VALUES (seq_don_hang.NEXTVAL, NULL, 5, TO_DATE('2024-10-10','YYYY-MM-DD'), 0, 'Tiền mặt',     'Khách vãng lai');
 
-- 3.7 Chi tiết đơn hàng
-- Đơn 10001
INSERT INTO CHI_TIET_DON_HANG VALUES (10001, 101, 2, 38000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10001, 105, 5,  5000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10001, 111, 1, 55000,  0, NULL);
-- Đơn 10002
INSERT INTO CHI_TIET_DON_HANG VALUES (10002, 103, 3, 15000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10002, 113, 1, 35000, 10, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10002, 107, 2, 35000,  0, NULL);
-- Đơn 10003
INSERT INTO CHI_TIET_DON_HANG VALUES (10003, 108,  3,  8000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10003, 109,  2, 18000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10003, 104, 10,  5000,  5, NULL);
-- Đơn 10004
INSERT INTO CHI_TIET_DON_HANG VALUES (10004, 102, 6, 10000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10004, 114, 1, 65000, 15, NULL);
-- Đơn 10005
INSERT INTO CHI_TIET_DON_HANG VALUES (10005, 110, 2, 25000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10005, 106, 3, 12000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10005, 112, 1, 22000,  0, NULL);
-- Đơn 10006
INSERT INTO CHI_TIET_DON_HANG VALUES (10006, 101, 3, 38000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10006, 111, 2, 55000,  5, NULL);
-- Đơn 10007
INSERT INTO CHI_TIET_DON_HANG VALUES (10007, 105, 10, 5000,  0, NULL);
INSERT INTO CHI_TIET_DON_HANG VALUES (10007, 113,  1, 35000, 0, NULL);
 
COMMIT;

-- 1.1 Tính thanh_tien cho tất cả chi tiết đơn hàng đã có
UPDATE CHI_TIET_DON_HANG
SET thanh_tien = so_luong * don_gia * (1 - giam_gia_pct / 100);

-- 1.2 Cập nhật tong_tien cho tất cả đơn hàng
UPDATE DON_HANG dh
SET tong_tien = (
    SELECT NVL(SUM(thanh_tien), 0)
    FROM CHI_TIET_DON_HANG ctdh
    WHERE ctdh.ma_dh = dh.ma_dh
);

COMMIT;

-- Kiểm tra kết quả (có thể chạy để xem)
SELECT ma_dh, tong_tien FROM DON_HANG ORDER BY ma_dh;
SELECT ma_dh, ma_sp, thanh_tien FROM CHI_TIET_DON_HANG ORDER BY ma_dh, ma_sp;

CREATE OR REPLACE TRIGGER trg_chi_tiet_don_hang
BEFORE INSERT OR UPDATE ON CHI_TIET_DON_HANG
FOR EACH ROW
DECLARE
    v_tong_tien NUMBER;
BEGIN
    -- Tính thanh_tien tự động
    :NEW.thanh_tien := :NEW.so_luong * :NEW.don_gia * (1 - :NEW.giam_gia_pct / 100);

    -- Cập nhật tồn kho (trừ khi bán hoặc thay đổi số lượng)
    IF INSERTING OR (UPDATING AND :NEW.so_luong <> NVL(:OLD.so_luong, 0)) THEN
        UPDATE SAN_PHAM
        SET so_luong_ton = so_luong_ton - (:NEW.so_luong - NVL(:OLD.so_luong, 0))
        WHERE ma_sp = :NEW.ma_sp;
    END IF;

    -- Cập nhật tong_tien của DON_HANG
    IF INSERTING THEN
        UPDATE DON_HANG
        SET tong_tien = NVL(tong_tien, 0) + :NEW.thanh_tien
        WHERE ma_dh = :NEW.ma_dh;
    ELSE
        -- Update chi tiết → tính lại toàn bộ tong_tien cho chính xác
        SELECT NVL(SUM(thanh_tien), 0)
        INTO v_tong_tien
        FROM CHI_TIET_DON_HANG
        WHERE ma_dh = :NEW.ma_dh;

        UPDATE DON_HANG
        SET tong_tien = v_tong_tien
        WHERE ma_dh = :NEW.ma_dh;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_nhap_kho
AFTER INSERT ON NHAP_KHO
FOR EACH ROW
BEGIN
    UPDATE SAN_PHAM
    SET so_luong_ton = so_luong_ton + :NEW.so_luong_nhap
    WHERE ma_sp = :NEW.ma_sp;
END;
/

-- Thêm cột audit cho các bảng chính (chỉ chạy 1 lần)
ALTER TABLE DON_HANG ADD (
    CreatedBy VARCHAR2(30) DEFAULT USER,
    CreatedDate DATE DEFAULT SYSDATE,
    ModifiedBy VARCHAR2(30),
    ModifiedDate DATE
);

-- Tương tự cho các bảng khác nếu cần: CHI_TIET_DON_HANG, SAN_PHAM, NHAP_KHO...
CREATE OR REPLACE TRIGGER trg_audit_don_hang
BEFORE INSERT OR UPDATE ON DON_HANG
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.CreatedBy   := USER;
        :NEW.CreatedDate := SYSDATE;
    END IF;
    :NEW.ModifiedBy   := USER;
    :NEW.ModifiedDate := SYSDATE;
END;
/

-- Thử thêm 1 chi tiết đơn hàng mới → trigger sẽ tự tính thanh_tien, tong_tien và trừ tồn kho
INSERT INTO CHI_TIET_DON_HANG (ma_dh, ma_sp, so_luong, don_gia, giam_gia_pct)
VALUES (10001, 101, 1, 38000, 0);

-- Kiểm tra tồn kho đã giảm chưa
SELECT ma_sp, ten_sp, so_luong_ton 
FROM SAN_PHAM 
WHERE ma_sp = 101;

-- Kiểm tra tong_tien đơn hàng đã tăng chưa
SELECT ma_dh, tong_tien FROM DON_HANG WHERE ma_dh = 10001;

COMMIT;

