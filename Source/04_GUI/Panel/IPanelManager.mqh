//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : IPanelManager.mqh                                            |
//| Module   : 04_GUI/Panel                                                 |
//| Task     : 304 - Panel Manager                                          |
//| Purpose  : Interface resmi Panel Manager (IPanelManager)                |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_IPANEL_MANAGER_MQH
#define TA_IPANEL_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../00_Foundation/Types/TA_GlobalEnum.mqh"
#include "../Widget/UIControl.mqh"

interface IPanelManager
{
   bool Init();
   void Shutdown();
   bool IsReady() const;

   // Panel registration
   bool RegisterPanel(UIControl *panel, const int position_dock);
   bool UnregisterPanel(const TAObjectId panel_id);

   // Layouting integration
   void UpdateLayout(const int screen_w, const int screen_h);
   bool SetPanelCollapsed(const TAObjectId panel_id, const bool collapse);
};

#endif // TA_IPANEL_MANAGER_MQH
