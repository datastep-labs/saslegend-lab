# SASLegend in DataStep Studio

**Keep the SASLegend trainer open.** Use only your own Codespace and practice data.

## 1. Bring your draft into Studio

Copy this private pairing code into **DataStep Studio** beside Solution in [SASLegend](https://saslegend.vercel.app/). Choose **Send draft**. Keep the sync window open.

```text
PAIR_CODE
```

Treat this code like a password. Keep the forwarded port private. Never publish this file or send the code to someone else. The trainer remembers it for this tab.

If prompted, sign in to GitHub. If sync loses its connection during sign in, send again. If the editor doesn't open your draft, use **Ctrl+P** or **Cmd+P** and type the filename from the sync window. Look under **work**.

## 2. Connect SAS OnDemand for Academics

Press **F1** and choose **DataStep Studio: Add New Connection Profile**. Select **SAS OnDemand for Academics**, your home region and your SAS user ID. Select **Connect Now** and enter your password in DataStep Studio. [Register or check your region on the SAS website](https://welcome.oda.sas.com/). Your Studio session is separate from the trainer.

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

* **No Studio controls** · Run **Developer: Reload Window** once, then **DataStep Studio: Check Setup**.
* **No sync** · Check port 8765 under Ports. Run **Tasks: Run Task** then **SASLegend: Start draft sync** if the port is missing. Reconnect from the trainer.
* **No pairing needed** · Open a file under **challenges** with Ctrl+P or Cmd+P, for example [Q01](challenges/Q01.sas) or [Q1022](challenges/Q1022.sas). You can also drag a downloaded challenge into Studio and import the saved .sas file in the trainer.
* [Stop your Codespace](https://github.com/codespaces) when you finish to conserve your included compute time. Delete it when you no longer need its storage.
