//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CPanelManager.mqh                                            |
//| Module   : 04_GUI/Panel                                                 |
//| Task     : 304 - Panel Manager                                          |
//| Purpose  : Implementasi resmi Panel Manager (CPanelManager)             |
//| Version  : 1.2                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CPANEL_MANAGER_MQH
#define TA_CPANEL_MANAGER_MQH

#include "IPanelManager.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"
#include "../../02_Services/ServiceContainer/CServiceContainer.mqh"
#include "../Core/IGUIManager.mqh"

struct SPanelEntry
{
   UIControl *panel;
   int        dock_pos;
   bool       collapsed;
};

// Inherit from CBaseObject to fix CServiceContainer registration type matching
class CPanelManager : public CBaseObject, public IPanelManager
{
private:
   bool              m_is_ready;
   SPanelEntry       m_panels[20];
   int               m_panel_count;
   IEventBus        *m_event_bus;

public:
   CPanelManager(IEventBus *event_bus) : m_is_ready(false), m_panel_count(0), m_event_bus(event_bus)
   {
      for(int i = 0; i < 20; i++)
      {
         m_panels[i].panel = NULL;
         m_panels[i].dock_pos = 0;
         m_panels[i].collapsed = false;
      }
   }

   ~CPanelManager() { Shutdown(); }

   virtual bool Init()
   {
      m_is_ready = true;
      return true;
   }

   virtual void Shutdown()
   {
      m_is_ready = false;
      m_panel_count = 0;
   }

   virtual bool IsReady() const { return m_is_ready; }

   virtual bool RegisterPanel(UIControl *panel, const int position_dock)
   {
      if(panel == NULL || m_panel_count >= 20) return false;
      m_panels[m_panel_count].panel = panel;
      m_panels[m_panel_count].dock_pos = position_dock;
      m_panels[m_panel_count].collapsed = false;
      m_panel_count++;

      // Automatically integrate registration into CGUIManager central loop (T5)
      IGUIManager *gui = CServiceContainer::Resolve<IGUIManager>();
      if(gui != NULL)
      {
         gui.RegisterWidget(panel);
      }
      return true;
   }

   virtual bool UnregisterPanel(const TAObjectId panel_id)
   {
      int found_idx = -1;
      for(int i = 0; i < m_panel_count; i++)
      {
         if(m_panels[i].panel != NULL && m_panels[i].panel.GetWidgetId() == panel_id)
         {
            found_idx = i;
            break;
         }
      }
      if(found_idx == -1) return false;

      // Unregister from CGUIManager first
      IGUIManager *gui = CServiceContainer::Resolve<IGUIManager>();
      if(gui != NULL)
      {
         gui.UnregisterWidget(panel_id);
      }

      m_panels[found_idx].panel = NULL;
      for(int i = found_idx; i < m_panel_count - 1; i++)
      {
         m_panels[i] = m_panels[i + 1];
      }
      m_panels[m_panel_count - 1].panel = NULL;
      m_panel_count--;
      return true;
   }

   virtual void UpdateLayout(const int screen_w, const int screen_h)
   {
      // Core docking positions logic
      for(int i = 0; i < m_panel_count; i++)
      {
         if(m_panels[i].panel != NULL && !m_panels[i].collapsed)
         {
            // Simple dock placement logic for proof of concept layouting
            if(m_panels[i].dock_pos == 1) // Left
            {
               m_panels[i].panel.SetPosition(0, 0);
               m_panels[i].panel.SetSize(250, screen_h);
            }
            else if(m_panels[i].dock_pos == 2) // Right
            {
               m_panels[i].panel.SetPosition(screen_w - 250, 0);
               m_panels[i].panel.SetSize(250, screen_h);
            }
         }
      }
   }

   virtual bool SetPanelCollapsed(const TAObjectId panel_id, const bool collapse)
   {
      for(int i = 0; i < m_panel_count; i++)
      {
         if(m_panels[i].panel != NULL && m_panels[i].panel.GetWidgetId() == panel_id)
         {
            m_panels[i].collapsed = collapse;
            if(m_event_bus != NULL)
            {
               CEvent *evt = new CEvent("EVT_PANEL_RESIZED", TA_EVENT_PRIORITY_NORMAL, "GUI");
               m_event_bus.Publish(evt);
            }
            return true;
         }
      }
      return false;
   }
};

#endif // TA_CPANEL_MANAGER_MQH
