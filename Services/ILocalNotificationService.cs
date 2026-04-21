namespace HealthandLife_App.Services
{
    public interface ILocalNotificationService
    {
        void ScheduleHydrationReminders(int intervalMinutes = 120, int count = 4);
    }
}
