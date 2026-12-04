#### File: `diagram-integrasi.md`
```markdown
# Diagram Alur Integrasi Data — Mantra Attendance

```mermaid
flowchart TD
    UI["HalamanIntegrasiApi (Widget)"] -->|"_muatDataTerintegrasi()"| SVC["KehadiranIntegrasiService"]
    SVC -->|"Future.wait"| REQ1["GET /users"]
    SVC -->|"Future.wait"| REQ2["GET /posts"]
    REQ1 -->|"jsonDecode"| MDL1["List<DataPengguna>.fromJson"]
    REQ2 -->|"jsonDecode"| MDL2["List<DataKehadiranApi>.fromJson"]
    MDL1 -->|"Map<int, DataPengguna> (key: id)"| JOIN["Gabungkan berdasarkan userId"]
    MDL2 --> JOIN
    JOIN -->|"List<KehadiranTerintegrasi>"| UI
    UI -->|"Render State"| STATE["Loading | Sukses + Filter | Kosong | Error + Coba Lagi"]