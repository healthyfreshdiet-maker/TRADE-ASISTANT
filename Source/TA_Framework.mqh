//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : TA_Framework.mqh                                             |
//| Module   : Source (Root Include)                                        |
//| Purpose  : Central Include resmi TradeAssistant Framework -- menyatukan |
//|            seluruh berkas header, types, services, bootstrap, dan       |
//|            shutdown agar dapat diimpor sekali jalan oleh Expert Advisor.|
//| Version  : 1.7                                                          |
//| Status   : IMPLEMENTATION                                               |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_FRAMEWORK_ENTRY_POINT_MQH
#define TA_FRAMEWORK_ENTRY_POINT_MQH

//==========================================================================
// STEP 1 - FOUNDATION LAYER (00_Foundation/)
//==========================================================================
#include "00_Foundation/Common/TA_Namespace.mqh"
#include "00_Foundation/Types/TA_BaseTypes.mqh"
#include "00_Foundation/Types/TA_GlobalEnum.mqh"
#include "00_Foundation/Types/TA_CommonStruct.mqh"
#include "00_Foundation/Types/SWidgetInfo.mqh"
#include "00_Foundation/Constants/TA_GlobalConstant.mqh"
#include "00_Foundation/Utility/TA_StringUtil.mqh"
#include "00_Foundation/Utility/TA_MathUtil.mqh"
#include "00_Foundation/Utility/TA_ArrayUtil.mqh"
#include "00_Foundation/Error/TA_ErrorEnum.mqh"
#include "00_Foundation/Error/TA_ErrorCode.mqh"
#include "00_Foundation/Error/TA_ErrorContract.mqh"
#include "00_Foundation/Build/TA_BuildInfo.mqh"
#include "00_Foundation/Version/TA_VersionInfo.mqh"

//==========================================================================
// STEP 2 - CORE INTERFACES & SERVICES LAYER (02_Services/)
//==========================================================================
#include "02_Services/ServiceContainer/CServiceContainer.mqh"
#include "02_Services/Configuration/IConfiguration.mqh"
#include "02_Services/Logger/ILogger.mqh"
#include "02_Services/Diagnostics/IDiagnostics.mqh"
#include "02_Services/EventBus/IEventBus.mqh"
#include "02_Services/Scheduler/IScheduler.mqh"
#include "02_Services/Memory/IMemoryManager.mqh"
#include "02_Services/Cache/ICacheManager.mqh"
#include "02_Services/Registry/IObjectRegistry.mqh"
#include "02_Services/Workspace/IWorkspaceManager.mqh"
#include "02_Services/Theme/IThemeManager.mqh"
#include "02_Services/Resource/IResourceManager.mqh"
#include "02_Services/Plugin/IPluginManager.mqh"
#include "02_Services/StateMachine/IStateMachine.mqh"
#include "02_Services/Performance/IPerformanceMonitor.mqh"

//==========================================================================
// STEP 3 - GUI FRAMEWORK LAYER (04_GUI/)
//==========================================================================
#include "04_GUI/Core/IGUIManager.mqh"
#include "04_GUI/Core/CGUIManager.mqh"
#include "04_GUI/Widget/UIControl.mqh"
#include "04_GUI/Window/IWindowManager.mqh"
#include "04_GUI/Window/CWindowManager.mqh"
#include "04_GUI/Panel/IPanelManager.mqh"
#include "04_GUI/Panel/CPanelManager.mqh"
#include "04_GUI/Layout/CLayoutEngine.mqh"
#include "04_GUI/Docking/CDockManager.mqh"
#include "04_GUI/Tooltip/CTooltipManager.mqh"
#include "04_GUI/Popup/CPopupManager.mqh"
#include "04_GUI/Notification/CNotificationManager.mqh"
#include "04_GUI/Shortcut/CShortcutManager.mqh"
#include "04_GUI/Input/CInputManager.mqh"
#include "04_GUI/Focus/CFocusManager.mqh"
#include "04_GUI/Animation/CAnimationManager.mqh"
#include "04_GUI/Inspector/CInspectorManager.mqh"

// Standard Controls
#include "04_GUI/Widget/Button/CButton.mqh"
#include "04_GUI/Widget/Checkbox/CCheckbox.mqh"
#include "04_GUI/Widget/Label/CLabel.mqh"
#include "04_GUI/Widget/Textbox/CTextbox.mqh"
#include "04_GUI/Widget/ScrollArea/CScrollArea.mqh"
#include "04_GUI/Widget/Menu/CMainMenu.mqh"
#include "04_GUI/Widget/DropDown/CDropDown.mqh"
#include "04_GUI/Widget/Image/CImage.mqh"
#include "04_GUI/Widget/Icon/CIcon.mqh"
#include "04_GUI/Widget/ProgressBar/CProgressBar.mqh"

