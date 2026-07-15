//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CMonitorPanel.mqh                                            |
//| Module   : 10_Dashboard/Monitor                                         |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CMonitorPanel sebagai panel utama Tab 2                |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CMONITOR_PANEL_MQH
#define TA_CMONITOR_PANEL_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CMonitorPanel : public UIControl
{
public:
   CMonitorPanel(IObjectRegistry *registry) : UIControl(registry) {}
   ~CMonitorPanel() {}

   virtual void OnRender() override {}
};

#endif // TA_CMONITOR_PANEL_MQH
