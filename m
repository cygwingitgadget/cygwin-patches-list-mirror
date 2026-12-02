Return-Path: <SRS0=YSog=JV=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo009.btinternet.com (btprdrgo009.btinternet.com [65.20.50.46])
	by sourceware.org (Postfix) with ESMTP id C07B84BAB575
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 13:02:51 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C07B84BAB575
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C07B84BAB575
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.46
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796216572; cv=none;
	b=rRuZGXcQDKys7V/pKkBLaZ4OCG8coSUoAVu/CVPh1V3OqxUVxneOv3UvDIEEO+JicgsvlOUcH3glmzprZxLzHlsfel/BtO2TruUgbsbEtHXiEdYeLpUraWRPMSAmR/9lE5Mu4E1CgObPj0A9fRdlcynH4GHiO/rvRTy9zmptZBE=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796216572; c=relaxed/simple;
	bh=GKOHD02UCWnucATdUkWobe8cvhgduA9Nl4E4N/ogpPM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=rLxCMbW8QaLan/Agk6CiIXgcDf+91a90g+qjSDmoyGd4vKnvvuJ9RGtL7mPuYQo/zTyCzts/T9d6QPLPL5cF1IblFvnEW0dFzyjLI4iUFO5b7cd3X7+FqtiJvGWkhzU26h4JZYNhm9aX8DbavimGfZLeDaqDMvI4M61p7rc8sso=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C07B84BAB575
Authentication-Results: btinternet.com; none
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6A715FF3195711C9
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTGIxz9s7gXXzR9Ub2S54Hf3u23S/+W+W00wndLQVyCy5pkB+5PPWRiTq+TLScai+KKfd0liotaYXkXOntpuTPGqr0v5DWytqhh4dluQlGcIBmKiLdl7QE1D+cnB8T6jTI4RvlbqUL3B41LL/Qe5KCHwTSC0WgDzookD+a5luuiPsL0tKIUEcWGxKa/J7Y8oY2O0jShT2reOUrb7qovB5ZvpttuUqj0dZY9nA5fjctmWI75LNUzwvkJ9/i7cNTAHfrcAL69zTAy2syQiKKqPWJ3ka1YsIbiwGL8xBpFzrZuzk9TcKBAWSKwEnggGeLPsVoPwV4gd+fWc/m4Le8rdW9TaPq1ZbcrsLB8xzGhwL0GDYNLPqSEpMDSDGxdG3YNguaDbC1bWvR2U5R8Ov2c1S7MJnv5dP4NoLFseIiUvj3jilPge7c8eA1SUIFfuET5lHesDbVqXYXwjzoP1PYpI4X7QGL4+AdJOgocUIHbYTdUXzsgJAeafh/FiY78OkkDnrG8qOISUXa/mlb60k5ESXyV5qOVFbA85vgSKIBumlGwxJIq8WHOOvUJ+BkAH72HD5FsQ1P4ZQEdQXP5eL/5LYvQbJcqDIhxHk0DQYSjSf82gu8aJv0dujnyxuHLWsaoKKJ8uQzn+CHSpwhuACAf7iHYwNoY3HzhU2D7YGxluz9n4NA
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from tambora (62.49.58.142) by btprdrgo009.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6A715FF3195711C9; Wed, 2 Dec 2026 13:02:50 +0000
From: Jon Turney <jon.turney@dronecode.org.uk>
To: cygwin-patches@cygwin.com
Cc: Jon Turney <jon.turney@dronecode.org.uk>
Subject: [PATCH 2/2] Cygwin: Avoid warnings about deprecated volatile incyg increment/decrement
Date: Wed,  2 Dec 2026 13:02:42 +0000
Message-ID: <20261202130243.25670-3-jon.turney@dronecode.org.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
References: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.3 required=5.0 tests=BAYES_00,GIT_PATCH_0,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H4,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Replace with InterlockedIncrement/Decrement.

We probably don't care much about the atomicity of read-modify-write,
since incyg is only modified by the thread owning the TLS block it's in)

But volatile is trying to represent the fact that we want a memory
barrier to exist after modifications to incyg.

