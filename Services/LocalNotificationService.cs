using Microsoft.Maui.Storage;

namespace HealthandLife_App.Services
{
    public class LocalNotificationService : ILocalNotificationService
    {
        private const string LastScheduleKey = "hydration_reminders_last_schedule_utc";
        private readonly ILoggerService _loggerService;

        public LocalNotificationService(ILoggerService loggerService)
        {
            _loggerService = loggerService;
        }

        public void ScheduleHydrationReminders(int intervalMinutes = 120, int count = 4)
        {
            if (intervalMinutes <= 0 || count <= 0)
                return;

            // Avoid duplicating alarms every time Dashboard is rendered.
            var lastScheduled = Preferences.Default.Get(LastScheduleKey, string.Empty);
            var today = DateTime.UtcNow.ToString("yyyy-MM-dd");
            if (lastScheduled == today)
                return;

#if ANDROID
            AndroidLocalReminderScheduler.Schedule(intervalMinutes, count, _loggerService);
            Preferences.Default.Set(LastScheduleKey, today);
#else
            _loggerService.newLog("[LOCAL NOTIFICATIONS] - Platform without native scheduler yet.");
#endif
        }
    }
}
