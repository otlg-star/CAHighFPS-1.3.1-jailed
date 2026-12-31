# CAHighFPS 1.3.1-jailed1

Bản jailed của [CAHighFPS](https://github.com/PoomSmart/CAHighFPS) 1.3.1 của PoomSmart (giấy phép MIT), ép app chạy ở FPS cao nhất mà màn hình hỗ trợ.

## Khác gì bản gốc?

Bản gốc dùng whitelist (AltList/preference) để chọn app nào được bật. Bản jailed này bỏ hẳn kiểm tra whitelist: tiêm dylib vào app nào là hook bật luôn trong app đó, không cần cấu hình gì thêm. Chỉ có một ngoại lệ: SpringBoard (`com.apple.springboard`) luôn bị loại trừ.

## Cách dùng

- **Jailed (TrollFools):** tiêm dylib của tweak vào app đích bằng TrollFools, rồi mở app — hook tự bật.
- **Jailbreak:** cài gói `.deb` như bình thường (Cydia Substrate). Lưu ý vì không còn whitelist, bản này sẽ áp dụng cho mọi app mà substrate nạp tweak vào, trừ SpringBoard.

## Hook làm gì?

- `CADisplayLink`: `setFrameInterval:` bị ép thành `1`, `setPreferredFramesPerSecond:` bị ép thành `0` (trần màn hình), và `setPreferredFrameRateRange:` bị ép thành `(30, max, max)` với `max` là `UIScreen.maximumFramesPerSecond`.
- `CAMetalLayer`: `maximumDrawableCount` bị ép thành `2`.
- Metal present: `CAMetalDrawable presentAfterMinimumDuration:` và `MTLCommandBuffer presentDrawable:afterMinimumDuration:` bị ép thành `1/maxFPS`.

Nói ngắn gọn: mọi đường giới hạn nhịp khung hình qua display link và Metal present đều bị đẩy lên trần FPS của màn hình.

## Giới hạn

- Trần là trần của màn hình: panel 60Hz thì tối đa 60 FPS, tweak không thể vượt qua giới hạn phần cứng này.
- Nếu game/app tự khoá nhịp bằng cơ chế riêng ngoài display link/Metal present (ví dụ timer nội bộ hay logic cập nhật cố định), tweak sẽ không có tác dụng với phần khoá đó.

## Đã test

Đã build và test thành công bản 1.3.1-jailed1 bằng cách tiêm TrollFools vào PvZ Heroes: FPS lên tới trần màn hình.

## Giấy phép

MIT — xem [LICENSE](LICENSE). Tác giả gốc: PoomSmart.