../../../../src/winsup/cygwin/signal.cc: In function ‘void abort()’:
../../../../src/winsup/cygwin/signal.cc:407:11: warning: ‘++’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
../../../../src/winsup/cygwin/dcrt0.cc: In function ‘void dll_crt0_1(void*)’:
../../../../src/winsup/cygwin/dcrt0.cc:805:11: warning: ‘++’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
../../../../src/winsup/cygwin/dcrt0.cc:981:15: warning: ‘--’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
../../../../src/winsup/cygwin/dcrt0.cc:1006:15: warning: ‘--’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
../../../../src/winsup/cygwin/exceptions.cc: In static member function ‘static int exception::handle(EXCEPTION_RECORD*, void*, CONTEXT*, PDISPATCHER_CONTEXT)’:
../../../../src/winsup/cygwin/exceptions.cc:841:6: warning: ‘++’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
../../../../src/winsup/cygwin/exceptions.cc:856:6: warning: ‘--’ expression of ‘volatile’-qualified type is deprecated [-Wvolatile]
---
 winsup/cygwin/dcrt0.cc      | 6 +++---
 winsup/cygwin/exceptions.cc | 4 ++--
 winsup/cygwin/signal.cc     | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/winsup/cygwin/dcrt0.cc b/winsup/cygwin/dcrt0.cc
index 1c5e4cce8..3ccd6641b 100644
--- a/winsup/cygwin/dcrt0.cc
+++ b/winsup/cygwin/dcrt0.cc
@@ -802,7 +802,7 @@ dll_crt0_1 (void *)
 {
   extern void initial_setlocale ();
 
-  _my_tls.incyg++;
+  InterlockedIncrement(&_my_tls.incyg);
   /* Inherit "parent" exec'ed process sigmask */
   if (spawn_info && __in_forkee != FORKING)
     _my_tls.sigmask = spawn_info->sigmask;
@@ -978,7 +978,7 @@ dll_crt0_1 (void *)
     {
       /* Handle any signals which may have arrived */
       _my_tls.call_signal_handler ();
-      _my_tls.incyg--;	/* Not in Cygwin anymore */
+      InterlockedDecrement(&_my_tls.incyg);	/* Not in Cygwin anymore */
     }
   else
     {
@@ -1003,7 +1003,7 @@ dll_crt0_1 (void *)
       /* Handle any signals which may have arrived */
       sig_dispatch_pending (false);
       _my_tls.call_signal_handler ();
-      _my_tls.incyg--;	/* Not in Cygwin anymore */
+      InterlockedDecrement(&_my_tls.incyg);	/* Not in Cygwin anymore */
       cygwin_exit (user_data->main (__argc, newargv, environ));
     }
   __asm__ ("				\n\
diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 1284ab17c..75f0f66e3 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -838,7 +838,7 @@ exception::handle (EXCEPTION_RECORD *e, exception_list *frame, CONTEXT *in,
      undefined so we just set those to the faulting instruction too.  */
   si.si_addr = (si.si_signo == SIGSEGV || si.si_signo == SIGBUS)
 	       ? (void *) e->ExceptionInformation[1] : (void *) in->_CX_instPtr;
-  me.incyg++;
+  InterlockedIncrement(&me.incyg);
   sig_send (NULL, si, &me);	/* Signal myself */
   if ((NTSTATUS) e->ExceptionCode == STATUS_STACK_OVERFLOW)
     {
@@ -853,7 +853,7 @@ exception::handle (EXCEPTION_RECORD *e, exception_list *frame, CONTEXT *in,
       global_sigs[SIGSEGV].sa_handler = SIG_DFL;
       sig_send (NULL, si, &me);
     }
-  me.incyg--;
+  InterlockedDecrement(&me.incyg);
   e->ExceptionFlags = 0;
   return ExceptionContinueExecution;
 }
diff --git a/winsup/cygwin/signal.cc b/winsup/cygwin/signal.cc
index 544f9489e..522b25b49 100644
--- a/winsup/cygwin/signal.cc
+++ b/winsup/cygwin/signal.cc
@@ -404,7 +404,7 @@ killpg (pid_t pgrp, int sig)
 extern "C" void
 abort (void)
 {
-  _my_tls.incyg++;
+  InterlockedIncrement(&_my_tls.incyg);
   sig_dispatch_pending ();
   /* Ensure that SIGABRT can be caught regardless of blockage. */
   sigset_t sig_mask;
-- 
2.56.0

