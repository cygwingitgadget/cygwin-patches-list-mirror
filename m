Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qt1-x82e.google.com (mail-qt1-x82e.google.com [IPv6:2607:f8b0:4864:20::82e])
	by sourceware.org (Postfix) with ESMTPS id 66F6D4BA2E0F
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:36 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 66F6D4BA2E0F
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 66F6D4BA2E0F
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::82e
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972216; cv=none;
	b=rnn9znQQd4nKWLT1iOvVNifafGtaCagEywdi03ANkhCab2Qt2MKUlFXbXaXvJ4EgdPrqu/67I6Ry94zkuKRejfdSMyvxpygSzjnEnPOzVYepiuVTnzEnAxEI+ujVEqb5UCJkv6MAcKfI4xgVUnXNSuKkVaPTJPR064tkzXvsnKo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972216; c=relaxed/simple;
	bh=EHI2DG2zqpm8gZvgnX01FpZphd1gGqQnYIs2/WyyZ3E=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=WyIhQzxTemMJiHtWNienKpQVmtyb+ZWgOR8kLRUbVlB4UF+M3oBA8ENhtwXXlk+oLbVNf/Gu6mRbqmO6CUudGOtBQrvESFOr/7th0nux2K4ZNuUT6QIqYGwSgE7i5wizT4R3F/oXzRTg5pH2JRUaetEryW4+GuVoN8Li2huM/dM=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGWPI4rE
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 66F6D4BA2E0F
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGWPI4rE
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-55eba406428so12912381cf.0
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972216; x=1798577016; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4GvF2+Ce8lFj9qDT9FTZu/eyYGkXqJeKON0zm7V6dKQ=;
        b=aGWPI4rEmozxi08t+F+XbJrpfaxrwvp/njuLRl8HKXTyx2NOmMho0DiddjTFnvk/6g
         CqtBfSNgzn26INt8SFHFIN2sjjGwFIaobXJM8tCVE/8ruJeR53i5zAV1KZDafDwFlQdC
         apJL4mJbRBxaXUd2+DM4EJyazBAX8noRyEj0xsps/oObSROwgduwPxcvvd3/FC2kpq3X
         DO6iNsACy6JVPchTF86imwLJSKFzAKeXSs9qr6yQ0Zi+OqYDlzhn+kuhwGAp3u5VbHdE
         eMcjk4OaOfCIACv//Yg/eY/NxUahlN4MyydytZZToZfS7QUQ6sdoHYODxmJCAnBMS+gs
         MEUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972216; x=1798577016;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4GvF2+Ce8lFj9qDT9FTZu/eyYGkXqJeKON0zm7V6dKQ=;
        b=EqEILGbA/TIFFLJi+HXwpQIJl0EiBmTbpBc4fXhT9fsmR4tq9Z3RBCzUw+z07aKrPP
         PVYXUm22hDp9dgIHuoS+652J3r5IovIzYcFmlhNxv174gyNnsbeY/JEPz8wcnjd9VZnK
         JtwL+bgbyrliA/sedXgn6tpEpro7E4URUuDL5KPiP19qSqJPTxDY5Irtjt8guODSq4lG
         BtTmIsmN42z2vTvf+RvrvqV/6ctj6TUdZVZb5//y6bfmVE31ChoxfDU0H8/LWLwEeacQ
         5zfQC0fLkOBvHxDCj+wUTDNGy4tWCVAPs2IIrlrp9i9PivMt7zmbGo4b0i6SUkDu2xOA
         FpFg==
X-Gm-Message-State: AB4q+uHdlTuk0XOOre0uZW+uGAfEsXx0OSmVPTVHxhFZCGjs0yweanRb
	uu+1dXfRFfp47QlUJ9GwdWgBNOqCO1fq5Y2zOikI8KUs6BrYCOXKW+5g8Lr4hA==
