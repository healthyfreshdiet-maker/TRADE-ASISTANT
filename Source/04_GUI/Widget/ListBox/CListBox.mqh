//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CListBox.mqh                                                 |
//| Module   : 04_GUI/Widget/ListBox                                         |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CListBox mewakili daftar pilihan tunggal standard      |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CLIST_BOX_MQH
#define TA_CLIST_BOX_MQH

#include "../UIControl.mqh"

class CListBox : public UIControl
{
private:
   string m_items[20];
   int    m_item_count;

public:
   CListBox(IObjectRegistry *registry) : UIControl(registry), m_item_count(0) {}
   ~CListBox() {}

   bool AddItem(const string item)
   {
      if(m_item_count >= 20) return false;
      m_items[m_item_count] = item;
      m_item_count++;
      UpdateRegistryTime();
      return true;
   }

   int GetItemCount() const { return m_item_count; }

   virtual void OnRender() override {}
};

#endif // TA_CLIST_BOX_MQH
