//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CPopupManager.mqh                                            |
//| Module   : 04_GUI/Popup                                                 |
//| Task     : 308 - Popup Manager                                          |
//| Purpose  : Kelas CPopupManager mengelola context menu dan dropdowns     |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CPOPUP_MANAGER_MQH
#define TA_CPOPUP_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

class CPopupManager : public CBaseObject
{
private:
   UIControl  *m_active_popup;

public:
   CPopupManager() : m_active_popup(NULL) {}
   ~CPopupManager() { ClosePopup(); }

   bool ShowPopup(UIControl *popup, const int x, const int y)
   {
      if(popup == NULL) return false;
      ClosePopup();
      m_active_popup = popup;
      m_active_popup.SetPosition(x, y);
      m_active_popup.SetEnabled(true);
      return true;
   }

   void ClosePopup()
   {
      if(m_active_popup != NULL)
      {
         m_active_popup.SetEnabled(false);
         m_active_popup = NULL;
      }
   }

   UIControl* GetActivePopup() const { return m_active_popup; }
};

#endif // TA_CPOPUP_MANAGER_MQH
