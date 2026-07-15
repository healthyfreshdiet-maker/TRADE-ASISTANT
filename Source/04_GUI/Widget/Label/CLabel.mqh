//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CLabel.mqh                                                   |
//| Module   : 04_GUI/Widget/Label                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CLabel mewakili teks label standard                    |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CLABEL_MQH
#define TA_CLABEL_MQH

#include "../UIControl.mqh"

class CLabel : public UIControl
{
private:
   string m_text;

public:
   CLabel(IObjectRegistry *registry) : UIControl(registry), m_text("") {}
   ~CLabel() {}

   void SetText(const string text)
   {
      m_text = text;
      UpdateRegistryTime();
   }

   string GetText() const { return m_text; }

   virtual void OnRender() override {}
};

#endif // TA_CLABEL_MQH
