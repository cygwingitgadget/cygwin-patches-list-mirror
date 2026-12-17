Return-Path: <SRS0=aVDB=KE=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.117])
	by sourceware.org (Postfix) with ESMTPS id E6AAA4BA2E20
	for <cygwin-patches@cygwin.com>; Thu, 17 Dec 2026 13:49:32 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org E6AAA4BA2E20
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org E6AAA4BA2E20
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.117
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797515373; cv=none;
	b=Rnz7NzSRzYa+m1kG+5p4xrIQLXJ4glWI7h/7i5ItuzrhKZqktLWcYsoHLoeK40LliuRMFmHehZVrICrXzK6w72juRHxYQoW+WK98ePvb2hN8crt6sE6dyH5kmhNkBPS9zjXPzdn2U/8KXkUa1tDwTSyWrlcIYzTeEwgzPCIUxvU=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797515373; c=relaxed/simple;
	bh=08xSW4iGOEWO9YPwPfl9SXiCjo+Tl/9jhL+ZV75Qmb0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=l5rrCcXaFKCn7X25IcfF3F+BioF7mCpuoP2WzUsWW+xm04FRMSStZXbPkyPlcKlkxFKH5bU97W5QtmPSpk2w4U/gDV2pZWg7D/gu0vB6KdiqQoV5ukUetc0SbCw9NtGFzttHvWTkHllPGCUG+sqA4eN8E6lVlIU9RUtnOl0s0Mk=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=p4u/PhkY
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org E6AAA4BA2E20
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=p4u/PhkY
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261217134931094.KHDJ.102121.HP-Z230@nifty.com>;
          Thu, 17 Dec 2026 22:49:31 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
	Federico Elia <federico.elia.majo@gmail.com>,
	Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: [PATCH 2/2] Cygwin: testsuite: Test the single-step handling in interrupt_now
Date: Thu, 17 Dec 2026 22:48:46 +0900
Message-ID: <20261217134902.147-3-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261217134902.147-1-takashi.yano@nifty.ne.jp>
References: <20261217134902.147-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797515371;
 bh=NRE8Y3d6A8MVKkVVMB+mGq50EqrCaxaXTuROutiRpEY=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=p4u/PhkYntR0CZMNLIXdlyYZ8TzXsN0RlaHTmtKl4gx/FP3JFc+yO4Kt0/MjUf/oYe6fJzNg
 rABHw+HsepNpjgqYak/WnGXTXnTlEiu67c9fq8vpERH+lnmrUGdTLm6hp/BVK0Z79AxvFiYrMW
 m3n7HbteNPNvSS51rB3DdX+/i2ZkjhjjagdBBXggBpqR081kNE7eCNq50+7t/01oz4W1+/4YeB
 lOYc54iukuriqjvfZR5+WjfSkNS0QGh52LwSqMs9wkB6yi2aX71A7X6F4M54BWQHvaDDg0TN8s
 Sa9/dorJT8Lv15U+biUAZsmJSmUHDcX8aAnx92ylHlJ4mMtw==
X-Spam-Status: No, score=-10.8 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Add four tests which exercise the x86_64 single-step handling in
interrupt_now() without any DLL test hooks.  They use only Win32 thread
and exception APIs.

New test winsup.api/singlestep-inflight installs a VEH ahead of Cygwin's
that sleeps 100 ms on STATUS_SINGLE_STEP and then returns
EXCEPTION_CONTINUE_SEARCH.  Without a permanent VEH, interrupt_now()
times out, removes its temporary VEH, and the child dies with
STATUS_SINGLE_STEP once the sleeping handler returns.

New test winsup.api/singlestep-other-handler installs a VEH ahead of
Cygwin's that consumes the single step by clearing TF and returning
EXCEPTION_CONTINUE_EXECUTION.  The signal must still be delivered to a
target thread that stays in user code; Cygwin's vectored continue
handler completes the delivery armed by interrupt_now().

