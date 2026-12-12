Return-Path: <SRS0=MwKm=J7=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qt1-x830.google.com (mail-qt1-x830.google.com [IPv6:2607:f8b0:4864:20::830])
	by sourceware.org (Postfix) with ESMTPS id 08FA14C320F7
	for <cygwin-patches@cygwin.com>; Sat, 12 Dec 2026 02:58:01 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 08FA14C320F7
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 08FA14C320F7
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::830
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797044281; cv=none;
	b=b9sfT8ziiiuxjtFp+At9pv3+IfA4BiBf+4WTpcIu3U86rYyZKd+mjfa0Zbn6MtTWvtWSX/4fxqySHRV9YupgCHEORj9SopiM/DTde2yBe+xZlJgx+tOUmxPWx21xUIWExPD5Qb4NZkbgrYKl8tZ1YJvy8CukytZniWeI8h4O87k=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797044281; c=relaxed/simple;
	bh=G1YiXv3fL9HvifYDCPCVAICxUm3qepX+aqQV+V89a7w=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=cddx3TpGeV85xG65ZOVchLVMiBGFZ4s6lcGgB8L/0VXTnoCOkFLZtRlV/CDynRGLYZ0B0gLBx+AOVd+tnoTLU8/xAV4zaTQuWvIJ3yIgU7MY7+5SHXPrYr+7XaWObsivtIXCKUFTZIvgnmKsZq6vVftCUsSfq2wgmCgVHwZ/nLA=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0XVCbr
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 08FA14C320F7
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg0XVCbr
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-55d6deecef6so13754351cf.2
        for <cygwin-patches@cygwin.com>; Fri, 11 Dec 2026 18:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797044280; x=1797649080; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5dQpXBGsWjm5Wlmn7kvJXJP2TCXK0APTNs20QjOXMJo=;
        b=Bg0XVCbrFskFvCxVZF4hCF8yILbbpw6QkusxHapxB4z0oowtJDg44yT1FHaoQCobQf
         yfji9VeaXBi+e18O77VVLSkUC/9xbU2ApSx0AbGqNZ8ohMe8rNRW9yeixHj/6HjVjHeU
         ms09ktMyRsLNpQ2fAbYgW5sYchMAQH8Szg8rs4+6TlEk4pjxFs56zyk0mLwwLezezG+y
         BZxjEveWNct36L9lXhJ46FNKqIcTVYnbUXSlorwUoEpKOQj+SkaYiakLdPIH9FV4NnZu
         0LvrFcdeBoE4S3LmVLogTopt+dmgcdCIiUsedyfEipuhTwf32hJUhHnA7nTr23dvxm/x
         jotQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797044280; x=1797649080;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dQpXBGsWjm5Wlmn7kvJXJP2TCXK0APTNs20QjOXMJo=;
        b=yx9MGgFdHiO6VaWdf9ue1G61m3MeAVKcTOMWpS4ASQu0Y6kesS+No3en7KNO3pb/7s
         50xt0bSdxhQa3cag/2Fbb3NcRZte5/832pRXPgkqSyi28yOlqkrDDWe0GUBNb9Klk6RT
         Rx7aHjcx67Rng1Xhfc4RSioI1A0Z5Qty9SepF08vWuc8nfIt+BnrVKz4PGx7DQ+w1vb5
         0xjb4VuoTTzMfUyan7yrTh2GK0zmUgXjvWa2Ltx6hElVfsC0veN40QARp5i0RML3Nw/z
         mIcivcUdqg6olOwu0gRygN4F8U6zCn50UJcQtX48KSezxx+ENdIlDEfGTtiSDsrnyGZh
         UbsA==
X-Gm-Message-State: APuU4Z9Wsc7MN2Lp16tyGa+Z6JTupLuIGBfrUDpJn0pvOMIvPM0SWI3g
	oxV4ysGoIDqeitwYkT+Huh5p8pxdZW/qcBTuKXW1LNjKcN0mQGZgUd6roWqrA6etClI=
