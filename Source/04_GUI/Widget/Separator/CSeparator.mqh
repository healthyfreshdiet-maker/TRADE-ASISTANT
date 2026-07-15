//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CSeparator.mqh                                               |
//| Module   : 04_GUI/Widget/Separator                                      |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CSeparator mewakili garis pemisah layout horizontal/vert |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CSEPARATOR_MQH
#define TA_CSEPARATOR_MQH

#include "../UIControl.mqh"

class CSeparator : public UIControl
{
private:
   bool m_is_vertical;

public:
   CSeparator(IObjectRegistry *registry) : UIControl(registry), m_is_vertical(false) {}
   ~CSeparator() {}

   void SetVertical(const bool vert)
   {
      m_is_vertical = vert;
      UpdateRegistryTime();
   }

   bool IsVertical() const { return m_is_vertical; }

   virtual void OnRender() override {}
};

#endif // TA_CSEPARATOR_MQH
