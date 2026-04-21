using Android.App;
using Android.Content;
using Android.OS;
using Microsoft.Maui.ApplicationModel;

namespace HealthandLife_App.Services
{
    internal static class AndroidLocalReminderScheduler
    {
        internal const string ChannelId = "hydration_channel";
        internal const string ChannelName = "Hydration reminders";

        public static void Schedule(int intervalMinutes, int count, ILoggerService loggerService)
        {
            var context = Platform.AppContext;
            var alarmManager = context.GetSystemService(Context.AlarmService) as AlarmManager;
            if (alarmManager is null)
            {
                loggerService.newLog("[LOCAL NOTIFICATIONS] - AlarmManager unavailable.");
                return;
            }

            EnsureChannel(context);

            var now = DateTimeOffset.UtcNow;
            for (var i = 1; i <= count; i++)
            {
                var triggerAt = now.AddMinutes(intervalMinutes * i).ToUnixTimeMilliseconds();
                var requestCode = 1000 + i;
                using var intent = new Intent(context, typeof(HydrationReminderReceiver));
                intent.PutExtra("title", "Hidratacion");
                intent.PutExtra("message", "Es momento de beber agua.");
                intent.PutExtra("notificationId", requestCode);

                var pendingIntent = PendingIntent.GetBroadcast(
                    context,
                    requestCode,
                    intent,
                    PendingIntentFlags.Immutable | PendingIntentFlags.UpdateCurrent);

                if (Build.VERSION.SdkInt >= BuildVersionCodes.M)
                    alarmManager.SetExactAndAllowWhileIdle(AlarmType.RtcWakeup, triggerAt, pendingIntent);
                else
                    alarmManager.SetExact(AlarmType.RtcWakeup, triggerAt, pendingIntent);
            }

            loggerService.newLog($"[LOCAL NOTIFICATIONS] - {count} hydration reminders scheduled.");
        }

        private static void EnsureChannel(Context context)
        {
            if (Build.VERSION.SdkInt < BuildVersionCodes.O)
                return;

            var manager = (NotificationManager?)context.GetSystemService(Context.NotificationService);
            if (manager is null || manager.GetNotificationChannel(ChannelId) is not null)
                return;

            var channel = new NotificationChannel(ChannelId, ChannelName, NotificationImportance.Default)
            {
                Description = "Reminders to keep hydration habit"
            };
            manager.CreateNotificationChannel(channel);
        }
    }
}
