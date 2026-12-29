Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [IPv6:2001:268:fa30:831:6a:99:e3:25])
	by sourceware.org (Postfix) with ESMTPS id B132E40B3378
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:26 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org B132E40B3378
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org B132E40B3378
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa30:831:6a:99:e3:25
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527627; cv=none;
	b=wLYfkSDwlnkZB9kN3smFiW8GCKSW74wKrY1x9oc8sCKJrUgXbzS+66GQqAobPSlJqWUbLKua5M4KvKAHn+SBUtkL94hjBDrF62azaBD9A0edpK1IOB4Nd9two8cciuxobbq1LA1C/gCeHQ0WiWV7hOoxKUQ6YyzG/WaJR1iCQHM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527627; c=relaxed/simple;
	bh=ZOnqzKhEEBrlFQsAzVm0k9Np//gnFcz6d96IT1f9Zlk=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=vEH1qHptSOitM790AwhQNIK/HPLRwKEyCizGk8dWhUa2YLQVP3vpNHxy2nl2IC+tmySYxpZR8UHF6NNscaYNH2gnNlc7qbK7NxMGxCvG9gbbuuJ/tJBeEug9xTxNIvCzLdMUTe/W5UegGqDcTHoYre6P84Ow26rdGV5rOnZxvrM=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=TxfQQ0rI
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org B132E40B3378
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=TxfQQ0rI
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070024913.JCID.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:24 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
	Federico Elia <federico.elia.majo@gmail.com>,
	Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: [PATCH v2 2/9] Cygwin: signal: Deliver non-incyg signals from a permanent VEH on x86_64
Date: Tue, 29 Dec 2026 15:50:48 +0900
Message-ID: <20261229065956.36173-3-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527625;
 bh=jlNoNH5bYEiFhMzRH8coyZzeUBbXfFVKecUyQmJOpnQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=TxfQQ0rI+y5Zhnid7W9r6B3dwVOZh+58tjdb7reSg7wy5VUmGQzu/5j6AqwTr8K0uRHyLhoO
 bHgwFFkPFwkqenlZdcAOcdod7KuWAKLL36xV42zcD6R+p2B90NE+7g4GGWPZ4xnyhWQRvk8UQq
 Uby/4NpZKAqapAZ/jhAYSs3KSPen/hv/eLbWZEZolQGllGY4yHNu3/AE5AWEmu8q5JOx/Yr8lP
 p5DwFaiAmbp+JpBOemUnENNgqzExFZykGIjw8Pd0IyUj7ls6evBmsD7laJjLAZAjZ8QaHQmK4l
 YLf44Wqmn0OR3e1X3OYGvuS+asGLETlcmugjYbyxeDiq1SZw==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On x86_64, _cygtls::interrupt_now() avoids redirecting the Rip of a
suspended user thread directly by setting the trap flag, waiting up to
10 ms for singlestep_handler() to report the single step, suspending
the thread again and then redirecting its Rip to sigdelayed (f305ca916ad2
and b0a9b628aad8).  That works around a crash which happens when the
suspended thread's Rip points to an instruction that causes an exception:
modifying the Rip and calling ResumeThread() may crash.  The timeout path
also leaves a single step that has not run yet (or is still in dispatch)
to be handled after the temporary VEH has been removed.

Instead, do not modify the target thread's Rip at all.  For a thread
which is not incyg and not in a Windows DLL, arm the signal with
interrupt_setup() (pushing and immediately popping the sigdelayed entry),
set TF so the thread traps at its next instruction, and let
setup_handler() resume it as usual.  If TF is already set (e.g. by a
debugger or by the ssp profiler), decline the interrupt and let
setup_handler() retry later, since the single step is not ours.  The trap
(STATUS_SINGLE_STEP, or the exception the stepped instruction raises)
enters a permanent vectored exception handler, sigdelegate_handler(),
on the target thread itself.  The handler clears TF, runs
call_signal_handler(), and cleans up the TLS signal stack like the tail
of sigdelayed: it pops the saved Rip, clears the slot and sets incyg to
0.  This is the same structure as aarch64's sigdelayed_impl.
STATUS_SINGLE_STEP is answered with EXCEPTION_CONTINUE_EXECUTION; any
other exception is left to the normal SEH handling, so
exception::handle() turns it into a Cygwin signal as before.

