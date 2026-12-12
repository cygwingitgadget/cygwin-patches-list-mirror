Return-Path: <SRS0=MwKm=J7=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com [IPv6:2607:f8b0:4864:20::f36])
	by sourceware.org (Postfix) with ESMTPS id 411314C320FF
	for <cygwin-patches@cygwin.com>; Sat, 12 Dec 2026 02:58:02 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 411314C320FF
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 411314C320FF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::f36
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797044282; cv=none;
	b=FjNpRcHs+CFZnQgWHeiUMGdOJTN7kPaycBUm8yNizvfd50qA8US5A3WbpuvaH51L7UzbzkrjHeXTlSQD0t6/bZ0WN98FWzvB1mYAm23jCnikWVcGEyH3SxcUG6E8W17wgsSCtoTD58oexk/dxNQr3M8ZvoFf6EhYq/FVNPXDIDs=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797044282; c=relaxed/simple;
	bh=OEzahqePADhelHQmyXyhDHfuKikGw9YLTJKJ3Vh3pNw=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=nv4qjPneW8nyNA9s+yJKr02BYJxr2qfI9pUBqbivzoTm7Q3NabP5At4AEWcwEMive2DhEBgQlLRn87PZy8O3uOT0wjj8KOocFziQtQu055cvoV104LpYontph0XnFjP9nBVXWhkLDjKhwvsBZHWFGFy10caDE9/Xvk0q9WA266c=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc9FWJNo
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 411314C320FF
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kc9FWJNo
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-921d1820958so14463116d6.1
        for <cygwin-patches@cygwin.com>; Fri, 11 Dec 2026 18:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797044281; x=1797649081; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n7ehj0klbC/CRacajIUP24OjI/NhjXTpQDyLg+Ym0ek=;
        b=kc9FWJNovnOM60jKfS6FldghihSdgMMH3+NfAOKfCq2KfqqC46HfgrvvZnFA15dHxg
         ZSDhZF5FwJ1NmPgk1cH7JOgzVgjAf4OxuXdu3t0UPZj1k5jGNpx0aHaKSnqU7O7ooqQK
         T5JcA0/F/xHl+iL1B5MUHBoGsN3JD+6D/E57LYrnHaWOsWr1XUu6qUWOkamxplmb6Jgx
         IRcbjOeLmbuX+lZrfZzsvIPEOf8XcKDgv/8qS8Be+2bhNnyGAWwsAnbuMhro4F7wdaEu
         J7dzYEvVlTwVcyHDU3fUvy8+srQOresSrfKZuyhdvyIKUd/XRlYZ963pJbDqoW/tlJQy
         vUSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797044281; x=1797649081;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7ehj0klbC/CRacajIUP24OjI/NhjXTpQDyLg+Ym0ek=;
        b=LHA9Tx1LN6QU+AYfWyT65oQCwmGCxpLuQwpfkkluIX41GOW1eDLba4PxAfr/yPmJha
         5F6ff5dqKorTrcRnQtsWGUngeJNd3+nYEMCRWfquH6cCkflWcJxNUIhtNP0BNz0lPCcT
         +omtVoqbyeKenWqS5NEYd77vh5InaeQpVAmis98CJxzDUHG6iChj2/c4fDK47+/ZSC0z
         DegDyyp85wOF7HHSN1+Bb5OjpIJOQchxU8UAc39IwSnvGDj2OEN+a30vZD3p/l2AUpJN
         XsxYNWJ42tFghmNor2Khn7OvWq3TBvdQQQpE6SnfApoGWPt4A2FcZtxrv1uenDgRxOAa
         7d2Q==
X-Gm-Message-State: AB4q+uF67QL20fmxG1ij8PsfAjgjGrpR8wWS80Ihs3acm0yWe9WKNz2I
	uPcg1XwhE+Y///h5YMO72rcs2EYHC9VuATFKqMvAOOrlgvSUkDloMr5Q5yCgcgC2EZg=
X-Gm-Gg: AZFdTZcxJoWp4tt7lKaukGbkKOK0zDHlb5RbOzZ5QfcQ8op1FKoCaMXW3Y1JM42Fzmp
	dsCs8KeAqRvlk4WP0Era9eqif9RKTorHoeOdxJou/vc9Rs2EpqEe7rZuRyByKu62SCfqMUenvgr
	pzS5KAZoH3lGFdA3k+Ej23c1+JXeo+Px8MDiQ72FTGS438qf+WKR4A8ys7DQUxpbiV/xYb2fS/j
	vZQOkf45c5xZLEYV2W25F02iuFwGrPmZ5MqEmWfl6DwgqF5b/JwePNLGw06RjZfs1RrxshnSaFu
	wFoGDU6kXNq1Ik6ARDU8wRN/7/8GE8r7178mbZ6p3LnJPCT7+uXe+64c86AZ95bZt/XljuP8qNU
	E5nrR6gfzyLKtGldtMGJevoxnBG8uqVD/4dDTha9lKwW65oZJPu5kwdJ6BlB/VVwuZFYl2W4/Eu
	ZqXwXVUtmq6Yb0qeHw9MxhEGT8oDN1s9vsEQxaQoxkPdFbjJgUPxTg5E7GCJGug9PAiNtKPle+c
	y78EJBWk3qLWAZvFRdDcYu/odWAZxJQqVcIowMICTKPS++T2XVs9a97DlWj4Opp0BmJa9acBLsJ
	cw6s+yAs0BcsY/3ZWpyCcildG8OQxHnb
