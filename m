Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 9945740B3363
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:48 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 9945740B3363
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 9945740B3363
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527649; cv=none;
	b=uyuJcPl5z8xp0+QkJ1WzGjhZsA+ja+5n5llGbU0GQJabgIephnfkf2F/iZCV+NKAbtICoYJXJukCRJGEzXbOMzVDUk+RZbFXzoBtNPsFohnNWPslhhJPdKuh0i6L97Vrq/iT8Saoz8xkH8HLHFSG9nVBr/ZW4fFENlpl3YV1xAM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527649; c=relaxed/simple;
	bh=rWkuUos7qLUFXCqSSR4Eb+5mkpLlSk0wyljPt231dhc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=hmLRYn9VL6HQyD8BG6nvUcpl9gHJ01iyKJ6Vlsvga+pnoJhQOPSpHUKYWkblwW3Uw02u0X2O8ApSOGoqgDHHSXx3ukmhXQ6tED20sQKYT0I1b/x4uCm36vyn25Cfa3kxKBKa7NwEQhqKLaSUty1cB4n6+C8gdxa81Uvfi6PPbn4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=E5KVf2uP
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 9945740B3363
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=E5KVf2uP
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070046890.JCMW.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:46 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 6/9] Cygwin: exceptions: Remove the continue handler when the DLL is unloaded
Date: Tue, 29 Dec 2026 15:50:52 +0900
Message-ID: <20261229065956.36173-7-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527646;
 bh=PpHqPmwK78C5AeySSL+oD62vBvcZdgTHuEnlG7pGTgw=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=E5KVf2uPht+NL1pMFcdMHShAL/DTxAMYPK4HVq4OloNGglVJ+CUcUI2jPj3skpdM1RvmApkp
 j136+66XXJP5Z1FBCf8UqOXm6g4rMBmLsgKVPJSeJMVMQVtkQX/EdXNEzUWMy41labJmuRI80b
 s//4CvWGgKCNID1eg3mJ1TvmWAOgAf1NmIr5PWlsYlwEwcMiRUqoFlGu0Rlr47nyCpqVCRR8gq
 NxJQHPPKSLZHifsXUyYRU6yczzDUExS70BtfMBfrbIljXqDatlIK0e2+t2ptjy0YVK2SbF0WPw
 vSB+6BKH+liEWiXMJGMgDXrYDpD96v3+bpFvgRFjEWnZ4+hw==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

dll_crt0_0() registers myfault_altstack_handler() as a vectored
continue handler and never removes it.  A program that loads the DLL
dynamically and unloads it with FreeLibrary() keeps that handler in the
process-wide list, pointing into unmapped memory.  Windows calls the
vectored continue handlers whenever an exception is resumed with
EXCEPTION_CONTINUE_EXECUTION, so the first exception the program
resumes after the unload crashes it.

Keep the handle returned by AddVectoredContinueHandler() and remove the
handler in dll_entry() on DLL_PROCESS_DETACH when the DLL is unloaded,
that is when lpReserved is NULL.  The handle is NO_COPY, as a forked
child registers its own handler.

Fixes: 60f10c64aa57 ("x86_64: Handle myfault exceptions when running on alternate signal stack")
Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/cygwin/dcrt0.cc                   |  2 +-
 winsup/cygwin/exceptions.cc              | 25 ++++++++++++++++++++++++
 winsup/cygwin/init.cc                    |  9 ++++++---
 winsup/cygwin/local_includes/exception.h |  2 ++
 4 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/winsup/cygwin/dcrt0.cc b/winsup/cygwin/dcrt0.cc
index 1c5e4cce8..10060c654 100644
--- a/winsup/cygwin/dcrt0.cc
+++ b/winsup/cygwin/dcrt0.cc
@@ -767,7 +767,7 @@ dll_crt0_0 ()
     sigproc_init ();
 
   /* See comment preceeding myfault_altstack_handler in exception.cc. */
-  AddVectoredContinueHandler (0, myfault_altstack_handler);
+  myfault_altstack_handler_register ();
 
   debug_printf ("finished dll_crt0_0 initialization");
 }
diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 645dc135f..06e062013 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -658,6 +658,31 @@ myfault_altstack_handler (EXCEPTION_POINTERS *exc)
   return EXCEPTION_CONTINUE_SEARCH;
 }
 
+/* Kept so that the handler can be removed when the DLL is unloaded with
+   FreeLibrary.  NO_COPY, as a forked child registers its own in
+   dll_crt0_0 and does not inherit the registration. */
+static PVOID NO_COPY myfault_altstack_vch;
+
+void
+myfault_altstack_handler_register ()
+{
+  if (!myfault_altstack_vch)
+    myfault_altstack_vch
+      = AddVectoredContinueHandler (0, myfault_altstack_handler);
+}
+
+/* The handler lives in this DLL, so it must not stay registered after the
+   DLL has been unloaded with FreeLibrary. */
+void
+myfault_altstack_handler_unregister ()
+{
+  if (myfault_altstack_vch)
+    {
+      RemoveVectoredContinueHandler (myfault_altstack_vch);
+      myfault_altstack_vch = NULL;
+    }
+}
+
 /* Main exception handler. */
 EXCEPTION_DISPOSITION
 exception::handle (EXCEPTION_RECORD *e, exception_list *frame, CONTEXT *in,
diff --git a/winsup/cygwin/init.cc b/winsup/cygwin/init.cc
index c09bfe981..d45dea6c3 100644
--- a/winsup/cygwin/init.cc
+++ b/winsup/cygwin/init.cc
@@ -102,12 +102,15 @@ dll_entry (HANDLE h, DWORD reason, void *static_load)
       if (dynamically_loaded)
 	{
 	  shared_destroy ();
-#ifdef __x86_64__
 	  /* FreeLibrary (static_load == NULL), not process exit: drop the
-	     single-step handler, its code is about to be unmapped.  */
+	     exception handlers, their code is about to be unmapped. */
 	  if (static_load == NULL)
-	    sigdelegate_handler_unregister ();
+	    {
+#ifdef __x86_64__
+	      sigdelegate_handler_unregister ();
 #endif
+	      myfault_altstack_handler_unregister ();
+	    }
 	}
       break;
     case DLL_THREAD_ATTACH:
diff --git a/winsup/cygwin/local_includes/exception.h b/winsup/cygwin/local_includes/exception.h
index 9b295c8b3..b099c8456 100644
--- a/winsup/cygwin/local_includes/exception.h
+++ b/winsup/cygwin/local_includes/exception.h
@@ -50,6 +50,8 @@ public:
 };
 
 LONG CALLBACK myfault_altstack_handler (EXCEPTION_POINTERS *);
+void myfault_altstack_handler_register ();
+void myfault_altstack_handler_unregister ();
 #ifdef __x86_64__
 void sigdelegate_handler_unregister ();
 #endif
-- 
2.51.0

