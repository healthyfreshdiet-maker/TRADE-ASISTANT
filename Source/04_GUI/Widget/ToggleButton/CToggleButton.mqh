//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CToggleButton.mqh                                            |
//| Module   : 04_GUI/Widget/ToggleButton                                   |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CToggleButton mewakili tombol toggle ON/OFF standard   |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTOGGLE_BUTTON_MQH
#define TA_CTOGGLE_BUTTON_MQH

#include "../UIControl.mqh"

class CToggleButton : public UIControl
{
private:
   bool m_is_pressed;

public:
   CToggleButton(IObjectRegistry *registry) : UIControl(registry), m_is_pressed(false) {}
   ~CToggleButton() {}

   void SetPressed(const bool pressed)
   {
      m_is_pressed = pressed;
      UpdateRegistryTime();
   }

   bool IsPressed() const { return m_is_pressed; }

   virtual void OnRender() override {}
};

#endif // TA_CTOGGLE_BUTTON_MQH