X-Received: by 2002:ad4:5dc8:0:b0:921:8254:7a84 with SMTP id 6a1803df08f44-923f3dfdb71mr21065236d6.23.1797044281215;
        Fri, 11 Dec 2026 18:58:01 -0800 (PST)
Received: from [127.0.0.1] ([48.217.28.242])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3d8sm35352486d6.12.2026.12.11.18.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:58:00 -0800 (PST)
Message-Id: <775aea9d7f1ddd23ff2333923bd180197a14a90f.1797044277.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
References: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 02:57:57 +0000
Subject: [PATCH 2/2] Cygwin: testsuite: Test the single-step handling in
 interrupt_now
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

Add four tests for the single-step handling in _cygtls::interrupt_now.

singlestep-timeout covers the wait for the single step timing out
before the step is taken: the trap flag must not stay set in the
suspended target.

singlestep-inflight covers the step being taken but the exception still
being in dispatch when the wait gives up: the process must survive and
the signal must be delivered.

singlestep-unload, a MinGW program like cygload, loads the DLL
dynamically with the "register" hook set, so the DLL registers the
single-step handler at startup, as interrupt_now() does on the first
signal that needs it.  The program then unloads the DLL with
FreeLibrary(), and throws and catches a C++ exception.  The throw goes
through RaiseException(), which calls every vectored exception handler,
so a handler left in the unmapped DLL would crash the program.  The
check runs in a child process, as cygrun turns a crash status into exit
status 0.  The test skips (exit status 77) if the hook did not fire.

singlestep-other-handler covers a vectored exception handler registered
ahead of Cygwin's that consumes the single step of interrupt_now() and
resumes the thread: the signal must still be delivered to a thread that
runs only its own code.  Like the other single-step tests, it runs the
scenario in a child, so that a crash is not taken for a pass, and it
decides on the values saved right after the wait, before any call into
Cygwin.  The test skips if the step was not consumed.

The one-shot test hooks (timeout, inflight and register) are compiled
in, but they only act when CYGWIN_TESTING is set and the test names a
hook in CYGWIN_TEST_SINGLESTEP.  The child is started with CreateProcess
because fork/exec children do not see Win32-only variables and cygrun
masks STATUS_SINGLE_STEP.

Addresses: https://github.com/git-for-windows/git/issues/6595
Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 winsup/cygwin/dcrt0.cc                        |  15 +-
 winsup/cygwin/exceptions.cc                   |  60 ++++-
 winsup/cygwin/globals.cc                      |   2 +
 winsup/cygwin/local_includes/exception.h      |   1 +
 winsup/testsuite/Makefile.am                  |   6 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 .../testsuite/winsup.api/singlestep-common.h  | 246 ++++++++++++++++++
 .../winsup.api/singlestep-inflight.c          |  84 ++++++
 .../winsup.api/singlestep-other-handler.c     |  91 +++++++
 .../testsuite/winsup.api/singlestep-timeout.c | 103 ++++++++
 .../testsuite/winsup.api/singlestep-unload.cc | 188 +++++++++++++
 12 files changed, 799 insertions(+), 7 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/singlestep-common.h
 create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-unload.cc

diff --git a/winsup/cygwin/dcrt0.cc b/winsup/cygwin/dcrt0.cc
index f4c09befd..04772f92f 100644
--- a/winsup/cygwin/dcrt0.cc
+++ b/winsup/cygwin/dcrt0.cc
@@ -478,7 +478,20 @@ static void
 initial_env ()
 {
   if (GetEnvironmentVariableA ("CYGWIN_TESTING", NULL, 0))
-    _cygwin_testing = 1;
+    {
+      char hook[16] = "";
+
+      _cygwin_testing = 1;
+      /* Single-shot test hook, see singlestep_test_hook () */
+      if (GetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP", hook,
+				   sizeof hook) < sizeof hook)
+	_cygwin_test_singlestep = !strcmp (hook, "timeout") ? 1
+				  : !strcmp (hook, "inflight") ? 2
+				  : !strcmp (hook, "register") ? 3 : 0;
+#ifdef __x86_64__
+      singlestep_test_register ();
+#endif
+    }
 
 #ifdef DEBUGGING
   char buf[PATH_MAX];
diff --git a/winsup/cygwin/exceptions.cc b/winsup/cygwin/exceptions.cc
index 475dca3ca..599b9870a 100644
--- a/winsup/cygwin/exceptions.cc
+++ b/winsup/cygwin/exceptions.cc
@@ -917,6 +917,35 @@ sig_handle_tty_stop (int sig, siginfo_t *, void *)
 } /* end extern "C" */
 
 #ifdef __x86_64__
