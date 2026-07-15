//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CQuickActionPanel.mqh                                        |
//| Module   : 10_Dashboard/Risk                                            |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CQuickActionPanel sebagai panel utama Tab 4             |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CQUICK_ACTION_PANEL_MQH
#define TA_CQUICK_ACTION_PANEL_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CQuickActionPanel : public UIControl
{
public:
   CQuickActionPanel(IObjectRegistry *registry) : UIControl(registry) {}
   ~CQuickActionPanel() {}

   virtual void OnRender() override {}
};

#endif // TA_CQUICK_ACTION_PANEL_MQH
