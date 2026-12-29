Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 5276A40B3283
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:38 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 5276A40B3283
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 5276A40B3283
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527638; cv=none;
	b=G6tbHB9zkIWe8d8nppVZwip6aXXv+O2QPdwriAa1gwxxhZC7/Zdss0DLGYIZ/OaU/sobSbky2V5Xz41IxG6GtzqVenBmcGDNLilsIVSHgX/uVXc1+gS0rmbeB3rooqUWqRqEKlanOIkX+OXpu/Mk82gcyV6Y2gQCznXERUsmP5Y=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527638; c=relaxed/simple;
	bh=eZkC+W1kvAdj7Rcn0+0B8Pb5bTNIMu1pLdC2fbCx7yI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=PgriYiKkweAV6j8LvTaTgPNRGga9bFis6BVZduHJbSpREQZjzfSTrjzz1CpiVKs9g1/iU5K7TjK5zGmyga4useLlIwHJS5Axy6NmzIcL8jA3PfCTpaNRD1P2RuvC0m0n7tPEN6fm1eR+/nEJi88hoLwypG/JWBV4MiKrvhfQcMA=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=thJaNhCH
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 5276A40B3283
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=thJaNhCH
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070036624.JCKG.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:36 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 4/9] Cygwin: signal: Run the signal handler after the exception dispatch
Date: Tue, 29 Dec 2026 15:50:50 +0900
Message-ID: <20261229065956.36173-5-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527636;
 bh=zBxEGU3OJHCRaoHmi1EmVBm6JjpoeggC9fm6aFvV5Ro=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=thJaNhCHI5GOyMTJMhrCHx0g5Bsov4P9q6w3wk1psw0aEp96z1K47M8fFGuYA13nUCyij5pK
 JjpN56Wh0gkpAFexAMgFbQPF4Hs6KV/rw55ny+mpD7g6CimhtCDbcnIv3+eD6EN3wGGbhmxlI8
 bx1RkpxxmCZDKKVLTS65Qeukoi2DEBIiDOo8qb2LaMNwrkuD+f1puMMsH3mnvTJ5Eo3AO4iKq4
 y9XfcHGl3DadeMncf6PrGqDUscUxkAW49j/ArjB+18X5ktTRDz9XaRpS1aiYRXgxb9KxgJjHEr
 5BJXeU8GCDXh9sW2U2okfvXZfn4G9/NWGa4NoVuusJkZz40Q==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

sigdelegate_deliver() calls the signal handler while the exception is
still being dispatched.  If the handler calls fork(), the child returns
from the handler into that dispatch as well, and crashes.  This is not
new: the handler of a signal that interrupts user code has been running
inside an exception dispatch since f305ca916ad2 introduced the single
step.  A program that does this works with 3.6.2 and fails with 3.6.4.

After the step, and whenever the continue handler is called, Windows is
about to resume the thread from the context it passed to us.  Point this
context at sigdelayed and put the old Rip on the signal stack.  Then the
dispatch is over before the signal handler starts.

This does not bring back the crash fixed by f305ca916ad2.  That one came
from changing the Rip of a suspended thread, which could be in the
middle of an exception.  Here the thread changes the context it is
resumed from.  winsup.api/singlestep-fault still passes.

If the exception still has to go through SEH, keep calling the signal
handler from the exception handler.

Assisted-by: Claude Opus 5.6
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/cygwin/exceptions.cc | 52 ++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index c3d51628b..645dc135f 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -955,12 +955,13 @@ sigdelegate_tls_usable (_cygtls& me)
 }
 
 /* Complete a signal delivery armed by interrupt_now() on the target thread
-   itself, like aarch64's sigdelayed_impl: run the handler and clean up the
-   TLS signal stack, then let the exception dispatcher restore the
-   interrupted context.  Returns false if no delivery is armed for this
-   thread.  */
+   itself.  RESUME says that the thread is about to resume from this context:
+   point it at sigdelayed then, so that the handler runs outside of the
+   exception dispatcher.  Otherwise run the handler here, like aarch64's
+   sigdelayed_impl, and let the exception go on to SEH.  Returns false if no
+   delivery is armed for this thread.  */
 static bool