X-Gm-Gg: AZFdTZf17Jg1SN+ZMpaC8bYxtDaDZ/QV/Rv79uz5dHQMqazmfZunGJtBWAG8aRzIxD7
	83UZVyj3zG9P0Z/MJvcJDZlHr3FXZnRNmml330wVPoPQ0S0Lqs8fq9B9o/VFIj7fhFD3MIPu9lO
	us5/SoFKR92Vcb7zcvLpxxDujTWAbsH2mxIQjcNZY0u2DXksdlQUs42xSgit60wHhBA8yMl2krN
	ObzswT5L1Kq4hphraIEedSIYLKvpCvHbSY+TL15QXgY0crmrQtMuhDYcEE4qNyAB9j284gMkwjv
	kl3v/NEb00dxICnuqxEj5hnaywlxrsNCUrfMqPi8R4wp6Z7JLEQ3EumL/WkVNAbOq7VEE5/vqt9
	GnxUmOD+p5xVVn2dpVWNGfmHtEc9KfaKKjgKBIW4xLJ6gDUpyWrqUV/MFq1V5ArwfgRPd0PcWkA
	byRxhyrSox3h2enPWtnK7Ka14a4OQOEL5dtfdcEfaioVdonL2Cx7thm6nSnH21Nu2gPrx/jOpvZ
	EbM1hZWpvtmW/EvxayaKPN2U4f6yqy/NewB56XrwtrYyQjRT6b54cDsOKpyIayfn0nBudOYd78C
	yfh2pXpNd6t6BgQAHltoS3hiYBpqhrXN
X-Received: by 2002:a05:622a:5a18:b0:536:69d:9cd3 with SMTP id d75a77b69052e-55ea9e308f4mr2701801cf.77.1797044280266;
        Fri, 11 Dec 2026 18:58:00 -0800 (PST)
Received: from [127.0.0.1] ([48.217.28.242])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a791b72sm29339231cf.24.2026.12.11.18.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:57:59 -0800 (PST)
Message-Id: <75c2062696804f92e0aedd26fadbc05f0cf2b806.1797044277.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
References: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 02:57:56 +0000
Subject: [PATCH 1/2] Cygwin: signal: Consume a single step that is in flight
 at timeout
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

_cygtls::interrupt_now() sets the trap flag (TF) in the target thread's
context, resumes the thread and waits up to 10ms for a vectored
exception handler (VEH) to report that the single step has run.  If the
wait times out, it used to remove the VEH and return, leaving the
thread's state as it was.  That is wrong in two cases:

1) The step has not started yet: the thread was not scheduled, or
   ResumeThread() had not taken effect.  TF stays set in the thread's
   context, and the thread later takes a STATUS_SINGLE_STEP that
   nobody handles, as the VEH is gone.

2) The step was taken, but the thread was preempted in the ntdll
   exception dispatcher, or in the handler before it set
   in_singlestep_handler.  Removing the VEH leaves STATUS_SINGLE_STEP
   unhandled, and the process dies with status 0x80000004.  Clearing
   TF on timeout cannot cover this case, because TF is already clear
   in that context.  The same happens if the handler is reached only
   after interrupt_now() has reset suspend_on_exception: it does not
   handle the exception.

Register the VEH once per process and keep it while the DLL is loaded.
A per-thread singlestep_armed flag, counted in singlestep_pending, tells
the handler that a step of ours is outstanding.  The handler consumes
it, clearing TF in the context record also when the stepped instruction
raised another exception, and disarms.  It runs for every exception of
every thread, so it only looks at the thread's TLS while some step is
armed, and then only if that TLS is initialized, as _my_tls is arbitrary
memory for threads Cygwin did not set up.  For such a thread with a
shallow stack, _my_tls can even lie below the committed part of the
stack, where reading it would fault inside the handler; so the handler
first checks that it lies at or above the thread's StackLimit.  It does
not compare with its own frame, as DLL_THREAD_DETACH does, because with
sigaltstack it can run on an alternate stack, and Cygwin does not update
the TEB for that.

On timeout, after reading the context back, a step that has not
started is taken back: the thread is not in the handler, its Rip is
unchanged and TF is still set (a thread suspended in user mode after
the trap is in the ntdll dispatcher, not on the stepped instruction),
so TF is cleared and the step disarmed.  Otherwise the step is in
flight, or the handler was late, and the permanent handler consumes it.
If GetThreadContext() or SetThreadContext() fails, the state is
unknown and the step is left armed for the handler.  interrupt_now()
delays a signal while the thread still has a step armed.

If a debugger had already set TF (as the ssp profiler does), only a TF
that Cygwin set is ever cleared.  In that case the previous behaviour
is kept: TF is left alone, and the step is disarmed on timeout, as the
debugger normally consumes the step before the handler can see it.

The registration and the counter are NO_COPY, so a forked child
registers its own handler on first use, and fixup_after_fork() clears
a singlestep_armed flag copied with the parent's stack.