+/* TEST HOOKS for winsup.api/singlestep-timeout.c, singlestep-inflight.c and
+   singlestep-unload.cc.  They do nothing unless _cygwin_testing is set and
+   the test that spawned this process asked for one by setting
+   CYGWIN_TEST_SINGLESTEP, which initial_env() reads once into
+   _cygwin_test_singlestep.  A hook fires once.  It reports back through
+   Win32 environment variables, which the test reads with
+   GetEnvironmentVariableA().  */
+enum { SS_TEST_TIMEOUT = 1, SS_TEST_INFLIGHT = 2, SS_TEST_REGISTER = 3 };
+static volatile bool NO_COPY singlestep_test_fired;
+
+static bool
+singlestep_test_hook (int which)
+{
+  if (!_cygwin_testing || _cygwin_test_singlestep != which)
+    return false;
+  _cygwin_test_singlestep = 0;
+  singlestep_test_fired = true;
+  SetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP_HOOK", "1");
+  return true;
+}
+
+/* interrupt_now() gave up waiting for the single step. */
+static void
+singlestep_test_timed_out ()
+{
+  if (singlestep_test_fired)
+    SetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP_TIMEOUT", "1");
+}
+
 /* Number of threads with singlestep_armed set.  The handler runs for every
    exception of every thread, but it only looks at the thread's TLS while some
    step is armed, and then only if that thread's TLS is initialized: _my_tls
@@ -958,6 +987,13 @@ singlestep_handler (EXCEPTION_POINTERS *ep)
   if (!me.singlestep_armed)
     return EXCEPTION_CONTINUE_SEARCH;
 
+  /* TEST HOOK: arrive late, after interrupt_now() has given up waiting,
+     i.e. has cleared suspend_on_exception.  The bound keeps a broken hook
+     from hanging the test.  */
+  if (me.suspend_on_exception && singlestep_test_hook (SS_TEST_INFLIGHT))
+    for (int n = 0; me.suspend_on_exception && n < 5000; n++)
+      Sleep (1);
+
   /* suspend_on_exception is set while interrupt_now() waits for the step;
      if it has stopped waiting, the step is consumed here all the same. */
   bool susp = me.suspend_on_exception;
@@ -1014,10 +1050,11 @@ singlestep_continue_handler (EXCEPTION_POINTERS *ep)
 /* Both handlers are registered on the first interrupt_now() that needs them
    and kept while the DLL is loaded: a step still in flight when
    interrupt_now() gives up must find them in place.  Registered only from
-   interrupt_now(), in the signal thread, under the target's tls lock, so no
-   locking is needed; removed only by singlestep_handler_unregister() when the
-   DLL is unloaded with FreeLibrary.  NO_COPY, as a forked child does not
-   inherit the registration. */
+   interrupt_now(), in the signal thread, under the target's tls lock, or by
+   the test hook singlestep_test_register() before the signal thread is
+   started, so no locking is needed; removed only by
+   singlestep_handler_unregister() when the DLL is unloaded with FreeLibrary.
+   NO_COPY, as a forked child does not inherit the registration. */
 static PVOID NO_COPY singlestep_veh;
 static PVOID NO_COPY singlestep_vch;
 
@@ -1048,6 +1085,17 @@ singlestep_handler_unregister ()
       singlestep_vch = NULL;
     }
 }
+
+/* TEST HOOK for winsup.api/singlestep-unload.cc: register the handler as
+   interrupt_now() does on the first signal that needs it, so that the
+   test can unload the DLL with the handler in place.  Called from
+   initial_env(), before the signal thread is started.  */
+void
+singlestep_test_register ()
+{
+  if (singlestep_test_hook (SS_TEST_REGISTER))
+    register_singlestep_handler ();
+}
 #endif
 
 bool
@@ -1091,6 +1139,9 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 	  in_singlestep_handler = false;
 	  bool bool_false = false;
 	  NTSTATUS status = STATUS_SUCCESS;
+	  /* TEST HOOK: the ResumeThread below leaves the thread suspended.  */
+	  if (singlestep_test_hook (SS_TEST_TIMEOUT))
+	    SuspendThread (*this);
 	  ResumeThread (*this);
 	  while (!in_singlestep_handler && NT_SUCCESS (status))
 	    {
@@ -1131,6 +1182,7 @@ _cygtls::interrupt_now (CONTEXT *cx, siginfo_t& si, void *handler,
 		  if (SetThreadContext (*this, cx))
 		    singlestep_disarm (*this);
 		}
+	      singlestep_test_timed_out (); /* TEST HOOK */
 	      return false; /* Not interrupted */
 	    }
 	  if (!got_context)
diff --git a/winsup/cygwin/globals.cc b/winsup/cygwin/globals.cc
index d8e058f19..2b9b88d0d 100644
--- a/winsup/cygwin/globals.cc
+++ b/winsup/cygwin/globals.cc
@@ -92,6 +92,8 @@ _cygtls NO_COPY *_main_tls /* !globals.h */;
 bool NO_COPY cygwin_finished_initializing;
 
 bool NO_COPY _cygwin_testing;
+/* Single-shot test hook asked for by the test, see singlestep_test_hook () */
+int NO_COPY _cygwin_test_singlestep;
 
 char NO_COPY almost_null[1];
 
diff --git a/winsup/cygwin/local_includes/exception.h b/winsup/cygwin/local_includes/exception.h
index c7a5e14cb..ae3acd7b7 100644
--- a/winsup/cygwin/local_includes/exception.h
+++ b/winsup/cygwin/local_includes/exception.h
@@ -41,6 +41,7 @@ public:
 LONG CALLBACK myfault_altstack_handler (EXCEPTION_POINTERS *);
 #ifdef __x86_64__
 void singlestep_handler_unregister ();
+void singlestep_test_register ();
 #endif
 
 class cygwin_exception
diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index 65320a8aa..9f79517dd 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -48,6 +48,9 @@ check_PROGRAMS = \
 	winsup.api/shmtest \
 	winsup.api/sigchld \
 	winsup.api/signal-into-win32-api \
+	winsup.api/singlestep-inflight \
+	winsup.api/singlestep-other-handler \
+	winsup.api/singlestep-timeout \
 	winsup.api/systemcall \
 	winsup.api/user_malloc \
 	winsup.api/waitpid \
@@ -331,7 +334,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 
 # all tests
 TESTS = $(check_PROGRAMS) \
