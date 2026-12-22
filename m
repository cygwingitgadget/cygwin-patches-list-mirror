Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qt1-x832.google.com (mail-qt1-x832.google.com [IPv6:2607:f8b0:4864:20::832])
	by sourceware.org (Postfix) with ESMTPS id 15DF24BA2E15
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:38 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 15DF24BA2E15
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 15DF24BA2E15
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::832
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972218; cv=none;
	b=fMfSOfJy+plGqndX8wscCR8xybaBX4ABn+7O0I/iApa5/rtwp0vWEvovCaKzFejhQkm9sCJAV2i22QGNaILjJ1AXchxa0Y69yBiOkjommxOq416WG6W89nDs0lWdMF9effMY1DG7lVHlomVysn4KAvWTg/TvgF65f6BvEjG9sD8=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972218; c=relaxed/simple;
	bh=evDkkhv3lUUPUephwKQdlSZAemA+dQUBCUm3s1qUwSg=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=kUI9zF/vGBmbjuN303UizJDYKN+LcEldvqDVMt987cI4j3uHGLXpLrn5RJW9l1hBmXaGVojbaWgqnrsSk+2wg+1NPbBFXpHeXY3qxWm/TJxvvxFQ3EK+vkqG3RiTvTiPCcIRZzTy9/TgwJE9gxg7s4NxaHUOM8mDHpMPa3+mi9o=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cteEfO1q
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 15DF24BA2E15
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cteEfO1q
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-55fd7f75ff2so11903711cf.2
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972217; x=1798577017; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rqf5GjJOkotfM6E/jOHKeYUWVNfhJ1dYomalHjShyAA=;
        b=cteEfO1qNyeq5APv88eA+650XHj9vdPoonWLO7mIRLyrmMSXxZsD8WQ8R3lnaBAQqc
         BkI99Ul5DJNOkn27D5YvjPVQxny/gtVRiNoJQ8qQwxaw6nqxe++2fMtIBSyqEbO/nO7F
         7A3rvhP9PgEjXxzmimHm84Xl0XggtYrSkWNmzT4g56URW92uJMAZApNo98rSIKS5hHff
         9BlQbyxxPOg8sYRfEqCyGrEeKUajnbznkLfTnDbPLS3bZzD0jCmzm15y+AfTCyX/f5ng
         r+381T9ubarz0NlWzM9u13zItM/K98u67zazhvOEh5o/7DL3EVD5KjAA/YV0RETB7G/r
         q0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972217; x=1798577017;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqf5GjJOkotfM6E/jOHKeYUWVNfhJ1dYomalHjShyAA=;
        b=hKrfaAvKeuomj+AeZF+uNST0btr8U0Mo2VbCJAf7lFbrX8RFBLf+SeM4cLkYnyapIi
         3ASODdN7b5HfyHhT2umygG1Vl/+bET2oUIon9uZlBwLwohQxXPlm+nOaEthXntlGGctL
         2CeUEQSFEtQ35+fLdF5f40X038AUVl1XeDPx/4BdRi4iO6hcsmS5/bOrTWPA5qtB+plM
         v/RwmWz5URX8Ts8GKj2unZwOZ1Lvj58vOI/+7aa85Uvzv3uivu8LGnMRJfoNj02onYmC
         bRysEsMGl+oS4hYNbi1oc6qFPW1heHnYRABUL37LdN1bJgSXNZj4ZXKJKm5o7gxdTMA8
         oRHQ==
X-Gm-Message-State: AB4q+uHFaDwb/BQZq0pTV/i5VAuKFUtOEHVCxUpg6IL+NIg/rR6wuTXL
	cw/Itx5OTNXz15oCaAndW23UKXANTiIgrASSwWN/hZKFD80sSz+fceAATL7LVg==
X-Gm-Gg: AZFdTZezxMoLFGL+yobplES+Xf2L3CTVvZssa/+IUUWeSZMago0novuk+kjHagV9Pll
	SFxB21JORVXMmNS0rcCCH6mR8WMytdNjVvskWsbQpJ2h0skEp99WU7c8dca9hxtzxDwIHwBaWaS
	4M2AGsoSBBOETseTy/KE/tTqjQGR8jkB3519PEFU93jIrkTeRlq5tKxnyktWHusCwT4VKOpFSVq
	R7+XJOdWHiKbIdxU5boxZ4By2OwQAx3tjnTkfLVMaLNwBFZGQNdc1wfrpVRiDVXfant6+9MXGjr
	IfGi6a2+DyuVPRfa81ArzgBLFox0fIo22awmlbbMaRm3bj15nJd/96tZr+JBfw1yGGs0oa8oiT7
	MEU3QQNV9Pc1+RwQbgctON+JEFNm2bhb1gHvoWNQtPdKfag3cN3U9hvBjpGCF5gmvh54Mda3rJz
	ZLUUWcbX1t9fTbR4IFeEqh7N22c3WkyyIbJ5uRnl5UHNMQC1DV/UOlEUuTfAQ8oLNXs+IvB3ym4
	jvrrhyaGY6loORxi9MOpGi98O3jMyRn/4z8nbdFJmNuCe5g+LgNTrlTMkwrU4QHQVE6uTsWaPnY
	pPxrYsj9eWwWMzkoxCWuvmh8M4QqDunICVBCk4vEXuy8mQS28lAL8os=
X-Received: by 2002:ac8:5fca:0:b0:560:6dba:453d with SMTP id d75a77b69052e-5608f3be0d6mr58354651cf.5.1797972217325;
        Tue, 22 Dec 2026 12:43:37 -0800 (PST)