New test winsup.api/singlestep-timeout suspends a target thread while
TF set by interrupt_now() is in its context, keeps it suspended past
the 10 ms timeout, and then resumes it at TIME_CRITICAL.  Without the
fix, the pending single step runs after the temporary VEH was removed
and the child dies with STATUS_SINGLE_STEP; with the fix, the permanent
VEH consumes the step and the signal is delivered.

New test mingw/singlestep-unload dynamically loads and initializes
cygwin1.dll from a MinGW child, triggers a real signal delivery, unloads
the DLL with FreeLibrary() and then raises a C++ exception.  Raising the
exception goes through the process-wide vectored exception handler list;
if Cygwin's permanently registered handler was not removed on DLL
detach, the child crashes with an access violation.

The tests run the scenario in a child process so the parent can report
a crash through the real wait status.  Each prints PASS, FAIL or SKIP
and exits 0, 1 or 77; a SKIP is returned only when the test's own VEH
did not observe the single step or the target could not be caught with
TF set, so the scenario was not exercised on that DLL.

Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Co-authored-by: Federico Elia <federico.elia.majo@gmail.com>
Co-authored-by: Johannes Schindelin <johannes.schindelin@gmx.de>
Reviewed-by:

---
 winsup/testsuite/Makefile.am                  |   6 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 winsup/testsuite/mingw/singlestep-unload.cc   | 243 ++++++++++++++++++
 .../winsup.api/singlestep-inflight.c          | 148 +++++++++++
 .../winsup.api/singlestep-other-handler.c     | 148 +++++++++++
 .../testsuite/winsup.api/singlestep-timeout.c | 208 +++++++++++++++
 7 files changed, 761 insertions(+), 2 deletions(-)
 create mode 100644 winsup/testsuite/mingw/singlestep-unload.cc
 create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index e22213fdc..ccb84be1a 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -49,6 +49,9 @@ check_PROGRAMS = \
 	winsup.api/shmtest \
 	winsup.api/sigchld \
 	winsup.api/signal-into-win32-api \
+	winsup.api/singlestep-inflight \
+	winsup.api/singlestep-other-handler \
+	winsup.api/singlestep-timeout \
 	winsup.api/systemcall \
 	winsup.api/user_malloc \
 	winsup.api/waitpid \
@@ -339,7 +342,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 
 # all tests
 TESTS = $(check_PROGRAMS) \
