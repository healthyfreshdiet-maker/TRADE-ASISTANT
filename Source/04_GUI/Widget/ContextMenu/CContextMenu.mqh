//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CContextMenu.mqh                                             |
//| Module   : 04_GUI/Widget/ContextMenu                                    |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CContextMenu mewakili Menu Konteks Klik Kanan standard  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCONTEXT_MENU_MQH
#define TA_CCONTEXT_MENU_MQH

#include "../UIControl.mqh"

class CContextMenu : public UIControl
{
private:
   string m_items[15];
   int    m_item_count;

public:
   CContextMenu(IObjectRegistry *registry) : UIControl(registry), m_item_count(0) {}
   ~CContextMenu() {}

   bool AddItem(const string item)
   {
      if(m_item_count >= 15) return false;
      m_items[m_item_count] = item;
      m_item_count++;
      UpdateRegistryTime();
      return true;
   }

   int GetItemCount() const { return m_item_count; }

   virtual void OnRender() override {}
};

#endif // TA_CCONTEXT_MENU_MQH
