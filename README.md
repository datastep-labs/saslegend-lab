# SASLegend lab

Run and debug your own SASLegend challenges in a browser with DataStep Studio and SAS OnDemand for Academics.

[Open or resume the lab in GitHub Codespaces](https://codespaces.new/datastep-labs/saslegend-lab?quickstart=1) · [Choose a challenge](https://saslegend.vercel.app/) · [Paper library](https://saslegend.vercel.app/papers/)

Use your personal GitHub account and a two core machine. [GitHub usage limits](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces) apply. The [DataStep Studio debuggers](https://marketplace.visualstudio.com/items?itemName=datastep-labs.datastep-studio) are Professional features included during Early Access through March 31, 2027.

## First visit

1. Open **DataStep Studio** beside Solution in [SASLegend](https://saslegend.vercel.app/#Q01). Sign in to GitHub and open your personal Codespace in the same browser.
2. Return to the trainer and choose **Open Q01 in Studio** when your workspace appears. If it hasn’t appeared, select **Connect this workspace** in **START-HERE.md**.
3. Choose your [SAS OnDemand for Academics](https://welcome.oda.sas.com/) home region and enter your SAS ID. Choose **Create Studio profile**. Back in the editor, click **Connect Now** and enter your SAS password. **WORK** appears under Libraries after a successful connection.
4. Edit your file in **work**, press **F4** and save. Review the saved changes in SASLegend and select **Attempt**.

If you see **No SAS Config name provided**, create the profile before pressing **Connect to SAS**. You can also use **F1 → DataStep Studio: Add New Connection Profile → SAS OnDemand for Academics**.

## Try a challenge

* [Q01 · The phantom discount](challenges/Q01.sas) explores how missing prices differ from free items.
* [Q56](challenges/Q56.sas) starts a series inspired by Ron Cody’s work on longitudinal data.
* [Q1022 · Choose the ledger rule](challenges/Q1022.sas) explores %SYSFUNC and IFC.

Use Ctrl+P or Cmd+P in Studio to find any challenge by ID. Every file contains its reading, prepared inputs, expected output examples and inline checks. Write your own program and press F4. Return to the trainer for the official Attempt.

## Existing Codespaces

For a lab created before automatic discovery, run the following command once in its terminal. This brings in the updated setup without recreating your workspace.

```sh
git pull --ff-only && bash .devcontainer/attach.sh
```

Open the link printed by the command if the browser hasn’t opened it. If Git reports conflicting changes, save a copy of your work before resolving them. Keep port **8766** private. You can restart the service from **Tasks: Run Task → SASLegend: Start Studio**.

## Draft privacy

GitHub controls access to the private forwarded port. The trainer discovers the name of the Codespace through tabs in this browser. Only your editable SAS code goes to the work folder. Saved changes return for review. The lab accepts the SAS region and user ID directly and hands them to DataStep Studio. Enter passwords only in the Studio password prompt. Keep practice data free of private information. The work folder and the generated guide stay out of Git.

## Learn to pause a run

[Follow the illustrated %pry tutorial](https://saslegend.vercel.app/pry/). Run [row.sas](tutorial/row.sas) or [loop.sas](tutorial/loop.sas) with F4 after connecting to SAS OnDemand.
