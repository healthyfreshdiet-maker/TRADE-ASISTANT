//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CCheckbox.mqh                                                |
//| Module   : 04_GUI/Widget/Checkbox                                       |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CCheckbox mewakili check box standard                   |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCHECKBOX_MQH
#define TA_CCHECKBOX_MQH

#include "../UIControl.mqh"

class CCheckbox : public UIControl
{
private:
   bool m_is_checked;

public:
   CCheckbox(IObjectRegistry *registry) : UIControl(registry), m_is_checked(false) {}
   ~CCheckbox() {}

   void SetChecked(const bool checked)
   {
      m_is_checked = checked;
      UpdateRegistryTime();
   }

   bool IsChecked() const { return m_is_checked; }

   virtual void OnRender() override {}
};

#endif // TA_CCHECKBOX_MQH