A program can load the DLL dynamically and unload it with
FreeLibrary().  The permanent handler would then stay in the
process-wide list, pointing into unmapped code, and the next exception
raised in the process would crash it.  So dll_entry() removes it on
DLL_PROCESS_DETACH when the DLL is unloaded, that is when lpReserved is
NULL; at process exit it is left in place.

Residual risk: an instruction that traps with Rip unchanged (rep
movs/stos) while the thread is suspended in the kernel during
exception dispatch could be classified as "not started".  This has not
been observed and is not proven reachable.

Another vectored handler registered ahead of ours can consume the
single step and resume the thread with EXCEPTION_CONTINUE_EXECUTION;
singlestep_handler then never runs and the step would stay armed, so
interrupt_now() would delay the signal for good.  A vectored continue
handler, which Windows calls with the context that is about to be
resumed, disarms the step in that case (only for STATUS_SINGLE_STEP).

Not resolved: singlestep_armed can still stay set if the step is
consumed where neither handler sees it: a debugger handles the step
before the vectored handlers run, or a continue handler registered
later ahead of Cygwin's resumes the thread with
EXCEPTION_CONTINUE_EXECUTION, or a handler leaves the dispatch by
unwinding.  A thread that stays in application code can then wait
indefinitely for its signal.

Addresses: https://github.com/git-for-windows/git/issues/6595
Fixes: b0a9b628aad8 ("Cygwin: signal: Do not suspend myself and use VEH")
Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 winsup/cygwin/cygtls.cc                  |   2 +
 winsup/cygwin/exceptions.cc              | 174 +++++++++++++++++++++--
 winsup/cygwin/init.cc                    |  11 +-
 winsup/cygwin/local_includes/cygtls.h    |   6 +
 winsup/cygwin/local_includes/exception.h |   3 +
 5 files changed, 184 insertions(+), 12 deletions(-)

diff --git a/winsup/cygwin/cygtls.cc b/winsup/cygwin/cygtls.cc
index 13d133f47..6252ca425 100644
--- a/winsup/cygwin/cygtls.cc
+++ b/winsup/cygwin/cygtls.cc
@@ -84,6 +84,8 @@ _cygtls::fixup_after_fork ()
     }
   stacklock = 0;
   signal_arrived = NULL;
+  /* Copied with the parent's stack, but singlestep_pending is NO_COPY. */
+  singlestep_armed = false;
   locals.select.sockevt = NULL;
   locals.cw_timer = NULL;
   locals.cw_timer_inuse = false;
diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index df7c9bad3..475dca3ca 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -917,21 +917,137 @@ sig_handle_tty_stop (int sig, siginfo_t *, void *)
 } /* end extern "C" */
 
 #ifdef __x86_64__
