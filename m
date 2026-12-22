Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com [IPv6:2607:f8b0:4864:20::c2b])
	by sourceware.org (Postfix) with ESMTPS id 90CD04BA2E13
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:37 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 90CD04BA2E13
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 90CD04BA2E13
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::c2b
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972217; cv=none;
	b=dNCtRIFtvREq3jHalKSgdfGUgO+GIt6j70sfcE8KvW9KZWFJ+LjHRhJy0+z4ywz7kuM0XxjD7NRrpreEx5PZdOe3TZ/gYlxubv65BUFy5dsehY3hZCJP0pognvN0XXxdWoGrEz5GXe2k8VAOsh/ArNd/fsWrcaoMT5etU12YTF4=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972217; c=relaxed/simple;
	bh=bx9YRA4bVBYDoxzmD7Xr2GLD4t2N23IndEK6/GW7xkw=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=dqE4W6eyzwzM/0MILA3BrXJMt72BYpM4yvyEarr5ChHG6PmagJuKFGFyZg9qtKNKc2KeTnmMeR79Jbkstl2kCpj9JMx23/rsKXwYzSMeMo8w5EiPlpg2yXZ+K8E3lumepMQTSNOH7lvInnoKTbMYsuiD/H4wuSS6LeY9ZOxM1Ys=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3dxwi90
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 90CD04BA2E13
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3dxwi90
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-716b58a4365so720451eaf.3
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972217; x=1798577017; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u6+7rlhlaRz3QXNh2lY0PrU0KsDM8awd+2D17PgE4aI=;
        b=u3dxwi90XXHiB/1h7Gce7lGhR6UiST9QK/ZqqEL57ol054xtTDhvwkaui8aSvnUAk0
         kiA7TyLwdtltzXl506V3Q5ABuuBaw1WvzaPtEMf+Fa/yvrb0aK/7YSX/cqZWomoqZpHb
         SnHRi5e5j2bFenbXVNg3oeJGB52Kw7B2RyC8VLEHFibg0hBsFyLagtiDbVimce+bFvWx
         OkS90bfk8Uu48HwqUvx2xWupJuL5+9DMRckzqyatJTftULkoIwadKqFVheVw1CAKGS0V
         WmfnLSiV0wr+NgHS83ZBXR9eqauX6QgBWyn/qqt2C5NGuIzJT+OODCQhQFNBm4CvmTtd
         2g1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972217; x=1798577017;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6+7rlhlaRz3QXNh2lY0PrU0KsDM8awd+2D17PgE4aI=;
        b=sSBt9OGCl2Ng/vpjQ6Wn3mSs7oaLjWJBbX/zdGWaPnbZWQnjhQQo1eqBxCCAmITd0z
         BBbOb9EWlbCZn1EKno5qmHSWtj5EOIDLSunPulLzoedMHRFsML88tJyBiqSrH3grsVCE
         onMJNdHI6tp7OX7ma+3Iap1Lk3hso8ODxW2o2tW9SaRQEXm6ZClFyPlsUIITS8SIopVd
         +Q41zhoT8Heh7eLklFtgPViYPjcD+UwC+NUzZDGEG4KyOGQgDFRKsV29fOqWqeYHlMZE
         q/KMyDA1TbEfGx8Vh2UKMen+ZtovpKwILpm2dUJDHOjWFf0vDJkCWoPfwOeVCwoOGiAm
         gd9A==
X-Gm-Message-State: AB4q+uF5TqRWnz9RY4VPskbZKjZcgwKtTCPYiOl8uYIUra/PCF37qYiJ
	CqP5aZ2wm5leuo5z78CLmK7P2icdb6GRg6suHoKRdzefbqtmqWV5/xgs9elL+w==
X-Gm-Gg: AZFdTZfJZzecwiP8wKN8Gn/sUcQrOPKs7V9S8K6dq7HRGIUjKYr7Vei4pAe6l2EEVG6
	2ckK+SW3aCp3UID2Z8hXUWPcSMVJcxAdsodplPE0v9XIz9+xqLXItp0p9DEmhadqv2HZfUi4Z48
	9REtenFwZVWSympNYfwpQoDwCX22fFrwjv+BVDAfs4gwlutyL2CGoo6zrPgdxVxgh0Z+skD7qCt
	bfoARdYlgNb1apLPAAwjvfQzQMONbN9YKcpggoz9mHaEvzPs1Yjbr2hHI4BnvaJJ5dVxskonEbd
	y6g/La6gXJUSQOlmyGxS47y2gzB+NUSadc4pxX/yg8RZ2ZeD0xosc0VzqWMB+VsOHsNNJ6D96oc
	49/72cV09iziEpTpb1OTpsxWLhSjBxUmGLmtguj+5AsyXy5t/b5A37OvsjbR05zm+137GPSmyMc
	Ul3fuIFLmiOBcRp66myyN21kxTZ1ROnIpFi7kFtal/GHwEIabvsyoEB+d/AIGU6Mzk4yI7Fr/hE
	RLoir0iSurq/KzxtajO0zyMmTCzOSwDltyktgPSWosRDgdrtP6N1n0BmRo3ya+IN+NYUm6XHtm7
	lt7e8qVqSUSSey2EbY4FMpsNUUgrSjIw35Rb+12Xo+2SUicPtsE6rQ==
X-Received: by 2002:a05:6820:c3c5:20b0:6cd:3ffc:ad01 with SMTP id 006d021491bc7-73ac8df2924mr1882695eaf.81.1797972216761;
        Tue, 22 Dec 2026 12:43:36 -0800 (PST)
Received: from [127.0.0.1] ([130.131.202.5])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm8037012eaf.4.2026.12.22.12.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:35 -0800 (PST)
Message-Id: <1a91894c2caacc29f399e45dea56a9fcbe357f3c.1797972212.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.24.cygwin.1797972212.gitgitgadget@gmail.com>
References: <pull.24.cygwin.1797972212.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:31 +0000
Subject: [PATCH 1/2] Cygwin: cygthread: Start detached threads at once if
 loaded dynamically
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.7 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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
cygwingitgadget

