import { createClient } from "https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm";
import { SUPABASE_URL, SUPABASE_ANON_KEY, BUCKET } from "./config.js";

export const sb = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
export const $ = s => document.querySelector(s);

/** Today's date in Danish time. */
export function today() {
  const [y, m, d] = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Europe/Copenhagen", year: "numeric", month: "2-digit", day: "2-digit"
  }).format(new Date()).split("-").map(Number);
  return { y, m, d };
}
/** Highest door that may be opened today (same rule as the database). */
export function openUpTo() {
  const t = today();
  if (t.m === 12) return Math.min(t.d, 24);
  if (t.m === 1) return 24;
  return 0;
}

export function imageUrl(path) {
  if (!path) return "";
  return sb.storage.from(BUCKET).getPublicUrl(path).data.publicUrl;
}

export function toast(msg) {
  const t = $("#toast");
  t.textContent = msg;
  t.classList.add("on");
  clearTimeout(toast.h);
  toast.h = setTimeout(() => t.classList.remove("on"), 2600);
}

/** Show a door's content in the dialog. All values go in as text, never HTML. */
export function showDoor(day, d = {}) {
  $("#dTitle").textContent = `${day}. december${d.title ? " · " + d.title : ""}`;
  const b = $("#dBody");
  b.replaceChildren();
  const u = imageUrl(d.image_path);
  if (u) { const i = document.createElement("img"); i.src = u; i.alt = d.title || `Billede til låge ${day}`; b.append(i); }
  if (d.body) { const p = document.createElement("p"); p.textContent = d.body; b.append(p); }
  if (typeof d.link === "string" && /^https:\/\//.test(d.link)) {
    const a = document.createElement("a"); a.href = d.link; a.target = "_blank"; a.rel = "noopener"; a.textContent = d.link; b.append(a);
  }
  if (!b.childNodes.length) { const p = document.createElement("p"); p.className = "empty"; p.textContent = "Denne låge er stadig tom — kig forbi igen senere ✦"; b.append(p); }
  $("#dlg").showModal();
}
export function wireDialog() {
  $("#dClose").onclick = () => $("#dlg").close();
  $("#dlg").addEventListener("click", e => { if (e.target === $("#dlg")) $("#dlg").close(); });
}