Received: from [127.0.0.1] ([145.132.102.55])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm100149741cf.6.2026.12.22.12.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:36 -0800 (PST)
Message-Id: <a8142b44cde68d865b5c8d47d9ee51307b946b58.1797972213.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.25.cygwin.1797972213.gitgitgadget@gmail.com>
References: <pull.25.cygwin.1797972213.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:33 +0000
Subject: [PATCH 2/2] Cygwin: testsuite: Add unload-continue
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.3 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

unload-continue, a MinGW program like cygload, loads the DLL
dynamically, unloads it with FreeLibrary() and then raises an exception
that its own vectored exception handler resumes with
EXCEPTION_CONTINUE_EXECUTION.  Windows then calls every vectored
continue handler, so one left in the unmapped DLL would crash the
program.  The check runs in a child process, as cygrun turns a crash
status into exit status 0.

Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
---
 winsup/testsuite/Makefile.am                  |   3 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 .../testsuite/winsup.api/unload-continue.cc   | 181 ++++++++++++++++++
 4 files changed, 192 insertions(+), 2 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/unload-continue.cc

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index e22213fdc..cc2caf1e6 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -339,7 +339,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 
 # all tests
 TESTS = $(check_PROGRAMS) \
-	mingw/cygload
+	mingw/cygload \
+	mingw/unload-continue
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index 331a5aecb..603ebc46c 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -12,6 +12,10 @@ if [ "$1" = "./mingw/cygload" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe -v -cygwin $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/unload-continue" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $mingwtestdir/cygrun "$exe $windows_runtime_root/cygwin1.dll"
 else
     # Executables beside their private DLL need no extra testing namespace.
     case "$exe" in
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 1f14a0240..c2fb0ba18 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload winchild pty-native-input
+noinst_PROGRAMS = cygrun cygload unload-continue winchild pty-native-input
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -25,6 +25,10 @@ cygload_SOURCES = \
 	../winsup.api/cygload.cc
 cygload_LDFLAGS=-static -Wl,-e,cygloadCRTStartup -Wl,--disable-high-entropy-va
 
+unload_continue_SOURCES = \
+	../winsup.api/unload-continue.cc
+unload_continue_LDFLAGS = -static -Wl,-e,unload_continue_CRTStartup -Wl,--disable-high-entropy-va
+
 winchild_SOURCES = \
 	../winsup.api/posix_spawn/winchild.c
 winchild_LDFLAGS=-municode
diff --git a/winsup/testsuite/winsup.api/unload-continue.cc b/winsup/testsuite/winsup.api/unload-continue.cc
new file mode 100644
index 000000000..0d2df6694
--- /dev/null
+++ b/winsup/testsuite/winsup.api/unload-continue.cc
@@ -0,0 +1,181 @@
+/* unload-continue.cc
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details.
+
+   Check that a program which loads the Cygwin DLL dynamically and unloads it
+   with FreeLibrary can still resume an exception of its own.
+
+   The DLL registers a vectored continue handler when it is attached, and
+   that handler must be removed when the DLL is unloaded.  If it is not, it
+   keeps pointing into unmapped memory.  Windows calls the
+   vectored continue handlers when an exception is resumed with
+   EXCEPTION_CONTINUE_EXECUTION, so the first exception the program resumes
+   after FreeLibrary crashes it.
+
+   A resumed exception is used on purpose.  An exception that is resolved by
+   unwinding, such as a C++ throw, never calls the continue handlers, and
+   would not show the problem.
+
+   This program is built with MinGW and loads the DLL by itself, like cygload.
+   The DLL path is its only argument.  It runs the test in a child process
+   because cygrun turns a crash status such as 0xC0000005 into exit code 0,
+   which automake counts as a pass.  The parent process never loads the DLL.
+   It reads the real exit code of the child and passes it on.
+
+   There is no skip case: the continue handler is registered unconditionally
+   when the DLL is attached.  */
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
+/* A private customer exception code, with the severity bits set.  */
+#define TEST_EXCEPTION 0xE0000001UL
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
+unload_continue_CRTStartup ()
+{
+  volatile char padding[32768];
+
+  padding[0] = 0;
+  int ret = mainCRTStartup ();
+  padding[sizeof padding - 1] = 0;	/* keep the array alive */
+  return ret;
+}
+
+static LONG WINAPI
+test_handler (PEXCEPTION_POINTERS ep)
+{
+  if (ep->ExceptionRecord->ExceptionCode == TEST_EXCEPTION)
+    return EXCEPTION_CONTINUE_EXECUTION;
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+static int
+child (const char *dll)
+{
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
+  /* Initialize Cygwin for this thread.  */
+  dll_init ();
+
+  /* If the signal thread of the DLL was started, let it go back to its
+     kernel wait before its code is unmapped.  */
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
+  PVOID veh = AddVectoredExceptionHandler (1, test_handler);
+  if (!veh)
+    {
+      fprintf (stderr, "AddVectoredExceptionHandler failed: %lu\n",
+	       GetLastError ());
+      return 4;
+    }
+
+  /* The handler resumes this exception, so Windows then calls every
+     registered vectored continue handler.  One left behind by the DLL
+     crashes the process here.  Without it, RaiseException returns.  */
+  RaiseException (TEST_EXCEPTION, 0, 0, NULL);
+
+  RemoveVectoredExceptionHandler (veh);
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
+  if (WaitForSingleObject (pi.hProcess, 30000) != WAIT_OBJECT_0)
+    {
+      fprintf (stderr, "child did not finish within 30 seconds\n");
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
