# Cloud job application workspace

This isolated branch prepares the MIT-licensed [Formwright](https://github.com/KshitijBharambe/Formwright) tool in GitHub Codespaces with a remote desktop. The upstream commit is pinned. The original source is installed outside this repository. No paid AI service is configured, and no applicant data or credentials belong in this public branch.

1. Open a Codespace for this branch using the 2-core machine, only within your free allowance. Set your Codespaces budget to zero / do not authorize billing.
2. On completion of setup, open the **private** forwarded port 6080 (default desktop password: `vscode`). Keep port 4318 and VNC port 5901 unexposed. The Formwright dashboard opens inside the desktop at `http://127.0.0.1:4318`; do not forward its port or disable upstream security checks.
3. For a dummy test, review the example profile before adding any links. For a real application, import a personal configuration archive supplied separately, never commit it. The import command is `bash .devcontainer/import-profile.sh private-profile.zip` from the workspace. Review profile, Sync, select one suitable application and run the queue.
4. Review the employer form and submit manually after checking answers, consent and attachments. CAPTCHA is completed manually in the remote desktop, never bypassed. Do not retry an uncertain submission until confirmed.
5. Stop the Codespace after use to conserve your included compute allowance.

The GitHub connector cannot provision or control a Codespace. Setup and live employer applications have not been tested in a provisioned Codespace. The upstream dashboard supports local use only; the private remote desktop preserves its localhost checks, but this arrangement needs testing. See the upstream SECURITY.md before adding private data. Keep the desktop private at all times. Stop if employer policy prohibits automation.
