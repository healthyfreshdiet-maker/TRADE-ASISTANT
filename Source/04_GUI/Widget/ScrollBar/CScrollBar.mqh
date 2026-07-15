//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CScrollBar.mqh                                               |
//| Module   : 04_GUI/Widget/ScrollBar                                      |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CScrollBar mewakili scroll bar penggulung standard     |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSCROLL_BAR_MQH
#define TA_CSCROLL_BAR_MQH

#include "../UIControl.mqh"

class CScrollBar : public UIControl
{
private:
   int m_min;
   int m_max;
   int m_value;

public:
   CScrollBar(IObjectRegistry *registry) : UIControl(registry), m_min(0), m_max(100), m_value(0) {}
   ~CScrollBar() {}

   void SetRange(const int min_val, const int max_val)
   {
      m_min = min_val;
      m_max = max_val;
      UpdateRegistryTime();
   }

   void SetValue(const int val)
   {
      m_value = (val < m_min) ? m_min : ((val > m_max) ? m_max : val);
      UpdateRegistryTime();
   }

   int GetValue() const { return m_value; }

   virtual void OnRender() override {}
};

#endif // TA_CSCROLL_BAR_MQH
