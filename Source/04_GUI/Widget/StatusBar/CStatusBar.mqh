//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CStatusBar.mqh                                               |
//| Module   : 04_GUI/Widget/StatusBar                                      |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CStatusBar mewakili baris Status bawah standard        |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSTATUS_BAR_MQH
#define TA_CSTATUS_BAR_MQH

#include "../UIControl.mqh"

class CStatusBar : public UIControl
{
private:
   string m_status_text;

public:
   CStatusBar(IObjectRegistry *registry) : UIControl(registry), m_status_text("") {}
   ~CStatusBar() {}

   void SetStatusText(const string text)
   {
      m_status_text = text;
      UpdateRegistryTime();
   }

   string GetStatusText() const { return m_status_text; }

   virtual void OnRender() override {}
};

#endif // TA_CSTATUS_BAR_MQH
