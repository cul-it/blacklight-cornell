# 📝 Changelog Workflow

How release notes get written at the end of each sprint, automatically.

> **TL;DR:** Open the `dev → main` PR. A bot opens a release-notes PR into `dev`. Merge it, then merge `dev → main`. Done.

---

## 🔄 The Sprint Cycle

```mermaid
flowchart TD
    A[🏁 Sprint starts] --> B[👩‍💻 Devs merge PRs into dev]
    B --> C[📬 Open PR: dev → main]
    C --> D[🤖 Bot opens release-notes PR into dev -- 📝 manual notes can be added here ]
    D --> E[✅ Review & merge release-notes PR]
    E --> F[🔁 dev → main PR picks up the notes]
    F --> G[🚀 Merge dev → main]
    G --> A
```

---

## 👣 Step by Step

| # | You do | What happens automatically | Tests run? |
|---|--------|----------------------------|-------------|
| 1 | Merge feature PRs into `dev` | A **draft** of the notes is saved in the GitHub Actions run (download only, nothing changes) | ✅ Yes |
| 2 | Open the `dev → main` PR | Bot opens a **release-notes PR** (`copilot-changelog-pr-###`) into `dev` | ✅ Yes, on the `dev → main` PR |
| 3 | Review & merge the release-notes PR | Nothing new is created | ⏭️ **No** |
| 4 | Update the `dev → main` PR with the notes | Bot sees notes already exist and **skips** | ⏭️ **No** (only `CHANGELOG.md` changed) |
| 5 | Merge `dev → main` | Nothing | n/a |

🔁 **Next sprint:** new `dev → main` PR = new PR number = fresh release-notes PR.

---

## 🧠 How the Bot Avoids Duplicates

Each sprint's entry in `CHANGELOG.md` includes a hidden tag naming the `dev → main` PR it belongs to:

```md
## 2026-12-01 - Sprint release (dev -> main)
<!-- changelog-release-pr: #2600 -->
```

```mermaid
flowchart LR
    A[dev → main PR updated] --> B{Tag for this PR<br/>already in dev's CHANGELOG.md?}
    B -- No --> C[📝 Create / update release-notes PR]
    B -- Yes --> D[⏭️ Skip, notes already merged]
```

- **Don't delete that hidden tag.** It's what stops a second release-notes PR.
- It doesn't show when you view the file on GitHub.

---

## 🧪 When Integration Tests (Jenkins) Are Skipped

Jenkins skips the test suite when **either** is true:

- The branch is a release-notes branch (`copilot-changelog-*`)
- `CHANGELOG.md` is the **only** file changed, compared to either:
  - the branch's last Jenkins build, **or**
  - the branch it merges into (`dev` for plain branches)

Skipped builds still show ✅ on GitHub, so you can merge.

> 💡 Hand-edited changelog branches are skipped too, even on their first build. Change any other file and the tests run.

---

## 🛠️ Running It by Hand

**Actions → Changelog Automation (Copilot) → Run workflow**

| Option | Choices | Use it for |
|--------|---------|------------|
| `compare_branch` | any branch (default `dev`) | What to compare against `main` |
| `mode` | `draft` / `official` | `draft` = preview download only · `official` = opens a release-notes PR |
| `pr_strategy` | `github-api` / `merge-commits` | How PRs are found (leave default) |

---

## ❓ Common Questions

**The notes are wrong. Can I fix them?**
Yes. Edit `CHANGELOG.md` on the release-notes PR before merging.

**Where's the writing style for the notes defined?**
`.github/release-notes-instructions.md`

---

## 📂 Files Involved

| File | What it does |
|------|--------------|
| `.github/workflows/changelog-copilot.yml` | The automation |
| `.github/release-notes-instructions.md` | Writing style for the notes |
| `jenkins/Jenkinsfile` | Skips tests for changelog-only changes |
| `CHANGELOG.md` | The release notes themselves |
