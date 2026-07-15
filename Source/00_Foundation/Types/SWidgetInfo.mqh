//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : SWidgetInfo.mqh                                              |
//| Module   : 00_Foundation/Types                                          |
//| Task     : 302 - Widget Base                                            |
//| Purpose  : Deklarasi SWidgetInfo sesuai DATA_CONTRACT_SPEC.md Section 18 |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_SWIDGET_INFO_MQH
#define TA_SWIDGET_INFO_MQH

#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../00_Foundation/Types/TA_GlobalEnum.mqh"

enum ENUM_TA_INTERACTION_STATE
{
   TA_STATE_NORMAL = 0,
   TA_STATE_HOVER,
   TA_STATE_PRESSED,
   TA_STATE_DISABLED
};

struct SWidgetInfo
{
   TAObjectId                 widget_id;
   string                     name;
   int                        type;
   TAObjectId                 parent_id;
   TAObjectId                 children_ids[50]; // Static sizing constraint in MQL5
   int                        children_count;
   bool                       enabled;
   bool                       focused;
   bool                       hovered;
   string                     theme;
   int                        dock;
   int                        x;
   int                        y;
   int                        width;
   int                        height;
   string                     style;
   string                     tooltip;
   int                        z_order;
   ENUM_TA_INTERACTION_STATE  state;

   void Reset()
   {
      widget_id = TA_INVALID_OBJECT_ID;
      name = "";
      type = 0;
      parent_id = TA_INVALID_OBJECT_ID;
      children_count = 0;
      enabled = true;
      focused = false;
      hovered = false;
      theme = "Default";
      dock = 0;
      x = 0;
      y = 0;
      width = 0;
      height = 0;
      style = "";
      tooltip = "";
      z_order = 0;
      state = TA_STATE_NORMAL;
      ArrayInitialize(children_ids, TA_INVALID_OBJECT_ID);
   }
};

#endif // TA_SWIDGET_INFO_MQH
