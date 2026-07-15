//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CSlider.mqh                                                  |
//| Module   : 04_GUI/Widget/Slider                                         |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CSlider mewakili komponen Slider penggeser rentang      |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSLIDER_MQH
#define TA_CSLIDER_MQH

#include "../UIControl.mqh"

class CSlider : public UIControl
{
private:
   double m_val;
   double m_min;
   double m_max;

public:
   CSlider(IObjectRegistry *registry) : UIControl(registry), m_val(0.0), m_min(0.0), m_max(1.0) {}
   ~CSlider() {}

   void SetRange(const double min_val, const double max_val)
   {
      m_min = min_val;
      m_max = max_val;
      UpdateRegistryTime();
   }

   void SetValue(const double val)
   {
      m_val = (val < m_min) ? m_min : ((val > m_max) ? m_max : val);
      UpdateRegistryTime();
   }

   double GetValue() const { return m_val; }

   virtual void OnRender() override {}
};

#endif // TA_CSLIDER_MQH
