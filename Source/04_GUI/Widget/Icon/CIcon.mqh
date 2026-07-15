//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CIcon.mqh                                                    |
//| Module   : 04_GUI/Widget/Icon                                           |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CIcon mewakili komponen icon standard                  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CICON_MQH
#define TA_CICON_MQH

#include "../UIControl.mqh"

class CIcon : public UIControl
{
private:
   string m_icon_name;

public:
   CIcon(IObjectRegistry *registry) : UIControl(registry), m_icon_name("") {}
   ~CIcon() {}

   void SetIconName(const string name)
   {
      m_icon_name = name;
      UpdateRegistryTime();
   }

   string GetIconName() const { return m_icon_name; }

   virtual void OnRender() override {}
};

#endif // TA_CICON_MQH
