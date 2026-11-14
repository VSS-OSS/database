INSERT INTO "EMR_RS"."EMR_CONFIG" (DEFAULT_VALUE, DESCRIPTION, KEY) VALUES ('p:0|f:11|w:320|h:140', 'Cấu hình tùy chỉnh các tham số vùng hiển thị chữ ký. Vd: p:5|f:7|w:100|h:40. Trong đó p:5          : 5 là tỉ lệ kích thước text 70% x ảnh 30%
                 Có các loại tỉ lệ kích thước ảnh và text như sau:
            x100 = 0 ==> ảnh và text trong cùng 1 ô, ảnh ở trên text ở dưới
            x50x50 = 1, ==> ảnh 50% - text 50% ảnh trước text
            x40x60 = 2, ==> ảnh 40% - text 60% ảnh trước text
            x60x40 = 3, ==> text 60% - ảnh 40% ảnh sau text
            x30x70 = 4, ==> ảnh 30% - text 70% ảnh trước text
            x70x30 = 5, ==> text 70% - ảnh 30% ảnh sau text
            x25x75 = 6, ==> ảnh 25% - text 75% ảnh trước text
            x75x25 = 7, ==> text 75% - ảnh 25% ảnh sau text 
  f:7          : 7 là cỡ chữ của chữ ký
  w:100        : 100 là chiều dài vùng hiển thị chữ ký
  h:40         : 40 là chiều cao vùng hiển thị chữ ký', 'EMR.EMR_SIGN.SIGNATURE_APPEARANCE_OPTION');
