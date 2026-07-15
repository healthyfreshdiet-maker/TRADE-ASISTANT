//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTabControl.mqh                                              |
//| Module   : 04_GUI/Widget/Tab                                            |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CTabControl mewakili komponen Tab Control standard     |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTAB_CONTROL_MQH
#define TA_CTAB_CONTROL_MQH

#include "../UIControl.mqh"

class CTabControl : public UIControl
{
private:
   string m_tabs[10];
   int    m_tab_count;
   int    m_active_tab_index;

public:
   CTabControl(IObjectRegistry *registry) : UIControl(registry), m_tab_count(0), m_active_tab_index(-1) {}
   ~CTabControl() {}

   bool AddTab(const string name)
   {
      if(m_tab_count >= 10) return false;
      m_tabs[m_tab_count] = name;
      m_tab_count++;
      if(m_active_tab_index == -1) m_active_tab_index = 0;
      UpdateRegistryTime();
      return true;
   }

   void SetActiveTab(const int idx)
   {
      if(idx >= 0 && idx < m_tab_count)
      {
         m_active_tab_index = idx;
         UpdateRegistryTime();
      }
   }

   int GetActiveTabIndex() const { return m_active_tab_index; }
   string GetActiveTabName() const { return (m_active_tab_index >= 0 && m_active_tab_index < m_tab_count) ? m_tabs[m_active_tab_index] : ""; }

   virtual void OnRender() override {}
};

#endif // TA_CTAB_CONTROL_MQH
