//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : IWindowManager.mqh                                           |
//| Module   : 04_GUI/Window                                                |
//| Task     : 303 - Window Manager                                         |
//| Purpose  : Interface resmi Window Manager (IWindowManager)              |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_IWINDOW_MANAGER_MQH
#define TA_IWINDOW_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../../00_Foundation/Types/TA_GlobalEnum.mqh"
#include "../Widget/UIControl.mqh"

interface IWindowManager
{
   bool Init();
   void Shutdown();
   bool IsReady() const;

   // Window Operations
   bool RegisterWindow(UIControl *window);
   bool UnregisterWindow(const TAObjectId window_id);

   bool OpenWindow(const TAObjectId window_id);
   bool CloseWindow(const TAObjectId window_id);
   bool MinimizeWindow(const TAObjectId window_id);
   bool MaximizeWindow(const TAObjectId window_id);

   UIControl* GetActiveWindow() const;
   bool BringToFront(const TAObjectId window_id);
   bool IsModalActive() const;
};

#endif // TA_IWINDOW_MANAGER_MQH
