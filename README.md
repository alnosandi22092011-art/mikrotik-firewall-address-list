# PROJEK MIKROTIK

## FIREWALL FILTER BERBASIS ADDRESS LIST UNTUK KEAMANAN LAN

**Nama:** Alno Sandi Sugiantri  
**Kelas:** 10 TJKT  
**Perangkat:** Router MikroTik

### 1. Deskripsi Projek

Projek ini membahas tentang keamanan jaringan menggunakan MikroTik. Di projek ini saya menggunakan fitur Firewall Filter dan Address List untuk mengatur lalu lintas jaringan, jadi tidak semua IP bisa mengakses router dan jaringan secara bebas.

Address List dipakai untuk mengelompokkan IP, contohnya IP admin dan IP client biasa. Setelah itu Firewall Filter dipakai untuk membuat aturan, IP mana yang boleh lewat dan IP mana yang harus diblokir.

### 2. Tujuan Projek

- Memahami fungsi Firewall Filter.
- Memahami penggunaan Address Lists.
- Menerapkan aturan keamanan jaringan.
- Menguji hasil konfigurasi firewall.

### 3. Alat dan Bahan

1. Router MikroTik.
2. Komputer atau laptop.
3. Kabel LAN.
4. Aplikasi Winbox.

### 4. Topologi Jaringan

Topologi yang digunakan sederhana, internet masuk ke ether1 MikroTik sebagai WAN dan mendapat IP otomatis dari DHCP Client. Lalu ether2 digunakan untuk jaringan LAN dengan IP 192.168.10.1/24.

Laptop client terhubung ke ether2 dan mendapat IP dari DHCP Server MikroTik. Dari laptop ini juga saya membuka Winbox untuk mengatur router.

![Topologi Jaringan](IMG-20261221-WA7847.jpg)



### 5. Tahapan Pengerjaan

1. Persiapan alat dan bahan.
2. Menghubungkan komputer dengan MikroTik.
3. Membuka aplikasi Winbox.
4. Membuat Address Lists.
5. Mengatur Firewall Filter.
6. Melakukan pengujian aturan firewall.

### 6. Hasil Projek

Setelah dikonfigurasi, IP yang masuk ke Address List admin bisa mengakses router lewat Winbox, sedangkan IP client biasa yang tidak terdaftar akan diblokir oleh Firewall Filter.

Client tetap bisa terhubung ke jaringan LAN dan mendapat IP dari DHCP Server, tapi aksesnya ke router dibatasi. Dari hasil pengujian ini, aturan firewall yang dibuat sudah berjalan sesuai dengan yang direncanakan.

### 7. Dokumentasi

Konfigurasi dilakukan lewat Winbox, dimulai dari membuat Address List, lalu membuat rule di Firewall Filter pada menu IP > Firewall. Setelah rule dibuat, saya melakukan pengujian dengan mencoba mengakses router dari IP yang diizinkan dan IP yang tidak diizinkan untuk memastikan aturannya bekerja.