-	mingw/cygload
+	mingw/cygload \
+	mingw/singlestep-unload
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index 331a5aecb..2ce933c03 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -12,6 +12,10 @@ if [ "$1" = "./mingw/cygload" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe -v -cygwin $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/singlestep-unload" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $mingwtestdir/cygrun "$exe -cygwin $windows_runtime_root/cygwin1.dll"
 else
     # Executables beside their private DLL need no extra testing namespace.
     case "$exe" in
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 1f14a0240..6fc19feab 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload winchild pty-native-input
+noinst_PROGRAMS = cygrun cygload winchild pty-native-input singlestep-unload
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -32,3 +32,7 @@ winchild_LDADD=-lntdll
 
 pty_native_input_SOURCES = \
 	pty-native-input.c
+
+singlestep_unload_SOURCES = \
+	singlestep-unload.cc
+singlestep_unload_LDFLAGS = -static -Wl,-e,singlestep_unload_CRTStartup -Wl,--disable-high-entropy-va
diff --git a/winsup/testsuite/mingw/singlestep-unload.cc b/winsup/testsuite/mingw/singlestep-unload.cc
new file mode 100644
index 000000000..5f90f9206
--- /dev/null
+++ b/winsup/testsuite/mingw/singlestep-unload.cc
@@ -0,0 +1,243 @@
+/* singlestep-unload.cc
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for
+   details.
+
+   Test that the vectored exception handler installed on first signal
+   delivery is removed when a dynamically loaded cygwin1.dll is unloaded
+   with FreeLibrary().  No Cygwin test hooks are needed.
+
+   This is a MinGW program like cygload.cc.  The child loads cygwin1.dll
+   with LoadLibrary(), initializes it with cygwin_dll_init() and triggers a
+   real signal delivery, which registers Cygwin's permanent VEH.  After
+   FreeLibrary() it throws a C++ exception.  On x86_64 that enters the
+   Windows exception dispatcher through RaiseException(), which calls every
+   registered vectored exception handler.  If the handler was not removed,
+   it points into the unloaded DLL and the child crashes with an access
+   violation.  Otherwise the exception is caught and the child exits with
+   status 0.
+
+   Usage: singlestep-unload [-cygwin cygwin1.dll]
+   The parent forks a child process (by CreateProcess) so the parent can
+   report a crash of the child as a test failure.  Exit status 0 is a pass,
+   1 a failure, 2 a setup error.  */
+
+#include <windows.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef void (*init_fn) (void);
+typedef void (*sighandler_t) (int);
+typedef int (*signal_fn) (int, sighandler_t);
+typedef int (*pthread_create_fn) (void **, const void *, void * (*) (void *),
+				  void *);
+typedef int (*pthread_join_fn) (void *, void **);
+typedef int (*pthread_kill_fn) (void *, int);
+
+static volatile int delivered;
+static volatile int target_ready;
+
+static void
+usr1_handler (int sig)
+{
+  (void) sig;
+  delivered = 1;
+}
+
+static void *
+target (void *arg)
+{
+  (void) arg;
+  target_ready = 1;
+  while (!delivered)
+    ;				/* pure user code, no Cygwin calls */
+  return NULL;
+}
+
+extern "C" int mainCRTStartup ();
+
+/* cygwin_dll_init() sets up _cygtls at the top of the stack.  Reserve 32K
+   in the entry point's frame so that cygtls lands in this padding and not
+   in the frames of main() and its callees.  mainCRTStartup() exits the
+   process, so we do not return through this frame.  */
+extern "C" int __stdcall
+singlestep_unload_CRTStartup ()
+{
+  volatile char padding[32768];
+  padding[0] = 0;
+  int ret = mainCRTStartup ();
+  padding[sizeof padding - 1] = 0;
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
+  HMODULE h = LoadLibraryA (dll);
+  if (!h)
+    {
+      fprintf (stderr, "LoadLibrary (%s) failed: %lu\n", dll,
+	       (unsigned long) GetLastError ());
+      return 2;
+    }
+
+  init_fn dll_init = (init_fn) (void *) GetProcAddress (h, "cygwin_dll_init");
+  if (!dll_init)
+    {
+      fprintf (stderr, "cannot find cygwin_dll_init\n");
+      return 2;
+    }
+  dll_init ();
+
+  /* The signal thread is created by an APC queued on this thread during
+     sigproc_init() and only starts when this thread does an alertable
+     wait.  Give the queued APC a chance to run and the thread to start. */
+  for (int i = 0; i < 100; i++)
+    SleepEx (1, TRUE);
+
+  signal_fn sig_func = (signal_fn) (void *) GetProcAddress (h, "signal");
+  pthread_create_fn pc =
+    (pthread_create_fn) (void *) GetProcAddress (h, "pthread_create");
+  pthread_join_fn pj =
+    (pthread_join_fn) (void *) GetProcAddress (h, "pthread_join");
+  pthread_kill_fn pk =
+    (pthread_kill_fn) (void *) GetProcAddress (h, "pthread_kill");
+  if (!sig_func || !pc || !pj || !pk)
+    {
+      fprintf (stderr, "missing cygwin exports\n");
+      return 2;
+    }
+
+  sig_func (30 /* Cygwin SIGUSR1 */, usr1_handler);
+
+  void *t = NULL;
+  if (pc (&t, NULL, target, NULL) != 0)
+    {
+      fprintf (stderr, "pthread_create failed\n");
+      return 2;
+    }
+  while (!target_ready)
+    Sleep (1);
+  Sleep (50);
+
+  if (pk (t, 30) != 0)
+    {
+      fprintf (stderr, "pthread_kill failed\n");
+      return 2;
+    }
+
+  ULONGLONG start = GetTickCount64 ();
+  while (!delivered)
+    {
+      if (GetTickCount64 () - start > 5000)
+	{
+	  fprintf (stderr, "signal not delivered\n");
+	  return 3;
+	}
+      Sleep (1);
+    }
+  pj (t, NULL);
+
+  Sleep (200); /* let cygwin threads park in kernel waits */
+  if (!FreeLibrary (h))
+    {
+      fprintf (stderr, "FreeLibrary failed: %lu\n",
+	       (unsigned long) GetLastError ());
+      return 3;
+    }
+
+  const char *base = strrchr (dll, '\\');
+  if (!base)
+    base = strrchr (dll, '/');
+  base = base ? base + 1 : dll;
+  if (GetModuleHandleA (base))
+    {
+      fprintf (stderr, "DLL still loaded after FreeLibrary\n");
+      return 3;
+    }
+
+  /* On x86_64 a C++ throw goes through RaiseException() and hence calls
+     every registered vectored exception handler.  A handler left in the
+     unmapped DLL crashes here. */
+  try
+    {
+      do_throw ();
+    }
+  catch (int)
+    {
+    }
+
+  return 0;
+}
+
+static int
+parent (const char *self, const char *dll)
+{
+  char cmd[2 * MAX_PATH + 32];
+  snprintf (cmd, sizeof cmd, "\"%s\" child \"%s\"", self, dll);
+
+  STARTUPINFOA si;
+  PROCESS_INFORMATION pi;
+  memset (&si, 0, sizeof si);
+  si.cb = sizeof si;
+  memset (&pi, 0, sizeof pi);
+  if (!CreateProcessA (NULL, cmd, NULL, NULL, TRUE, 0, NULL, NULL, &si, &pi))
+    {
+      fprintf (stderr, "CreateProcess failed: %lu\n",
+	       (unsigned long) GetLastError ());
+      return 2;
+    }
+  CloseHandle (pi.hThread);
+
+  if (WaitForSingleObject (pi.hProcess, 30000) != WAIT_OBJECT_0)
+    {
+      TerminateProcess (pi.hProcess, 1);
+      CloseHandle (pi.hProcess);
+      fprintf (stderr, "child did not finish\n");
+      return 1;
+    }
+  DWORD code = 1;
+  GetExitCodeProcess (pi.hProcess, &code);
+  CloseHandle (pi.hProcess);
+
+  if (code == 0)
+    {
+      printf ("PASS: dynamically loaded DLL unloaded cleanly after"
+	      " signal delivery\n");
+      return 0;
+    }
+  printf ("FAIL: child exit code 0x%lx\n", (unsigned long) code);
+  return 1;
+}
+
+int
+main (int argc, char **argv)
+{
+  if (argc >= 3 && strcmp (argv[1], "child") == 0)
+    return child (argv[2]);
+
+  char self[MAX_PATH];
+  if (!GetModuleFileNameA (NULL, self, sizeof self))
+    return 2;
+
+  if (argc == 3 && strcmp (argv[1], "-cygwin") == 0)
+    return parent (self, argv[2]);
+  if (argc != 1)
+    {
+      fprintf (stderr, "Usage: %s [-cygwin cygwin1.dll]\n", argv[0]);
+      return 2;
+    }
+
+  /* Default: cygwin1.dll found in the PATH first. */
+  return parent (self, "cygwin1.dll");
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-inflight.c b/winsup/testsuite/winsup.api/singlestep-inflight.c
new file mode 100644
index 000000000..c8ab8ca7f
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-inflight.c
@@ -0,0 +1,148 @@
+/* singlestep-inflight.c
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for
+   details.
+
+   Test that a single step which is still in flight when interrupt_now()
+   gives up waiting is handled by Cygwin's permanent vectored exception
+   handler.  No Cygwin test hooks are needed; the test uses only Win32
+   thread and exception APIs.
+
+   The child registers its own vectored exception handler ahead of Cygwin's
+   (AddVectoredExceptionHandler (1, ...)).  On the first STATUS_SINGLE_STEP
+   of the target thread that handler calls Sleep (100), well beyond the
+   10 ms wait of _cygtls::interrupt_now(), and then returns
+   EXCEPTION_CONTINUE_SEARCH.
+
+   Without a permanent handler, interrupt_now() times out, removes the
+   temporary VEH it registered for the step, and returns.  When the sleeping
+   handler returns, no handler is left for the single step, so the process
+   dies with STATUS_SINGLE_STEP (0x80000004).  With the fix, Cygwin's
+   handler stays registered and consumes the step after the sleeping handler
+   returns; the process survives and the signal is delivered.
+
+   The scenario runs in a child process forked from the parent, so the
+   parent reads the real wait status of the child.  Exit status 0 is a pass,
+   1 a failure, 77 a skip when our VEH did not get to see the single step
+   before Cygwin's handler ran (for a DLL whose handler is registered ahead
+   of ours, the in-flight delay was not exercised).  */
+
+#define _WIN32_WINNT 0x0600
+#include <windows.h>
+#include <pthread.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/wait.h>
+#include <time.h>
+
+static volatile LONG slept;
+static volatile int target_ready;
+static volatile int delivered;
+
+static void
+usr1_handler (int sig)
+{
+  (void) sig;
+  delivered = 1;
+}
+
+static LONG CALLBACK
+early_veh (EXCEPTION_POINTERS *ep)
+{
+  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP
+      && InterlockedCompareExchange (&slept, 1, 0) == 0)
+    Sleep (100);		/* delay Cygwin's VEH past the 10 ms wait */
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+static void *
+target (void *arg)
+{
+  (void) arg;
+  while (!delivered)
+    target_ready = 1;		/* pure user code, no Cygwin calls */
+  return NULL;
+}
+
+static int
+child (void)
+{
+  struct sigaction sa;
+
+  memset (&sa, 0, sizeof sa);
+  sa.sa_handler = usr1_handler;
+  if (sigaction (SIGUSR1, &sa, NULL) < 0)
+    return 2;
+
+  if (!AddVectoredExceptionHandler (1, early_veh))
+    return 2;
+
+  pthread_t t;
+  if (pthread_create (&t, NULL, target, NULL) != 0)
+    return 2;
+  while (!target_ready)
+    usleep (1);
+
+  pthread_kill (t, SIGUSR1);
+
+  struct timespec tv0, tv1;
+  clock_gettime (CLOCK_MONOTONIC, &tv0);
+  while (!delivered)
+    {
+      clock_gettime (CLOCK_MONOTONIC, &tv1);
+      double elapsed =
+	(tv1.tv_sec - tv0.tv_sec) + (tv1.tv_nsec - tv0.tv_nsec) * 1e-9;
+      if (elapsed > 3.0)
+	return 3;
+      usleep (1);
+    }
+  pthread_join (t, NULL);
+  if (slept != 1)
+    /* Our VEH did not get the single step before Cygwin's handler ran: the
+       in-flight delay was not exercised on this DLL. */
+    return 77;
+  return 0;
+}
+
+static int
+parent (pid_t pid)
+{
+  int st;
+  waitpid (pid, &st, 0);
+  if (!WIFEXITED (st))
+    {
+      printf ("FAIL: child did not exit normally (status 0x%x)\n",
+	      (unsigned) st);
+      return 1;
+    }
+  int code = WEXITSTATUS (st);
+  if (code == 0)
+    {
+      printf ("PASS: child survived the in-flight single step\n");
+      return 0;
+    }
+  if (code == 77)
+    {
+      printf ("SKIP: our VEH was not ahead of Cygwin's single-step handling\n");
+      return 77;
+    }
+  printf ("FAIL: child exit code %d\n", code);
+  return 1;
+}
+
+int
+main (int argc, char **argv)
+{
+  (void) argc;
+  (void) argv;
+  pid_t pid = fork ();
+  if (pid)
+    return parent (pid);
+  return child ();
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-other-handler.c b/winsup/testsuite/winsup.api/singlestep-other-handler.c
new file mode 100644
index 000000000..8a3dfa3ae
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-other-handler.c
@@ -0,0 +1,148 @@
+/* singlestep-other-handler.c
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for
+   details.
+
+   Test that a signal is still delivered to a thread that runs only its own
+   code when another vectored exception handler registered ahead of Cygwin's
+   consumes the single step of interrupt_now() and resumes the thread.
+   No Cygwin test hooks are needed; the test uses only Win32 thread and
+   exception APIs.
+
+   The child registers its own vectored exception handler ahead of Cygwin's
+   (AddVectoredExceptionHandler (1, ...)).  On the first STATUS_SINGLE_STEP
+   of the target thread that handler clears TF in the context and returns
+   EXCEPTION_CONTINUE_EXECUTION, so Cygwin's exception handler never sees
+   the step.  Windows calls the vectored continue handlers with the context
+   about to be resumed; Cygwin's continue handler completes the delivery
+   armed by interrupt_now().  The target keeps running in user code and
+   must still receive the signal.
+
+   The scenario runs in a child process forked from the parent, so the
+   parent reads the real wait status of the child.  Exit status 0 is a pass,
+   1 a failure, 77 a skip when our handler did not consume a single step
+   (the scenario was not exercised on this DLL).  */
+
+#define _WIN32_WINNT 0x0600
+#include <windows.h>
+#include <pthread.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/wait.h>
+#include <time.h>
+
+static volatile LONG eaten;
+static volatile int target_ready;
+static volatile int delivered;
+
+static void
+usr1_handler (int sig)
+{
+  (void) sig;
+  delivered = 1;
+}
+
+static LONG CALLBACK
+early_veh (EXCEPTION_POINTERS *ep)
+{
+  if (ep->ExceptionRecord->ExceptionCode == (DWORD) STATUS_SINGLE_STEP
+      && InterlockedCompareExchange (&eaten, 1, 0) == 0)
+    {
+      ep->ContextRecord->EFlags &= ~0x100;
+      return EXCEPTION_CONTINUE_EXECUTION;
+    }
+  return EXCEPTION_CONTINUE_SEARCH;
+}
+
+static void *
+target (void *arg)
+{
+  (void) arg;
+  while (!delivered)
+    target_ready = 1;		/* pure user code, no Cygwin calls */
+  return NULL;
+}
+
+static int
+child (void)
+{
+  struct sigaction sa;
+
+  memset (&sa, 0, sizeof sa);
+  sa.sa_handler = usr1_handler;
+  if (sigaction (SIGUSR1, &sa, NULL) < 0)
+    return 2;
+
+  if (!AddVectoredExceptionHandler (1, early_veh))
+    return 2;
+
+  pthread_t t;
+  if (pthread_create (&t, NULL, target, NULL) != 0)
+    return 2;
+  while (!target_ready)
+    usleep (1);
+
+  pthread_kill (t, SIGUSR1);
+
+  struct timespec tv0, tv1;
+  clock_gettime (CLOCK_MONOTONIC, &tv0);
+  while (!delivered)
+    {
+      clock_gettime (CLOCK_MONOTONIC, &tv1);
+      double elapsed =
+	(tv1.tv_sec - tv0.tv_sec) + (tv1.tv_nsec - tv0.tv_nsec) * 1e-9;
+      if (elapsed > 3.0)
+	return 3;
+      usleep (1);
+    }
+  pthread_join (t, NULL);
+  if (eaten != 1)
+    /* Our VEH did not consume a single step: the scenario was not
+       exercised on this DLL. */
+    return 77;
+  return 0;
+}
+
+static int
+parent (pid_t pid)
+{
+  int st;
+  waitpid (pid, &st, 0);
+  if (!WIFEXITED (st))
+    {
+      printf ("FAIL: child did not exit normally (status 0x%x)\n",
+	      (unsigned) st);
+      return 1;
+    }
+  int code = WEXITSTATUS (st);
+  if (code == 0)
+    {
+      printf ("PASS: signal delivered after another handler consumed the"
+	      " single step\n");
+      return 0;
+    }
+  if (code == 77)
+    {
+      printf ("SKIP: our VEH did not consume the single step\n");
+      return 77;
+    }
+  printf ("FAIL: child exit code %d\n", code);
+  return 1;
+}
+
+int
+main (int argc, char **argv)
+{
+  (void) argc;
+  (void) argv;
+  pid_t pid = fork ();
+  if (pid)
+    return parent (pid);
+  return child ();
+}
diff --git a/winsup/testsuite/winsup.api/singlestep-timeout.c b/winsup/testsuite/winsup.api/singlestep-timeout.c
new file mode 100644
index 000000000..fdd5f432b
--- /dev/null
+++ b/winsup/testsuite/winsup.api/singlestep-timeout.c
@@ -0,0 +1,208 @@
+/* singlestep-timeout.c
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for
+   details.
+
+   Test that a single step which is still in flight when interrupt_now()
+   times out is still consumed with the fix.  No Cygwin test hooks are
+   needed; the test uses only Win32 thread and exception APIs.
+
+   The child runs a target thread that spins in its own code and a sender
+   thread which repeatedly sends it SIGUSR1, one signal at a time.  The
+   main thread suspends the target in a loop until GetThreadContext()
+   shows TF set, keeps the target suspended for 100 ms, well beyond the
+   10 ms wait of _cygtls::interrupt_now(), and raises it to TIME_CRITICAL
+   before resuming it.  The old code removes the temporary VEH it
+   registered for the step when the wait times out; the target then
+   executes the pending single step with TF still set and no handler, and
+   dies with STATUS_SINGLE_STEP (0x80000004).  With the fix, the permanent
+   VEH is still registered and consumes the step, and the signal is
+   delivered.
+
+   The scenario runs in a child process forked from the parent, so the
+   parent reads the real wait status of the child.  Exit status 0 is a
+   pass, 1 a failure, 77 a skip when the target could not be caught
+   suspended with TF set (the scenario was not exercised on this DLL).  */
+
+#define _WIN32_WINNT 0x0600
+#include <windows.h>
+#include <pthread.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/wait.h>
+#include <time.h>
+
+static volatile DWORD target_tid;
+static volatile int target_ready;
+static volatile int target_stop;
+static volatile int send_stop;
+static volatile int sent;
+static volatile int delivered;
+static pthread_t target_thread;
+static HANDLE target_handle;
+
+static void
+usr1_handler (int sig)
+{
+  (void) sig;
+  /* The target was raised to TIME_CRITICAL before it was resumed, so give
+     the CPU back to the other threads once the handler ran. */
+  SetThreadPriority (GetCurrentThread (), THREAD_PRIORITY_NORMAL);
+  delivered++;
+}
+
+static void *
+target (void *arg)
+{
+  (void) arg;
+  target_tid = GetCurrentThreadId ();
+  target_ready = 1;
+  while (!target_stop)
+    ;				/* pure user code, no Cygwin calls */
+  return NULL;
+}
+
+static void *
+sender (void *arg)
+{
+  (void) arg;
+  while (!send_stop)
+    {
+      int s = sent + 1;
+      sent = s;
+      pthread_kill (target_thread, SIGUSR1);
+      while (!send_stop && delivered < s)
+	;			/* wait until this signal was handled */
+    }
+  return NULL;
+}
+
+static int
+child (void)
+{
+  struct sigaction sa;
+
+  /* Pin the child to one CPU so that, once the target is resumed at
+     TIME_CRITICAL, it executes the pending single step before the signal
+     thread gets a chance to suspend it again and register a fresh VEH. */
+  DWORD_PTR process_mask, system_mask;
+  if (GetProcessAffinityMask (GetCurrentProcess (), &process_mask,
+			      &system_mask)
+      && process_mask)
+    SetProcessAffinityMask (GetCurrentProcess (),
+			    process_mask & (0 - process_mask));
+
+  memset (&sa, 0, sizeof sa);
+  sa.sa_handler = usr1_handler;
+  if (sigaction (SIGUSR1, &sa, NULL) < 0)
+    return 2;
+
+  if (pthread_create (&target_thread, NULL, target, NULL) != 0)
+    return 2;
+  while (!target_ready)
+    usleep (1);
+
+  target_handle = OpenThread (THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT
+			      | THREAD_SET_CONTEXT | THREAD_SET_INFORMATION
+			      | THREAD_QUERY_INFORMATION,
+			      FALSE, target_tid);
+  if (!target_handle)
+    return 2;
+
+  pthread_t sender_thread;
+  if (pthread_create (&sender_thread, NULL, sender, NULL) != 0)
+    return 2;
+
+  /* Catch the target suspended with TF set by interrupt_now() and keep it
+     suspended for well over the 10 ms wait.  Loop until caught (or give up). */
+  int caught = 0;
+  ULONGLONG t0 = GetTickCount64 ();
+  while (GetTickCount64 () - t0 < 5000)
+    {
+      if (SuspendThread (target_handle) == (DWORD) -1)
+	continue;
+      CONTEXT c;
+      memset (&c, 0, sizeof c);
+      c.ContextFlags = CONTEXT_CONTROL | CONTEXT_INTEGER;
+      if (GetThreadContext (target_handle, &c) && (c.EFlags & 0x100))
+	{
+	  caught = 1;
+	  break;		/* keep our suspension */
+	}
+      ResumeThread (target_handle);
+    }
+
+  send_stop = 1;
+  pthread_join (sender_thread, NULL);
+
+  if (!caught)
+    {
+      target_stop = 1;
+      ResumeThread (target_handle);
+      pthread_join (target_thread, NULL);
+      return 77;
+    }
+
+  /* Let the signal thread's timeout path (if any) run to completion. */
+  Sleep (100);
+
+  /* Make sure the target runs immediately on release, without giving the
+     signal thread a chance to suspend it and set up a fresh VEH first. */
+  SetThreadPriority (target_handle, THREAD_PRIORITY_TIME_CRITICAL);
+
+  int before = delivered;
+  /* Release the target: it resumes with TF set and no VEH on a buggy DLL. */
+  ResumeThread (target_handle);
+
+  ULONGLONG t1 = GetTickCount64 ();
+  while (delivered == before && GetTickCount64 () - t1 < 3000)
+    Sleep (1);
+
+  int ok = delivered > before;
+  target_stop = 1;
+  pthread_join (target_thread, NULL);
+  return ok ? 0 : 3;
+}
+
+static int
+parent (pid_t pid)
+{
+  int st;
+  waitpid (pid, &st, 0);
+  if (!WIFEXITED (st))
+    {
+      printf ("FAIL: child did not exit normally (status 0x%x)\n",
+	      (unsigned) st);
+      return 1;
+    }
+  int code = WEXITSTATUS (st);
+  if (code == 0)
+    {
+      printf ("PASS: signal delivered after delayed single step\n");
+      return 0;
+    }
+  if (code == 77)
+    {
+      printf ("SKIP: could not catch target suspended with TF set\n");
+      return 77;
+    }
+  printf ("FAIL: child exit code %d\n", code);
+  return 1;
+}
+
+int
+main (int argc, char **argv)
+{
+  (void) argc;
+  (void) argv;
+  pid_t pid = fork ();
+  if (pid)
+    return parent (pid);
+  return child ();
+}
-- 
2.51.0

