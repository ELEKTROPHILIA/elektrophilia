// Pega aquí los dos datos de tu proyecto de Supabase.
// Usa la clave pública (anon o publishable). NUNCA la secreta (service_role).
const SUPABASE_URL = "https://ctdotswyjpxciffdfspj.supabase.co";
const SUPABASE_KEY = "sb_publishable_V-KTN343MN7rrr5w8PKGJQ_cLUXPToD";
const db = SUPABASE_URL && window.supabase ? supabase.createClient(SUPABASE_URL, SUPABASE_KEY) : null;
