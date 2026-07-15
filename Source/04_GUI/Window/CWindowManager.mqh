//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CWindowManager.mqh                                           |
//| Module   : 04_GUI/Window                                                |
//| Task     : 303 - Window Manager                                         |
//| Purpose  : Implementasi resmi Window Manager (CWindowManager)           |
//| Version  : 1.2                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CWINDOW_MANAGER_MQH
#define TA_CWINDOW_MANAGER_MQH

#include "IWindowManager.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"
#include "../../02_Services/ServiceContainer/CServiceContainer.mqh"
#include "../Core/IGUIManager.mqh"

// Inherit from CBaseObject to fix CServiceContainer registration type matching
class CWindowManager : public CBaseObject, public IWindowManager
{
private:
   bool              m_is_ready;
   UIControl        *m_windows[20]; // Fixed size collection for simplicity and stability in MQL5
   int               m_window_count;
   TAObjectId        m_active_window_id;
   IEventBus        *m_event_bus;

public:
   CWindowManager(IEventBus *event_bus) : m_is_ready(false), m_window_count(0), m_active_window_id(TA_INVALID_OBJECT_ID), m_event_bus(event_bus)
   {
      ArrayInitialize(m_windows, NULL);
   }

   ~CWindowManager() { Shutdown(); }

   virtual bool Init()
   {
      m_is_ready = true;
      return true;
   }

   virtual void Shutdown()
   {
      m_is_ready = false;
      m_window_count = 0;
   }

   virtual bool IsReady() const { return m_is_ready; }

   virtual bool RegisterWindow(UIControl *window)
   {
      if(window == NULL || m_window_count >= 20) return false;
      m_windows[m_window_count] = window;
      m_window_count++;

      // Automatically integrate registration into CGUIManager central loop (T5)
      IGUIManager *gui = CServiceContainer::Resolve<IGUIManager>();
      if(gui != NULL)
      {
         gui.RegisterWidget(window);
      }
      return true;
   }

   virtual bool UnregisterWindow(const TAObjectId window_id)
   {
      int found_idx = -1;
      for(int i = 0; i < m_window_count; i++)
      {
         if(m_windows[i] != NULL && m_windows[i].GetWidgetId() == window_id)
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
         gui.UnregisterWidget(window_id);
      }

      m_windows[found_idx] = NULL;
      for(int i = found_idx; i < m_window_count - 1; i++)
      {
         m_windows[i] = m_windows[i + 1];
      }
      m_windows[m_window_count - 1] = NULL;
      m_window_count--;
      if(m_active_window_id == window_id)
      {
         m_active_window_id = TA_INVALID_OBJECT_ID;
      }
      return true;
   }

   virtual bool OpenWindow(const TAObjectId window_id)
   {
      for(int i = 0; i < m_window_count; i++)
      {
         if(m_windows[i] != NULL && m_windows[i].GetWidgetId() == window_id)
         {
            m_windows[i].SetEnabled(true);
            m_active_window_id = window_id;

            if(m_event_bus != NULL)
            {
               CEvent *evt = new CEvent("EVT_WINDOW_OPENED", TA_EVENT_PRIORITY_NORMAL, "GUI");
               m_event_bus.Publish(evt);
            }
            return true;
         }
      }
      return false;
   }

   virtual bool CloseWindow(const TAObjectId window_id)
   {
      for(int i = 0; i < m_window_count; i++)
      {
         if(m_windows[i] != NULL && m_windows[i].GetWidgetId() == window_id)
         {
            m_windows[i].SetEnabled(false);
            if(m_active_window_id == window_id)
            {
               m_active_window_id = TA_INVALID_OBJECT_ID;
            }
            if(m_event_bus != NULL)
            {
               CEvent *evt = new CEvent("EVT_WINDOW_CLOSED", TA_EVENT_PRIORITY_NORMAL, "GUI");
               m_event_bus.Publish(evt);
            }
            return true;
         }
      }
      return false;
   }

   virtual bool MinimizeWindow(const TAObjectId window_id) { return true; }
   virtual bool MaximizeWindow(const TAObjectId window_id) { return true; }

   virtual UIControl* GetActiveWindow() const
   {
      if(m_active_window_id == TA_INVALID_OBJECT_ID) return NULL;
      for(int i = 0; i < m_window_count; i++)
      {
         if(m_windows[i] != NULL && m_windows[i].GetWidgetId() == m_active_window_id)
         {
            return m_windows[i];
         }
      }
      return NULL;
   }

   virtual bool BringToFront(const TAObjectId window_id)
   {
      m_active_window_id = window_id;
      return true;
   }

   virtual bool IsModalActive() const { return false; }
};

#endif // TA_CWINDOW_MANAGER_MQH