-sigdelegate_deliver (EXCEPTION_POINTERS *ep)
+sigdelegate_deliver (EXCEPTION_POINTERS *ep, bool resume)
 {
   _cygtls& me = _my_tls;
   if (!sigdelegate_tls_usable (me))
@@ -984,6 +985,17 @@ sigdelegate_deliver (EXCEPTION_POINTERS *ep)
      ours.  Clear it in the context we may return to. */
   ep->ContextRecord->EFlags &= ~0x100;
 
+  if (resume)
+    {
+      /* Replace the Rip pushed by interrupt_now() with the resume address
+	 and continue in sigdelayed, which calls the handler and pops it. */
+      me.lock ();
+      me.stackptr[-1] = (__tlsstack_t) ep->ContextRecord->Rip;
+      me.unlock ();
+      ep->ContextRecord->Rip = (DWORD64) sigdelayed;
+      return true;
+    }
+
   int backup_errno = me.saved_errno;
 
   me.call_signal_handler ();
@@ -1006,23 +1018,22 @@ sigdelegate_deliver (EXCEPTION_POINTERS *ep)
 /* Vectored exception handler called on the target thread itself when the
    trap set by interrupt_now() (TF) or the thread's own exception arrives.
    The signal was armed by interrupt_now(), but instead of redirecting the
-   target's Rip to sigdelayed from the signal thread, the delivery is
-   completed here on the target thread, like aarch64's sigdelayed_impl.  */
+   target's Rip to sigdelayed from the signal thread, which may crash, the
+   delivery is completed by the target thread itself.  */
 static LONG CALLBACK
 sigdelegate_handler (EXCEPTION_POINTERS *ep)
 {
   if (!sigdelegate_pending)
     return EXCEPTION_CONTINUE_SEARCH;
-  if (!sigdelegate_deliver (ep))
+  bool step = ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP;
+  if (!sigdelegate_deliver (ep, step))
     return EXCEPTION_CONTINUE_SEARCH;
 
   /* A stepped instruction traps with STATUS_SINGLE_STEP: swallow it and
-     resume at the next instruction.  Any other exception (the exception
-     the stepped instruction raised) is left to the normal SEH handling,
-     which turns it into a Cygwin signal in exception::handle(). */
-  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP)
-    return EXCEPTION_CONTINUE_EXECUTION;
-  return EXCEPTION_CONTINUE_SEARCH;
+     resume in sigdelayed, which returns to the next instruction.  Any other
+     exception is left to the normal SEH handling, which turns it into a
+     Cygwin signal in exception::handle(). */
+  return step ? EXCEPTION_CONTINUE_EXECUTION : EXCEPTION_CONTINUE_SEARCH;
 }
 
 /* Another vectored exception handler registered ahead of ours can consume
@@ -1035,7 +1046,7 @@ sigdelegate_continue_handler (EXCEPTION_POINTERS *ep)
 {
   if (!sigdelegate_pending)
     return EXCEPTION_CONTINUE_SEARCH;
-  sigdelegate_deliver (ep);
+  sigdelegate_deliver (ep, true);
   return EXCEPTION_CONTINUE_SEARCH;
 }
 
@@ -1149,11 +1160,10 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 	 the thread is suspended in the middle of a kernel exception dispatch,
 	 modifying its Rip and resuming it may crash.  So do not redirect its
 	 Rip at all.  Arm the signal and set TF; when the thread runs it traps
-	 into sigdelegate_handler(), which runs the signal handler on the
-	 thread itself and lets the dispatcher restore the context, much like
-	 aarch64's sigdelayed_impl.  setup_handler() resumes the thread after
-	 we return; there is no wait and no in-flight single step to hand over
-	 on timeout.  */
+	 into sigdelegate_handler(), which completes the delivery on the thread
+	 itself, after a step by resuming it in sigdelayed.  setup_handler()
+	 resumes the thread after we return; there is no wait and no in-flight
+	 single step to hand over on timeout.  */
       if (!inside_kernel (cx, true))
 	{
 	  /* If TF is already set, a debugger (e.g. ssp) owns the single step.
@@ -1166,7 +1176,7 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 	  DWORD64 &ip = cx->_CX_instPtr;
 	  push (ip);
 	  interrupt_setup (si, handler, siga);
-	  pop ();		/* the VEH calls the handler, no sigdelayed */
+	  pop ();		/* sigdelegate_deliver() does the call */
 	  cx->EFlags |= 0x100;	/* Set TF: force a trap into the VEH */
 	  sigdelegate_sp = cx->_CX_stackPtr;
 	  sigdelegate_armed = true;
-- 
2.51.0