Another vectored exception handler registered ahead of ours can consume
the single step and resume the thread with EXCEPTION_CONTINUE_EXECUTION,
in which case sigdelegate_handler() never runs.  Windows then calls
vectored continue handlers with the context about to be resumed, so
register a permanent vectored continue handler too,
sigdelegate_continue_handler(), which calls the common delivery helper
sigdelegate_deliver() when a delivery is armed and returns
EXCEPTION_CONTINUE_SEARCH.

Since the signal thread neither waits for the target nor redirects its
Rip, there is no in-flight step that has to be consumed on timeout.
The per-thread sigdelegate_armed flag, counted in the NO_COPY global
sigdelegate_pending, tells the handlers whether a delivery is outstanding.
For threads Cygwin did not set up, the handlers only look at _my_tls
when a delivery is pending and the thread is initialized and its TLS
lies at or above the TEB StackLimit.  The VEH and the VCH are registered
once, on first use, and both removed in dll_entry() when the dynamically
loaded DLL is freed, so they do not stay in the process-wide lists
pointing into unmapped code; registration and counter are NO_COPY, and
fixup_after_fork() clears sigdelegate_armed copied with the parent's
stack.

Note that because the sender no longer synchronizes with the target, a
burst of signals to a thread spinning in user code can pile up in the
signal queue and hit the pre-existing retry cost in the signal thread
when the target is blocked in sig_send().  The preceding patch (keep
incyg set while restoring the signal mask in call_signal_handler())
takes care of that.

Residual risk: another vectored exception handler registered ahead of
ours (AddVectoredExceptionHandler with First nonzero, or a debugger) can
leave the dispatch by unwinding instead of continuing execution; then
neither sigdelegate_handler() nor sigdelegate_continue_handler() runs,
and sigdelegate_armed and current_sig stay set, so a thread that stays in
application code waits for its signal until it takes another exception.
Also, if another handler leaves the TF owned by a debugger set,
interrupt_now() declines the interrupt and relies on setup_handler()'s
retries, as before, and a vectored continue handler registered ahead of
ours could keep sigdelegate_continue_handler() from seeing the continue
notification.

Addresses: https://github.com/git-for-windows/git/issues/6595
Fixes: b0a9b628aad8 ("Cygwin: signal: Do not suspend myself and use VEH")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Co-authored-by: Federico Elia <federico.elia.majo@gmail.com>
Co-authored-by: Johannes Schindelin <johannes.schindelin@gmx.de>
Tested-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Federico Elia <federico.elia.majo@gmail.com>
---
 winsup/cygwin/cygtls.cc                  |   2 +
 winsup/cygwin/exceptions.cc              | 195 ++++++++++++++++++-----
 winsup/cygwin/init.cc                    |  11 +-
 winsup/cygwin/local_includes/cygtls.h    |   5 +-
 winsup/cygwin/local_includes/exception.h |   3 +
 5 files changed, 172 insertions(+), 44 deletions(-)

diff --git a/winsup/cygwin/cygtls.cc b/winsup/cygwin/cygtls.cc
index 13d133f47..6421a961a 100644
--- a/winsup/cygwin/cygtls.cc
+++ b/winsup/cygwin/cygtls.cc
@@ -84,6 +84,8 @@ _cygtls::fixup_after_fork ()
     }
   stacklock = 0;
   signal_arrived = NULL;
+  /* Copied with the parent's stack, but sigdelegate_pending is NO_COPY. */
+  sigdelegate_armed = false;
   locals.select.sockevt = NULL;
   locals.cw_timer = NULL;
   locals.cw_timer_inuse = false;
diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 53a4d5360..983c75364 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -930,20 +930,134 @@ sig_handle_tty_stop (int sig, siginfo_t *, void *)
 } /* end extern "C" */
 
 #ifdef __x86_64__
