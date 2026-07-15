//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CNotificationManager.mqh                                     |
//| Module   : 04_GUI/Notification                                          |
//| Task     : 309 - Notification Manager                                   |
//| Purpose  : Kelas CNotificationManager mengelola rendering notifikasi   |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CNOTIFICATION_MANAGER_MQH
#define TA_CNOTIFICATION_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../02_Services/EventBus/IEventSubscriber.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"

enum ENUM_TA_NOTIFICATION_TYPE
{
   TA_NOTIFY_TOAST = 0,
   TA_NOTIFY_STATUS,
   TA_NOTIFY_POPUP,
   TA_NOTIFY_WARNING,
   TA_NOTIFY_ERROR,
   TA_NOTIFY_CONFIRMATION,
   TA_NOTIFY_PROGRESS
};

struct SNotificationMessage
{
   ENUM_TA_NOTIFICATION_TYPE  type;
   string                     title;
   string                     message;
   int                        duration_seconds;
};

class CNotificationManager : public CBaseObject, public IEventSubscriber
{
private:
   SNotificationMessage m_queue[50];
   int                  m_notify_count;
   IEventBus           *m_event_bus;

public:
   CNotificationManager(IEventBus *event_bus) : m_notify_count(0), m_event_bus(event_bus) {}
   ~CNotificationManager() {}

   bool QueueNotification(const ENUM_TA_NOTIFICATION_TYPE type, const string title, const string message, const int duration = 5)
   {
      if(m_notify_count >= 50) return false;
      m_queue[m_notify_count].type = type;
      m_queue[m_notify_count].title = title;
      m_queue[m_notify_count].message = message;
      m_queue[m_notify_count].duration_seconds = duration;
      m_notify_count++;
      return true;
   }

   int GetNotificationCount() const { return m_notify_count; }

   void ClearNotifications() { m_notify_count = 0; }

   // IEventSubscriber interface
   virtual string GetSubscriberName() const { return "NotificationManager"; }
   virtual void OnEvent(const CEvent *event)
   {
      if(event == NULL) return;
      if(event.GetEventType() == "EVT_ERROR")
      {
         QueueNotification(TA_NOTIFY_ERROR, "Error Encountered", "An error has occurred inside the framework.");
      }
      else if(event.GetEventType() == "EVT_WARNING")
      {
         QueueNotification(TA_NOTIFY_WARNING, "Warning", "A warning condition was reported.");
      }
   }
};

#endif // TA_CNOTIFICATION_MANAGER_MQH
