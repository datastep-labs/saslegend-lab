# SASLegend in DataStep Studio

[**Connect this workspace**](STUDIO_LINK) &nbsp; · &nbsp; [**Set up SAS OnDemand**](STUDIO_LINKsetup) &nbsp; · &nbsp; [Find my SAS home region](https://welcome.oda.sas.com/)

## 1. Open your challenge

Leave your SASLegend challenge open in this browser. Your Codespace announces itself when it starts. Return to **SASLegend** and choose **Open in Studio** for your challenge. If the workspace hasn’t appeared yet, choose **Connect this workspace** above.

Your draft opens in the **work** folder. Keep the small Studio window open to send saved edits back for review. If the editor stays on this page, press **Ctrl+P** or **Cmd+P** and enter the filename shown in that window.

## 2. Sign in to SAS

On your first visit, choose **Set up SAS OnDemand** above or use the form in the Studio window. Enter your **SAS home region** and **SAS user ID**. Choose **Create Studio profile**, then **Connect Now** in the editor. Enter your password only in DataStep Studio’s password prompt. Check that **WORK** appears in Libraries.

**“No SAS Config name provided”** means Studio needs a connection profile. The form above creates one. You can also press **F1**, select **DataStep Studio: Add New Connection Profile**, choose **SAS OnDemand for Academics**, enter your region and user ID, accept the profile name and choose **Connect Now**. If you already have a profile, use **DataStep Studio: Switch Connection Profile**.

## 3. Run and debug

Write your answer between the two markers in your work file. Keep the prepared input and checks intact. With no text selected, press **F4** to run the full file, create the WORK tables and evaluate the checks. The starter can fail checks until you write your answer.

* **DATA step** · Set a breakpoint inside your step and select **Debug DATA Step** with the cursor in that step. Step through rows and watch variables in the PDV.
* **Macro** · Place the cursor inside your macro and select **Debug Macro**. Copy argument values from a supplied test call into the call pane. Add a breakpoint and select **Start Debug**. Try the second call too.
* **PROC or SQL** · Run the program and inspect the log and output tables in Libraries. The two debuggers apply to DATA steps and macros.

### Try a %pry pause

[Open the illustrated tutorial](https://saslegend.vercel.app/pry/) and run **tutorial/row.sas** or **tutorial/loop.sas** with F4. In a DATA step, type `ls` in the Debug Console to see the row, `n` to step and `c` to continue. For a macro, type `ls` at the SAS Pry prompt to see the local variables, then `c` to resume.

Try `%pry(when=sku = 'Box')` after SET and before your filter in Q01. In Q1022, put `%pry(when=&positive. = 0)` before the DATA statement in your macro. Place each pause on its own line. Remove it before the final save.

## 4. Finish in SASLegend

Debugging costs no points. Revealing the worked answer before passing means zero XP and zero mastery points for this challenge. Save your file. In the trainer choose **Review Studio draft**, check the changes and use **Attempt**. SASLegend runs the original tests again for mastery. Only the code inside the markers returns. Keep SAS credentials out of your code.

## If you need help

* **No Studio controls** · Run **Developer: Reload Window**, then **DataStep Studio: Check Setup**.
* **No connection to the trainer** · Look for private port **8766** under **Ports**. If missing, run **Tasks: Run Task** and choose **SASLegend: Start Studio**. Click the link printed in the terminal.
* **Already editing a file under challenges?** Save your changes. In the trainer, open **DataStep Studio** and use **Download or import a .sas file**. Only files opened from the trainer in **work** sync automatically.
* **Practicing here** · Open [Q01](challenges/Q01.sas), [Q991](challenges/Q991.sas) or [Q1022](challenges/Q1022.sas) and press F4 after setup. Any challenge is available through Ctrl+P or Cmd+P.
* [Stop your Codespace](https://github.com/codespaces) when you finish to conserve your included compute time.
