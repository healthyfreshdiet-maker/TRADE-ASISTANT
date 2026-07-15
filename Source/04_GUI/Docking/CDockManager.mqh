//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CDockManager.mqh                                             |
//| Module   : 04_GUI/Docking                                               |
//| Task     : 306 - Docking Engine                                         |
//| Purpose  : Kelas CDockManager mengelola docking window                   |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CDOCK_MANAGER_MQH
#define TA_CDOCK_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

enum ENUM_TA_DOCK_POSITION
{
   TA_DOCK_NONE = 0,
   TA_DOCK_LEFT,
   TA_DOCK_RIGHT,
   TA_DOCK_TOP,
   TA_DOCK_BOTTOM,
   TA_DOCK_FILL
};

struct SDockClient
{
   UIControl              *control;
   ENUM_TA_DOCK_POSITION   position;
};

class CDockManager : public CBaseObject
{
private:
   SDockClient m_clients[20];
   int         m_client_count;

public:
   CDockManager() : m_client_count(0)
   {
      for(int i = 0; i < 20; i++)
      {
         m_clients[i].control = NULL;
         m_clients[i].position = TA_DOCK_NONE;
      }
   }

   ~CDockManager() {}

   bool RegisterDockClient(UIControl *ctrl, const ENUM_TA_DOCK_POSITION pos)
   {
      if(ctrl == NULL || m_client_count >= 20) return false;
      m_clients[m_client_count].control = ctrl;
      m_clients[m_client_count].position = pos;
      m_client_count++;
      return true;
   }

   void UpdateDockLayout(const int x, const int y, const int w, const int h)
   {
      int current_left = x;
      int current_right = x + w;
      int current_top = y;
      int current_bottom = y + h;

      for(int i = 0; i < m_client_count; i++)
      {
         if(m_clients[i].control == NULL) continue;

         UIControl *ctrl = m_clients[i].control;
         ENUM_TA_DOCK_POSITION pos = m_clients[i].position;

         if(pos == TA_DOCK_LEFT)
         {
            int width = ctrl.GetWidth();
            ctrl.SetPosition(current_left, current_top);
            ctrl.SetSize(width, current_bottom - current_top);
            current_left += width;
         }
         else if(pos == TA_DOCK_RIGHT)
         {
            int width = ctrl.GetWidth();
            ctrl.SetPosition(current_right - width, current_top);
            ctrl.SetSize(width, current_bottom - current_top);
            current_right -= width;
         }
         else if(pos == TA_DOCK_TOP)
         {
            int height = ctrl.GetHeight();
            ctrl.SetPosition(current_left, current_top);
            ctrl.SetSize(current_right - current_left, height);
            current_top += height;
         }
         else if(pos == TA_DOCK_BOTTOM)
         {
            int height = ctrl.GetHeight();
            ctrl.SetPosition(current_left, current_bottom - height);
            ctrl.SetSize(current_right - current_left, height);
            current_bottom -= height;
         }
         else if(pos == TA_DOCK_FILL)
         {
            ctrl.SetPosition(current_left, current_top);
            ctrl.SetSize(current_right - current_left, current_bottom - current_top);
         }
      }
   }
};

#endif // TA_CDOCK_MANAGER_MQH
