//+------------------------------------------------------------------------+
//| TradeAssistant Framework                                                |
//+------------------------------------------------------------------------+
//| File     : CAnimationManager.mqh                                        |
//| Module   : 04_GUI/Animation                                             |
//| Task     : 313 - Animation Manager                                      |
//| Purpose  : Kelas CAnimationManager mengelola animasi transisi            |
//| Version  : 1.0                                                          |
//| Status   : LOCKED                                                       |
//+------------------------------------------------------------------------+
#property strict

#ifndef TA_CANIMATION_MANAGER_MQH
#define TA_CANIMATION_MANAGER_MQH

#include "../../00_Foundation/Common/TA_Namespace.mqh"
#include "../../00_Foundation/Types/TA_BaseTypes.mqh"
#include "../Widget/UIControl.mqh"

enum ENUM_TA_ANIMATION_TYPE
{
   TA_ANIM_FADE = 0,
   TA_ANIM_SLIDE,
   TA_ANIM_SCALE,
   TA_ANIM_MOVE,
   TA_ANIM_BLINK,
   TA_ANIM_PULSE,
   TA_ANIM_EXPAND,
   TA_ANIM_COLLAPSE,
   TA_ANIM_SMOOTH_RESIZE,
   TA_ANIM_OPACITY,
   TA_ANIM_HIGHLIGHT
};

struct SAnimationJob
{
   UIControl              *control;
   ENUM_TA_ANIMATION_TYPE  type;
   int                     start_val;
   int                     target_val;
   int                     duration_ms;
   uint                    start_tick;
   bool                    active;
};

class CAnimationManager : public CBaseObject
{
private:
   SAnimationJob  m_jobs[20];
   int            m_job_count;

public:
   CAnimationManager() : m_job_count(0)
   {
      for(int i = 0; i < 20; i++)
      {
         m_jobs[i].control = NULL;
         m_jobs[i].active = false;
      }
   }

   ~CAnimationManager() {}

   bool StartAnimation(UIControl *ctrl, const ENUM_TA_ANIMATION_TYPE type, const int start, const int target, const int duration)
   {
      if(ctrl == NULL || m_job_count >= 20) return false;
      m_jobs[m_job_count].control = ctrl;
      m_jobs[m_job_count].type = type;
      m_jobs[m_job_count].start_val = start;
      m_jobs[m_job_count].target_val = target;
      m_jobs[m_job_count].duration_ms = duration;
      m_jobs[m_job_count].start_tick = GetTickCount();
      m_jobs[m_job_count].active = true;
      m_job_count++;
      return true;
   }

   void UpdateAnimations()
   {
      uint now = GetTickCount();
      for(int i = 0; i < m_job_count; i++)
      {
         if(m_jobs[i].active && m_jobs[i].control != NULL)
         {
            uint elapsed = now - m_jobs[i].start_tick;
            if(elapsed >= (uint)m_jobs[i].duration_ms)
            {
               // Finish animation
               m_jobs[i].active = false;
            }
         }
      }
   }
};

#endif // TA_CANIMATION_MANAGER_MQH
