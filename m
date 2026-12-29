Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 5057440B2E22
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:43 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 5057440B2E22
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 5057440B2E22
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527643; cv=none;
	b=k74d70rrSzZvxsmA1Q/vwQ0CwVoV967GKTVm4NtFRUQetnwEfFqMtpoC7EJARShQrO2jvAYK7rVE4g7nkxpcQJV4ul+VP3lmIex+LHhw7Y2FZesRnsFihFPquomrysU9IwZ7PM1GUfmjYtIMRpyVq+6CvYs24iu6jGQ5GK3Wnn8=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527643; c=relaxed/simple;
	bh=bDEZQR9pZhPnqgHmy+6vyQoPlf/Lde/p73GGEN3msaI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=EZILGe/GKoaYL3eyh8S329MsS2QEoAFCwFZsRh8dzIr34qM9943i8+xnzHx+3CeKhxEV5xC8l0ZDmVbYHm9YsQKHAiew5m/vu3/fhc+F8394J2r2vhuHmxPgZadOEexCFb6QuDToa8wS7rusFfbU+Pr1Jjip0qkiNjJy8kgq/K4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fyS3OWEs
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 5057440B2E22
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fyS3OWEs
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070041618.JCLL.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:41 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 5/9] Cygwin: cygthread: Start detached threads at once if loaded dynamically
Date: Tue, 29 Dec 2026 15:50:51 +0900
Message-ID: <20261229065956.36173-6-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527641;
 bh=kP5qLCsawckB+OsDdE7/50MlQmnVbIrs6A+sBwQrR0o=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=fyS3OWEsA7FH6XBf8RTsQI5TVz2AaREVRbDsE/RzqYjVpTQliSyn0oEF06i2am7LBwivbs4T
 wWCi8uacDrYOm5mcG57qK/j97jdnE97Fg0EndEyFwm9Lpr08B27kUvR1g71ILb+CD5qf2phS/5
 Wr75a3ugNHJ75T1KADtgEHwyGCiGmXwEF4VqbNOH9ZoXb3KM9z/y7Yacdu2Bp3XH+bEiNRTpzr
 Kf4+tgq7nYj6Qm+oTK5hUhDFl9C4Zz09JpJveNlxmteHE4hzTnPNOcU9oE3PCaSMRXMJYZ+h68
 zY4TM2pujHHxowYVeclYyNp2zuEhZunvjHDhgPXJMX1ZjHGg==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

In a program that loads the DLL with LoadLibrary and calls
cygwin_dll_init, the "sig" thread is not started until the loading
thread waits alertably.  Until then kill(), raise() and sigpending()
block.

The constructors for detached threads do not create the thread.  They
queue async_create as an APC on the calling thread.  At process start
the loader drains the queued APCs before the entry point, so the thread
starts.  After LoadLibrary nothing drains the APC queue of the loading
thread.

When the DLL was loaded dynamically, call async_create directly instead
of queuing it.  Both constructors now go through one helper that makes
this decision.

Fixes: c6ef53d69575 ("* cygthread.cc (cygthread::async_create): Define new function.")
Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/cygwin/cygthread.cc               | 14 ++++++++++++++
 winsup/cygwin/local_includes/cygthread.h |  5 +++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/winsup/cygwin/cygthread.cc b/winsup/cygwin/cygthread.cc
index 0abdab79d..f31014c4b 100644
--- a/winsup/cygwin/cygthread.cc
+++ b/winsup/cygwin/cygthread.cc
@@ -278,6 +278,20 @@ cygthread::async_create (ULONG_PTR arg)
   that->zap_h ();
 }
 
+/* Start a thread that is never waited for.  Normally this is done with an
+   APC, which runs at process start because the loader drains the queued
+   APCs before the entry point.  After LoadLibrary nothing drains the APC
+   queue of the loading thread, so the thread would not start until that
+   thread waits alertably.  Create it at once in that case.  */
+void
+cygthread::start_detached ()
+{
+  if (dynamically_loaded)
+    async_create ((ULONG_PTR) this);
+  else
+    QueueUserAPC (async_create, GetCurrentThread (), (ULONG_PTR) this);
+}
+
 void
 cygthread::create ()
 {
diff --git a/winsup/cygwin/local_includes/cygthread.h b/winsup/cygwin/local_includes/cygthread.h
index 241180f2b..18f0e96aa 100644
--- a/winsup/cygwin/local_includes/cygthread.h
+++ b/winsup/cygwin/local_includes/cygthread.h
@@ -30,6 +30,7 @@ class cygthread
   HANDLE notify_detached;
   void create ();
   static void CALLBACK async_create (ULONG_PTR);
+  void start_detached ();
  public:
   bool terminate_thread ();
   static DWORD stub (VOID *);
@@ -49,7 +50,7 @@ class cygthread
   : __name (name), func ((LPTHREAD_START_ROUTINE) start), arglen (0),
     arg (param), notify_detached (NULL)
   {
-    QueueUserAPC (async_create, GetCurrentThread (), (ULONG_PTR) this);
+    start_detached ();
   }
   cygthread (LPTHREAD_START_ROUTINE start, LPVOID param, const char *name, HANDLE notify = NULL)
   : __name (name), func (start), arglen (0), arg (param),
@@ -61,7 +62,7 @@ class cygthread
   : __name (name), func ((LPTHREAD_START_ROUTINE) start), arglen (n),
     arg (param), notify_detached (NULL)
   {
-    QueueUserAPC (async_create, GetCurrentThread (), (ULONG_PTR) this);
+    start_detached ();
   }
   cygthread () {};
   static void init ();
-- 
2.51.0

