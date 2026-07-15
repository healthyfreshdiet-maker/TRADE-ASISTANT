//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CGroupBox.mqh                                                |
//| Module   : 04_GUI/Widget/GroupBox                                       |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CGroupBox mewakili frame pengelompok grup standard      |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CGROUP_BOX_MQH
#define TA_CGROUP_BOX_MQH

#include "../UIControl.mqh"

class CGroupBox : public UIControl
{
private:
   string m_header_title;

public:
   CGroupBox(IObjectRegistry *registry) : UIControl(registry), m_header_title("") {}
   ~CGroupBox() {}

   void SetHeaderTitle(const string title)
   {
      m_header_title = title;
      UpdateRegistryTime();
   }

   string GetHeaderTitle() const { return m_header_title; }

   virtual void OnRender() override {}
};

#endif // TA_CGROUP_BOX_MQH
