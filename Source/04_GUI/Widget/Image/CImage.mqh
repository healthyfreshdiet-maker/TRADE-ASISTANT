//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CImage.mqh                                                   |
//| Module   : 04_GUI/Widget/Image                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CImage mewakili komponen gambar standard               |
//| Version  : 1.1                                                          |
//| Status   : LOCKED                                                       |
//|                                                                         |
//| Decision D23:                                                           |
//|     Visual rendering (pembentukan objek grafis MT5) didelegasikan       |
//|     sepenuhnya kepada Phase 04 - Drawing Engine (Renderer / SmartObject).|
//|     OnRender() murni sebagai kait pembaruan status logis koordinat.     |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CIMAGE_MQH
#define TA_CIMAGE_MQH

#include "../UIControl.mqh"

class CImage : public UIControl
{
private:
   string m_image_path;

public:
   CImage(IObjectRegistry *registry) : UIControl(registry), m_image_path("") {}
   ~CImage() {}

   void SetImagePath(const string path)
   {
      m_image_path = path;
      UpdateRegistryTime();
   }

   string GetImagePath() const { return m_image_path; }

   // Kait Pembaruan State Logis (Decision D23)
   virtual void OnRender() override {}
};

#endif // TA_CIMAGE_MQH
