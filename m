Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [IPv6:2001:268:fa30:831:6a:99:e3:25])
	by sourceware.org (Postfix) with ESMTPS id C346440B336B
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:21 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C346440B336B
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C346440B336B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa30:831:6a:99:e3:25
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527622; cv=none;
	b=C59Qah95wvz2EKw1vYZsc3wvRWHtn4nbrXkJopceEr6blq/u/gWNE2EkZTGIVnEe4LNAOmfV+EHrT6do8T91tnFlHG3Aqe1Q14X7xXqMTGqwGAQHHfrDIdmvS8JvklbiOoIAvSXJFnBCIWIjDnD0FVZmcCm3rWt5f1r4mw7eUyo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527622; c=relaxed/simple;
	bh=GFb0r7KdyIzaFmr82r4MwgRES2r/68lFG30ZMg9B5LM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=wGfuMVqU9WHRI40Kz9cSo0nwGjQOAWLQpDJvx+JtFNKBhFoF+8UXRHlRvAF9hWAOo4Y6jARJ0ilkj1J62G6k6iHmTiiDHmXkmFPOPx7Rg3X1b+3X4uPnWgY7DEwhTX27FqNJS+XEzeOFUJ1eW7cVFPCm8t7kjWIaPpfRhkHxxUc=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YkbqvMGc
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C346440B336B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YkbqvMGc
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070019471.JCHA.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:19 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
	Federico Elia <federico.elia.majo@gmail.com>
Subject: [PATCH v2 1/9] Cygwin: signal: Keep incyg set while restoring the signal mask
Date: Tue, 29 Dec 2026 15:50:47 +0900
Message-ID: <20261229065956.36173-2-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527619;
 bh=IdhZWnqI42qpbpD0NqeLv/nWobRkrCJYJvKkz34iIPQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=YkbqvMGcotmhRvp+Ty4tHUtwSq+vPAPUNnaKZB6mizR8NNHzi5f63QliA5/W9YejDq8v7WGs
 UejgHMtkIz88+tTgiPDhx/FA70AZsesvtZi231EZg373Qatkz2Nn1W6p81Y6q7A1vimP+8be/g
 ZnF8OSs11PFMjWiIGhjkJB4/5BRfjCwpKa22e0RSe4UchYpTxkLKKo/28a4q3aVsmzQD5Q9dnG
 q/qxT9c575kb6iLwRxvmGuoryUHOCHpHd/DPjHlhY/+5IeYsUtrMLpUEFNpcbudIcyEIDJntPr
 hqwlZHbzpE8QjAdkKxYWukIjNL9uVD7gs6pJezXjugeke/Jg==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Since commit 7fd5f9c932c0 ("Cygwin: signal: preserve runtime nesting
across user handlers"), _cygtls::call_signal_handler() saves the
incoming incyg count in incyg_orig and restores that count, instead
of 1, before calling set_signal_mask().  That keeps the concrete
nesting level across nested signal handlers, but for a thread which
entered call_signal_handler() with incyg_orig == 0 -- a signal
delivered while the thread was running user code -- it leaves incyg == 0
during set_signal_mask().

If the restored mask unblocks a signal and a signal is queued,
set_signal_mask() calls sig_dispatch_pending(), which sends a self
__SIGFLUSH via sig_send() and waits for the signal thread to handle
it.  While the thread sits in the Windows wait inside sig_send(), its
PC is in ntdll.  If the signal thread processes a queued signal for
this thread at that time, setup_handler() suspends the thread,
GetThreadContext() returns a PC in ntdll, interrupt_now() fails
because inside_kernel() is true, and setup_handler() retries in its
10x10 loop with yield() and Sleep(1).  It cannot succeed until the
thread leaves the wait, but the thread is waiting for the signal
thread to finish this very queue scan before sig_send() returns.
With many queued signals, for example 5000 SIGUSR1s sent by
pthread_kill() to a thread spinning in user code, the full retry cost
is paid per queued entry, so every pthread_kill() blocks for up to a
second and the process may take a very long time to finish.  Before
7fd5f9c932c0, incyg was 1 across this window, so this stall did not
occur.

Keep incyg set across set_signal_mask() by setting it to 1 there,
and restore incyg_orig again afterwards.  Only whether incyg is zero
or nonzero is tested during set_signal_mask().  The signal thread
then takes the controlled interrupt path: setup_handler() calls
interrupt_setup() and returns immediately without suspending the
thread.  The armed signal is consumed by the call_signal_handler()
loop at its next iteration, where the pushed sigdelayed entry is
popped as usual.  Callers which entered with a nonzero incyg count
still get their exact count back, so the runtime nesting preservation
of 7fd5f9c932c0 is kept.

Tested with a stress test: the main thread takes 20000 SIGSEGV faults
handled by siglongjmp while receiving a 5 kHz SIGALRM flood, and a
second thread spinning in user code receives 5000 SIGUSR1s via
pthread_kill().  Before the change 4 of 10 runs hit a 120 s timeout;
after it 10 of 10 runs pass.  Christian Franke's SIGSEGV+SIGALRM
nesting test case passes in 30 of 30 runs, and the
winsup.api/pthread/once2 regression test added by 7fd5f9c932c0 still
passes (10 of 10 runs).

Fixes: 7fd5f9c932c0 ("Cygwin: signal: preserve runtime nesting across user handlers")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Tested-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Federico Elia <federico.elia.majo@gmail.com>
---
 winsup/cygwin/exceptions.cc | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 1284ab17c..53a4d5360 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -2083,10 +2083,21 @@ _cygtls::call_signal_handler ()
 	}
       unlock ();
 
-      incyg = incyg_orig;
+      /* Keep incyg set while set_signal_mask() may call sig_dispatch_pending()
+	 which sends a self __SIGFLUSH and waits for the signal thread to
+	 handle it.  If a signal for this thread is queued at that time,
+	 the signal thread must not try to suspend us: we are blocked in
+	 a Windows wait inside sig_send(), so it would see the PC in ntdll,
+	 fail, and retry for a long time while we wait for it to finish
+	 the very queue scan that tries to deliver to us.  With incyg set,
+	 the signal is armed via interrupt_setup() and handled by the loop
+	 above. */
+      incyg = 1;
 
       set_signal_mask (_my_tls.sigmask, (this_sa_flags & SA_SIGINFO)
 					? context1.uc_sigmask : this_oldmask);
+
+      incyg = incyg_orig;
       if (this_errno >= 0)
 	set_errno (this_errno);
     }
-- 
2.51.0

