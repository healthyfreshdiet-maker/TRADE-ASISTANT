//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CInputManager.mqh                                            |
//| Module   : 04_GUI/Input                                                 |
//| Task     : 311 - Input Manager                                          |
//| Purpose  : Kelas CInputManager mengelola input mouse & keyboard         |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CINPUT_MANAGER_MQH
#define TA_CINPUT_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../02_Services/EventBus/IEventBus.mqh"

class CInputManager : public CBaseObject
{
private:
   int         m_mouse_x;
   int         m_mouse_y;
   bool        m_mouse_pressed;
   IEventBus  *m_event_bus;

public:
   CInputManager(IEventBus *event_bus) : m_mouse_x(0), m_mouse_y(0), m_mouse_pressed(false), m_event_bus(event_bus) {}
   ~CInputManager() {}

   void ProcessMouseMove(const int x, const int y)
   {
      m_mouse_x = x;
      m_mouse_y = y;
   }

   void ProcessMouseDown(const int x, const int y)
   {
      m_mouse_x = x;
      m_mouse_y = y;
      m_mouse_pressed = true;
   }

   void ProcessMouseUp(const int x, const int y)
   {
      m_mouse_x = x;
      m_mouse_y = y;
      m_mouse_pressed = false;
   }

   int GetMouseX() const { return m_mouse_x; }
   int GetMouseY() const { return m_mouse_y; }
   bool IsMousePressed() const { return m_mouse_pressed; }
};

#endif // TA_CINPUT_MANAGER_MQH
