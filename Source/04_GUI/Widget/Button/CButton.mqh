//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CButton.mqh                                                  |
//| Module   : 04_GUI/Widget/Button                                         |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CButton mewakili tombol standard                       |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CBUTTON_MQH
#define TA_CBUTTON_MQH

#include "../UIControl.mqh"

class CButton : public UIControl
{
private:
   string m_label_text;

public:
   CButton(IObjectRegistry *registry) : UIControl(registry), m_label_text("") {}
   ~CButton() {}

   void SetLabelText(const string text)
   {
      m_label_text = text;
      UpdateRegistryTime();
   }

   string GetLabelText() const { return m_label_text; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CBUTTON_MQH