-	mingw/cygload
+	mingw/cygload \
+	mingw/singlestep-unload
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index bf1d5cc6b..a4947b07c 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -12,6 +12,10 @@ if [ "$1" = "./mingw/cygload" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $cygrun "$exe -v -cygwin $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/singlestep-unload" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $cygrun "$exe $windows_runtime_root/cygwin1.dll"
 else
     cygdrop $cygrun $exe
 fi
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 772e73405..01344eb66 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload
+noinst_PROGRAMS = cygrun cygload singlestep-unload
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -24,3 +24,7 @@ cygrun_SOURCES = \
 cygload_SOURCES = \
 	../winsup.api/cygload.cc
 cygload_LDFLAGS=-static -Wl,-e,cygloadCRTStartup
+
+singlestep_unload_SOURCES = \
+	../winsup.api/singlestep-unload.cc
+singlestep_unload_LDFLAGS = -static -Wl,-e,singlestep_unload_CRTStartup
diff --git a/winsup/testsuite/winsup.api/singlestep-common.h b/winsup/testsuite/winsup.api/singlestep-common.h
new file mode 100644
index 000000000..b6eebea4f
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-common.h
@@ -0,0 +1,246 @@
+/* Helpers for singlestep-timeout.c, singlestep-inflight.c and
+   singlestep-other-handler.c.
+
+   These tests exercise the single-step wait in _cygtls::interrupt_now().
+   The DLL has a one-shot test hook for each of the first two (see
+   singlestep_test_hook () in exceptions.cc); a test that needs no hook
+   passes NULL.  The hook fires only if
+   CYGWIN_TESTING and CYGWIN_TEST_SINGLESTEP are set, and the DLL reads both
+   once at startup (initial_env () in dcrt0.cc) from the Win32 environment.
+   A child made by fork () or by fork () and exec () does not get the POSIX
+   environment as its Win32 environment, so it would never see them.  So
+   the parent sets the variables in its own Win32 environment and starts the
+   child with CreateProcess, as cygrun does.  The child is a new Cygwin
+   process that reads the full Win32 environment.
+   The hook reports back through the Win32 environment variables
+   CYGWIN_TEST_SINGLESTEP_HOOK and CYGWIN_TEST_SINGLESTEP_TIMEOUT.
+
+   A failure of what these tests check can kill the process with
+   STATUS_SINGLE_STEP (0x80000004), and cygrun turns that exit code into
+   one that looks like success.  So the scenario runs in the child, and the
+   parent decides from the exit code of the child: 0 is a pass, 1 is a
+   failure that the child explained on stderr, and anything else is a
+   failure, including 0x80000004.
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details. */
+
+#include <pthread.h>
+#include <signal.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <windows.h>
+
+#define SS_DEADLINE_MS 10000
+#define SS_PARENT_DEADLINE_MS 40000
+
+static volatile int ss_ready;
+static volatile int ss_signaled;
+static volatile DWORD ss_tid;
+static volatile unsigned long long ss_spin;
+
+static void
+ss_handler (int sig)
+{
+  ss_signaled = 1;
+}
+
+/* The target of the signal: spins in user code, so that interrupt_now() has
+   an instruction to single-step.  */
+static void *
+ss_spinner (void *arg)
+{
+  ss_tid = GetCurrentThreadId ();
+  ss_ready = 1;
+  while (!ss_signaled)
+    ss_spin++;
+  return NULL;
+}
+
+static int
+ss_wait_flag (volatile int *flag)
+{
+  ULONGLONG start = GetTickCount64 ();
+
+  while (!*flag)
+    {
+      if (GetTickCount64 () - start > SS_DEADLINE_MS)
+	return 0;
+      Sleep (1);
+    }
+  return 1;
+}
+
+static int
+ss_wait_env (const char *name, char *val, DWORD size)
+{
+  ULONGLONG start = GetTickCount64 ();
+  DWORD n;
+
+  while ((n = GetEnvironmentVariableA (name, val, size)) == 0 || n >= size)
+    {
+      if (GetTickCount64 () - start > SS_DEADLINE_MS)
+	return 0;
+      Sleep (1);
+    }
+  return 1;
+}
+
+/* Start the spinner thread, with the SIGUSR1 handler installed.  */
+static int
+ss_start_target (pthread_t *t)
+{
+  struct sigaction sa;
+
+  memset (&sa, 0, sizeof sa);
+  sa.sa_handler = ss_handler;
+  if (sigaction (SIGUSR1, &sa, NULL) < 0
+      || pthread_create (t, NULL, ss_spinner, NULL) != 0
+      || !ss_wait_flag (&ss_ready))
+    return 0;
+  Sleep (100); /* let it settle into the loop */
+  return 1;
+}
+
+/* Say how the scenario ended on stderr, and exit with 0 for a pass and 1 for
+   a failure.  */
+static void
+ss_report (int ok, const char *fmt, ...)
+{
+  char msg[256], line[320];
+  va_list ap;
+
+  va_start (ap, fmt);
+  vsnprintf (msg, sizeof msg, fmt, ap);
+  va_end (ap);
+  snprintf (line, sizeof line, "RESULT %s %s", ok ? "PASS" : "FAIL", msg);
+  fputs (line, stderr);
+  exit (ok ? 0 : 1);
+}
+
+/* Wait for the attempt to end in the timeout the hook forces, and check that
+   the hook ran.  */
+static void
+ss_wait_for_timeout (void)
+{
+  char val[32], testing[32] = "", trigger[32] = "";
+  int timeout = ss_wait_env ("CYGWIN_TEST_SINGLESTEP_TIMEOUT", val,
+			     sizeof val);
+  int hook = GetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP_HOOK", NULL, 0);
+
+  if (timeout && hook)
+    {
+      fprintf (stderr, "the hook and the timeout ran\n");
+      return;
+    }
+  GetEnvironmentVariableA ("CYGWIN_TESTING", testing, sizeof testing);
+  GetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP", trigger, sizeof trigger);
+  ss_report (0, "the hook or the timeout did not run (hook %d, timeout %d,"
+	     " signal delivered %d, CYGWIN_TESTING \"%s\","
+	     " CYGWIN_TEST_SINGLESTEP \"%s\")\n",
+	     hook != 0, timeout, ss_signaled, testing, trigger);
+}
+
+typedef void (*ss_scenario_t) (void);
+
+/* Parent: run the scenario in a child that has the hook enabled (none if
+   HOOK is NULL) and decide from its exit code.  Child ("child" argument):
+   run the scenario.  The scenario reports on stderr and by its exit code
+   only.  Where there is no hook (not x86_64), or if the scenario exits with
+   77 because its precondition was not met, exit with 77, which automake
+   takes as SKIP.  */
+static int
+ss_main (int argc, char **argv, const char *name, const char *hook,
+	 ss_scenario_t scenario)
+{
+#ifndef __x86_64__
+  printf ("SKIP: %s: x86_64 only\n", name);
+  return 77;
+#else
+  char exe[MAX_PATH], cmd[MAX_PATH + 16];
+  STARTUPINFOA si;
+  PROCESS_INFORMATION pi;
+  DWORD res, code = 1;
+
+  if (argc > 1 && strcmp (argv[1], "child") == 0)
+    {
+      scenario ();
+      return 2; /* not reached: the scenario always reports */
+    }
+
+  if (!GetModuleFileNameA (NULL, exe, sizeof exe))
+    {
+      printf ("FAIL: %s: GetModuleFileName failed: %u\n", name,
+	      (unsigned) GetLastError ());
+      return 1;
+    }
+  snprintf (cmd, sizeof cmd, "\"%s\" child", exe);
+
+  memset (&si, 0, sizeof si);
+  memset (&pi, 0, sizeof pi);
+  si.cb = sizeof si;
+  si.dwFlags = STARTF_USESTDHANDLES;
+  si.hStdInput = GetStdHandle (STD_INPUT_HANDLE);
+  si.hStdOutput = GetStdHandle (STD_OUTPUT_HANDLE);
+  si.hStdError = GetStdHandle (STD_ERROR_HANDLE);
+  if (si.hStdInput)
+    SetHandleInformation (si.hStdInput, HANDLE_FLAG_INHERIT,
+			  HANDLE_FLAG_INHERIT);
+  if (si.hStdOutput)
+    SetHandleInformation (si.hStdOutput, HANDLE_FLAG_INHERIT,
+			  HANDLE_FLAG_INHERIT);
+  if (si.hStdError)
+    SetHandleInformation (si.hStdError, HANDLE_FLAG_INHERIT,
+			  HANDLE_FLAG_INHERIT);
+
+  /* The child reads these from the Win32 environment at startup.  */
+  SetEnvironmentVariableA ("CYGWIN_TESTING", "1");
+  SetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP", hook);
+  fflush (stdout);
+  fflush (stderr);
+  if (!CreateProcessA (NULL, cmd, NULL, NULL, TRUE, 0, NULL, NULL, &si, &pi))
+    {
+      printf ("FAIL: %s: CreateProcess failed: %u\n", name,
+	      (unsigned) GetLastError ());
+      return 1;
+    }
+  CloseHandle (pi.hThread);
+
+  res = WaitForSingleObject (pi.hProcess, SS_PARENT_DEADLINE_MS);
+  if (res == WAIT_TIMEOUT)
+    {
+      TerminateProcess (pi.hProcess, 1);
+      CloseHandle (pi.hProcess);
+      printf ("FAIL: %s: the child did not finish\n", name);
+      fflush (stdout);
+      return 1;
+    }
+  if (res != WAIT_OBJECT_0 || !GetExitCodeProcess (pi.hProcess, &code))
+    {
+      printf ("FAIL: %s: cannot wait for the child: %u\n", name,
+	      (unsigned) GetLastError ());
+      CloseHandle (pi.hProcess);
+      return 1;
+    }
+  CloseHandle (pi.hProcess);
+
+  if (code == 0)
+    printf ("PASS: %s: the child reported success\n", name);
+  else if (code == 77)
+    printf ("SKIP: %s: the child skipped (see above)\n", name);
+  else if (code == 1)
+    printf ("FAIL: %s: the child reported a failure (see above)\n", name);
+  else if (code == 0x80000004)
+    printf ("FAIL: %s: the child died with STATUS_SINGLE_STEP\n", name);
+  else
+    printf ("FAIL: %s: the child exited with code 0x%x\n", name,
+	    (unsigned) code);
+  fflush (stdout);
+  return code == 77 ? 77 : code != 0;
+#endif
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-inflight.c b/winsup/testsuite/winsup.api/singlestep-inflight.c
new file mode 100644
index 000000000..08da518b2
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-inflight.c
@@ -0,0 +1,84 @@
+/* Check that a signal survives a single step that is already in flight when
+   interrupt_now() stops waiting for it.
+
+   interrupt_now() sets TF in the context of the target, resumes it and waits
+   10 ms for the exception handler to report the step.  The test hook (see
+   singlestep-common.h) delays the handler, which runs in the target thread
+   only after the step was taken and its exception is in dispatch, so the
+   wait times out with the exception in flight.  Without a handler to
+   consume the step the process dies with STATUS_SINGLE_STEP; with one, the
+   thread goes on and the signal is delivered later.
+
+   This test checks, in this order:
+   - the hook ran and interrupt_now() timed out (else the scenario did not
+     happen and a pass would mean nothing),
+   - the signal arrives within a deadline,
+   - the target thread survives (a TF left set in its context, or a handler
+     that did not consume the step, would kill the process),
+   - a second signal, without any hook, is delivered as well, so no state
+     of the first attempt is left behind (an armed step would keep
+     interrupt_now() from ever interrupting the thread again).
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details. */
+
+#include "singlestep-common.h"
+
+/* Wait for the signal handler to run.  The signal thread retries a signal
+   it could not deliver yet, so how long setup_handler () retries does not
+   matter to this test; polling with usleep (), a Cygwin call, only gives
+   it time.  */
+static int
+wait_signaled (void)
+{
+  ULONGLONG start = GetTickCount64 ();
+
+  while (!ss_signaled)
+    {
+      if (GetTickCount64 () - start > SS_DEADLINE_MS)
+	return 0;
+      usleep (1000);
+    }
+  return 1;
+}
+
+static void
+scenario (void)
+{
+  pthread_t t;
+
+  if (!ss_start_target (&t))
+    ss_report (0, "cannot start the target thread\n");
+
+  pthread_kill (t, SIGUSR1);
+
+  /* The hook ran, and interrupt_now() gave up with the step in flight.  */
+  ss_wait_for_timeout ();
+
+  if (!wait_signaled ())
+    ss_report (0, "the signal was not delivered after the late step\n");
+  /* The spinner leaves its loop only after the signal handler ran; if the
+     step had not been consumed, the process would be gone by now.  */
+  pthread_join (t, NULL);
+
+  /* Nothing of the first attempt may be left behind.  */
+  ss_signaled = 0;
+  ss_ready = 0;
+  if (!ss_start_target (&t))
+    ss_report (0, "cannot start the second target thread\n");
+  pthread_kill (t, SIGUSR1);
+  if (!wait_signaled ())
+    ss_report (0, "the second signal was not delivered\n");
+  pthread_join (t, NULL);
+
+  ss_report (1, "survived the late single step, both signals"
+	     " delivered\n");
+}
+
+int
+main (int argc, char **argv)
+{
+  return ss_main (argc, argv, "singlestep-inflight", "inflight", scenario);
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-other-handler.c b/winsup/testsuite/winsup.api/singlestep-other-handler.c
new file mode 100644
index 000000000..1bfc8f863
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-other-handler.c
@@ -0,0 +1,91 @@
+/* Check that a signal is still delivered to a thread that runs only its own
+   code when another vectored exception handler consumes the single step of
+   interrupt_now().
+
+   interrupt_now() sets TF in the context of the target, resumes it and waits
+   for the single step to be reported by Cygwin's own vectored exception
+   handler.  A vectored exception handler registered ahead of Cygwin's (first
+   argument 1 of AddVectoredExceptionHandler) sees the exception first.  Here
+   it clears TF in the context and resumes the thread with
+   EXCEPTION_CONTINUE_EXECUTION, so Cygwin's handler never sees the step.  The
+   target keeps running, so the single step must not stay armed: the signal
+   must still be delivered, although the target never enters the Cygwin DLL or
+   any other DLL.
+
+   The scenario runs in a child, like the other single-step tests (see
+   singlestep-common.h), so that a crash of the child is not taken for a
+   pass.  No hook is needed.  The result is decided on values saved right
+   after the wait, before any call into Cygwin, where a pending signal could
+   arrive.
+
+   The test skips (exit status 77) if the other handler did not consume a
+   single step, and on targets other than x86_64.
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details. */
+
+#include "singlestep-common.h"
+
+#define TRAP_FLAG 0x100
+
+static volatile LONG eaten;
+
+/* Registered ahead of Cygwin's handler: consumes the first single step of
+   the target.  */
+static LONG CALLBACK
+eater (EXCEPTION_POINTERS *ep)
+{
+  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP
+      && ss_tid != 0
+      && GetCurrentThreadId () == ss_tid
+      && eaten == 0)
+    {
+      ep->ContextRecord->EFlags &= ~TRAP_FLAG;
+      eaten++;
+      return EXCEPTION_CONTINUE_EXECUTION;
+    }
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+static void
+scenario (void)
+{
+  pthread_t t;
+  int delivered;
+  LONG ate;
+
+  if (!AddVectoredExceptionHandler (1, eater))
+    ss_report (0, "AddVectoredExceptionHandler failed: %u\n",
+	       (unsigned) GetLastError ());
+  if (!ss_start_target (&t))
+    ss_report (0, "cannot start the target thread\n");
+
+  pthread_kill (t, SIGUSR1);
+
+  /* The target only spins in its own code, and the wait uses Sleep (), so
+     nothing calls into Cygwin until both values are saved.  */
+  delivered = ss_wait_flag (&ss_signaled);
+  ate = eaten;
+
+  if (ate == 0)
+    {
+      fprintf (stderr, "SKIP: the single step was not consumed by the other"
+	       " handler\n");
+      exit (77);
+    }
+  if (!delivered)
+    /* The spinner never stops, so do not join it.  */
+    ss_report (0, "the signal was not delivered after another handler"
+	       " consumed the single step\n");
+  pthread_join (t, NULL);
+  ss_report (1, "the signal was delivered after another handler consumed"
+	     " the single step\n");
+}
+
+int
+main (int argc, char **argv)
+{
+  return ss_main (argc, argv, "singlestep-other-handler", NULL, scenario);
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-timeout.c b/winsup/testsuite/winsup.api/singlestep-timeout.c
new file mode 100644
index 000000000..4764d3514
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-timeout.c
@@ -0,0 +1,103 @@
+/* Check that a signal whose single-step wait times out because the target
+   has not stepped yet does not leave the trap flag set in the target.
+
+   interrupt_now() sets TF in the context of the target, resumes it and waits
+   10 ms for the step.  The test hook (see singlestep-common.h) adds one
+   suspension, so that the resume leaves the target suspended and the wait
+   times out.  The target is still suspended afterwards: if TF is still set in
+   its context, its next instruction raises STATUS_SINGLE_STEP with nothing
+   left to handle it.
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details. */
+
+#include "singlestep-common.h"
+
+#define TRAP_FLAG 0x100
+
+static void
+scenario (void)
+{
+  pthread_t t;
+  HANDLE h;
+  CONTEXT ctx;
+  DWORD prev;
+  int tf = 0, resumes = 2, ok = 1;
+  char why[160] = "";
+
+  if (!ss_start_target (&t))
+    ss_report (0, "cannot start the target thread\n");
+  h = OpenThread (THREAD_ALL_ACCESS, FALSE, ss_tid);
+  if (!h)
+    ss_report (0, "OpenThread failed: %u\n", (unsigned) GetLastError ());
+
+  pthread_kill (t, SIGUSR1);
+
+  /* The hook fired and interrupt_now() timed out.  That is the only attempt
+     to step the target: setup_handler()'s retries find the target still
+     suspended by the hook and just leave the signal pending, so nothing
+     touches the target's context after the timeout was reported (the DLL
+     reports it after it has done its own cleanup).  Let the signal thread
+     finish its Resume/Suspend pairs on the target before looking.  */
+  ss_wait_for_timeout ();
+  Sleep (50);
+
+  /* Take our own suspension, to look at a target that stays put.  The hook's
+     one is still on it, and the signal thread may hold a transient one while
+     it retries, so only "not 0" is meaningful.  */
+  prev = SuspendThread (h);
+  if (prev == (DWORD) -1)
+    ss_report (0, "SuspendThread failed: %u\n",
+	       (unsigned) GetLastError ());
+  if (prev == 0)
+    {
+      ok = 0;
+      resumes = 1; /* only ours to give back */
+      snprintf (why, sizeof why, "the target was not left suspended\n");
+    }
+  ctx.ContextFlags = CONTEXT_CONTROL;
+  if (!GetThreadContext (h, &ctx))
+    {
+      /* Cannot look, and cannot clear TF if it is set: give back what we
+	 can and let the signal below decide whether the target survives.  */
+      ok = 0;
+      snprintf (why, sizeof why, "GetThreadContext failed: %u\n",
+		(unsigned) GetLastError ());
+    }
+  else
+    {
+      tf = (ctx.EFlags & TRAP_FLAG) != 0;
+      fprintf (stderr, "target EFlags 0x%x, TF %s\n", (unsigned) ctx.EFlags,
+	       tf ? "set" : "clear");
+      if (tf)
+	{
+	  ok = 0;
+	  snprintf (why, sizeof why,
+		    "TF is still set in the target after the timeout\n");
+	  /* So that it does not die when resumed.  */
+	  ctx.EFlags &= ~TRAP_FLAG;
+	  if (!SetThreadContext (h, &ctx))
+	    ss_report (0, "TF is set in the target, and clearing it failed:"
+		       " %u\n", (unsigned) GetLastError ());
+	}
+    }
+  /* Balance the suspensions: ours and the hook's.  */
+  while (resumes-- > 0)
+    ResumeThread (h);
+  CloseHandle (h);
+
+  if (!ss_wait_flag (&ss_signaled))
+    ss_report (0, "%sthe signal was not delivered\n", why);
+  pthread_join (t, NULL);
+  if (!ok)
+    ss_report (0, "%s", why);
+  ss_report (1, "TF is not left set in the target, signal delivered\n");
+}
+
+int
+main (int argc, char **argv)
+{
+  return ss_main (argc, argv, "singlestep-timeout", "timeout", scenario);
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-unload.cc b/winsup/testsuite/winsup.api/singlestep-unload.cc
new file mode 100644
index 000000000..d2604eac1
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-unload.cc
@@ -0,0 +1,188 @@
+/* singlestep-unload.cc
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details.
+
+   Check that a program which loads the Cygwin DLL dynamically, gets the
+   single-step vectored exception handler registered and then unloads the DLL
+   with FreeLibrary can still handle an exception of its own.
+
+   The first time a signal reaches a thread that is running its own code,
+   _cygtls::interrupt_now() single-steps the thread and registers the
+   vectored exception handler of the DLL.  That handler must be removed when
+   the DLL is unloaded.  If it is not, it keeps pointing into unmapped memory,
+   and the next exception raised in the process crashes it.
+
+   The test registers the handler through the "register" test hook
+   (CYGWIN_TESTING=1, CYGWIN_TEST_SINGLESTEP=register), as interrupt_now()
+   would, so it does not rely on a signal being delivered in a process that
+   loads the DLL dynamically.
+
+   This program is built with MinGW and loads the DLL by itself, like cygload.
+   The DLL path is its only argument.  It runs the test in a child process
+   because cygrun turns a crash status such as 0xC0000005 into exit code 0,
+   which automake counts as a pass.  The parent process never loads the DLL.
+   It reads the real exit code of the child and passes it on.
+
+   The test skips (exit code 77) when the hook did not fire, because then the
+   handler was never registered and a clean exit means nothing. */
+
+#include <windows.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef void (*init_fn) (void);
+
+#define SKIP 77
+
+/* Cygwin puts its TLS at the top of the stack of the thread that loads the
+   DLL, and needs __CYGTLS_PADSIZE__ (12800) bytes there.  Reserve more than
+   that before the CRT startup code runs, so that the TLS does not overwrite
+   what the CRT keeps at the top of the stack.  The CRT calls exit() after
+   main(), so this function never returns and the bytes the TLS overwrites
+   are not needed again: nothing is backed up or restored.  */
+extern "C" int mainCRTStartup ();
+
+extern "C" int __stdcall
+singlestep_unload_CRTStartup ()
+{
+  volatile char padding[32768];
+
+  padding[0] = 0;
+  int ret = mainCRTStartup ();
+  padding[sizeof padding - 1] = 0;	/* keep the array alive */
+  return ret;
+}
+
+static void __attribute__ ((noinline))
+do_throw ()
+{
+  throw 1;
+}
+
+static int
+child (const char *dll)
+{
+  SetEnvironmentVariableA ("CYGWIN_TESTING", "1");
+  SetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP", "register");
+
+  HMODULE h = LoadLibraryA (dll);
+  if (!h)
+    {
+      fprintf (stderr, "LoadLibrary (%s) failed: %lu\n", dll, GetLastError ());
+      return 2;
+    }
+
+  init_fn dll_init = reinterpret_cast<init_fn>
+    (reinterpret_cast<void *> (GetProcAddress (h, "cygwin_dll_init")));
+  if (!dll_init)
+    {
+      fprintf (stderr, "cannot find cygwin_dll_init\n");
+      return 2;
+    }
+
+  dll_init ();
+
+  char fired[8] = "";
+  if (!GetEnvironmentVariableA ("CYGWIN_TEST_SINGLESTEP_HOOK", fired,
+				sizeof fired)
+      || strcmp (fired, "1") != 0)
+    {
+      fprintf (stderr, "the register hook did not fire\n");
+      return SKIP;
+    }
+
+  /* Let the threads of the DLL go back to their kernel waits before its code
+     is unmapped.  */
+  Sleep (200);
+
+  if (!FreeLibrary (h))
+    {
+      fprintf (stderr, "FreeLibrary failed: %lu\n", GetLastError ());
+      return 3;
+    }
+
+  const char *base = strrchr (dll, '/');
+  const char *bs = strrchr (dll, '\\');
+  if (bs && (!base || bs > base))
+    base = bs;
+  base = base ? base + 1 : dll;
+  if (GetModuleHandleA (base))
+    {
+      fprintf (stderr, "DLL still loaded after FreeLibrary\n");
+      return 3;
+    }
+
+  /* On x86_64 a C++ throw is dispatched through RaiseException(), so every
+     registered vectored exception handler is called first, and the exception
+     is then resolved by unwinding.  A handler left behind by the DLL would
+     crash here.  The exception must not be resumed with
+     EXCEPTION_CONTINUE_EXECUTION: the DLL also registers a vectored continue
+     handler at startup, and that one is a separate issue.  */
+  try
+    {
+      do_throw ();
+    }
+  catch (int)
+    {
+    }
+
+  exit (0);
+}
+
+static int
+parent (const char *dll)
+{
+  char exe[MAX_PATH];
+  char cmd[2 * MAX_PATH + 32];
+
+  if (!GetModuleFileNameA (NULL, exe, sizeof exe))
+    {
+      fprintf (stderr, "GetModuleFileName failed: %lu\n", GetLastError ());
+      return 1;
+    }
+  snprintf (cmd, sizeof cmd, "\"%s\" child \"%s\"", exe, dll);
+
+  STARTUPINFOA si;
+  PROCESS_INFORMATION pi;
+  memset (&si, 0, sizeof si);
+  si.cb = sizeof si;
+  if (!CreateProcessA (exe, cmd, NULL, NULL, TRUE, 0, NULL, NULL, &si, &pi))
+    {
+      fprintf (stderr, "CreateProcess failed: %lu\n", GetLastError ());
+      return 1;
+    }
+
+  if (WaitForSingleObject (pi.hProcess, 50000) != WAIT_OBJECT_0)
+    {
+      fprintf (stderr, "child did not finish within 50 seconds\n");
+      TerminateProcess (pi.hProcess, 1);
+      return 1;
+    }
+
+  DWORD ec = 1;
+  GetExitCodeProcess (pi.hProcess, &ec);
+  CloseHandle (pi.hProcess);
+  CloseHandle (pi.hThread);
+
+  if (ec == 0)
+    return 0;
+  if (ec == SKIP)
+    {
+      fprintf (stderr, "SKIP: precondition not reached (see child message)\n");
+      return SKIP;
+    }
+  fprintf (stderr, "FAIL: child exit code 0x%lx\n", (unsigned long) ec);
+  return 1;
+}
+
+int
+main (int argc, char **argv)
+{
+  if (argc >= 3 && strcmp (argv[1], "child") == 0)
+    return child (argv[2]);
+  return parent (argc >= 2 ? argv[1] : "cygwin1.dll");
+}
-- 
cygwingitgadget
