//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CFocusManager.mqh                                            |
//| Module   : 04_GUI/Focus                                                 |
//| Task     : 312 - Focus Manager                                          |
//| Purpose  : Kelas CFocusManager mengelola fokus input widget             |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CFOCUS_MANAGER_MQH
#define TA_CFOCUS_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
// Include Widget base and other components
#include "../Widget/UIControl.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"

class CFocusManager : public CBaseObject
{
private:
   UIControl  *m_focused_control;
   IEventBus  *m_event_bus;

public:
   CFocusManager(IEventBus *event_bus) : m_focused_control(NULL), m_event_bus(event_bus) {}
   ~CFocusManager() { m_focused_control = NULL; }

   bool RequestFocus(UIControl *control)
   {
      if(control == NULL) return false;
      if(m_focused_control == control) return true;

      // Focus change validation logic
      m_focused_control = control;

      if(m_event_bus != NULL)
      {
         CEvent *evt = new CEvent("EVT_FOCUS_CHANGED", TA_EVENT_PRIORITY_NORMAL, "GUI");
         m_event_bus.Publish(evt);
      }
      return true;
   }

   void ClearFocus()
   {
      if(m_focused_control != NULL)
      {
         m_focused_control = NULL;
         if(m_event_bus != NULL)
         {
            CEvent *evt = new CEvent("EVT_FOCUS_CHANGED", TA_EVENT_PRIORITY_NORMAL, "GUI");
            m_event_bus.Publish(evt);
         }
      }
   }

   UIControl* GetFocusedControl() const { return m_focused_control; }
};

#endif // TA_CFOCUS_MANAGER_MQH
