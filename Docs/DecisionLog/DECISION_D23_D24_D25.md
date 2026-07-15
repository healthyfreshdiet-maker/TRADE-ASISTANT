# ==============================================================================
# TradeAssistant Framework Specification
# ==============================================================================
#
# Document : DECISION_D23_D24_D25.md
# Project  : TradeAssistant Framework
# Version  : 1.0 (LOCKED)
# Status   : ARCHITECTURE LOCK ✅
#
# ==============================================================================

## DECISION D23 - OnRender() Delegation of Pixel Drawing to Phase 04

### Context:
MQL5 graphical object rendering can be done via raw terminal objects (`ObjectCreate`), labels, canvas, or complex low-level API rendering. Spreading low-level `ObjectCreate` / painting logic across individual widgets in Phase 03 introduces logic coupling and violates the single-responsibility principle.

### Decision:
Actual MT5 chart visual object creation and frame painting are delegated entirely to the upcoming **Phase 04 - Drawing Engine** (specifically the `Renderer` and `SmartObject` components).
The Phase 03 GUI Widget Library (`UIControl` and subclasses) represents structural layout coordinates, hierarchy parent-child structures, interaction states (`SWidgetInfo`), and events, keeping `OnRender()` as a clean, decoupled logical hook.

---

## DECISION D24 - CServiceContainer Register Interface-to-Class Compatibility

### Context:
MQL5 MetaEditor is highly strict about type casting. While class pointer to interface pointer casting is unidirectional and implicit, casting an interface pointer back to a base class pointer `(CBaseObject*)instance` is rejected by the compiler on strict builds.

### Decision:
Structure `CServiceContainer::Register<TInterface>` to accept the registration parameter as a standard `CBaseObject* instance` instead of a template type `T*`. This maintains type resolution on the interface type while accepting any concrete class inheriting from `CBaseObject` cleanly and without compiler warnings.

---

## DECISION D25 - Enforce Centralized Widget Tracking Limits

### Context:
To avoid any potential array out-of-bounds errors or memory exceptions in the GUI core loop, widget tracking lists must not utilize magic numbers or mismatched capacities.

### Decision:
The `CGUIManager` tracking array `m_widgets` is explicitly sized using `TA_LIMIT_GUI_WIDGET` (1000 items) defined in `TA_GlobalConstant.mqh`, ensuring the container perfectly matches global performance metrics.
