Return-Path: <SRS0=YSog=JV=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo009.btinternet.com (btprdrgo009.btinternet.com [65.20.50.46])
	by sourceware.org (Postfix) with ESMTP id 460BA4BAB574
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 13:02:50 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 460BA4BAB574
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 460BA4BAB574
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.46
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796216570; cv=none;
	b=Efjt43U7UMyhaSv2jTZ33e+/wyUzJHZTPDJ/pnsIffTYKbuC3mV5w3wqWDV5qEg7QNgW3+kAPUZ03vLBhye9w6M5q1UzhClx7UPOuxRMugVt+uHKaeC/ayBSfTraitbSqPhaWuTDHJdnPm5GQq5gMa0J0SmCmlYr8YwVCMi1o3U=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796216570; c=relaxed/simple;
	bh=6bNdFHnq3HgaP3JgtpSvC8N10XY8Lo3u+ij3NTIoVm8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=gFURo3bznUDLkQOmoLQphKFzXPB46AnYN1n8HHjU0OVF8mJU4RdJ3gEccxHIZiTb8Qu+JoIEAncKapx9MENlrtX6mLlueVOX5Tnp5w7ESd7s8T1/dahCMwyECj0L6kIecA4OK5SOyncfsqwLnhXua5xur+e69QQbOOF9w67JM8Y=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 460BA4BAB574
Authentication-Results: btinternet.com; none
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6A715FF319571184
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTGIxz9s7gXXzR9Ub2S54Hf3u23S/+W+W00wndLQVyCy5pkB+5PPWRiTq+TLScai+KKfd0liotaYXkXOntpuTPGqr0v5DWytqhh4dluQlGcIBmKiLdl7QE1D+cnB8T6jTI4RvlbqUL3B41LL/Qe5KCHwTSC0WgDzookD+a5luuiPsL0tKIUEcWGxKa/J7Y8oY2O0jShT2reOUrb7qovB5ZvpttuUqj0dZY9nA5fjctmWI75LNUzwvkJ9/i7cNTAHfrcAL69zTAy2syQiKKqPWJ3ka1YsIbiwGL8xBpFzrZuzk9TcKBAWSKwEnggGeLPsVoPwV4gd+fWc/m4Le8rdW9TaZ1WGt/YElyT05WPojLrlmXUaJw0+A6cdihxhsjdYZQ2VpMQBBPNmT8SrJRTgykLDzsKAmZ+Rs+U3LdEZKMLaKV2SZ2pTbABz1QDwroYkT1ySUKlNSrkdgQYuEPNjUbgDUY3qWTJGCB4qie735T2BhmKdPPssKcJIj32NXZYFC2wHFDcfxRnzg6+Z24TSAXXK9B+sKTv6nxqZSC7SFL4piRDR1sBbq2w1D17QGVEcip8DygfpqVqpsKQonhF58VV02IrCXOev3ao7eDDP8tx+FvG6iPi6f+Ojgn4uwHNF/ivLqh02GE597Ao4mLfTgMcsqNppgH9bTTJLPF685svbHg
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from tambora (62.49.58.142) by btprdrgo009.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6A715FF319571184; Wed, 2 Dec 2026 13:02:49 +0000
From: Jon Turney <jon.turney@dronecode.org.uk>
To: cygwin-patches@cygwin.com
Cc: Jon Turney <jon.turney@dronecode.org.uk>
Subject: [PATCH 1/2] Cygwin: Remove uses of deprecated volatile qualifier in fork.cc
Date: Wed,  2 Dec 2026 13:02:41 +0000
Message-ID: <20261202130243.25670-2-jon.turney@dronecode.org.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
References: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.0 required=5.0 tests=BAYES_00,GIT_PATCH_0,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H4,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

../../../../src/winsup/cygwin/fork.cc:47:40: error: ‘volatile’-qualified parameter is deprecated [-Werror=volatile]
../../../../src/winsup/cygwin/fork.cc:48:39: error: ‘volatile’-qualified parameter is deprecated [-Werror=volatile]
../../../../src/winsup/cygwin/fork.cc:135:39: error: ‘volatile’-qualified parameter is deprecated [-Werror=volatile]
../../../../src/winsup/cygwin/fork.cc:208:40: error: ‘volatile’-qualified parameter is deprecated [-Werror=volatile]

The volatile-marked parameter here is unused in child(), so clearly that
can be dropped.

In parent(), the two placeds the volatile-marked parameter is used it's
stripped off (once by case, and once by being passed as a varidic
argument to child_copy().

So, I've no idea what these are supposed to be doing, and the commit
which added them (in 2007) isn't very informative.
---
 winsup/cygwin/fork.cc | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/winsup/cygwin/fork.cc b/winsup/cygwin/fork.cc
index 722d21bdb..b5d02c318 100644
--- a/winsup/cygwin/fork.cc
+++ b/winsup/cygwin/fork.cc
@@ -44,8 +44,8 @@ class frok
   int child_pid;
   int this_errno;
   HANDLE hchild;
-  int parent (volatile char * volatile here);
-  int child (volatile char * volatile here);
+  int parent (char * here);
+  int child (char * here);
   bool error (const char *fmt, ...);
   friend int dofork (void **, bool, bool *);
 };
@@ -132,7 +132,7 @@ child_info::prefork (bool detached)
 }
 
 int
-frok::child (volatile char * volatile here)
+frok::child (char * here)
 {
   HANDLE& hParent = ch.parent;
 
@@ -205,7 +205,7 @@ frok::child (volatile char * volatile here)
 }
 
 int
-frok::parent (volatile char * volatile stack_here)
+frok::parent (char * stack_here)
 {
   HANDLE forker_finished;
   DWORD rc;
@@ -698,7 +698,7 @@ dofork (void **proc, bool do_atfork_handlers, bool *with_forkables)
 
     ischild = !!setjmp (grouped.ch.jmp);
 
-    volatile char * volatile stackp;
+    char * stackp;
 #if defined(__x86_64__)
     __asm__ volatile ("movq %%rsp,%0": "=r" (stackp));
 #elif defined(__aarch64__)
-- 
2.56.0

