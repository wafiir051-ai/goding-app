typedef Gossip = ({String story, String drama, String tip});

const gossip = <String, Gossip>{
  'python': (
    story: 'Eh tau gak, Python itu anaknya santuy banget. Nulis kodenya mirip ngomong biasa, gak ribet titik koma. Sekarang dia nongkrongnya sama anak AI dan data.',
    drama: 'Dramanya, dia sensitif sama spasi. Indentasi meleset dikit aja langsung ngambek, programnya gak mau jalan.',
    tip: 'Pakai virtual environment tiap proyek, biar library satu gak berantem sama library lain.',
  ),
  'javascript': (
    story: 'Si JavaScript tuh yang bikin web bisa gerak. Tombol diklik, dia yang nyahut. Dulu cuma di browser, sekarang ikut kerja di server juga.',
    drama: 'Dramanya, angka 1 ditambah teks "1" hasilnya malah "11". Satu kampung langsung heboh.',
    tip: 'Biasakan pakai === daripada ==, biar dia gak sok akrab nyamain tipe yang beda.',
  ),
  'typescript': (
    story: 'TypeScript itu JavaScript yang udah tobat jadi rapi. Tiap barang dikasih label tipe, jadi salah dikit langsung ditegur sebelum jalan.',
    drama: 'Dramanya, ada yang ngakunya rapi tapi dikit-dikit pakai any. Itu sih sama aja bohong.',
    tip: 'Nyalain mode strict dari awal. Pedih di depan, tenang di belakang.',
  ),
  'java': (
    story: 'Java itu senior di kantor. Ngomongnya panjang, aturannya banyak, tapi awet dan dipercaya perusahaan gede.',
    drama: 'Dramanya, tetangganya yang bernama null suka muncul tiba-tiba dan bikin program pingsan.',
    tip: 'Kenali class dan object dulu sampai paham, sisanya bakal nyambung sendiri.',
  ),
  'kotlin': (
    story: 'Kotlin tuh adiknya Java yang lebih ringkas. Anak Android sekarang banyak yang pindah ke dia.',
    drama: 'Dramanya, dia nyindir kakaknya terus: "Aku sih udah mikirin null dari awal."',
    tip: 'Manfaatin tanda tanya di tipe data. Itu pagar biar null gak nyelonong.',
  ),
  'swift': (
    story: 'Swift anak kesayangan Apple. Mau bikin app iPhone? Dia orang dalamnya.',
    drama:
        'Dramanya, dia gak mau asal buka kotak optional. Dipaksa pakai tanda seru, bisa crash di depan umum.',
    tip: 'Pakai if let atau guard let, buka kotaknya pelan-pelan.',
  ),
  'dart': (
    story: 'Dart itu temen setianya Flutter. Gampang dipelajari kalau udah kenal Java atau JavaScript.',
    drama: 'Dramanya, dulu hampir dilupakan orang, eh naik daun lagi gara-gara nempel sama Flutter.',
    tip: 'Pahami async dan await, soalnya ambil data dari internet pasti lewat situ.',
  ),
  'c': (
    story:
        'C itu mbah buyutnya banyak bahasa. Deket banget sama mesin, tapi memori harus kamu beresin sendiri.',
    drama: 'Dramanya, pinjam memori lupa balikin. Lama-lama komputernya ngeluh sesak.',
    tip: 'Setiap malloc, siapin pasangannya: free. Jangan ada yang jomblo.',
  ),
  'cpp': (
    story: 'C++ itu C yang ikut gym. Makin kuat, bisa pakai objek, sering dipakai bikin game. Tapi ya, agak galak.',
    drama: 'Dramanya, fiturnya kebanyakan sampai dua programmer bisa nulis gaya yang beda planet.',
    tip: 'Pakai smart pointer, biar urusan beres-beres memori gak manual terus.',
  ),
  'csharp': (
    story: 'C# dibesarin Microsoft. Rapi, enak, dan anak game Unity nempel terus sama dia.',
    drama: 'Dramanya, sering dikira cuma jalan di Windows. Padahal dia udah keluyuran ke Linux dan Mac.',
    tip: 'Kuasai LINQ, ngolah daftar data jadi serasa ngobrol.',
  ),
  'go': (
    story:
        'Go itu orangnya to the point. Fiturnya dikit, jalannya ngebut, jago ngerjain banyak hal barengan.',
    drama: 'Dramanya, tiap error wajib ditanyain satu-satu. "Ada error gak? Ada gak?" Cerewet tapi jujur.',
    tip: 'Coba goroutine dan channel. Di situ pesonanya keluar.',
  ),
  'rust': (
    story: 'Rust itu satpam paling teliti. Cerewet pas compile, tapi hasilnya aman dan kencang.',
    drama: 'Dramanya, urusan pinjam-meminjam data diawasi ketat. Salah pinjam, gak bakal lolos compile.',
    tip: 'Baca pesan error compiler pelan-pelan. Dia galak tapi ngasih tahu jalan keluarnya.',
  ),
  'php': (
    story: 'PHP sering digosipin udah tua, padahal masih banyak banget website jalan pakai dia.',
    drama: 'Dramanya, yang ngejek dia diam-diam masih pakai website buatan dia.',
    tip: 'Pakai prepared statement, biar database gak disusupi tamu gelap.',
  ),
  'ruby': (
    story: 'Ruby tuh hobinya bikin programmer senang. Kodenya enak dibaca kayak kalimat.',
    drama:
        'Dramanya, saking sayangnya sama keajaiban otomatis, kadang orang bingung ini kode datang dari mana.',
    tip: 'Mainkan block dan each, itu gaya khas anak Ruby.',
  ),
  'scala': (
    story: 'Scala itu tetangga Java yang pinter matematika. Sering muncul di urusan data gede.',
    drama: 'Dramanya, satu masalah bisa diselesaikan dengan sepuluh gaya, tim pun debat panjang.',
    tip: 'Mulai dari val daripada var, biar data gak gampang diubah-ubah.',
  ),
  'r': (
    story: 'R anak statistik sejati. Kasih data, pulang-pulang bawa grafik.',
    drama: 'Dramanya, hitungan indeksnya mulai dari 1, beda sendiri dari teman-temannya.',
    tip: 'Kenalan sama ggplot2, grafikmu langsung naik kelas.',
  ),
  'elixir': (
    story: 'Elixir jago ngurus ribuan obrolan sekaligus tanpa panik. Satu proses jatuh, yang lain santai.',
    drama: 'Dramanya, ada proses jatuh bukannya panik, malah bilang "biarin, nanti dihidupin lagi".',
    tip: 'Pelajari supervisor, dia pengasuh yang bangunin proses yang tumbang.',
  ),
  'haskell': (
    story: 'Haskell itu filsuf. Semuanya fungsi murni, belajarnya bikin mikir keras.',
    drama: 'Dramanya, mau nyetak tulisan aja harus lewat urusan IO dulu. Birokrasinya terkenal.',
    tip: 'Pahami tipe datanya dulu. Kalau tipe udah cocok, programnya sering langsung benar.',
  ),
  'lua': (
    story: 'Lua kecil-kecil cabe rawit. Suka nyelip di dalam game buat ngatur skrip.',
    drama: 'Dramanya, daftarnya mulai dari 1. Yang biasa mulai dari 0 sering kepeleset.',
    tip: 'Tulis local di depan variabel, kalau lupa dia keliaran jadi global.',
  ),
  'perl': (
    story: 'Perl itu veteran olah teks. Kodenya kadang kayak sandi rahasia.',
    drama: 'Dramanya, kode yang ditulis hari ini, minggu depan penulisnya sendiri gak ngerti.',
    tip: 'Tulis use strict dan use warnings di awal, demi keselamatan bersama.',
  ),
  'solidity': (
    story: 'Solidity kerjaannya nulis kontrak di blockchain. Salah dikit bisa mahal, jadi hati-hati.',
    drama: 'Dramanya, kontrak yang udah dikirim susah diralat. Salah ketik jadi kenangan abadi.',
    tip: 'Uji dulu di jaringan percobaan sebelum main di jaringan asli.',
  ),
  'sql': (
    story: 'SQL itu tukang tanya ke database. "Eh, siapa aja yang beli kemarin?" Dia yang carikan.',
    drama: 'Dramanya, ada yang jalankan DELETE tanpa WHERE. Satu tabel hilang, satu kantor hening.',
    tip: 'Sebelum hapus atau ubah, cek dulu pakai SELECT dengan syarat yang sama.',
  ),
  'html': (
    story: 'HTML itu kerangka rumah web. Dia bukan bahasa pemrograman, cuma nyusun mana judul, mana gambar.',
    drama: 'Dramanya, orang suka berantem soal dia bahasa pemrograman atau bukan. Dia sih santai aja.',
    tip: 'Pakai tag yang sesuai artinya, biar pembaca layar juga paham.',
  ),
  'css': (
    story: 'CSS tukang dandan web. Warna, jarak, posisi, semua dia yang ngatur.',
    drama: 'Dramanya, mau nengahin satu kotak aja dulu bisa bikin orang begadang.',
    tip: 'Akrab sama Flexbox dan Grid, urusan posisi jadi damai.',
  ),
  'bash': (
    story: 'Bash itu asisten di terminal. Kerjaan berulang tinggal suruh dia.',
    drama: 'Dramanya, lupa tanda kutip di nama file berspasi, yang kena hapus bisa salah alamat.',
    tip: 'Selalu bungkus variabel pakai tanda kutip ganda.',
  ),
  'flutter': (
    story:
        'Flutter itu sekali masak, bisa disajikan di Android, iOS, sampai web. Semuanya disusun dari widget.',
    drama: 'Dramanya, widget di dalam widget di dalam widget, tutup kurungnya antre panjang.',
    tip: 'Pecah jadi widget kecil-kecil, kodenya jadi enak dibaca.',
  ),
  'react': (
    story: 'React hobinya motong tampilan jadi komponen. Data berubah, tampilan ikut update sendiri.',
    drama: 'Dramanya, salah atur useEffect, komponennya muter terus kayak gak bisa move on.',
    tip: 'Simpan state seperlunya. Yang bisa dihitung, ya hitung aja.',
  ),
  'reactnative': (
    story: 'React Native itu React yang merantau ke HP. Nulis JavaScript, jadinya app mobile.',
    drama: 'Dramanya, di Android aman, eh di iPhone tampilannya geser sendiri.',
    tip: 'Tes di dua platform sejak awal, jangan nunggu mau rilis.',
  ),
  'nextjs': (
    story: 'Next.js itu React yang udah lengkap bawaannya: halaman, routing, sampai render di server.',
    drama: 'Dramanya, komponen server dan komponen client sering ketuker kamar.',
    tip: 'Biarkan di server dulu, baru pindah ke client kalau butuh klik dan state.',
  ),
  'vue': (
    story: 'Vue itu ramah banget sama pemula. Bisa dipakai dikit dulu, nanti nambah pelan-pelan.',
    drama: 'Dramanya, punya dua gaya nulis, Options dan Composition, warganya terbagi dua kubu.',
    tip: 'Pemula boleh mulai dari mana saja, yang penting konsisten dalam satu proyek.',
  ),
  'nuxt': (
    story: 'Nuxt itu kakaknya Vue yang ngurusin routing dan render server biar kamu gak pusing.',
    drama: 'Dramanya, file ditaruh di folder yang salah, halamannya langsung gak diakui.',
    tip: 'Ikuti susunan foldernya, routing bakal jadi otomatis.',
  ),
  'angular': (
    story: 'Angular itu paket komplit dari Google. Aturannya jelas, cocok buat tim besar.',
    drama: 'Dramanya, sekali bikin komponen, berkas dan istilahnya udah kayak daftar tamu hajatan.',
    tip: 'Kuasai service dan dependency injection, itu tulang punggungnya.',
  ),
  'svelte': (
    story: 'Svelte kerjanya pas build, jadi hasil akhirnya enteng. Kodenya juga pendek.',
    drama: 'Dramanya, anaknya masih kalah terkenal, padahal penggemarnya setia banget.',
    tip: 'Nikmati reaktivitas bawaannya, jangan bawa kebiasaan framework lain.',
  ),
  'astro': (
    story: 'Astro doyan website konten. JavaScript cuma dikirim kalau memang perlu.',
    drama: 'Dramanya, dia nolak kirim JavaScript kalau gak perlu, sampai ada yang kaget tombolnya diam.',
    tip: 'Kasih tanda client pada komponen yang memang harus interaktif.',
  ),
  'tailwindcss': (
    story: 'Tailwind itu dandan pakai stiker kelas kecil-kecil langsung di HTML.',
    drama: 'Dramanya, ada yang bilang kelasnya kepanjangan, tapi abis nyoba malah gak mau pulang.',
    tip: 'Kalau pola kelasnya berulang, jadikan komponen.',
  ),
  'node': (
    story: 'Node.js yang ngajak JavaScript keluar dari browser buat kerja di server.',
    drama: 'Dramanya, dia cuma satu jalur utama. Dikasih kerjaan berat, antrean di belakang ngomel.',
    tip: 'Pakai yang asynchronous, jangan bikin jalur utama macet.',
  ),
  'express': (
    story: 'Express itu resepsionis Node.js yang simpel: ada request, diarahkan ke tujuan.',
    drama: 'Dramanya, lupa panggil next di middleware, tamunya nunggu di lobi selamanya.',
    tip: 'Bikin satu penangan error di paling akhir.',
  ),
  'nestjs': (
    story: 'NestJS itu Node.js yang disiplin. Semua ada modul dan tempatnya.',
    drama: 'Dramanya, mau nambah satu fitur kecil, yang dibuat module, controller, dan service.',
    tip: 'Manfaatkan CLI-nya, berkas dibuatin otomatis.',
  ),
  'laravel': (
    story: 'Laravel itu primadona PHP. Login, database, routing, udah disiapin enak.',
    drama:
        'Dramanya, saking banyak sihirnya, kadang bingung siapa yang diam-diam manggil query berkali-kali.',
    tip: 'Waspada masalah N+1, pakai eager loading.',
  ),
  'symfony': (
    story: 'Symfony itu PHP gaya korporat, komponennya malah dipinjam banyak proyek lain.',
    drama: 'Dramanya, konfigurasinya detail banget, yang gak sabaran keburu cemberut.',
    tip: 'Pelajari service container, sisanya lebih masuk akal.',
  ),
  'django': (
    story: 'Django itu Python yang bawa koper lengkap: admin, login, database, tinggal pakai.',
    drama: 'Dramanya, lupa matikan DEBUG di server asli, rahasia dapur kelihatan semua tetangga.',
    tip: 'Matikan DEBUG dan simpan kunci rahasia di luar kode saat rilis.',
  ),
  'flask': (
    story: 'Flask itu Python versi minimalis. Mulai kecil, tambah sendiri sesuai butuh.',
    drama: 'Dramanya, awalnya cuma satu file, lama-lama jadi satu file isi segalanya.',
    tip: 'Pecah pakai blueprint sebelum terlanjur kusut.',
  ),
  'fastapi': (
    story: 'FastAPI jago bikin API di Python, ngebut, dokumentasinya jadi otomatis.',
    drama: 'Dramanya, ada yang nulis fungsi async tapi di dalamnya masih nunggu cara lama. Jadinya lemot.',
    tip: 'Tulis tipe data dengan benar, validasi dan dokumentasi ikut beres.',
  ),
  'springboot': (
    story: 'Spring Boot itu cara Java bikin server tanpa ribet setting dari nol.',
    drama: 'Dramanya, anotasinya bertebaran, pemula bingung siapa yang sebenarnya kerja.',
    tip: 'Pahami dependency injection dulu, anotasinya jadi masuk akal.',
  ),
  'rails': (
    story: 'Rails itu Ruby yang prinsipnya ikut kebiasaan aja, jadi gak banyak ngatur.',
    drama: 'Dramanya, nama file gak sesuai kebiasaan, dia pura-pura gak kenal.',
    tip: 'Ikuti aturan penamaannya, hidupmu bakal ringan.',
  ),
  'dotnet': (
    story: '.NET itu rumah besarnya C#. Web, desktop, sampai game ada kamarnya.',
    drama: 'Dramanya, nama keluarganya banyak: Framework, Core, sampai tinggal .NET. Tamu pada bingung.',
    tip: 'Untuk proyek baru, pakai .NET versi terbaru yang didukung jangka panjang.',
  ),
  'android': (
    story: 'Android itu pasarnya rame banget. Bikinnya sekarang banyak pakai Kotlin.',
    drama: 'Dramanya, layar HP orang macam-macam, di satu HP cantik, di HP lain kepotong.',
    tip: 'Uji di beberapa ukuran layar dan tangani rotasi.',
  ),
  'ios': (
    story: 'iOS itu komplek eksklusif Apple. Masuknya lewat Swift dan Xcode.',
    drama: 'Dramanya, mau masuk App Store diperiksa dulu, ditolak satpam Apple itu hal biasa.',
    tip: 'Baca panduan review Apple sebelum kirim aplikasi.',
  ),
};

