# 🦞 OpenClaw Setup Guide

## 🚀 Hướng Dẫn Cài Đặt Chi Tiết

### **1. Chạy OpenClaw-Setup.bat với quyền Admin**

#### **Cách 1: Chuột phải**
1. Chuột phải vào `OpenClaw-Setup.bat`
2. Chọn **"Run as administrator"**
3. Click **Yes** trên UAC prompt

#### **Cách 2: Admin CMD**
1. Nhấn `Win + X`
2. Chọn **"Command Prompt (Admin)"** hoặc **"Windows PowerShell (Admin)"**
3. Di chuyển đến thư mục: `cd d:\WORKS\openclaw\install`
4. Chạy: `.\OpenClaw-Setup.bat`

---

### **2. Cài Node.js - Cần Restart CMD**

#### **Nếu Node.js chưa có:**
- Script sẽ tự động cài Node.js LTS qua Winget
- **QUAN TRỌNG**: Sau khi cài xong Node.js, cần restart CMD

#### **Các bước:**
1. Script cài Node.js xong → Hiện thông báo "Installation finished"
2. **Đóng tất cả cửa sổ CMD/PowerShell**
3. Mới lại CMD/PowerShell với quyền admin
4. Chạy lại `.\OpenClaw-Setup.bat`
5. Script sẽ tiếp tục từ bước kiểm tra pnpm

#### **Tại sao cần restart?**
- Node.js thêm vào PATH system
- CMD cũ không nhận PATH mới
- Restart để load lại environment variables

---

### **3. Sau Khi Cài Đặt OpenClaw Xong**

Script sẽ tự động:
- ✅ Mở folder tools: `%LOCALAPPDATA%\openclaw`
- ✅ Mở folder Desktop cho shortcuts
- ✅ Tạo 3 batch files và 3 desktop shortcuts

---

## 📁 File Structure Sau Cài Đặt

### **Source Code:**
```
C:\openclaw\
├── src/              ← Source code chính
├── node_modules/      ← Dependencies
├── dist/             ← Build output
├── .env              ← File cấu hình
└── package.json       ← Project info
```

### **Tools Folder:**
```
%LOCALAPPDATA%\openclaw\
├── onboard.bat        ← Cấu hình AI model
├── gateway.bat        ← Khởi động server
└── dashboard.bat      ← Mở interface
```

### **Desktop Shortcuts:**
```
%USERPROFILE%\Desktop\
├── Start OpenClaw Gateway.lnk    ← Mở gateway.bat
├── Open Dashboard.lnk             ← Mở dashboard.bat
└── OpenClaw CLI.lnk             ← Mở CLI
```

---

## 🔧 Giải Thích Các File

### **📋 onboard.bat - Cấu Hình AI Model**

#### **Mục đích:**
- Chạy onboarding wizard của OpenClaw
- Cấu hình AI model (Gemini, GPT-4, Claude)
- Nhập API keys
- Setup channels (Telegram, WhatsApp, Discord)
- Cài đặt skills

#### **Cách dùng:**
1. Double-click `onboard.bat`
2. Hoặc chạy từ CMD: `onboard.bat`
3. Làm theo hướng dẫn trên màn hình

#### **Các bước trong onboarding:**
1. **Security Warning** → Chọn "Yes"
2. **Agent Name** → Đặt tên cho OpenClaw
3. **AI Model Selection** → Chọn model:
   - Google Gemini (Miễn phí)
   - OpenAI GPT-4 (Trả phí)
   - Anthropic Claude (Trả phí)
4. **API Key** → Nhập key cho model đã chọn
5. **Channel Setup** → Kết nối channels:
   - Telegram Bot Token
   - WhatsApp QR scan
   - Discord Bot Token
6. **Skills Installation** → Chọn skills cần thiết

#### **Lưu ý:**
- Cần có API key trước khi chạy
- Gemini free: 1,500 requests/ngày
- GPT-4/Claude: Trả phí theo usage

---

### **🚀 gateway.bat - Khởi Động Server**

