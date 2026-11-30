// Konfigurasi Database Supabase untuk Liskebita (Aplikasi Piket Kelas)
const SUPABASE_CONFIG = {
  url: 'https://zckaalhcopsuuxqbiylr.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpja2FhbGhjb3BzdXV4cWJpeWxyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODgxMzMzMTMsImV4cCI6MjEwMzcwOTMxM30.1mOkfpvhS_8FcIA_DlXq0A1I14OEkaiskQdnutTLSSc'
};

// Inisialisasi Supabase Client jika library dimuat
let supabaseClient = null;
if (typeof window !== 'undefined' && window.supabase) {
  supabaseClient = window.supabase.createClient(SUPABASE_CONFIG.url, SUPABASE_CONFIG.anonKey);
}

// Fallback data akun lokal jika offline atau query Supabase gagal
// Akan otomatis ditimpa oleh syncAccountsFromSupabase() saat terhubung
const DB_ACCOUNTS = [
  // 1. ADMIN (Tabel: admin)
  {
    role: 'Admin',
    name: 'Admin Piket',
    username: 'admin',
    email: 'admin@piket.com',
    pass: 'xirpl12026',
    id: 3,
    table: 'admin'
  },

  // 2. GURU (Tabel: guru)
  {
    role: 'Guru',
    name: 'NUR FITRIYAH RAHMAH, S. Pd., M.M., Gr.',
    username: '198001012005011001',
    nip: '198001012005011001',
    jabatan: 'Wali Kelas XI RPL 1',
    email: 'nurfitriyahsmk@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 1,
    table: 'guru'
  },
  {
    role: 'Guru',
    name: 'SUSYANI, S.Pd., M.M.',
    username: '198203152006042002',
    nip: '198203152006042002',
    jabatan: 'Waka Kesiswaan',
    email: 'susyanismk@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 2,
    table: 'guru'
  },

  // 3. SISWA (Tabel: siswa)
  {
    role: 'Siswa',
    name: 'AHMAD FEBRIANUR',
    username: '2025.0001',
    nis: '2025.0001',
    email: 'febrixirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 1,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'AHMAD KHAFIDZ',
    username: '2025.0002',
    nis: '2025.0002',
    email: 'khafidzxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 2,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'AISYAH NAJAILA',
    username: '2025.0003',
    nis: '2025.0003',
    email: 'aisyahxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 3,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ANDINI LYSTA JULIANTI',
    username: '2025.0004',
    nis: '2025.0004',
    email: 'andinixirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 4,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ANNISA MARDHATILLAH',
    username: '2025.0005',
    nis: '2025.0005',
    email: 'annisaxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 5,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ANNIYU INDIRA RESAL',
    username: '2025.0006',
    nis: '2025.0006',
    email: 'anniyuxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 6,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ANUGRAH ADRIYANZAH',
    username: '2025.0007',
    nis: '2025.0007',
    email: 'anugrahxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 7,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ARIS SATRIAWAN',
    username: '2025.0008',
    nis: '2025.0008',
    email: 'arisxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 8,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'ASSIFA NURUL HIDAYAH',
    username: '2025.0009',
    nis: '2025.0009',
    email: 'assifaxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 9,
    table: 'siswa'
  },
  {
    role: 'Siswa',
    name: 'AULIA INDRI FEBRIYANTI',
    username: '2025.0010',
    nis: '2025.0010',
    email: 'auliaxirpl@smkn1tgt.sch.id',
    pass: 'xirpl12026',
    id: 10,
    table: 'siswa'
  }
];

// Ambil daftar akun terbaru langsung dari Supabase untuk dropdown login
async function syncAccountsFromSupabase() {
  if (!supabaseClient && typeof window !== 'undefined' && window.supabase) {
    supabaseClient = window.supabase.createClient(SUPABASE_CONFIG.url, SUPABASE_CONFIG.anonKey);
  }
  if (!supabaseClient) return DB_ACCOUNTS;

  try {
    const [adminRes, guruRes, siswaRes] = await Promise.all([
      supabaseClient.from('admin').select('*').order('id', { ascending: true }),
      supabaseClient.from('guru').select('*').order('id', { ascending: true }),
      supabaseClient.from('siswa').select('*').order('id', { ascending: true })
    ]);

    const liveAccounts = [];

    if (adminRes.data) {
      adminRes.data.forEach(a => {
        liveAccounts.push({
          role: 'Admin',
          name: a.nama || 'Admin Piket',
          username: a.username,
          email: a.email || a.username,
          pass: a.password,
          id: a.id,
          table: 'admin'
        });
      });
    }

    if (guruRes.data) {
      guruRes.data.forEach(g => {
        liveAccounts.push({
          role: 'Guru',
          name: g_name(g.nama_guru),
          username: g.nip,
          nip: g.nip,
          jabatan: g.jabatan,
          email: g.email || g.nip,
          pass: g.password,
          id: g.id,
          table: 'guru'
        });
      });
    }

    if (siswaRes.data) {
      siswaRes.data.forEach(s => {
        liveAccounts.push({
          role: 'Siswa',
          name: (s.nama_siswa || '').trim(),
          username: s.nis,
          nis: s.nis,
          email: s.email || s.nis,
          pass: s.password,
          id: s.id,
          table: 'siswa'
        });
      });
    }

    if (liveAccounts.length > 0) {
      DB_ACCOUNTS.splice(0, DB_ACCOUNTS.length, ...liveAccounts);
    }
  } catch (err) {
    console.warn('Gagal sinkronisasi dropdown dari Supabase:', err);
  }

  return DB_ACCOUNTS;
}

