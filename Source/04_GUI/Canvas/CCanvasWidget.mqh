//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CCanvasWidget.mqh                                            |
//| Module   : 04_GUI/Canvas                                                |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CCanvasWidget mewakili area gambar Canvas kustom       |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CCANVAS_WIDGET_MQH
#define TA_CCANVAS_WIDGET_MQH

#include "../Widget/UIControl.mqh"

class CCanvasWidget : public UIControl
{
public:
   CCanvasWidget(IObjectRegistry *registry) : UIControl(registry) {}
   ~CCanvasWidget() {}

   virtual void OnRender() override {}
};

#endif // TA_CCANVAS_WIDGET_MQH
