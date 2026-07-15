//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CColorPicker.mqh                                             |
//| Module   : 04_GUI/Widget/ColorPicker                                    |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CColorPicker mewakili tombol pemilih warna / palet     |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCOLOR_PICKER_MQH
#define TA_CCOLOR_PICKER_MQH

#include "../UIControl.mqh"

class CColorPicker : public UIControl
{
private:
   color m_selected_color;

public:
   CColorPicker(IObjectRegistry *registry) : UIControl(registry), m_selected_color(clrBlack) {}
   ~CColorPicker() {}

   void SetColor(const color col)
   {
      m_selected_color = col;
      UpdateRegistryTime();
   }

   color GetColor() const { return m_selected_color; }

   virtual void OnRender() override {}
};

#endif // TA_CCOLOR_PICKER_MQH
