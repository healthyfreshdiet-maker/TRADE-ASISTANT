//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CCheckbox.mqh                                                |
//| Module   : 04_GUI/Widget/Checkbox                                       |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CCheckbox mewakili check box standard                   |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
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

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CCHECKBOX_MQH
