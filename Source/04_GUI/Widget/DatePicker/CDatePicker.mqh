//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CDatePicker.mqh                                              |
//| Module   : 04_GUI/Widget/DatePicker                                     |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CDatePicker mewakili penunjuk / pemilih tanggal        |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CDATE_PICKER_MQH
#define TA_CDATE_PICKER_MQH

#include "../UIControl.mqh"

class CDatePicker : public UIControl
{
private:
   datetime m_selected_date;

public:
   CDatePicker(IObjectRegistry *registry) : UIControl(registry), m_selected_date(0) {}
   ~CDatePicker() {}

   void SetDate(const datetime dt)
   {
      m_selected_date = dt;
      UpdateRegistryTime();
   }

   datetime GetDate() const { return m_selected_date; }

   virtual void OnRender() override {}
};

#endif // TA_CDATE_PICKER_MQH
