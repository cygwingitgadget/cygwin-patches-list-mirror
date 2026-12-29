Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 1BFDB40B3327
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:01:01 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 1BFDB40B3327
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 1BFDB40B3327
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527662; cv=none;
	b=jSJZ+1QY8dLgXcWgkyUrPYM4yiioAZ8EdJ5wPaqS6dP/rsmAuhHloIDhItIbLO0x/K/LIC5rrRFxbch3+YrW8RorPdpqoVfYTIZdpGwPsQMIXIOBaugYpdg/q5gwDI/9PGMAQQ9oitv+YvMKy6E3JXOhanZQqXgNEdMRLkUF0vQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527662; c=relaxed/simple;
	bh=ll3TVLAJdxI4dDEEhCZI1yOXvW02tke/BZbUkQoPxTc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=PJsC6H+/OqJDjgxibx/oPCwQyowFwAIwH5CbG0eSbOfcmb11G11DjIksRTra8zqcibLM96hbBTWhAywMGU2/3VpRBF0T8Qb13RlED6KUxqzh8qEmuliu+2xOJ4jp+W8adO7Ty1JmwAOBYrJ6ft90RiioAfg/2Sv+jmp1GUWvu4o=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=M4rDCNRg
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 1BFDB40B3327
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=M4rDCNRg
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070100234.JCOR.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:01:00 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Federico Elia <federico.elia.majo@gmail.com>,
	Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 8/9] Cygwin: testsuite: Test the signal thread when loaded dynamically
Date: Tue, 29 Dec 2026 15:50:54 +0900
Message-ID: <20261229065956.36173-9-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
References: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527660;
 bh=XjW2FyeMNYaHKLa+MpUuKAxBVnWrnR6yVoNzqmDZRPE=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=M4rDCNRgyAeQP8ZRdiLorfDm3j6OZkJmUjG21pfW2mdTpuTWifFz9j+ztngOx+zD3o0+CVW/
 0eUuFXrgJtwzT2X999ZCxCKwW9o2QI9bZeOoW4ESDFyqynwxtIm3EYjtMuIA5ewXMXxuBtlC8G
 i9Be1VZHn4QN6brnbWk85N3LE+R8hsAj4TYaKQZOnkn9QFWw5FlPrX31IavSrFszqsC3K9sQtA
 t9UYhu8IUVxkCBNQW+sqGszgiC7JO0XzNgV1V6Gvxvtxll+pjenHeU2j5l+hg1FnO6PrXFggYs
 SaIFvaXgu/mClxRYGvND+yojik8pT1RCRYBvlqJwILo+i8Fg==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Federico Elia <federico.elia.majo@gmail.com>

Add mingw/dynload-signal.  It is a MinGW program that loads the DLL
with LoadLibrary, calls cygwin_dll_init and then sigpending(), which
needs the signal thread.  It never waits alertably.

The program runs the test in a child process, because sigpending()
blocks when the signal thread was not started, and because cygrun turns
some exit codes into 0.  The parent process never loads the DLL.  It
reads the real exit code of the child and fails the test when the child
has not finished after 10 seconds.

Assisted-by: Claude Opus 5.5
Signed-off-by: Federico Elia <federico.elia.majo@gmail.com>
Reviewed-by: Takashi Yano <takashi.yano@nifty.ne.jp>
---
 winsup/testsuite/Makefile.am             |   3 +-
 winsup/testsuite/cygrun.sh               |   4 +
 winsup/testsuite/mingw/Makefile.am       |   6 +-
 winsup/testsuite/mingw/dynload-signal.cc | 139 +++++++++++++++++++++++
 4 files changed, 150 insertions(+), 2 deletions(-)
 create mode 100644 winsup/testsuite/mingw/dynload-signal.cc

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index 344261805..4a0fe6149 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -346,7 +346,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 # all tests
 TESTS = $(check_PROGRAMS) \
 	mingw/cygload \
-	mingw/singlestep-unload
+	mingw/singlestep-unload \
+	mingw/dynload-signal
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index 2ce933c03..c17c89f45 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -16,6 +16,10 @@ elif [ "$1" = "./mingw/singlestep-unload" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe -cygwin $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/dynload-signal" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $mingwtestdir/cygrun "$exe $windows_runtime_root/cygwin1.dll"
 else
     # Executables beside their private DLL need no extra testing namespace.
     case "$exe" in
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 6fc19feab..8ca868919 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload winchild pty-native-input singlestep-unload
+noinst_PROGRAMS = cygrun cygload winchild pty-native-input singlestep-unload dynload-signal
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -36,3 +36,7 @@ pty_native_input_SOURCES = \
 singlestep_unload_SOURCES = \
 	singlestep-unload.cc
 singlestep_unload_LDFLAGS = -static -Wl,-e,singlestep_unload_CRTStartup -Wl,--disable-high-entropy-va
+
+dynload_signal_SOURCES = \
+	dynload-signal.cc
+dynload_signal_LDFLAGS = -static -Wl,-e,dynload_signal_CRTStartup -Wl,--disable-high-entropy-va
diff --git a/winsup/testsuite/mingw/dynload-signal.cc b/winsup/testsuite/mingw/dynload-signal.cc
new file mode 100644
index 000000000..8e84cff64
--- /dev/null
+++ b/winsup/testsuite/mingw/dynload-signal.cc
@@ -0,0 +1,139 @@
+/* dynload-signal.cc
+
+   This file is part of Cygwin.
+
+   This software is a copyrighted work licensed under the terms of the
+   Cygwin license.  Please consult the file "CYGWIN_LICENSE" for details.
+
+   Check that a program which loads the Cygwin DLL dynamically can use a
+   call that needs the signal thread, sigpending(), without waiting
+   alertably.
+
+   This program is built with MinGW and loads the DLL by itself, like
+   cygload.  The DLL path is its only argument.  The child process loads
+   the DLL with LoadLibrary, calls cygwin_dll_init and then sigpending(),
+   and never waits alertably.  It runs in a child process because the
+   call blocks when the signal thread was not started, and
+   because cygrun turns some exit codes into 0, which automake counts as
+   a pass.  The parent process never loads the DLL.  It reads the real exit
+   code of the child and passes it on.  It fails the test when the child
+   has not finished after 10 seconds. */
+
+#include <windows.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef void (*init_fn) (void);
+typedef int (*sigpending_fn) (void *);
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
+dynload_signal_CRTStartup ()
+{
+  volatile char padding[32768];
+
+  padding[0] = 0;
+  int ret = mainCRTStartup ();
+  padding[sizeof padding - 1] = 0;	/* keep the array alive */
+  return ret;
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
+  sigpending_fn dll_sigpending = reinterpret_cast<sigpending_fn>
+    (reinterpret_cast<void *> (GetProcAddress (h, "sigpending")));
+  if (!dll_sigpending)
+    {
+      fprintf (stderr, "cannot find sigpending\n");
+      return 2;
+    }
+
+  dll_init ();
+
+  char set[16];
+  memset (set, 0, sizeof set);
+  int ret = dll_sigpending (set);
+  if (ret != 0)
+    {
+      fprintf (stderr, "sigpending returned %d\n", ret);
+      return 1;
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
+  if (WaitForSingleObject (pi.hProcess, 10000) != WAIT_OBJECT_0)
+    {
+      fprintf (stderr, "FAIL: sigpending() did not return: "
+		       "the signal thread was not started\n");
+      TerminateProcess (pi.hProcess, 1);
+      CloseHandle (pi.hProcess);
+      CloseHandle (pi.hThread);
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

