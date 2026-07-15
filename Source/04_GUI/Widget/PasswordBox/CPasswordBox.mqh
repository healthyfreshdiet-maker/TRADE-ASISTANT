//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CPasswordBox.mqh                                             |
//| Module   : 04_GUI/Widget/PasswordBox                                    |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CPasswordBox mewakili bidang input sandi standard      |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CPASSWORD_BOX_MQH
#define TA_CPASSWORD_BOX_MQH

#include "../UIControl.mqh"

class CPasswordBox : public UIControl
{
private:
   string m_password;

public:
   CPasswordBox(IObjectRegistry *registry) : UIControl(registry), m_password("") {}
   ~CPasswordBox() {}

   void SetPassword(const string pass)
   {
      m_password = pass;
      UpdateRegistryTime();
   }

   string GetPassword() const { return m_password; }

   virtual void OnRender() override {}
};

#endif // TA_CPASSWORD_BOX_MQH
