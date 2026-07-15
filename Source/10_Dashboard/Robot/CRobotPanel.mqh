//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CRobotPanel.mqh                                              |
//| Module   : 10_Dashboard/Robot                                           |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CRobotPanel sebagai panel utama Tab 7                  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CROBOT_PANEL_MQH
#define TA_CROBOT_PANEL_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CRobotPanel : public UIControl
{
public:
   CRobotPanel(IObjectRegistry *registry) : UIControl(registry) {}
   ~CRobotPanel() {}

   virtual void OnRender() override {}
};

#endif // TA_CROBOT_PANEL_MQH