+/* Number of threads with a signal delivery armed for sigdelegate_handler().
+   The handlers run for every exception of every thread, so keep the common
+   case cheap and avoid looking at _my_tls for threads Cygwin did not set
+   up. */
+static volatile LONG NO_COPY sigdelegate_pending;
+
+static PVOID NO_COPY sigdelegate_veh;
+static PVOID NO_COPY sigdelegate_vch;
+
+/* ME is _my_tls.  It is at a fixed offset below the stack base.  For a
+   thread Cygwin did not set up, with a shallow stack, it may lie below
+   StackLimit, in memory that is not committed, and reading it would fault
+   inside the handler.  So check that the start of the _cygtls is at or above
+   StackLimit, which means all of it, up to StackBase, is committed.  Unlike
+   DLL_THREAD_DETACH in dll_entry(), do not compare with the address of a
+   local variable: with sigaltstack the handlers can run on an alternate
+   stack, and Cygwin does not update the TEB for it. */
+static bool
+sigdelegate_tls_usable (_cygtls& me)
+{
+  return (PBYTE) &me >= (PBYTE) NtCurrentTeb ()->Tib.StackLimit
+	 && me.isinitialized ();
+}
+
+/* Complete a signal delivery armed by interrupt_now() on the target thread
+   itself, like aarch64's sigdelayed_impl: run the handler and clean up the
+   TLS signal stack, then let the exception dispatcher restore the
+   interrupted context.  Returns false if no delivery is armed for this
+   thread.  */
+static bool
+sigdelegate_deliver (EXCEPTION_POINTERS *ep)
+{
+  _cygtls& me = _my_tls;
+  if (!sigdelegate_tls_usable (me))
+    return false;
+  if (!me.sigdelegate_armed)
+    return false;
+
+  me.sigdelegate_armed = false;
+  InterlockedDecrement (&sigdelegate_pending);
+
+  /* interrupt_now() only armed the trap when TF was clear, so the TF is
+     ours.  Clear it in the context we may return to. */
+  ep->ContextRecord->EFlags &= ~0x100;
+
+  int backup_errno = me.saved_errno;
+
+  me.call_signal_handler ();
+
+  me.lock ();
+
+  if (backup_errno >= 0)
+    *me.errno_addr = backup_errno;
+
+  /* Pop the interrupted Rip pushed by interrupt_now() and clear the slot,
+     like the tail of sigdelayed / aarch64's sigdelayed_impl. */
+  me.pop ();
+  InterlockedExchange64 ((LONG64 *) me.stackptr, 0);
+
+  me.incyg = 0;
+  me.unlock ();
+  return true;
+}
+
+/* Vectored exception handler called on the target thread itself when the
+   trap set by interrupt_now() (TF) or the thread's own exception arrives.
+   The signal was armed by interrupt_now(), but instead of redirecting the
+   target's Rip to sigdelayed from the signal thread, the delivery is
+   completed here on the target thread, like aarch64's sigdelayed_impl.  */
+static LONG CALLBACK
+sigdelegate_handler (EXCEPTION_POINTERS *ep)
+{
+  if (!sigdelegate_pending)
+    return EXCEPTION_CONTINUE_SEARCH;
+  if (!sigdelegate_deliver (ep))
+    return EXCEPTION_CONTINUE_SEARCH;
+
+  /* A stepped instruction traps with STATUS_SINGLE_STEP: swallow it and
+     resume at the next instruction.  Any other exception (the exception
+     the stepped instruction raised) is left to the normal SEH handling,
+     which turns it into a Cygwin signal in exception::handle(). */
+  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP)
+    return EXCEPTION_CONTINUE_EXECUTION;
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+/* Another vectored exception handler registered ahead of ours can consume
+   our single step and resume the thread with EXCEPTION_CONTINUE_EXECUTION.
+   sigdelegate_handler() then never runs and the delivery would stay armed
+   forever.  Windows calls vectored continue handlers with the context about
+   to be resumed, so complete the delivery here in that case.  */
 static LONG CALLBACK