// Missing Standard Controls (Point 2)
#include "04_GUI/Widget/NumberBox/CNumberBox.mqh"
#include "04_GUI/Widget/PasswordBox/CPasswordBox.mqh"
#include "04_GUI/Widget/ComboBox/CComboBox.mqh"
#include "04_GUI/Widget/Tab/CTabControl.mqh"
#include "04_GUI/Widget/Table/CTable.mqh"
#include "04_GUI/Widget/ContextMenu/CContextMenu.mqh"
#include "04_GUI/Widget/Toolbar/CToolbar.mqh"
#include "04_GUI/Widget/StatusBar/CStatusBar.mqh"
#include "04_GUI/Widget/ScrollBar/CScrollBar.mqh"
#include "04_GUI/Widget/Slider/CSlider.mqh"
#include "04_GUI/Widget/Gauge/CGauge.mqh"
#include "04_GUI/Widget/ColorPicker/CColorPicker.mqh"
#include "04_GUI/Widget/DatePicker/CDatePicker.mqh"
#include "04_GUI/Widget/TimePicker/CTimePicker.mqh"
#include "04_GUI/Canvas/CCanvasWidget.mqh"
#include "04_GUI/Widget/Chart/CChartWidget.mqh"
#include "04_GUI/Widget/Separator/CSeparator.mqh"
#include "04_GUI/Widget/GroupBox/CGroupBox.mqh"
#include "04_GUI/Widget/ToggleButton/CToggleButton.mqh"
#include "04_GUI/Widget/RadioButton/CRadioButton.mqh"
#include "04_GUI/Widget/ListBox/CListBox.mqh"

// Dashboard Business Panels
#include "10_Dashboard/Core/CDashboardCore.mqh"
#include "10_Dashboard/Monitor/CMonitorPanel.mqh"
#include "10_Dashboard/Trade/CTradePanel.mqh"
#include "10_Dashboard/Risk/CQuickActionPanel.mqh"
#include "10_Dashboard/Market/CMarketPanel.mqh"
#include "10_Dashboard/Signal/CSignalPanel.mqh"
#include "10_Dashboard/Robot/CRobotPanel.mqh"
#include "10_Dashboard/Workspace/CWorkspaceExplorer.mqh"

//==========================================================================
// STEP 4 - BOOTSTRAP & SHUTDOWN KERNEL LAYER (01_Core/)
//==========================================================================
#include "01_Core/Startup/TA_StartupValidation.mqh"
#include "01_Core/Bootstrap/CBootLoader.mqh"
#include "01_Core/Shutdown/CShutdownManager.mqh"

//==========================================================================
// STEP 5 - SHORTCUT MAKRO AKSES LAYANAN GLOBAL
//==========================================================================
#define TA_GetConfig()        CBootLoader::GetConfig()
#define TA_GetLogger()        CBootLoader::GetLogger()
#define TA_GetDiagnostics()   CBootLoader::GetDiagnostics()
#define TA_GetEventBus()      CBootLoader::GetEventBus()
#define TA_GetScheduler()     CBootLoader::GetScheduler()
#define TA_GetMemory()        CBootLoader::GetMemory()
#define TA_GetCache()         CBootLoader::GetCache()
#define TA_GetRegistry()      CBootLoader::GetRegistry()
#define TA_GetWorkspace()     CBootLoader::GetWorkspace()
#define TA_GetTheme()         CBootLoader::GetTheme()
#define TA_GetResource()      CBootLoader::GetResource()
#define TA_GetPlugin()         CBootLoader::GetPlugin()
#define TA_GetStateMachine()  CBootLoader::GetStateMachine()
#define TA_GetPerformance()   CBootLoader::GetPerformance()

// GUI Macros (Point 3)
#define TA_GetGUI()           CBootLoader::GetGUI()
#define TA_GetWindow()        CBootLoader::GetWindow()
#define TA_GetPanel()         CBootLoader::GetPanel()
#define TA_GetDock()          CBootLoader::GetDock()
#define TA_GetTooltip()       CBootLoader::GetTooltip()
#define TA_GetPopup()         CBootLoader::GetPopup()
#define TA_GetNotification()  CBootLoader::GetNotification()
#define TA_GetShortcut()      CBootLoader::GetShortcut()
#define TA_GetInput()         CBootLoader::GetInput()
#define TA_GetFocus()         CBootLoader::GetFocus()
#define TA_GetAnimation()     CBootLoader::GetAnimation()
#define TA_GetInspector()     CBootLoader::GetInspector()

#endif // TA_FRAMEWORK_ENTRY_POINT_MQH
