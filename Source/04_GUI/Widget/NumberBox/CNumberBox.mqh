//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CNumberBox.mqh                                               |
//| Module   : 04_GUI/Widget/NumberBox                                      |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CNumberBox mewakili bidang input numerik standard      |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CNUMBER_BOX_MQH
#define TA_CNUMBER_BOX_MQH

#include "../UIControl.mqh"

class CNumberBox : public UIControl
{
private:
   double m_value;

public:
   CNumberBox(IObjectRegistry *registry) : UIControl(registry), m_value(0.0) {}
   ~CNumberBox() {}

   void SetValue(const double val)
   {
      m_value = val;
      UpdateRegistryTime();
   }

   double GetValue() const { return m_value; }

   virtual void OnRender() override {}
};

#endif // TA_CNUMBER_BOX_MQH
