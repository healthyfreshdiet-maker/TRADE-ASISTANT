//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CTable.mqh                                                   |
//| Module   : 04_GUI/Widget/Table                                          |
//| Task     : 315 - Widget Library                                         |
//| Purpose  : Kelas CTable (CListView) mewakili Tabel Multi-Kolom standard |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CTABLE_MQH
#define TA_CTABLE_MQH

#include "../UIControl.mqh"

class CTable : public UIControl
{
private:
   int m_cols;
   int m_rows;

public:
   CTable(IObjectRegistry *registry) : UIControl(registry), m_cols(0), m_rows(0) {}
   ~CTable() {}

   void SetGridDimensions(const int columns, const int rows)
   {
      m_cols = columns;
      m_rows = rows;
      UpdateRegistryTime();
   }

   int GetColumnCount() const { return m_cols; }
   int GetRowCount() const { return m_rows; }

   virtual void OnRender() override {}
};

#endif // TA_CTABLE_MQH
