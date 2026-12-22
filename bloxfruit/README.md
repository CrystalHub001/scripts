# วิธีใช้
1. อัปโหลด loader.luau และโฟลเดอร์ src ขึ้น GitHub (repo แบบ Public)
2. แก้ USERNAME/REPO ใน loader.luau ให้ตรงกับของคุณ (และชื่อ branch ถ้าไม่ใช่ main)
3. รัน:
   loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/loader.luau"))()

ไฟล์ใน src เป็นชิ้นส่วนของสคริปต์เดียวกัน รันแยกทีละไฟล์ไม่ได้
