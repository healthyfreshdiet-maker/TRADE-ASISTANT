//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CMarketPanel.mqh                                             |
//| Module   : 10_Dashboard/Market                                          |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CMarketPanel sebagai panel utama Tab 5                 |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CMARKET_PANEL_MQH
#define TA_CMARKET_PANEL_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CMarketPanel : public UIControl
{
public:
   CMarketPanel(IObjectRegistry *registry) : UIControl(registry) {}
   ~CMarketPanel() {}

   virtual void OnRender() override {}
};

#endif // TA_CMARKET_PANEL_MQH
