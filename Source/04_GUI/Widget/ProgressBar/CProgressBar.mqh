//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CProgressBar.mqh                                             |
//| Module   : 04_GUI/Widget/ProgressBar                                    |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CProgressBar mewakili progress bar indicator standard  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CPROGRESS_BAR_MQH
#define TA_CPROGRESS_BAR_MQH

#include "../UIControl.mqh"

class CProgressBar : public UIControl
{
private:
   double m_progress_percent; // 0.0 to 100.0

public:
   CProgressBar(IObjectRegistry *registry) : UIControl(registry), m_progress_percent(0.0) {}
   ~CProgressBar() {}

   void SetProgress(const double percent)
   {
      m_progress_percent = (percent < 0.0) ? 0.0 : ((percent > 100.0) ? 100.0 : percent);
      UpdateRegistryTime();
   }

   double GetProgress() const { return m_progress_percent; }

   virtual void OnRender() override {}
};

#endif // TA_CPROGRESS_BAR_MQH
