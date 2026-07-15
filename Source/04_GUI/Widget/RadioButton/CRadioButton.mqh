//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CRadioButton.mqh                                             |
//| Module   : 04_GUI/Widget/RadioButton                                    |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CRadioButton mewakili tombol pilihan tunggal standard  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CRADIO_BUTTON_MQH
#define TA_CRADIO_BUTTON_MQH

#include "../UIControl.mqh"

class CRadioButton : public UIControl
{
private:
   bool m_is_selected;

public:
   CRadioButton(IObjectRegistry *registry) : UIControl(registry), m_is_selected(false) {}
   ~CRadioButton() {}

   void SetSelected(const bool sel)
   {
      m_is_selected = sel;
      UpdateRegistryTime();
   }

   bool IsSelected() const { return m_is_selected; }

   virtual void OnRender() override {}
};

#endif // TA_CRADIO_BUTTON_MQH
