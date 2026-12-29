Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 6406D40B3294
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:33 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 6406D40B3294
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 6406D40B3294
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527634; cv=none;
	b=d3h0Q5Bk1aFcjFO/P3l4JtMSoweZwG72PQhhf02YcviE3n6lqRzYcK4wl9+WCHPFO3CsWDFrJyed+MGyJAMwMlnGVXNzRABAxGm0a9QsA8rCGnLAs3AJxlz0aj5cl/Ho85w9EBl4fRL6dDRTQ7QfIANFDRRVpylv0Hin+zJQdmQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527634; c=relaxed/simple;
	bh=D30HjA68aQCM6EfqjFEIs4Zjc+lxvnhBWEtOg3O4vT4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=dA0fNRBdEwB3/ZGEfBaZS9+s0SPy8xuhTZm7dzfq1ZNt4ccjMIxyJVL995lelYGjLvsj29wCDOTL3N50oxPcGZP2IwrwaXF/TFQkwkgWPh2cHObHKfJXgMMFis/PpCksLP7x0jVGloFLr6c4+IisFgsOJY97FIoF4IJgMw53g18=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=bHBaMF0E
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 6406D40B3294
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=bHBaMF0E
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070031721.JCJC.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:31 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 3/9] Cygwin: signal: Ignore exceptions raised while our step is dispatched
Date: Tue, 29 Dec 2026 15:50:49 +0900
Message-ID: <20261229065956.36173-4-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527631;
 bh=q9IAnG4QXnY+Tq8VDOK9LjLUoP62Pc+Gn7SCpPWBsSc=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=bHBaMF0E4VBzs0cXt+dJtFg637zwcpOnT77IqN9ANxczdh7pkVSBBingTxTJmL4/bG+zqU41
 8nX1RSSY4Snsx3CV22goKaSbxkfB04zWvCWJxkzvUx36T8+yl/mz/d+9mMAn62TgSIgiEvFIod
 HVxCITJabR/jfVtcEVZ9MCUPwzMurOUZMelNJzDeuPC/36dP2ia7cpy+lBai+qo0ueMFo8JwIT
 uwtjjeUmrS97guZlTmjYgshzjYnY5s0WE5kYOWy0L7mgXc5UoldLcxF7lmUJSsQeLbUvojIoC9
 VtWBL9sprlAepzGfat0vktK0t2e5+q04S8d74l4oGRoLHRTQ==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

While Windows dispatches the single step set up by interrupt_now(), a
vectored exception handler registered ahead of ours can raise an
exception of its own, for example by calling OutputDebugString().
sigdelegate_deliver() takes this exception for the step: it delivers the
signal and disarms.  When the other handler then passes on the real
step, nobody consumes it, and the process exits with STATUS_SINGLE_STEP
(0x80000004).

If the nested exception is left to SEH, sigdelegate_handler() sees it.
singlestep_handler() had the same problem.  If another vectored handler
resolves it with EXCEPTION_CONTINUE_EXECUTION, only
sigdelegate_continue_handler() sees it.

Remember the stack pointer when arming the delivery.  Windows stores the
CONTEXT of the step below it, and the handlers run below that CONTEXT.
So ignore an exception raised from there, unless it is a step.

TF in the context would be the wrong criterion.  If Windows is already
dispatching a fault of the thread when interrupt_now() sets TF, the
handlers get a context without TF and the step never comes.  The
delivery has to be completed by the fault in this case, as it is now.

Assisted-by: Claude Opus 5.6
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Revewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/cygwin/exceptions.cc           | 10 ++++++++++
 winsup/cygwin/local_includes/cygtls.h |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 983c75364..c3d51628b 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -967,6 +967,15 @@ sigdelegate_deliver (EXCEPTION_POINTERS *ep)
     return false;
   if (!me.sigdelegate_armed)
     return false;
+  /* While Windows dispatches our step, a handler ahead of ours can raise an
+     exception of its own.  Taking it for the step disarms the delivery and
+     leaves the real step without a handler.  Such an exception is raised
+     below the CONTEXT which Windows stored on the stack for the step.  Do
+     not check for TF instead: it is not set in the context of a fault which
+     Windows was already dispatching when interrupt_now() set TF. */
+  if (ep->ExceptionRecord->ExceptionCode != (DWORD) STATUS_SINGLE_STEP
+      && ep->ContextRecord->Rsp < me.sigdelegate_sp - sizeof (CONTEXT))
+    return false;
 
   me.sigdelegate_armed = false;
   InterlockedDecrement (&sigdelegate_pending);
@@ -1159,6 +1168,7 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 	  interrupt_setup (si, handler, siga);
 	  pop ();		/* the VEH calls the handler, no sigdelayed */
 	  cx->EFlags |= 0x100;	/* Set TF: force a trap into the VEH */
+	  sigdelegate_sp = cx->_CX_stackPtr;
 	  sigdelegate_armed = true;
 	  InterlockedIncrement (&sigdelegate_pending);
 	  if (!SetThreadContext (*this, cx))
diff --git a/winsup/cygwin/local_includes/cygtls.h b/winsup/cygwin/local_includes/cygtls.h
index 4346e6271..459021025 100644
--- a/winsup/cygwin/local_includes/cygtls.h
+++ b/winsup/cygwin/local_includes/cygtls.h
@@ -206,6 +206,8 @@ public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   /* A non-incyg signal delivery is armed and will be completed by
      sigdelegate_handler() on this thread. */
   volatile bool sigdelegate_armed;
+  /* Stack pointer of the thread when the delivery was armed. */
+  uintptr_t sigdelegate_sp;
 
 public: /* Do NOT remove this public: line, it's a marker for gentls_offsets. */
   void init_thread (void *, DWORD (*) (void *, void *));
-- 
2.51.0

