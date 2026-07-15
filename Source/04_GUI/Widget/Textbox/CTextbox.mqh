//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTextbox.mqh                                                 |
//| Module   : 04_GUI/Widget/Textbox                                        |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CTextbox mewakili bidang input teks standard            |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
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

   virtual void OnRender() override {}
};

#endif // TA_CTEXTBOX_MQH