#### **Mục đích:**
- Khởi động OpenClaw Gateway server
- Gateway chạy trên port 18789
- Cầu nối giữa AI và channels

#### **Cách dùng:**
1. Double-click `gateway.bat`
2. Server sẽ khởi động và hiển thị logs
3. **GIỮ CỬA SỔ MỞ** để server chạy

#### **Thông tin hiển thị:**
```
=====================================
  OpenClaw Gateway - Starting
=====================================

Gateway will run on port 18789
Dashboard: http://localhost:18789/#token=...

Press Ctrl+C to stop
=====================================
```

#### **Các lệnh thực thi:**
```batch
cd /d C:\openclaw
pnpm openclaw gateway run --port 18789 --verbose --allow-unconfigured
```

#### **Lưu ý quan trọng:**
- **Không đóng cửa sổ** → Gateway sẽ dừng
- **Port 18789** → Không dùng program khác trên port này
- **Firewall** → Cho phép port 18789
- **Logs** → Hiển thị lỗi nếu có

---

### **🌐 dashboard.bat - Mở Giao Diện Web**

#### **Mục đích:**
- Mở OpenClaw Dashboard trong browser
- Giao diện chat và quản lý
- Token đã được include sẵn

#### **Cách dùng:**
1. **BƯỚC TIÊN**: Chạy `gateway.bat` và đợi khởi động xong
2. Double-click `dashboard.bat`
3. Browser sẽ tự động mở với đúng URL

#### **URL được mở:**
```
http://localhost:18789/#token=48dce3b8113c81ac7dd3acc8dbfb568cba18ee0acacf2fe7
```

#### **Thông tin hiển thị:**
```
=====================================
  Opening OpenClaw Dashboard
=====================================

Opening browser...
Dashboard opened in browser.

If gateway is not running, please start gateway first.
```

#### **Lưu ý:**
- **Gateway phải chạy trước** → Dashboard không kết nối được
- **Token cố định** → Không cần nhập thủ công
- **Browser tự động** → Mở Chrome/Edge mặc định
- **Offline** → Hiển thị "Disconnected from gateway"

---

## 🎯 Luồng Hoạt Động Standard

### **Bước 1: Cài đặt**
```
Run OpenClaw-Setup.bat (Admin)
↓
Install Node.js → Restart CMD
↓
Install pnpm
↓
Clone OpenClaw to C:\openclaw
↓
Install dependencies
↓
Build project
↓
Create tools & shortcuts
```

### **Bước 2: Cấu hình**
```
Double-click onboard.bat
↓
Configure AI model
↓
Add API keys
↓
Setup channels
↓
Install skills
```

### **Bước 3: Sử dụng**
```
Double-click gateway.bat
↓
Server running on port 18789
↓
Double-click dashboard.bat
↓
Chat với AI qua dashboard
```

---

## 🐛 Troubleshooting

### **Node.js không cài được:**
- Kiểm tra kết nối internet
- Chạy admin CMD
- Winget có thể bị block

### **pnpm lỗi:**
```batch
npm install -g pnpm
refreshenv
```

### **Gateway không chạy:**
- Kiểm tra port 18789 có bị占用 không
- Firewall block port 18789
- Node.js version quá cũ

### **Dashboard "Disconnected":**
- Gateway chưa chạy
- Sai port
- Token không hợp lệ

### **Onboarding lỗi:**
- API key không hợp lệ
- Không có kết nối internet
- Model server down

---

## 📞 Hỗ Trợ

### **Documentation:**
- https://docs.openclaw.ai

### **GitHub Issues:**
- https://github.com/openclaw/openclaw/issues

### **Community:**
- Discord: https://discord.gg/clawd

---

## 🔄 Update

### **Cập nhật OpenClaw:**
```batch
cd C:\openclaw
git pull origin main
pnpm install
pnpm build
```

### **Cập nhật Script:**
- Download script mới từ GitHub
- Thay thế OpenClaw-Setup.bat

---

**Chúc bạn thành công với OpenClaw! 🦞**
