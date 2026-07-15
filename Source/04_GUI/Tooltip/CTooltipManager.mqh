//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTooltipManager.mqh                                          |
//| Module   : 04_GUI/Tooltip                                               |
//| Task     : 307 - Tooltip Manager                                        |
//| Purpose  : Kelas CTooltipManager menampilkan bantuan kontekstual        |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTOOLTIP_MANAGER_MQH
#define TA_CTOOLTIP_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

class CTooltipManager : public CBaseObject
{
private:
   bool        m_is_visible;
   string      m_text;
   int         m_x;
   int         m_y;

public:
   CTooltipManager() : m_is_visible(false), m_text(""), m_x(0), m_y(0) {}
   ~CTooltipManager() {}

   void Show(const string text, const int x, const int y)
   {
      m_text = text;
      m_x = x;
      m_y = y;
      m_is_visible = true;
   }

   void Hide()
   {
      m_is_visible = false;
      m_text = "";
   }

   bool IsVisible() const { return m_is_visible; }
   string GetText() const { return m_text; }
   int GetX() const { return m_x; }
   int GetY() const { return m_y; }
};

#endif // TA_CTOOLTIP_MANAGER_MQH
