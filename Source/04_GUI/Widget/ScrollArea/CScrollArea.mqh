//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CScrollArea.mqh                                              |
//| Module   : 04_GUI/Widget/ScrollArea                                      |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CScrollArea mewakili scroll area container standard    |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSCROLL_AREA_MQH
#define TA_CSCROLL_AREA_MQH

#include "../UIControl.mqh"

class CScrollArea : public UIControl
{
private:
   int m_scroll_x;
   int m_scroll_y;

public:
   CScrollArea(IObjectRegistry *registry) : UIControl(registry), m_scroll_x(0), m_scroll_y(0) {}
   ~CScrollArea() {}

   void ScrollTo(const int sx, const int sy)
   {
      m_scroll_x = sx;
      m_scroll_y = sy;
      UpdateRegistryTime();
   }

   int GetScrollX() const { return m_scroll_x; }
   int GetScrollY() const { return m_scroll_y; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CSCROLL_AREA_MQH
