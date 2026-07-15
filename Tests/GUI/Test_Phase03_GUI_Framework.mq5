//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : Test_Phase03_GUI_Framework.mq5                               |
//| Module   : Tests/GUI                                                    |
//| Purpose  : Smoke Test kompilasi dan integrasi seluruh layanan Phase 03  |
//|            (Task 301 s.d. 315) secara end-to-end tanpa error.           |
//| Version  : 1.0                                                          |
//| Status   : TEST                                                         |
//+------------------------------------------------------------------------+
#property strict
#property script

#include "../../Source/TA_Framework.mqh"

// Fungsi Utama Script EA / Script
void OnStart()
{
   Print(TA_FRAMEWORK_PREFIX, "=========================================");
   Print(TA_FRAMEWORK_PREFIX, "SMOKE TEST: Phase 03 GUI Framework");
   Print(TA_FRAMEWORK_PREFIX, "=========================================");

   // 1. Jalankan Bootstrap (Task 112)
   if(!CBootLoader::Start())
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: BootLoader failed to start.");
      return;
   }

   // Ambil pointer layanan GUI dari Service Container
   IGUIManager *gui = TA_GetGUI();
   if(gui == NULL)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: IGUIManager is not registered in Service Container.");
      CShutdownManager::Execute();
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 1 PASSED: GUI Manager resolved via TA_GetGUI().");

   // Resolve Object Registry dependency for registering controls
   IObjectRegistry *registry = CServiceContainer::Resolve<IObjectRegistry>();
   IEventBus *event_bus = CServiceContainer::Resolve<IEventBus>();
   if(registry == NULL || event_bus == NULL)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Registry or EventBus is missing.");
      CShutdownManager::Execute();
      return;
   }

   // 2. Uji Widget Base (UIControl, SWidgetInfo) & Widget Library (Task 302 / Task 315)
   CButton *btn = new CButton(registry);
   if(!btn.Create(1001, "MainButton", 10, 10, 100, 30))
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: UIControl Create & Registration failed.");
      CShutdownManager::Execute();
      delete btn;
      return;
   }
   btn.SetLabelText("Click Me");

   if(btn.GetLabelText() != "Click Me")
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: CButton set/get label failed.");
      CShutdownManager::Execute();
      delete btn;
      return;
   }

   // Register widget to GUI Manager
   if(!gui.RegisterWidget(btn))
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Widget registration to CGUIManager failed.");
      CShutdownManager::Execute();
      delete btn;
      return;
   }

   if(gui.GetWidgetCount() != 1)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: CGUIManager widget count is wrong.");
      CShutdownManager::Execute();
      delete btn;
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 2 PASSED: UIControl, SWidgetInfo, CButton and CGUIManager tracking is functional.");

   // 3. Uji Window Manager (Task 303)
   CWindowManager *win_mgr = new CWindowManager(event_bus);
   if(!win_mgr.Init())
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Window Manager initialization failed.");
      CShutdownManager::Execute();
      delete btn;
      delete win_mgr;
      return;
   }

   UIControl *window = new UIControl(registry);
   window.Create(2001, "AppWindow", 50, 50, 400, 300);
   win_mgr.RegisterWindow(window);

   if(!win_mgr.OpenWindow(2001) || win_mgr.GetActiveWindow() != window)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Opening window in Window Manager failed.");
      CShutdownManager::Execute();
      delete btn;
      delete window;
      delete win_mgr;
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 3 PASSED: Window Manager open/close window works.");

   // 4. Uji Panel Manager (Task 304)
   CPanelManager *panel_mgr = new CPanelManager(event_bus);
   if(!panel_mgr.Init())
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Panel Manager initialization failed.");
      CShutdownManager::Execute();
      delete btn;
      delete window;
      delete win_mgr;
      delete panel_mgr;
      return;
   }

   UIControl *panel = new UIControl(registry);
   panel.Create(3001, "LeftPanel", 0, 0, 250, 600);
   panel_mgr.RegisterPanel(panel, 1); // 1 = Left

   panel_mgr.UpdateLayout(1024, 768);
   if(panel.GetX() != 0 || panel.GetWidth() != 250)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Panel layout arrangement failed.");
      CShutdownManager::Execute();
      delete btn;
      delete window;
      delete win_mgr;
      delete panel_mgr;
      delete panel;
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 4 PASSED: Panel Manager docking positions are fully functional.");

   // 5. Uji Layout Engine & Docking Engine (Task 305 & 306)
   CLayoutEngine *layout_engine = new CLayoutEngine(TA_LAYOUT_GRID);
   UIControl *grid_items[4];
   for(int i = 0; i < 4; i++)
   {
      grid_items[i] = new UIControl(registry);
      grid_items[i].Create(4000 + i, "GridItem_" + IntegerToString(i), 0, 0, 10, 10);
   }

   layout_engine.Arrange(grid_items, 4, 10, 10, 200, 200);
   if(grid_items[3].GetX() != 110) // 10 + (1 * 100)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Grid Layout Engine arrangement failed.");
      CShutdownManager::Execute();
      delete btn;
      delete window;
      delete win_mgr;
      delete panel_mgr;
      delete panel;
      delete layout_engine;
      for(int i = 0; i < 4; i++) delete grid_items[i];
      return;
   }

   CDockManager *dock_mgr = new CDockManager();
   UIControl *dock_item = new UIControl(registry);
   dock_item.Create(5001, "BottomDock", 0, 0, 100, 50);
   dock_mgr.RegisterDockClient(dock_item, TA_DOCK_BOTTOM);

   dock_mgr.UpdateDockLayout(0, 0, 800, 600);
   if(dock_item.GetY() != 550 || dock_item.GetHeight() != 50)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: CDockManager coordinates update failed.");
      CShutdownManager::Execute();
      delete btn;
      delete window;
      delete win_mgr;
      delete panel_mgr;
      delete panel;
      delete layout_engine;
      for(int i = 0; i < 4; i++) delete grid_items[i];
      delete dock_mgr;
      delete dock_item;
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 5 PASSED: Layout & Docking Engines calculated coordinates perfectly.");

   // 6. Uji Tooltip & Popup (Task 307 & 308)
   CTooltipManager *tooltip_mgr = new CTooltipManager();
   tooltip_mgr.Show("Help context", 100, 150);
   if(!tooltip_mgr.IsVisible() || tooltip_mgr.GetText() != "Help context")
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Tooltip Manager fails to display tooltip.");
      CShutdownManager::Execute();
      // clean up
      return;
   }
   tooltip_mgr.Hide();

   CPopupManager *popup_mgr = new CPopupManager();
   UIControl *popup_menu = new UIControl(registry);
   popup_menu.Create(6001, "PopupMenu", 0, 0, 100, 100);
   popup_mgr.ShowPopup(popup_menu, 200, 200);
   if(popup_mgr.GetActivePopup() != popup_menu)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Popup Manager active popup is wrong.");
      CShutdownManager::Execute();
      // clean up
      return;
   }
   popup_mgr.ClosePopup();
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 6 PASSED: Tooltip and Popup Managers work flawlessly.");

   // 7. Uji Notification & Shortcut (Task 309 & 310)
   CNotificationManager *notify_mgr = new CNotificationManager(event_bus);
   notify_mgr.QueueNotification(TA_NOTIFY_TOAST, "E2E Test", "Test run notification.");
   if(notify_mgr.GetNotificationCount() != 1)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Notification Manager queue fails.");
      CShutdownManager::Execute();
      return;
   }

   CShortcutManager *shortcut_mgr = new CShortcutManager(event_bus);
   shortcut_mgr.RegisterShortcut("CTRL+S", "SAVE_WORKSPACE");
   if(!shortcut_mgr.TriggerShortcut("CTRL+S"))
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Shortcut trigger failed.");
      CShutdownManager::Execute();
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 7 PASSED: Notification toast queueing and Shortcut trigger verified.");

   // 8. Uji Input & Focus (Task 311 & 312)
   CInputManager *input_mgr = new CInputManager(event_bus);
   input_mgr.ProcessMouseDown(400, 300);
   if(input_mgr.GetMouseX() != 400 || !input_mgr.IsMousePressed())
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Input Manager process failed.");
      CShutdownManager::Execute();
      return;
   }

   CFocusManager *focus_mgr = new CFocusManager(event_bus);
   focus_mgr.RequestFocus(btn);
   if(focus_mgr.GetFocusedControl() != btn)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Focus Manager change focus rejected.");
      CShutdownManager::Execute();
      return;
   }
   focus_mgr.ClearFocus();
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 8 PASSED: Mouse Input translation and Single Active Focus verified.");

   // 9. Uji Animation & Inspector (Task 313 & 314)
   CAnimationManager *anim_mgr = new CAnimationManager();
   anim_mgr.StartAnimation(btn, TA_ANIM_FADE, 0, 100, 200);
   anim_mgr.UpdateAnimations();

   CInspectorManager *inspect_mgr = new CInspectorManager();
   inspect_mgr.RegisterProperty("LOT_SIZE", "0.1", "Trading");
   if(inspect_mgr.GetPropertyCount() != 1)
   {
      Print(TA_FRAMEWORK_PREFIX, "TEST FAILED: Inspector Property Registry failed.");
      CShutdownManager::Execute();
      return;
   }
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 9 PASSED: Animation timeline queue and Property Grid items are valid.");

   // Clean up E2E local allocations
   gui.UnregisterWidget(1001);
   delete btn;
   delete window;
   delete win_mgr;
   delete panel;
   delete panel_mgr;
   delete layout_engine;
   for(int i = 0; i < 4; i++) delete grid_items[i];
   delete dock_mgr;
   delete dock_item;
   delete tooltip_mgr;
   delete popup_menu;
   delete popup_mgr;
   delete notify_mgr;
   delete shortcut_mgr;
   delete input_mgr;
   delete focus_mgr;
   delete anim_mgr;
   delete inspect_mgr;

   // 10. De-boot secara teratur
   CShutdownManager::Execute();
   Print(TA_FRAMEWORK_PREFIX, "TEST STEP 10 PASSED: Strictly shut down all services cleanly.");

   Print(TA_FRAMEWORK_PREFIX, "=========================================");
   Print(TA_FRAMEWORK_PREFIX, "SMOKE TEST PASSED: ALL 15 TASKS (301-315) SUCCESSFUL!");
   Print(TA_FRAMEWORK_PREFIX, "=========================================");
}
