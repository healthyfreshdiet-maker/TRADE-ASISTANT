//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CWorkspaceExplorer.mqh                                       |
//| Module   : 10_Dashboard/Workspace                                       |
//| Task     : 315 - Widget Library (Workspace Explorer)                    |
//| Purpose  : Kelas CWorkspaceExplorer pengelola state workspace Explorer  |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CWORKSPACE_EXPLORER_MQH
#define TA_CWORKSPACE_EXPLORER_MQH

#include "../../04_GUI/Widget/UIControl.mqh"

class CWorkspaceExplorer : public UIControl
{
public:
   CWorkspaceExplorer(IObjectRegistry *registry) : UIControl(registry) {}
   ~CWorkspaceExplorer() {}

   virtual void OnRender() override {}
};

#endif // TA_CWORKSPACE_EXPLORER_MQH