// Otomatis jalankan sinkronisasi saat halaman dimuat dan kirim event 'supabase-accounts-synced'
if (typeof window !== 'undefined') {
  window.addEventListener('DOMContentLoaded', async () => {
    await syncAccountsFromSupabase();
    window.dispatchEvent(new CustomEvent('supabase-accounts-synced', { detail: DB_ACCOUNTS }));
  });
}

// Helper autentikasi login (Mendukung login via Email, Username, NIS, atau NIP)
async function authenticateUser(identifierInput, password) {
  const query = identifierInput.trim().toLowerCase();

  if (!supabaseClient && typeof window !== 'undefined' && window.supabase) {
    supabaseClient = window.supabase.createClient(SUPABASE_CONFIG.url, SUPABASE_CONFIG.anonKey);
  }

  // 1. Cek langsung dari Supabase secara realtime
  if (supabaseClient) {
    try {
      // Cek tabel Admin
      const { data: adminList } = await supabaseClient
        .from('admin')
        .select('*')
        .eq('password', password);

      if (adminList) {
        const matchedAdmin = adminList.find(a =>
          (a.email && a.email.toLowerCase() === query) ||
          (a.username && a.username.toLowerCase() === query)
        );
        if (matchedAdmin) {
          return {
            success: true,
            user: {
              role: 'Admin',
              name: matchedAdmin.nama || 'Admin Piket',
              username: matchedAdmin.username,
              email: matchedAdmin.email || matchedAdmin.username,
              id: matchedAdmin.id
            }
          };
        }
      }

      // Cek tabel Guru (Bisa via Email atau NIP)
      const { data: guruList } = await supabaseClient
        .from('guru')
        .select('*')
        .eq('password', password);

      if (guruList) {
        const matchedGuru = guruList.find(g =>
          (g.email && g.email.toLowerCase() === query) ||
          (g.nip && g.nip.toLowerCase() === query)
        );
        if (matchedGuru) {
          return {
            success: true,
            user: {
              role: 'Guru',
              name: g_name(matchedGuru.nama_guru),
              nip: matchedGuru.nip,
              jabatan: matchedGuru.jabatan,
              email: matchedGuru.email || matchedGuru.nip,
              id: matchedGuru.id
            }
          };
        }
      }

      // Cek tabel Siswa (Bisa via Email atau NIS)
      const { data: siswaList } = await supabaseClient
        .from('siswa')
        .select('*')
        .eq('password', password);

      if (siswaList) {
        const matchedSiswa = siswaList.find(s =>
          (s.email && s.email.toLowerCase() === query) ||
          (s.nis && s.nis.toLowerCase() === query)
        );
        if (matchedSiswa) {
          return {
            success: true,
            user: {
              role: 'Siswa',
              name: (matchedSiswa.nama_siswa || '').trim(),
              nis: matchedSiswa.nis,
              email: matchedSiswa.email || matchedSiswa.nis,
              id: matchedSiswa.id
            }
          };
        }
      }
    } catch (e) {
      console.warn('Query Supabase realtime gagal, beralih ke daftar lokal DB:', e);
    }
  }

  // 2. Fallback pencocokan data lokal terintegrasi
  const match = DB_ACCOUNTS.find(a =>
    (a.email && a.email.toLowerCase() === query) ||
    (a.username && a.username.toLowerCase() === query) ||
    (a.nis && a.nis.toLowerCase() === query) ||
    (a.nip && a.nip.toLowerCase() === query)
  );

  if (match) {
    if (match.pass === password) {
      return { success: true, user: match };
    } else {
      return { success: false, message: 'Kata sandi salah. Sandi: xirpl12026' };
    }
  }

  return { success: false, message: 'Akun tidak ditemukan di database Supabase.' };
}

function g_name(name) {
  return name || 'Guru Piket';
}
