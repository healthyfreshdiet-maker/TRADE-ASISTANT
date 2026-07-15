//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTimePicker.mqh                                              |
//| Module   : 04_GUI/Widget/TimePicker                                     |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CTimePicker mewakili penunjuk / pemilih waktu          |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTIME_PICKER_MQH
#define TA_CTIME_PICKER_MQH

#include "../UIControl.mqh"

class CTimePicker : public UIControl
{
private:
   int m_hour;
   int m_minute;

public:
   CTimePicker(IObjectRegistry *registry) : UIControl(registry), m_hour(0), m_minute(0) {}
   ~CTimePicker() {}

   void SetTime(const int hr, const int mn)
   {
      m_hour = hr;
      m_minute = mn;
      UpdateRegistryTime();
   }

   int GetHour() const { return m_hour; }
   int GetMinute() const { return m_minute; }

   virtual void OnRender() override {}
};

#endif // TA_CTIME_PICKER_MQH
