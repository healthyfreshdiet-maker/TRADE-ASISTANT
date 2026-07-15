//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTextbox.mqh                                                 |
//| Module   : 04_GUI/Widget/Textbox                                        |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CTextbox mewakili bidang input teks standard            |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTEXTBOX_MQH
#define TA_CTEXTBOX_MQH

#include "../UIControl.mqh"

class CTextbox : public UIControl
{
private:
   string m_text_value;

public:
   CTextbox(IObjectRegistry *registry) : UIControl(registry), m_text_value("") {}
   ~CTextbox() {}

   void SetText(const string val)
   {
      m_text_value = val;
      UpdateRegistryTime();
   }

   string GetText() const { return m_text_value; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CTEXTBOX_MQH
