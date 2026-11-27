# Madinah Apps — Practice Project

This project turns the Madinah Market website (**www.taqwaacenter.com**) into
two practice apps, built for free by **GitHub Actions**:

- **Android:** a real app file (APK) you can install on your phone or tablet.
- **iPhone:** a preview — a screenshot of the website running inside an
  iPhone simulator on GitHub's Mac computers.

**Practice only.** This is NOT for Google Play or the App Store. There are no
store keys and no secrets in this project. The apps just open the website, so
the phone needs internet for them to work.

---

## Step 1 — Make the GitHub repo

1. Go to **github.com** and sign in.
2. Click **+** (top right) → **New repository**.
3. Name it exactly: `madinah-apps-practice`
4. Choose **Public** (public repos get free build minutes, including the Mac
   minutes for iPhone — and this project has nothing secret in it).
5. Click **Create repository**.

## Step 2 — Upload this project

1. Open the ZIP you received and extract it.
2. In the new repo, click **uploading an existing file**.
3. Drag in **everything inside** the extracted folder — the `android` folder,
   the `ios` folder, the `.github` folder, and this README.
   (Drag the *contents*, not the folder itself, so nothing lands in a wrong
   extra folder. The `.github` folder is hidden on some computers — if you
   don't see it, turn on "show hidden files".)
4. Click **Commit changes**.

## Step 3 — Run the build

1. In the repo, click the **Actions** tab.
2. On the left, click **Build practice apps**.
3. Click **Run workflow** → **Run workflow** (green button).
4. Wait a few minutes until both jobs show a green check mark ✓.
   (If a job is red, tell Muse and send a screenshot of the error.)

## Step 4 — Get your Android app

1. On the finished run page, scroll down to **Artifacts**.
2. Download **android-apk** and open the ZIP — inside is `app-debug.apk`.
3. Send that file to your Android phone or tablet and tap it to install.
   If Android asks, allow "install from this source" — this is a practice
   (debug) build, so Android may warn you; that is normal for practice apps.
4. Open **Madinah Practice** — it loads the website like an app.

## Step 5 — See the iPhone preview

1. On the same run page, download the **ios-preview** artifact.
2. Inside is a screenshot (`ios-preview.png`): the website running inside an
   iPhone, built and launched by GitHub's Mac — proof the iOS half works.

**Honest note about iPhone:** this preview runs in a *simulator* only.
Putting the app on a real iPhone needs Apple's signing (your Apple Developer
certificates) — that is a later lesson. Nothing here touches the App Store.

---

## How it works (the short version)

- `android/` — a small Android app with one job: show the website full-screen.
  GitHub builds it with `./gradlew assembleDebug`. Debug builds sign
  themselves automatically, so no key is needed for practice.
- `ios/` — the same idea for iPhone, written in Swift.
  GitHub builds it on a Mac with `xcodebuild`, installs it in a simulator,
  opens it, and takes the screenshot.
- `.github/workflows/build-apps.yml` — the recipe GitHub follows when you
  press **Run workflow**. It also runs by itself whenever you push a change.

You can repeat the build as many times as you like — it is free on a public
repo, and every run gives you a fresh APK and a fresh screenshot.
