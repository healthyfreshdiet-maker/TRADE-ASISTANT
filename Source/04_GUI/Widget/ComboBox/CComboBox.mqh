//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CComboBox.mqh                                                |
//| Module   : 04_GUI/Widget/ComboBox                                       |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CComboBox mewakili Combo Box drop-down selection       |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCOMBO_BOX_MQH
#define TA_CCOMBO_BOX_MQH

#include "../UIControl.mqh"

class CComboBox : public UIControl
{
private:
   string m_items[30];
   int    m_item_count;
   int    m_selected_index;

public:
   CComboBox(IObjectRegistry *registry) : UIControl(registry), m_item_count(0), m_selected_index(-1) {}
   ~CComboBox() {}

   bool AddItem(const string item)
   {
      if(m_item_count >= 30) return false;
      m_items[m_item_count] = item;
      m_item_count++;
      UpdateRegistryTime();
      return true;
   }

   void SelectIndex(const int idx)
   {
      if(idx >= -1 && idx < m_item_count)
      {
         m_selected_index = idx;
         UpdateRegistryTime();
      }
   }

   int GetSelectedIndex() const { return m_selected_index; }
   string GetSelectedItem() const { return (m_selected_index >= 0 && m_selected_index < m_item_count) ? m_items[m_selected_index] : ""; }

   virtual void OnRender() override {}
};

#endif // TA_CCOMBO_BOX_MQH
