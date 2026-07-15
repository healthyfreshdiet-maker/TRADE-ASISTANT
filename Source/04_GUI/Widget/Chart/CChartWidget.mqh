//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CChartWidget.mqh                                             |
//| Module   : 04_GUI/Widget/Chart                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CChartWidget mewakili mini chart kustom                |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCHART_WIDGET_MQH
#define TA_CCHART_WIDGET_MQH

#include "../UIControl.mqh"

class CChartWidget : public UIControl
{
private:
   string m_symbol;
   int    m_timeframe;

public:
   CChartWidget(IObjectRegistry *registry) : UIControl(registry), m_symbol(""), m_timeframe(0) {}
   ~CChartWidget() {}

   void SetSymbolAndPeriod(const string sym, const int tf)
   {
      m_symbol = sym;
      m_timeframe = tf;
      UpdateRegistryTime();
   }

   string GetSymbol() const { return m_symbol; }
   int GetTimeframe() const { return m_timeframe; }

   virtual void OnRender() override {}
};

#endif // TA_CCHART_WIDGET_MQH
