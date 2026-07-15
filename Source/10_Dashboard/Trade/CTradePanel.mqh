//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTradePanel.mqh                                              |
//| Module   : 10_Dashboard/Trade                                           |
//| Task     : 315 - Widget Library (Dashboard Customization)               |
//| Purpose  : Kelas CTradePanel sebagai panel utama Tab 3                  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTRADE_PANEL_MQH
#define TA_CTRADE_PANEL_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CTradePanel : public UIControl
{
public:
   CTradePanel(IObjectRegistry *registry) : UIControl(registry) {}
   ~CTradePanel() {}

   virtual void OnRender() override {}
};

#endif // TA_CTRADE_PANEL_MQH
