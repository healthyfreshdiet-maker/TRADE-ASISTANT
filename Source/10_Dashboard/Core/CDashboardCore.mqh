//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CDashboardCore.mqh                                           |
//| Module   : 10_Dashboard/Core                                            |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CDashboardCore sebagai panel utama Tab 1                |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CDASHBOARD_CORE_MQH
#define TA_CDASHBOARD_CORE_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CDashboardCore : public UIControl
{
public:
   CDashboardCore(IObjectRegistry *registry) : UIControl(registry) {}
   ~CDashboardCore() {}

   virtual void OnRender() override {}
};

#endif // TA_CDASHBOARD_CORE_MQH
