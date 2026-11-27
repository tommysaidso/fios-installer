# 🎬 ABAI FIOS — Studio Setup (for Kayden)

Hey Kayden! You're turning this PC into an AI film studio. It's **3 easy parts** — each one is
just *"download a file, double-click it, wait."* Most of the time the computer does the work by
itself. Total time about an hour. **You've got this. 👍**

> 💡 **You cannot break anything here.** If something looks weird or stuck, snap a photo with your
> phone and text your dad. That's it. No stress.

---

## ✔️ Quick check before you start
- [ ] This is the **new PC with the RTX 5060**.
- [ ] It's connected to the **internet** (a network cable is best if you have one).
- [ ] You've got about **an hour** — mostly just waiting while it downloads.

---

## 🟦 PART 1 — Update the graphics driver (~5 min)
1. Open the web browser. Go to **https://www.nvidia.com/download/index.aspx**
2. Choose: **GeForce RTX 50 Series → RTX 5060 → Windows 11 → Search → Download.**
3. Run the downloaded file → click **Agree** → **Express** → let it finish.
4. **Restart the computer.**

*(The screen might blink once while it installs — totally normal.)*

---

## 🟦 PART 2 — Install the studio (the big one, ~30–40 min)
1. Go to: **https://github.com/tommysaidso/fios-installer/releases/latest**
2. Under **Assets**, click **`Install-FIOS.bat`** to download it.
   *(If the browser says "this file could be harmful," click **Keep** — it's our file, it's safe.)*
3. Open your **Downloads** folder and **double-click `Install-FIOS.bat`**.
4. A box asks *"Do you want to allow this app…"* → click **Yes**.
5. A black window opens and starts working. **Leave it alone** — it's downloading the AI engine and
   art models. Go grab a snack ☕. This is the long part.
6. When it prints **DONE** and *"Press any key,"* Part 2 is finished.

✅ **How you know it worked:** near the end the black window shows **`CUDA OK: True 12.8`**. That
means the graphics card is ready. 🎉

---

## 🟦 PART 3 — Install the extra studio tools (~10 min)
1. Same page (**https://github.com/tommysaidso/fios-installer/releases/latest**), download
   **`Install-Studio-Tools.bat`**. This release also bundles the librarian helper
   scripts for the desktop shortcuts: `Install-Librarian-Shortcuts.ps1` and
   `librarian-session.ps1`.
2. **Double-click it** → click **Yes**.
3. Leave it running — it installs Node, GitHub, Cloudflare, and Google Cloud automatically.
4. When it says **DONE**, close it.

*(Your dad / Tommy set up the logins for these later — you just get them installed. Nothing to type.)*

---

## 🟦 PART 4 — Turn it on & sign in (~5 min)
1. On the desktop, **double-click "Start ComfyUI."** A window opens — wait for **"Starting server,"**
   then leave it open.
2. Open the browser → **https://scripts2clips.com/login**
3. **Sign in** (your dad has the email + password — ask him).
4. Click **Dashboard**. If it asks *"Do you have ComfyUI running?"* →
   **Yes, running** → type **`http://127.0.0.1:8188`** → **Check Node** → **Save**.

🎉 **Done — the studio is live!** Try making something on the FIOS screen.

---

## 📞 If anything goes wrong
- **You can't break it — relax.** Take a photo of the screen and text your dad.
- If they ask for the "log file": open **This PC → C: drive → FIOS folder → `install.log`**,
  right-click it → send it to your dad.
- Tommy can also hop on with **Chrome Remote Desktop** (already on this PC) to look or fix it — so
  you're never stuck by yourself.

## ✅ Final checklist (tick these off)
- [ ] NVIDIA driver updated + computer restarted
- [ ] `Install-FIOS.bat` finished — saw **DONE** and **`CUDA OK: True 12.8`**
- [ ] `Install-Studio-Tools.bat` finished — saw **DONE**
- [ ] **"Start ComfyUI"** shows **"Starting server"**
- [ ] Signed in at **scripts2clips.com** and connected ComfyUI (**Check Node → Save**)

**Thanks Kayden — awesome work! 🙌**
