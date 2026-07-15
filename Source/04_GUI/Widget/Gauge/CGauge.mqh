//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CGauge.mqh                                                   |
//| Module   : 04_GUI/Widget/Gauge                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CGauge mewakili penunjuk jarum ukur / Gauge            |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CGAUGE_MQH
#define TA_CGAUGE_MQH

#include "../UIControl.mqh"

class CGauge : public UIControl
{
private:
   double m_gauge_val;

public:
   CGauge(IObjectRegistry *registry) : UIControl(registry), m_gauge_val(0.0) {}
   ~CGauge() {}

   void SetValue(const double val)
   {
      m_gauge_val = val;
      UpdateRegistryTime();
   }

   double GetValue() const { return m_gauge_val; }

   virtual void OnRender() override {}
};

#endif // TA_CGAUGE_MQH
