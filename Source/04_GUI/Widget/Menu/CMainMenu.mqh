//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CMainMenu.mqh                                                |
//| Module   : 04_GUI/Widget/Menu                                           |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CMainMenu mewakili Main Menu standard                  |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CMAIN_MENU_MQH
#define TA_CMAIN_MENU_MQH

#include "../UIControl.mqh"

class CMainMenu : public UIControl
{
private:
   string m_menu_items[20];
   int    m_menu_item_count;

public:
   CMainMenu(IObjectRegistry *registry) : UIControl(registry), m_menu_item_count(0) {}
   ~CMainMenu() {}

   bool AddMenuItem(const string item)
   {
      if(m_menu_item_count >= 20) return false;
      m_menu_items[m_menu_item_count] = item;
      m_menu_item_count++;
      UpdateRegistryTime();
      return true;
   }

   int GetMenuItemCount() const { return m_menu_item_count; }
   string GetMenuItem(const int idx) const { return (idx >= 0 && idx < m_menu_item_count) ? m_menu_items[idx] : ""; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CMAIN_MENU_MQH