X-Gm-Gg: AZFdTZcyEePUEPy2SIjBgvJRBNphgUqpdTy9q01iQrGrtVAeKR5yPDj2GPbJAxcKBQO
	GKYsxr0u5zQpFEYQ/c/KOxaWacBfCTG/f12a8ZrY8lNQV2UFas6ILLMqCSPwqOmQofTih4IPGti
	iR+WiJAA/EC7tT/0GNCN7i4Hna/Pa7clS38fu/AeJ1xMD3naVh8MqLyONjVwp8YTVa8LaC1xHJg
	d0JBHllrrKEjpBkIx8G4Re1ZEPttlQ6RVYz+2HcKdjcPgQyxQ5ZqcQlsqPV1a+tWi8UCHYiv90F
	iflnyr8YL/SNaupc2IbEPHRzsOc9Ndv2YNE8ZsUKYJZqtMPyyHiQr4hyS99GkoC+MHig3UaInLO
	BJj0BphD/g7VvQMx1dBiPpQGGCA3Um9g0SzgSvPu9FZe/wpTqJjI9FQjWU/eFK8i3sfZWGz8gLs
	Wfrq5bxXjp2Kv3gUwAl8lM67L1Kh6ZH2RTPAjMEgSepi91kc6vUv9F74FHoKFToWH+wYc/rA1VU
	Dd+ZaNlvZdIP5JhQdZngR/cU+uwPSUhvKVO8+fDkAgpsHSeD1XXqvZ8pLAgV0pdpQX4m5gjsezT
	SHxXCKZ4Vqk+IQdILwXcilYNAuKrFUoJKpQXlwy84yQuqqzri8y3+VQ=
X-Received: by 2002:ac8:5e54:0:b0:560:75a2:2067 with SMTP id d75a77b69052e-5608f4d7ef8mr59410471cf.50.1797972215848;
        Tue, 22 Dec 2026 12:43:35 -0800 (PST)
Received: from [127.0.0.1] ([145.132.102.55])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c9d6cf5sm67805171cf.18.2026.12.22.12.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:35 -0800 (PST)
Message-Id: <c8a2e5f4065841fd020a9ec8cc3772a7a05c7633.1797972213.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.25.cygwin.1797972213.gitgitgadget@gmail.com>
References: <pull.25.cygwin.1797972213.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:32 +0000
Subject: [PATCH 1/2] Cygwin: exceptions: Remove the continue handler when the
 DLL is unloaded
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.1 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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
---
 winsup/cygwin/dcrt0.cc                   |  2 +-
 winsup/cygwin/exceptions.cc              | 25 ++++++++++++++++++++++++
 winsup/cygwin/init.cc                    |  9 ++++++++-
 winsup/cygwin/local_includes/exception.h |  2 ++
 4 files changed, 36 insertions(+), 2 deletions(-)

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
index 1284ab17c..82546c048 100644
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
index ce6484aff..72262d436 100644
--- a/winsup/cygwin/init.cc
+++ b/winsup/cygwin/init.cc
@@ -10,6 +10,7 @@ details. */
 #include "cygtls.h"
 #include "ntdll.h"
 #include "shared_info.h"
+#include "exception.h"
 
 static DWORD _my_oldfunc;
 
@@ -99,7 +100,13 @@ dll_entry (HANDLE h, DWORD reason, void *static_load)
       break;
     case DLL_PROCESS_DETACH:
       if (dynamically_loaded)
-	shared_destroy ();
+	{
+	  shared_destroy ();
+	  /* FreeLibrary (static_load == NULL), not process exit: drop the
+	     vectored continue handler, its code is about to be unmapped. */
+	  if (static_load == NULL)
+	    myfault_altstack_handler_unregister ();
+	}
       break;
     case DLL_THREAD_ATTACH:
       if (dll_finished_loading)
diff --git a/winsup/cygwin/local_includes/exception.h b/winsup/cygwin/local_includes/exception.h
index fdc4d3e40..dee47c676 100644
--- a/winsup/cygwin/local_includes/exception.h
+++ b/winsup/cygwin/local_includes/exception.h
@@ -50,6 +50,8 @@ public:
 };
 
 LONG CALLBACK myfault_altstack_handler (EXCEPTION_POINTERS *);
+void myfault_altstack_handler_register ();
+void myfault_altstack_handler_unregister ();
 
 class cygwin_exception
 {
-- 
cygwingitgadget

