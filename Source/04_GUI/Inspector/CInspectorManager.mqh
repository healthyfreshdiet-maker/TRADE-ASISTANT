//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CInspectorManager.mqh                                        |
//| Module   : 04_GUI/Inspector                                             |
//| Task     : 314 - Property Inspector                                     |
//| Purpose  : Kelas CInspectorManager mengelola Grid Inspektur Properti    |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CINSPECTOR_MANAGER_MQH
#define TA_CINSPECTOR_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

struct SPropertyGridItem
{
   string   name;
   string   value;
   string   category;
};

class CInspectorManager : public CBaseObject
{
private:
   SPropertyGridItem m_items[50];
   int               m_item_count;

public:
   CInspectorManager() : m_item_count(0) {}
   ~CInspectorManager() {}

   bool RegisterProperty(const string name, const string value, const string category)
   {
      if(m_item_count >= 50) return false;
      m_items[m_item_count].name = name;
      m_items[m_item_count].value = value;
      m_items[m_item_count].category = category;
      m_item_count++;
      return true;
   }

   void UpdatePropertyValue(const string name, const string new_value)
   {
      for(int i = 0; i < m_item_count; i++)
      {
         if(m_items[i].name == name)
         {
            m_items[i].value = new_value;
            break;
         }
      }
   }

   int GetPropertyCount() const { return m_item_count; }
};

#endif // TA_CINSPECTOR_MANAGER_MQH
