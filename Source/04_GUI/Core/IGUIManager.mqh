//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : IGUIManager.mqh                                              |
//| Module   : 04_GUI/Core                                                  |
//| Task     : 301 - GUI Core                                               |
//| Purpose  : Interface resmi GUI Manager (IGUIManager)                    |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_IGUI_MANAGER_MQH
#define TA_IGUI_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../00_Foundation/Types/TA_GlobalEnum.mqh"
#include "../Widget/UIControl.mqh"

interface IGUIManager
{
   bool Init();
   void Shutdown();
   bool IsReady() const;

   // Refresh/Update loop
   void OnTick();
   void OnTimer();
   void OnChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam);

   // Widget Registration & Tracking
   bool RegisterWidget(UIControl *widget);
   bool UnregisterWidget(const TAObjectId id);

   // Global metrics
   int  GetWidgetCount() const;
   int  GetFPS() const;
   void SetDirty();
   bool IsDirty() const;
};

#endif // TA_IGUI_MANAGER_MQH
