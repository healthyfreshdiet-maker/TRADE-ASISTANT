//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CLayoutEngine.mqh                                            |
//| Module   : 04_GUI/Layout                                                |
//| Task     : 305 - Layout Engine                                          |
//| Purpose  : Kelas CLayoutEngine pendukung Absolute, Dock, Grid, Stack, dsb |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CLAYOUT_ENGINE_MQH
#define TA_CLAYOUT_ENGINE_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

enum ENUM_TA_LAYOUT_TYPE
{
   TA_LAYOUT_ABSOLUTE = 0,
   TA_LAYOUT_DOCK,
   TA_LAYOUT_ANCHOR,
   TA_LAYOUT_GRID,
   TA_LAYOUT_STACK,
   TA_LAYOUT_FLOW,
   TA_LAYOUT_RESPONSIVE
};

class CLayoutEngine : public CBaseObject
{
private:
   ENUM_TA_LAYOUT_TYPE m_type;

public:
   CLayoutEngine(const ENUM_TA_LAYOUT_TYPE type = TA_LAYOUT_ABSOLUTE) : m_type(type) {}
   ~CLayoutEngine() {}

   void SetLayoutType(const ENUM_TA_LAYOUT_TYPE type) { m_type = type; }
   ENUM_TA_LAYOUT_TYPE GetLayoutType() const { return m_type; }

   void Arrange(UIControl *controls[], const int count, const int parent_x, const int parent_y, const int parent_w, const int parent_h)
   {
      if(m_type == TA_LAYOUT_ABSOLUTE)
      {
         // Keep control absolute positions relative to parent
         for(int i = 0; i < count; i++)
         {
            if(controls[i] != NULL)
            {
               controls[i].SetPosition(parent_x + controls[i].GetX(), parent_y + controls[i].GetY());
            }
         }
      }
      else if(m_type == TA_LAYOUT_STACK)
      {
         int current_y = parent_y;
         for(int i = 0; i < count; i++)
         {
            if(controls[i] != NULL)
            {
               controls[i].SetPosition(parent_x, current_y);
               controls[i].SetSize(parent_w, controls[i].GetHeight());
               current_y += controls[i].GetHeight() + 5; // Spacing
            }
         }
      }
      else if(m_type == TA_LAYOUT_GRID)
      {
         if(count == 0) return;
         int cols = (int)MathCeil(MathSqrt(count));
         int rows = (int)MathCeil((double)count / cols);
         int item_w = parent_w / cols;
         int item_h = parent_h / rows;

         for(int i = 0; i < count; i++)
         {
            if(controls[i] != NULL)
            {
               int r = i / cols;
               int c = i % cols;
               controls[i].SetPosition(parent_x + (c * item_w), parent_y + (r * item_h));
               controls[i].SetSize(item_w - 2, item_h - 2);
            }
         }
      }
   }
};

#endif // TA_CLAYOUT_ENGINE_MQH
