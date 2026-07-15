//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CShortcutManager.mqh                                         |
//| Module   : 04_GUI/Shortcut                                              |
//| Task     : 310 - Shortcut Manager                                       |
//| Purpose  : Kelas CShortcutManager memetakan kombinasi keyboard          |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSHORTCUT_MANAGER_MQH
#define TA_CSHORTCUT_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"

struct SShortcutBinding
{
   string   key_combination; // e.g. "CTRL+S"
   string   command_action;  // e.g. "SAVE_WORKSPACE"
};

class CShortcutManager : public CBaseObject
{
private:
   SShortcutBinding  m_bindings[30];
   int               m_binding_count;
   IEventBus        *m_event_bus;

public:
   CShortcutManager(IEventBus *event_bus) : m_binding_count(0), m_event_bus(event_bus) {}
   ~CShortcutManager() {}

   bool RegisterShortcut(const string combination, const string action)
   {
      if(m_binding_count >= 30) return false;
      m_bindings[m_binding_count].key_combination = combination;
      m_bindings[m_binding_count].command_action = action;
      m_binding_count++;
      return true;
   }

   bool TriggerShortcut(const string combination)
   {
      for(int i = 0; i < m_binding_count; i++)
      {
         if(m_bindings[i].key_combination == combination)
         {
            if(m_event_bus != NULL)
            {
               CEvent *evt = new CEvent("EVT_SHORTCUT_TRIGGERED", TA_EVENT_PRIORITY_NORMAL, "GUI");
               // Set additional parameters or commands if needed
               m_event_bus.Publish(evt);
            }
            return true;
         }
      }
      return false;
   }

   int GetShortcutCount() const { return m_binding_count; }
};

#endif // TA_CSHORTCUT_MANAGER_MQH