-singlestep_handler (EXCEPTION_POINTERS *ep)
+sigdelegate_continue_handler (EXCEPTION_POINTERS *ep)
 {
-  if (_my_tls.suspend_on_exception)
+  if (!sigdelegate_pending)
+    return EXCEPTION_CONTINUE_SEARCH;
+  sigdelegate_deliver (ep);
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+static bool
+register_sigdelegate_handler ()
+{
+  if (!sigdelegate_veh)
+    sigdelegate_veh = AddVectoredExceptionHandler (0, sigdelegate_handler);
+  if (!sigdelegate_vch)
+    sigdelegate_vch = AddVectoredContinueHandler (1,
+						  sigdelegate_continue_handler);
+  return sigdelegate_veh != NULL && sigdelegate_vch != NULL;
+}
+
+/* A program can load the DLL dynamically and unload it with FreeLibrary().
+   The handlers would then stay in the process-wide lists, pointing into
+   unmapped code, so drop them in dll_entry() when the DLL is unloaded.
+   NO_COPY, as a forked child does not inherit the registration. */
+void
+sigdelegate_handler_unregister ()
+{
+  if (sigdelegate_veh)
     {
-      _my_tls.in_singlestep_handler = true;
-      RtlWakeAddressSingle ((void *) &_my_tls.in_singlestep_handler);
-      while (_my_tls.suspend_on_exception)
-	; /* Don't call yield() to prevent the thread
-	     from being suspended in the kernel. */
-      if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP)
-	return EXCEPTION_CONTINUE_EXECUTION;
+      RemoveVectoredExceptionHandler (sigdelegate_veh);
+      sigdelegate_veh = NULL;
+    }
+  if (sigdelegate_vch)
+    {
+      RemoveVectoredContinueHandler (sigdelegate_vch);
+      sigdelegate_vch = NULL;
     }
-  return EXCEPTION_CONTINUE_SEARCH;
 }
 #endif
 
