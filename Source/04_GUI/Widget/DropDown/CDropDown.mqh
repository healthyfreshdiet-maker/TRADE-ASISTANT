//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CDropDown.mqh                                                |
//| Module   : 04_GUI/Widget/DropDown                                       |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CDropDown mewakili Dropdown selection standard         |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CDROP_DOWN_MQH
#define TA_CDROP_DOWN_MQH

#include "../UIControl.mqh"

class CDropDown : public UIControl
{
private:
   string m_options[30];
   int    m_option_count;
   int    m_selected_index;

public:
   CDropDown(IObjectRegistry *registry) : UIControl(registry), m_option_count(0), m_selected_index(-1) {}
   ~CDropDown() {}

   bool AddOption(const string text)
   {
      if(m_option_count >= 30) return false;
      m_options[m_option_count] = text;
      m_option_count++;
      UpdateRegistryTime();
      return true;
   }

   void SelectIndex(const int idx)
   {
      if(idx >= -1 && idx < m_option_count)
      {
         m_selected_index = idx;
         UpdateRegistryTime();
      }
   }

   int GetSelectedIndex() const { return m_selected_index; }
   string GetSelectedText() const { return (m_selected_index >= 0 && m_selected_index < m_option_count) ? m_options[m_selected_index] : ""; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CDROP_DOWN_MQH
