Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 35D2940B2DC5
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:01:07 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 35D2940B2DC5
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 35D2940B2DC5
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527667; cv=none;
	b=KzjE+3CzYkOM/k79+F8HCVqMJAgHWPv6/O+B2XVwUtL0CGnJhFfm62JT54ASnDBOsAevAd8AN4zrLMwod9eEiVROMmgdaToYSQm1FYf7E7kRQQEDSaFgaPYtzZIhz4e6NHRXFXcqzAWWi9VXHUAv7Sd0f/JTQKNT3uhdl82pKyM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527667; c=relaxed/simple;
	bh=EUM/GmpVXFWoyS5NsgR1nlzTxxQq5j6NwO7w2N+7en0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=NVqUXptuMiW6gtHOglgBnPEEt+dGhw+g05uB6xd4fwJV40Q5btX7atzEyYtkAheZW78ruBnwhCD4Jw06JEIiLKTp0bmmtkSyQMeVU/1J7jm1vZIKjnFTrIvo1SxYjeNDt8J8ZRtEllxO2YCjgUvg2FgqDetc1ry7MlerJp5PvEc=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YlpBlF3z
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 35D2940B2DC5
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=YlpBlF3z
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070105525.JCPZ.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:01:05 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 9/9] Cygwin: testsuite: Add unload-continue
Date: Tue, 29 Dec 2026 15:50:55 +0900
Message-ID: <20261229065956.36173-10-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527665;
 bh=4osfPYH5yqTkvdB74tfuPXkn+k58TyS3bosYS2ihIws=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=YlpBlF3z4DYNRVK2aecabsNuyhD9R/RoowNxnLQ45FVsHrbn1p+crjrxMcI5Lg4HfC/oExTQ
 rX7yUz/2FXFOLR6cu9zFJ5ZN5K/OzdrIPLm5XG7QNMz48lN/6SwmDcOJgsmrRteWorGISYmwvl
 AT5NGXkWrPdYuX3ud6eSpPjvJEhbzX9roqMaE9nWFW1my/ljAODfSoiqNTvyWTTUR7k+zu8gjr
 8+Hnkbx+u1sVQwXFPgLcph80c2sN3dun5x2h2qDsNaYPl1KCOuYpPuGMqnMTttNLeEZDGypc4l
 EhGRDWIAsExZ2Z6oBAuQzWzZ631f6IevpCNvlupyk34aUNSA==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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
Reviewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/testsuite/Makefile.am              |   3 +-
 winsup/testsuite/cygrun.sh                |   4 +
 winsup/testsuite/mingw/Makefile.am        |   6 +-
 winsup/testsuite/mingw/unload-continue.cc | 181 ++++++++++++++++++++++
 4 files changed, 192 insertions(+), 2 deletions(-)
 create mode 100644 winsup/testsuite/mingw/unload-continue.cc

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index 4a0fe6149..73a713c0e 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -347,7 +347,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 TESTS = $(check_PROGRAMS) \
 	mingw/cygload \
 	mingw/singlestep-unload \
-	mingw/dynload-signal
+	mingw/dynload-signal \
+	mingw/unload-continue
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index c17c89f45..4601d937b 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -17,6 +17,10 @@ then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe -cygwin $windows_runtime_root/cygwin1.dll"
 elif [ "$1" = "./mingw/dynload-signal" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $mingwtestdir/cygrun "$exe $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/unload-continue" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe $windows_runtime_root/cygwin1.dll"
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 8ca868919..600ab74db 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload winchild pty-native-input singlestep-unload dynload-signal
+noinst_PROGRAMS = cygrun cygload winchild pty-native-input singlestep-unload dynload-signal unload-continue
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -40,3 +40,7 @@ singlestep_unload_LDFLAGS = -static -Wl,-e,singlestep_unload_CRTStartup -Wl,--di
 dynload_signal_SOURCES = \
 	dynload-signal.cc
 dynload_signal_LDFLAGS = -static -Wl,-e,dynload_signal_CRTStartup -Wl,--disable-high-entropy-va
+
+unload_continue_SOURCES = \
+	unload-continue.cc
+unload_continue_LDFLAGS = -static -Wl,-e,unload_continue_CRTStartup -Wl,--disable-high-entropy-va
diff --git a/winsup/testsuite/mingw/unload-continue.cc b/winsup/testsuite/mingw/unload-continue.cc
new file mode 100644
index 000000000..0d2df6694
--- /dev/null
+++ b/winsup/testsuite/mingw/unload-continue.cc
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
2.51.0

