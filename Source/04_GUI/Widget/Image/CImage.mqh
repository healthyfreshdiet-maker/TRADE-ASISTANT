//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CImage.mqh                                                   |
//| Module   : 04_GUI/Widget/Image                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CImage mewakili komponen gambar standard               |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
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

   virtual void OnRender() override {}
};

#endif // TA_CIMAGE_MQH
