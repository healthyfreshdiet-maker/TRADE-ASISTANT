//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CToolbar.mqh                                                 |
//| Module   : 04_GUI/Widget/Toolbar                                        |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CToolbar mewakili komponen Toolbar atas standard       |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTOOLBAR_MQH
#define TA_CTOOLBAR_MQH

#include "../UIControl.mqh"

class CToolbar : public UIControl
{
private:
   string m_buttons[20];
   int    m_button_count;

public:
   CToolbar(IObjectRegistry *registry) : UIControl(registry), m_button_count(0) {}
   ~CToolbar() {}

   bool AddToolButton(const string name)
   {
      if(m_button_count >= 20) return false;
      m_buttons[m_button_count] = name;
      m_button_count++;
      UpdateRegistryTime();
      return true;
   }

   int GetButtonCount() const { return m_button_count; }

   virtual void OnRender() override {}
};

#endif // TA_CTOOLBAR_MQH