+/* Number of threads with singlestep_armed set.  The handler runs for every
+   exception of every thread, but it only looks at the thread's TLS while some
+   step is armed, and then only if that thread's TLS is initialized: _my_tls
+   is arbitrary memory for threads Cygwin did not set up. */
+static volatile LONG NO_COPY singlestep_pending;
+
+/* Idempotent, also against the handler running concurrently. */
+static void
+singlestep_disarm (_cygtls& tls)
+{
+  if (__atomic_exchange_n (&tls.singlestep_armed, false, __ATOMIC_SEQ_CST))
+    InterlockedDecrement (&singlestep_pending);
+}
+
+/* ME is _my_tls.  It is at a fixed offset below the stack base.  For a
+   thread Cygwin did not set up, with a shallow stack, it may lie below
+   StackLimit, in memory that is not committed, and reading it would fault
+   inside the handlers.  So check that the start of the _cygtls is at or above
+   StackLimit, which means all of it, up to StackBase, is committed.  Unlike
+   DLL_THREAD_DETACH in dll_entry(), do not compare with the address of a
+   local variable: with sigaltstack the handlers can run on an alternate
+   stack, and Cygwin does not update the TEB for it. */
+static bool
+singlestep_tls_usable (_cygtls& me)
+{
+  return (PBYTE) &me >= (PBYTE) NtCurrentTeb ()->Tib.StackLimit
+	 && me.isinitialized ();
+}
+
 static LONG CALLBACK
 singlestep_handler (EXCEPTION_POINTERS *ep)
 {
-  if (_my_tls.suspend_on_exception)
+  if (!singlestep_pending)
+    return EXCEPTION_CONTINUE_SEARCH;
+
+  _cygtls& me = _my_tls;
+  if (!singlestep_tls_usable (me))
+    return EXCEPTION_CONTINUE_SEARCH;
+  if (!me.singlestep_armed)
+    return EXCEPTION_CONTINUE_SEARCH;
+
+  /* suspend_on_exception is set while interrupt_now() waits for the step;
+     if it has stopped waiting, the step is consumed here all the same. */
+  bool susp = me.suspend_on_exception;
+  bool ours = me.singlestep_tf_ours;
+  singlestep_disarm (me);
+  if (susp)
     {
-      _my_tls.in_singlestep_handler = true;
-      RtlWakeAddressSingle ((void *) &_my_tls.in_singlestep_handler);
-      while (_my_tls.suspend_on_exception)
+      me.in_singlestep_handler = true;
+      RtlWakeAddressSingle ((void *) &me.in_singlestep_handler);
+      while (me.suspend_on_exception)
 	; /* Don't call yield() to prevent the thread
 	     from being suspended in the kernel. */
-      if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP)
-	return EXCEPTION_CONTINUE_EXECUTION;
+    }
+  /* The step is over, whatever raised this exception.  If we set TF, don't
+     let it in the context we return to cause another step; if a debugger
+     set it, leave it alone and behave as before. */
+  if (ours)
+    ep->ContextRecord->EFlags &= ~0x100;
+  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP
+      && (ours || susp))
+    return EXCEPTION_CONTINUE_EXECUTION;
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+/* Another vectored handler ahead of ours can consume the single step and
+   resume the thread.  Then singlestep_handler never runs and the step would
+   stay armed.  Windows calls the continue handlers for the context that is
+   about to be resumed, so disarm the step here.  Only for STATUS_SINGLE_STEP:
+   the dispatcher runs handlers with TF clear, so a nested exception inside
+   another handler is not our step, and a fault of the stepped instruction
+   that another handler resolves keeps our TF and steps again, which reaches
+   singlestep_handler as before.  If singlestep_handler consumed the step, it
+   has disarmed already and this does nothing. */
+static LONG CALLBACK
+singlestep_continue_handler (EXCEPTION_POINTERS *ep)
+{
+  if (!singlestep_pending)
+    return EXCEPTION_CONTINUE_SEARCH;
+
+  _cygtls& me = _my_tls;
+  if (!singlestep_tls_usable (me))
+    return EXCEPTION_CONTINUE_SEARCH;
+  if (me.singlestep_armed
+      && ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP)
+    {
+      bool ours = me.singlestep_tf_ours;
+      singlestep_disarm (me);
+      if (ours)
+	ep->ContextRecord->EFlags &= ~0x100;
     }
   return EXCEPTION_CONTINUE_SEARCH;
 }
+
+/* Both handlers are registered on the first interrupt_now() that needs them
+   and kept while the DLL is loaded: a step still in flight when
+   interrupt_now() gives up must find them in place.  Registered only from
+   interrupt_now(), in the signal thread, under the target's tls lock, so no
+   locking is needed; removed only by singlestep_handler_unregister() when the
+   DLL is unloaded with FreeLibrary.  NO_COPY, as a forked child does not
+   inherit the registration. */
+static PVOID NO_COPY singlestep_veh;
+static PVOID NO_COPY singlestep_vch;
+
+static bool
+register_singlestep_handler ()
+{
+  if (!singlestep_veh)
+    singlestep_veh = AddVectoredExceptionHandler (0, singlestep_handler);
+  if (!singlestep_vch)
+    singlestep_vch = AddVectoredContinueHandler (1,
+						 singlestep_continue_handler);
+  return singlestep_veh != NULL && singlestep_vch != NULL;
+}
+
+/* The handler lives in this DLL, so it must not stay registered after the
+   DLL has been unloaded with FreeLibrary. */
+void
+singlestep_handler_unregister ()
+{
+  if (singlestep_veh)
+    {
+      RemoveVectoredExceptionHandler (singlestep_veh);
+      singlestep_veh = NULL;
+    }
+  if (singlestep_vch)
+    {
+      RemoveVectoredContinueHandler (singlestep_vch);
+      singlestep_vch = NULL;
+    }
+}
 #endif
 
 bool
@@ -943,7 +1059,7 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
   /* Delay the interrupt if we are
      1) somehow inside the DLL
      2) in a Windows DLL.  */