@@ -1022,41 +1136,40 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
   else
     {
 #ifdef __x86_64__
-      /* When the Rip points to an instruction that causes an exception,
-	 modifying Rip and calling ResumeThread() may sometimes result in
-	 a crash. To prevent this, advance execution by a single instruction
-	 by setting the trap flag (TF) before calling ResumeThread(). This
-	 will trigger either STATUS_SINGLE_STEP or the exception caused by
-	 the instruction that Rip originally pointed to. By suspending the
-	 targeted thread within singlestep_handler(), Rip no longer points
-	 to the problematic instruction, allowing safe handling of the
-	 interrupt.  As a result, Rip can be adjusted appropriately,
-	 and the thread can resume execution without unexpected crashes. */
+      /* When the Rip points to an instruction that causes an exception, or
+	 the thread is suspended in the middle of a kernel exception dispatch,
+	 modifying its Rip and resuming it may crash.  So do not redirect its
+	 Rip at all.  Arm the signal and set TF; when the thread runs it traps
+	 into sigdelegate_handler(), which runs the signal handler on the
+	 thread itself and lets the dispatcher restore the context, much like
+	 aarch64's sigdelayed_impl.  setup_handler() resumes the thread after
+	 we return; there is no wait and no in-flight single step to hand over
+	 on timeout.  */
       if (!inside_kernel (cx, true))
 	{
-	  HANDLE h_veh = AddVectoredExceptionHandler (0, singlestep_handler);
-	  cx->EFlags |= 0x100; /* Set TF (setup single step execution) */
-	  SetThreadContext (*this, cx);
-	  suspend_on_exception = true;
-	  in_singlestep_handler = false;
-	  bool bool_false = false;
-	  NTSTATUS status = STATUS_SUCCESS;
-	  ResumeThread (*this);
-	  while (!in_singlestep_handler && NT_SUCCESS (status))
+	  /* If TF is already set, a debugger (e.g. ssp) owns the single step.
+	     Do not set it again or assume the trap will reach us: decline the
+	     interrupt and let setup_handler() retry later. */
+	  if (cx->EFlags & 0x100)
+	    return false; /* Not interrupted */
+	  if (!register_sigdelegate_handler ())
+	    return false; /* Not interrupted */
+	  DWORD64 &ip = cx->_CX_instPtr;
+	  push (ip);
+	  interrupt_setup (si, handler, siga);
+	  pop ();		/* the VEH calls the handler, no sigdelayed */
+	  cx->EFlags |= 0x100;	/* Set TF: force a trap into the VEH */
+	  sigdelegate_armed = true;
+	  InterlockedIncrement (&sigdelegate_pending);
+	  if (!SetThreadContext (*this, cx))
 	    {
-	      LARGE_INTEGER timeout;
-	      timeout.QuadPart = -100000ULL; /* 10ms */
-	      status = RtlWaitOnAddress (&in_singlestep_handler, &bool_false,
-					 sizeof (bool), &timeout);
-	      if (status == STATUS_TIMEOUT)
-		break;
+	      sigdelegate_armed = false;
+	      InterlockedDecrement (&sigdelegate_pending);
+	      current_sig = 0;
+	      pop ();		/* discard the interrupted Rip we pushed */
+	      return false; /* Not interrupted */
 	    }
-	  SuspendThread (*this);
-	  GetThreadContext (*this, cx);
-	  RemoveVectoredExceptionHandler (h_veh);
-	  suspend_on_exception = false;
-	  if (!NT_SUCCESS (status) || status == STATUS_TIMEOUT)
-	    return false; /* Not interrupted */
+	  return true;
 	}
 #endif
       DWORD64 &ip = cx->_CX_instPtr;
diff --git a/winsup/cygwin/init.cc b/winsup/cygwin/init.cc
index ce6484aff..c09bfe981 100644
--- a/winsup/cygwin/init.cc
+++ b/winsup/cygwin/init.cc
@@ -10,6 +10,7 @@ details. */
 #include "cygtls.h"
 #include "ntdll.h"
 #include "shared_info.h"
+#include "exception.h"
 
 static DWORD _my_oldfunc;
 
@@ -99,7 +100,15 @@ dll_entry (HANDLE h, DWORD reason, void *static_load)
       break;
     case DLL_PROCESS_DETACH:
       if (dynamically_loaded)
-	shared_destroy ();
+	{
+	  shared_destroy ();
+#ifdef __x86_64__
+	  /* FreeLibrary (static_load == NULL), not process exit: drop the
+	     single-step handler, its code is about to be unmapped.  */
+	  if (static_load == NULL)
+	    sigdelegate_handler_unregister ();
+#endif
+	}
       break;
     case DLL_THREAD_ATTACH:
       if (dll_finished_loading)
diff --git a/winsup/cygwin/local_includes/cygtls.h b/winsup/cygwin/local_includes/cygtls.h
index 366ff00cc..4346e6271 100644
--- a/winsup/cygwin/local_includes/cygtls.h
+++ b/winsup/cygwin/local_includes/cygtls.h
@@ -203,8 +203,9 @@ public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   __tlsstack_t *stackptr;
   __tlsstack_t stack[TLS_STACK_SIZE];
   unsigned initialized;
-  volatile bool suspend_on_exception;
-  volatile bool in_singlestep_handler;
+  /* A non-incyg signal delivery is armed and will be completed by
+     sigdelegate_handler() on this thread. */
+  volatile bool sigdelegate_armed;
 
 public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   void init_thread (void *, DWORD (*) (void *, void *));
diff --git a/winsup/cygwin/local_includes/exception.h b/winsup/cygwin/local_includes/exception.h
index fdc4d3e40..9b295c8b3 100644
--- a/winsup/cygwin/local_includes/exception.h
+++ b/winsup/cygwin/local_includes/exception.h
@@ -50,6 +50,9 @@ public:
 };
 
 LONG CALLBACK myfault_altstack_handler (EXCEPTION_POINTERS *);
+#ifdef __x86_64__
+void sigdelegate_handler_unregister ();
+#endif
 
 class cygwin_exception
 {
-- 
2.51.0

