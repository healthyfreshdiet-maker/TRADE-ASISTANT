//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CGUIManager.mqh                                              |
//| Module   : 04_GUI/Core                                                  |
//| Task     : 301 - GUI Core                                               |
//| Purpose  : Implementasi resmi GUI Manager (CGUIManager)                 |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CGUI_MANAGER_MQH
#define TA_CGUI_MANAGER_MQH

#include "IGUIManager.mqh"
#include "../../02_Services/EventBus/IEventSubscriber.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"
#include "../../02_Services/Registry/IObjectRegistry.mqh"
#include "../../02_Services/Theme/IThemeManager.mqh"

class CGUIManager : public IGUIManager, public IEventSubscriber
{
private:
   bool              m_is_ready;
   bool              m_is_dirty;
   int               m_fps;
   datetime          m_last_render_time;
   IEventBus        *m_event_bus;
   IObjectRegistry  *m_registry;

public:
   CGUIManager() : m_is_ready(false), m_is_dirty(true), m_fps(60), m_last_render_time(0), m_event_bus(NULL), m_registry(NULL) {}
   ~CGUIManager() { Shutdown(); }

   virtual bool Init()
   {
      m_is_ready = true;
      m_is_dirty = true;
      return true;
   }

   virtual void Shutdown()
   {
      m_is_ready = false;
   }

   virtual bool IsReady() const { return m_is_ready; }

   virtual void OnTick() {}
   virtual void OnTimer() {}
   virtual void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam) {}

   virtual int  GetWidgetCount() const { return 0; }
   virtual int  GetFPS() const { return m_fps; }
   virtual void SetDirty() { m_is_dirty = true; }
   virtual bool IsDirty() const { return m_is_dirty; }

   // IEventSubscriber interface
   virtual string GetSubscriberName() const { return "GUIManager"; }
   virtual void OnEvent(const CEvent *event) {}
};

#endif // TA_CGUI_MANAGER_MQH