-  if (incyg || inside_kernel (cx))
+  if (incyg || singlestep_armed || inside_kernel (cx))
     interrupted = false;
   else
     {
@@ -960,9 +1076,17 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 	 and the thread can resume execution without unexpected crashes. */
       if (!inside_kernel (cx, true))
 	{
-	  HANDLE h_veh = AddVectoredExceptionHandler (0, singlestep_handler);
+	  if (!register_singlestep_handler ())
+	    return false; /* Not interrupted */
+	  /* TF may belong to a debugger (ssp does this): clear only our own. */
+	  bool tf_ours = !(cx->EFlags & 0x100);
+	  DWORD64 rip0 = cx->_CX_instPtr;
 	  cx->EFlags |= 0x100; /* Set TF (setup single step execution) */
-	  SetThreadContext (*this, cx);
+	  if (!SetThreadContext (*this, cx))
+	    return false; /* Not interrupted */
+	  singlestep_tf_ours = tf_ours;
+	  singlestep_armed = true;
+	  InterlockedIncrement (&singlestep_pending);
 	  suspend_on_exception = true;
 	  in_singlestep_handler = false;
 	  bool bool_false = false;
@@ -978,10 +1102,38 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 		break;
 	    }
 	  SuspendThread (*this);
-	  GetThreadContext (*this, cx);
-	  RemoveVectoredExceptionHandler (h_veh);
+	  bool got_context = GetThreadContext (*this, cx);
 	  suspend_on_exception = false;
 	  if (!NT_SUCCESS (status) || status == STATUS_TIMEOUT)
+	    {
+	      /* A step TF of a debugger is not ours to wait for: the debugger
+		 normally consumes it before we see it. */
+	      if (!tf_ours)
+		{
+		  singlestep_disarm (*this);
+		  return false; /* Not interrupted */
+		}
+	      /* The state is unknown without a context: leave the step armed,
+		 singlestep_handler consumes it when the thread is resumed. */
+	      if (!got_context)
+		return false; /* Not interrupted */
+	      /* A thread suspended in user mode after the trap is in the ntdll
+		 dispatcher, not on the stepped instruction.  So with TF still
+		 set and Rip unchanged the step has not started: take it back.
+		 Otherwise it is in flight, or the handler was late and has
+		 disarmed already, or another handler consumed it and
+		 singlestep_continue_handler has disarmed it: leave it to the
+		 handlers. */
+	      if (!in_singlestep_handler && cx->_CX_instPtr == rip0
+		  && (cx->EFlags & 0x100))
+		{
+		  cx->EFlags &= ~0x100;
+		  if (SetThreadContext (*this, cx))
+		    singlestep_disarm (*this);
+		}
+	      return false; /* Not interrupted */
+	    }
+	  if (!got_context)
 	    return false; /* Not interrupted */
 	}
 #endif
diff --git a/winsup/cygwin/init.cc b/winsup/cygwin/init.cc
index ce6484aff..9302262a6 100644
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
+	     single-step handler, its code is about to be unmapped. */
+	  if (static_load == NULL)
+	    singlestep_handler_unregister ();
+#endif
+	}
       break;
     case DLL_THREAD_ATTACH:
       if (dll_finished_loading)
diff --git a/winsup/cygwin/local_includes/cygtls.h b/winsup/cygwin/local_includes/cygtls.h
index 306497a33..6f49b8ab0 100644
--- a/winsup/cygwin/local_includes/cygtls.h
+++ b/winsup/cygwin/local_includes/cygtls.h
@@ -205,6 +205,12 @@ public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   unsigned initialized;
   volatile bool suspend_on_exception;
   volatile bool in_singlestep_handler;
+  /* A single step requested by interrupt_now() is outstanding; consumed by
+     the VEH (or taken back by interrupt_now()) and counted in
+     singlestep_pending. */
+  volatile bool singlestep_armed;
+  /* The trap flag was set by us, not by a debugger, so we may clear it. */
+  volatile bool singlestep_tf_ours;
 
 public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   void init_thread (void *, DWORD (*) (void *, void *));
diff --git a/winsup/cygwin/local_includes/exception.h b/winsup/cygwin/local_includes/exception.h
index 13159d17b..c7a5e14cb 100644
--- a/winsup/cygwin/local_includes/exception.h
+++ b/winsup/cygwin/local_includes/exception.h
@@ -39,6 +39,9 @@ public:
 };
 
 LONG CALLBACK myfault_altstack_handler (EXCEPTION_POINTERS *);
+#ifdef __x86_64__
+void singlestep_handler_unregister ();
+#endif
 
 class cygwin_exception
 {
-- 
cygwingitgadget

