//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CGUIManager.mqh                                              |
//| Module   : 04_GUI/Core                                                  |
//| Task     : 301 - GUI Core                                               |
//| Purpose  : Implementasi resmi GUI Manager (CGUIManager)                 |
//| Version  : 1.3                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CGUI_MANAGER_MQH
#define TA_CGUI_MANAGER_MQH

#include "IGUIManager.mqh"
#include "../../00_Foundation/Common/TA_Namespace.mqh"
// Explicit inheritance from CBaseObject (Fix T1 Type mismatch Blocker)
#include "../../00_Foundation/Constants/TA_GlobalConstant.mqh"
#include "../../02_Services/EventBus/IEventSubscriber.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"
#include "../../02_Services/Registry/IObjectRegistry.mqh"

class CGUIManager : public CBaseObject, public IGUIManager, public IEventSubscriber
{
private:
   bool              m_is_ready;
   bool              m_is_dirty;
   int               m_fps;
   datetime          m_last_render_time;
   IEventBus        *m_event_bus;
   IObjectRegistry  *m_registry;

   UIControl        *m_widgets[TA_LIMIT_GUI_WIDGET]; // Active tracked widgets (Decision D25 / Boundary cap)
   int               m_widget_count;

public:
   CGUIManager() : m_is_ready(false), m_is_dirty(true), m_fps(60), m_last_render_time(0), m_event_bus(NULL), m_registry(NULL), m_widget_count(0)
   {
      ArrayInitialize(m_widgets, NULL);
   }

   ~CGUIManager() { Shutdown(); }

   virtual bool Init()
   {
      m_is_ready = true;
      m_is_dirty = true;
      m_widget_count = 0;
      ArrayInitialize(m_widgets, NULL);
      return true;
   }

   virtual void Shutdown()
   {
      m_is_ready = false;
      m_widget_count = 0;
      ArrayInitialize(m_widgets, NULL);
   }

   virtual bool IsReady() const { return m_is_ready; }

   virtual bool RegisterWidget(UIControl *widget)
   {
      if(widget == NULL || m_widget_count >= TA_LIMIT_GUI_WIDGET) return false;

      // Ensure it is not already registered
      for(int i = 0; i < m_widget_count; i++)
      {
         if(m_widgets[i] == widget)
            return true;
      }

      m_widgets[m_widget_count] = widget;
      m_widget_count++;
      m_is_dirty = true;
      return true;
   }

   virtual bool UnregisterWidget(const TAObjectId id)
   {
      int found_idx = -1;
      for(int i = 0; i < m_widget_count; i++)
      {
         if(m_widgets[i] != NULL && m_widgets[i].GetWidgetId() == id)
         {
            found_idx = i;
            break;
         }
      }
      if(found_idx == -1) return false;

      m_widgets[found_idx] = NULL;
      for(int i = found_idx; i < m_widget_count - 1; i++)
      {
         m_widgets[i] = m_widgets[i + 1];
      }
      m_widgets[m_widget_count - 1] = NULL;
      m_widget_count--;
      m_is_dirty = true;
      return true;
   }

   virtual void OnTick()
   {
      if(!m_is_ready) return;
      for(int i = 0; i < m_widget_count; i++)
      {
         if(m_widgets[i] != NULL)
            m_widgets[i].OnRender();
      }
   }

   virtual void OnTimer() {}

   virtual void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam)
   {
      if(!m_is_ready) return;

      // Translate raw chart events to widget mouse events
      if(id == CHARTEVENT_MOUSE_MOVE)
      {
         int mx = (int)lparam;
         int my = (int)dparam;
         for(int i = 0; i < m_widget_count; i++)
         {
            if(m_widgets[i] != NULL && m_widgets[i].IsEnabled())
            {
               m_widgets[i].OnMouseEvent(id, mx, my, sparam);
            }
         }
      }
   }

   virtual int  GetWidgetCount() const { return m_widget_count; }
   virtual int  GetFPS() const { return m_fps; }
   virtual void SetDirty() { m_is_dirty = true; }
   virtual bool IsDirty() const { return m_is_dirty; }

   // IEventSubscriber interface
   virtual string GetSubscriberName() const { return "GUIManager"; }
   virtual void OnEvent(const CEvent *event)
   {
      if(event == NULL) return;
      if(event.GetEventType() == "EVT_THEME_CHANGED")
      {
         m_is_dirty = true;
      }
   }
};

#endif // TA_CGUI_MANAGER_MQH
