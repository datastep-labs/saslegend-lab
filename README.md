# SASLegend lab

Run and debug your own SASLegend challenges in a browser with DataStep Studio and SAS OnDemand for Academics.

[Open or resume the lab in GitHub Codespaces](https://codespaces.new/datastep-labs/saslegend-lab?quickstart=1) · [Choose a challenge](https://saslegend.vercel.app/) · [Paper library](https://saslegend.vercel.app/papers/)

Use your personal GitHub account and a two core machine. [GitHub usage limits](https://docs.github.com/en/billing/concepts/product-billing/github-codespaces) apply. The [DataStep Studio debuggers](https://marketplace.visualstudio.com/items?itemName=datastep-labs.datastep-studio) are Professional features included during Early Access through March 31, 2027.

The lab installs DataStep Studio, Python, Java and SASPy. Open **START-HERE.md** in your Codespace for your private pairing code and setup steps. You need a free [SAS OnDemand for Academics account](https://welcome.oda.sas.com/).

## Try a challenge

* [Q01 · The phantom discount](challenges/Q01.sas) explores how missing prices differ from free items.
* [Q56](challenges/Q56.sas) starts a series inspired by Ron Cody’s work on longitudinal data.
* [Q1022 · Choose the ledger rule](challenges/Q1022.sas) explores %SYSFUNC and IFC.

Use Ctrl+P or Cmd+P in Studio to find any challenge by ID. Every file contains its reading, prepared inputs, expected output examples and inline checks. Write your own program and press F4. Return to the trainer for the official Attempt.

## Draft privacy

Keep port 8765 private. Your trainer tab exchanges solution text with your own Codespace through the sync window. Pairing never requires SAS credentials. Never enter private data in practice programs. Your personal drafts in work/ and the generated guide are ignored by Git. Never commit credentials or changes containing personal data.

If the setup command fails, run `bash .devcontainer/setup.sh` in the Codespace terminal, then use **Tasks: Run Task** and **SASLegend: Start draft sync**. For a fresh pairing code, remove only your private ~/.saslegend/pair file and restart the Codespace.

## Learn to pause a run

[Follow the illustrated %pry tutorial](https://saslegend.vercel.app/pry/). Run [row.sas](tutorial/row.sas) or [loop.sas](tutorial/loop.sas) with F4 after connecting to SAS OnDemand.
