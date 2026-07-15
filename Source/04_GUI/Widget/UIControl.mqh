//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : UIControl.mqh                                                |
//| Module   : 04_GUI/Widget                                                |
//| Task     : 302 - Widget Base                                            |
//| Purpose  : Kelas UIControl sebagai Base Class seluruh komponen GUI       |
//| Version  : 1.2                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Sesuai dengan keputusan arsitektur D23 (PROGRESS_LEDGER.md),        |
//|     murninya visual rendering (pembentukan objek grafis MT5 seperti      |
//|     ObjectCreate, OBJ_RECTANGLE_LABEL, Canvas, dsb) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer & Smart       |
//|     Object). UIControl dan turunannya bertindak murni sebagai state     |
//|     controller dan model data logis koordinat widget (SWidgetInfo).      |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_UICONTROL_MQH
#define TA_UICONTROL_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../00_Foundation/Types/TA_GlobalEnum.mqh"
#include "../../00_Foundation/Types/SWidgetInfo.mqh"
#include "../../02_Services/Registry/IObjectRegistry.mqh"
#include "../../02_Services/Registry/ObjectRegistryTypes.mqh"

class UIControl : public CBaseObject
{
protected:
   SWidgetInfo       m_info;
   IObjectRegistry  *m_registry;

public:
   UIControl(IObjectRegistry *registry) : m_registry(registry)
   {
      m_info.Reset();
   }

   virtual ~UIControl()
   {
      if(m_registry != NULL && m_info.widget_id != TA_INVALID_OBJECT_ID)
      {
         m_registry.UnregisterObject(m_info.widget_id, "GUI");
      }
   }

   virtual bool Create(const TAObjectId id, const string name, const int x, const int y, const int w, const int h)
   {
      m_info.widget_id = id;
      m_info.name = name;
      m_info.x = x;
      m_info.y = y;
      m_info.width = w;
      m_info.height = h;

      if(m_registry != NULL)
      {
         SObjectInfo obj;
         obj.Reset();
         obj.object_id = m_info.widget_id;
         obj.object_name = m_info.name;
         obj.object_type = TA_OBJECT_TYPE_GUI;
         obj.owner_module = "GUI";
         obj.layer = TA_LAYER_GUI;
         obj.visible = true;
         obj.enabled = m_info.enabled;
         obj.created_time = TimeCurrent();
         obj.modified_time = TimeCurrent();

         if(!m_registry.RegisterObject(obj))
         {
            // Throw GUI-001 error logic representation or assertion
            return false;
         }

         // Fix: Sync the newly generated registry ID back
         m_info.widget_id = obj.object_id;
      }
      return true;
   }

   // Common Getters/Setters
   TAObjectId  GetWidgetId() const { return m_info.widget_id; }
   string      GetName() const { return m_info.name; }
   int         GetX() const { return m_info.x; }
   int         GetY() const { return m_info.y; }
   int         GetWidth() const { return m_info.width; }
   int         GetHeight() const { return m_info.height; }
   bool        IsEnabled() const { return m_info.enabled; }
   bool        IsFocused() const { return m_info.focused; }
   bool        IsHovered() const { return m_info.hovered; }

   virtual void SetPosition(const int x, const int y)
   {
      m_info.x = x;
      m_info.y = y;
      UpdateRegistryTime();
   }

   virtual void SetSize(const int w, const int h)
   {
      m_info.width = w;
      m_info.height = h;
      UpdateRegistryTime();
   }

   virtual void SetEnabled(const bool enabled)
   {
      m_info.enabled = enabled;
      if(m_info.enabled == false)
         m_info.state = TA_STATE_DISABLED;
      else
         m_info.state = TA_STATE_NORMAL;
      UpdateRegistryState();
   }

   // OnRender() didelegasikan penuh ke Phase 04 Drawing Engine Renderer (D23).
   // Subclass di Widget Library menggunakannya untuk sinkronisasi state logis.
   virtual void OnRender() {}
   virtual void OnMouseEvent(const int id, const int x, const int y, const string &state) {}
   virtual void OnKeyEvent(const int key, const string &state) {}

protected:
   void UpdateRegistryTime()
   {
      if(m_registry != NULL && m_info.widget_id != TA_INVALID_OBJECT_ID)
      {
         SObjectInfo obj;
         if(m_registry.GetObject(m_info.widget_id, obj))
         {
            obj.modified_time = TimeCurrent();
            obj.dirty = true;
            m_registry.UpdateObject(obj);
         }
      }
   }

   void UpdateRegistryState()
   {
      if(m_registry != NULL && m_info.widget_id != TA_INVALID_OBJECT_ID)
      {
         SObjectInfo obj;
         if(m_registry.GetObject(m_info.widget_id, obj))
         {
            obj.enabled = m_info.enabled;
            obj.modified_time = TimeCurrent();
            m_registry.UpdateObject(obj);
         }
      }
   }
};

#endif // TA_UICONTROL_MQH
