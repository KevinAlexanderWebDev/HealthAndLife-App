using Android.App;
using Android.Content;
using AndroidX.Core.App;
using HealthandLife_App.Services;

namespace HealthandLife_App
{
    [BroadcastReceiver(Enabled = true, Exported = false)]
    internal class HydrationReminderReceiver : BroadcastReceiver
    {
        public override void OnReceive(Context? context, Intent? intent)
        {
            if (context is null)
                return;

            var title = intent?.GetStringExtra("title") ?? "Hidratacion";
            var message = intent?.GetStringExtra("message") ?? "Bebe agua.";
            var notificationId = intent?.GetIntExtra("notificationId", 1000) ?? 1000;

            var notification = new NotificationCompat.Builder(context, AndroidLocalReminderScheduler.ChannelId)
                .SetSmallIcon(Android.Resource.Drawable.IcDialogInfo)
                .SetContentTitle(title)
                .SetContentText(message)
                .SetPriority((int)NotificationPriority.Default)
                .SetAutoCancel(true)
                .Build();

            NotificationManagerCompat.From(context).Notify(notificationId, notification);
        }
    }
}
