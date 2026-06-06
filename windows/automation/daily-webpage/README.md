# Daily Webpage Automation

This feature opens the configured webpage once per day on workstation unlock.

For task-focused instructions, use:

- [Install daily webpage task](../../../docs/how-to/install-daily-webpage-task.md)
- [Uninstall daily webpage task](../../../docs/how-to/uninstall-daily-webpage-task.md)

Runtime details:

- Scheduled task: `OpenDailyPageOnUnlock`
- Copied scripts: `C:\Scripts\open_daily_page.ps1`, `C:\Scripts\open_daily_page.vbs`
- Log: `%LOCALAPPDATA%\DailyWebpage\run.log`
- Run guard: `%LOCALAPPDATA%\DailyWebpage\YYYY-MM-DD.flag`
- Trigger: workstation unlock
