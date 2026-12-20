# ERD Sistem Manajemen Klinik

```mermaid
erDiagram
    USERS {
      int id PK
      varchar nama
      varchar username UK
      varchar password
      enum role
    }
    PATIENTS {
      int id PK
      varchar nama
      varchar nik UK
      date tanggal_lahir
    }
    POLIS {
      int id PK
      varchar nama
    }
    DOCTORS {
      int id PK
      int poli_id FK
      varchar nama
      varchar sip
      varchar spesialisasi
    }
    DOCTOR_SCHEDULES {
      int id PK
      int dokter_id FK
      varchar hari
      time jam_mulai
      time jam_selesai
    }
    APPOINTMENTS {
      int id PK
      int pasien_id FK
      int dokter_id FK
      date tanggal
      enum status
    }
    EXAMINATIONS {
      int id PK
      int appointment_id FK
      text diagnosis
      text tindakan
    }
    MEDICINES {
      int id PK
      varchar nama
      int stok
      decimal harga
    }
    PRESCRIPTIONS {
      int id PK
      int examination_id FK
      date tanggal
    }
    PRESCRIPTION_ITEMS {
      int id PK
      int prescription_id FK
      int medicine_id FK
      int jumlah
    }
    PAYMENTS {
      int id PK
      int appointment_id FK
      decimal total
      enum status
    }
    POLIS ||--o{ DOCTORS : memiliki
    DOCTORS ||--o{ DOCTOR_SCHEDULES : memiliki
    PATIENTS ||--o{ APPOINTMENTS : mendaftar
    DOCTORS ||--o{ APPOINTMENTS : menangani
    APPOINTMENTS ||--o| EXAMINATIONS : menghasilkan
    EXAMINATIONS ||--o{ PRESCRIPTIONS : membuat
    PRESCRIPTIONS ||--o{ PRESCRIPTION_ITEMS : berisi
    MEDICINES ||--o{ PRESCRIPTION_ITEMS : diresepkan
    APPOINTMENTS ||--o| PAYMENTS : ditagihkan
```

**PK** = Primary Key, **FK** = Foreign Key, **UK** = Unique Key.