const generalGossip = (
  story: 'Di kampung ngoding ini warganya macem-macem. Ada yang jago bikin web, ada yang pegang aplikasi HP, ada yang sibuk ngurus data. Pilih satu kategori, nanti aibnya dibongkar.',
  drama: 'Dramanya, banyak yang pengen belajar semuanya sekaligus. Minggu pertama semangat, minggu kedua bingung mau lanjut yang mana.',
  tip: 'Pilih satu dulu, bikin satu proyek kecil sampai jadi. Baru lirik tetangga sebelah.',
);

const teasers = [
  'Sstt, yang ini lagi diomongin anak-anak ngoding.',
  'Katanya sih, abis baca ini ada yang langsung buka laptop.',
  'Jangan bilang siapa-siapa, ada ilmu daging di dalamnya.',
  'Tetangga sebelah udah baca, masa kamu belum?',
  'Ini nih yang bikin grup programmer rame semalem.',
];

const interjections = [
  'Eh bentar, bagian ini jangan dilewat. Ini inti omongannya.',
  'Nah lho, mulai seru. Dengerin baik-baik.',
  'Sini merapat, rahasianya dibuka di sini.',
  'Yang suka asal copas biasanya kepeleset di bagian ini.',
  'Masih nyimak kan? Gosipnya belum selesai.',
  'Ini bagian yang sering bikin orang bilang, oh gitu toh.',
];

Gossip gossipFor(String category) =>
    category.split(' ').map((tag) => gossip[tag.replaceFirst('#', '')]).nonNulls.firstOrNull ?? generalGossip;

String teaserFor(String title) => teasers[title.hashCode.abs() % teasers.length];

List<String> splitSections(String markdown) {
  final sections = <List<String>>[[]];
  var inCode = false;
  for (final line in markdown.split('\n')) {
    final trimmed = line.trimLeft();
    if (trimmed.startsWith('```') || trimmed.startsWith('~~~')) inCode = !inCode;
    if (!inCode && RegExp(r'^#{1,3}\s').hasMatch(line) && sections.last.any((l) => l.trim().isNotEmpty)) {
      sections.add([]);
    }
    sections.last.add(line);
  }
  return [for (final section in sections) section.join('\n')];
}
