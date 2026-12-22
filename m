Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com [IPv6:2607:f8b0:4864:20::c31])
	by sourceware.org (Postfix) with ESMTPS id 670AC4BA2E1D
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:39 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 670AC4BA2E1D
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 670AC4BA2E1D
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::c31
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972219; cv=none;
	b=q7uVqk+BXIYfANFaOvsDy3+qKxAu1kWb4mV3dIbwyMfL6I9bJNAEcefZk8CIxnhTdmxBtUgsmIaDdIKMVREiujZdV6+aDEOg6TMTTU2tSfIEhdC0Yb3G66/xHJ4UrtRu14rz6ti6H6wRKEfcoUhV6cscOCxUPT7SJwafHKlk5ss=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972219; c=relaxed/simple;
	bh=zoiRcitlzqWCm9DaAO7pO8sDKMeXgGgZPdt7rCIkLes=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=JDDUYd0ZW2L+VzxwQqJYJJ30o7RYSfE+7Bo5AtsFfElAgEZ2Sin3bSMFBYwQKrSQNsBNM6z6597hb/XKgQZBisXIbB05KjdDdPzJTf4aOgWMsgkWLahwx7CcZBeWxJsWduiF0UP5xfdMvItKXe3eOXcQH9qbSatHORzMKluhvJs=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BH8htZk3
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 670AC4BA2E1D
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BH8htZk3
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-731aea7597eso1117566eaf.1
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972219; x=1798577019; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=19SMfixyWdswAcV/BRkwxPLazNMPEPaO9lMhz5L777w=;
        b=BH8htZk37DBIOIImno6g4Iuk3P+z0B9Hng0lKrkBtnAI2ClmUvlDdyQ3ivBil33aMh
         bqT1TSSP7Eysi3qNAZfG4L4xxbQ6iAMmk9T2Qpq8d0XcJsozWbGYCM9qrcMD+7REbJo4
         q5/PTkWhyzeRNlgkHcmXwsHhN2S1ULedWS5ahz2dxW3EWx5HYc9ffrajro4aGvxlK7Fc
         tkYlKv59VoQQcwVvvUS3itYT6oBd34ZaEAVQIrFPfkOEqxxwCCnjxZW/PTBgUoxtnsu0
         cKOF1haU/Q4nnyw62VX0F6SRzxX9RknWEfk6sfdNCccCngVvvfImmZyzt18vrHWP7NRk
         flhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972219; x=1798577019;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19SMfixyWdswAcV/BRkwxPLazNMPEPaO9lMhz5L777w=;
        b=BREPt3Tw4Y1nRfndIFherxKdMmVxyvz3iEC0xeETziwMXhl0hcnxGleNsZP+ZkMPGm
         eAOAJ7Ojfh0InRq51tdtEU18jOX1A692fr2hOWAILPIg9Imugf7efXnaKBpmqE4GYFXR
         P8W4MTmQC19EbbbIJeaiqMU1zvpsZqhI3JNEEc+4mYzjggFy1zlsnwoAfT5A4I9oUw5C
         nrnf3hGcuwojIg4EJgIoP62QwNYkMzDrQjtolOTbcK06ENFZ4N0hskepICFMlRUbQfGT
         1q9IfqqWcoDc9Elba7COiTjhijOJASm4dDc5JgYIP0+/TqWMIMHBbsG2iTyRFPZ6Zc6n
         TEeA==
X-Gm-Message-State: AB4q+uFgdMfL8+I20lX+EX8ffAs7YJYxzPatjFWQaAxz6bLa979vXyr3
	sNjvShxxML2bpdT2n1HQPFwqNVoV5hwJFlXIV310CmymQqNTe4RtfHECyrHFzA==
X-Gm-Gg: AZFdTZeQNmC2CR0Zzl8W1b8x+adIRKVr4Oww4bB8MXpXh2YH6/ARtqWZAVTSI5IcNcC
	JIR6xyVCRlpLj9ozSwptiLaZl37Ou/EeM5QzKvSP+SctC+YiWQE56egpm3uldArtOhPfXbqHo6o
	E60nNB47JlQtaTJ73Pzf6MZbsht4QIQHf7k2eWqxUMZ7FOfshMhS8dwJn4p64oNLbLD4nN2UIGN
	Q4Rc6x8xhwLo+hGR0uBkerzUqzmxm7PbUPjiGpmE2LvbuetL8ha4qYv3WYVdAtYUQVNTpJYMfAR
	XkYorPFLvSVPWqsDBCT9GdiXeVB2+DK+ID1KqlV627CCINdri0p4qPWHaFwYGR3tv9jEtYfzdIs
	/y2PmkVz2h6YhP7hiyWudxeFg6YNJY+6GaST71j6J5/0H4JLBKUiDtFmNPtbM/aVo5ULdEdUZ13
	sYvIcB+XW1wAgROQB9U9NVLgqQ3e+q444wC2veZnCHHD2ayeAGC7aiwCZE3Z701sgnlihpVnh/2
	iweOFZCfEQEIVp3p47jqGZODsRd6w0nyWBJCEI0tMU5bM85bYslSTkmtXnu4okD/t8ZGMTVyrhd
	bqNACUw0P6AQdaVANwfg0cLS/wnw5x0nkvy1SYAS0VRopCV4DN8Gjxk=
X-Received: by 2002:a05:6820:60b:b0:724:9cba:28d with SMTP id 006d021491bc7-7396e5834e2mr2804095eaf.57.1797972218691;
        Tue, 22 Dec 2026 12:43:38 -0800 (PST)
Received: from [127.0.0.1] ([130.131.202.5])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm9899627fac.9.2026.12.22.12.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:38 -0800 (PST)
Message-Id: <42a2f5c5d6ed1d2aeef6e9799ebf9dc00468ae2f.1797972212.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.24.cygwin.1797972212.gitgitgadget@gmail.com>
References: <pull.24.cygwin.1797972212.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:32 +0000
Subject: [PATCH 2/2] Cygwin: testsuite: Test the signal thread when loaded
 dynamically
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-10.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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
---
 winsup/testsuite/Makefile.am                  |   3 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 winsup/testsuite/winsup.api/dynload-signal.cc | 139 ++++++++++++++++++
 4 files changed, 150 insertions(+), 2 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/dynload-signal.cc

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index e22213fdc..d25299ad3 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -339,7 +339,8 @@ winsup_api_devdsp_LDADD = -lwinmm $(LDADD)
 
 # all tests
 TESTS = $(check_PROGRAMS) \
-	mingw/cygload
+	mingw/cygload \
+	mingw/dynload-signal
 
 # expected fail tests
 XFAIL_TESTS = \
diff --git a/winsup/testsuite/cygrun.sh b/winsup/testsuite/cygrun.sh
index 331a5aecb..f7a2af03e 100755
--- a/winsup/testsuite/cygrun.sh
+++ b/winsup/testsuite/cygrun.sh
@@ -12,6 +12,10 @@ if [ "$1" = "./mingw/cygload" ]
 then
     windows_runtime_root=$(cygpath -m $runtime_root)
     $mingwtestdir/cygrun "$exe -v -cygwin $windows_runtime_root/cygwin1.dll"
+elif [ "$1" = "./mingw/dynload-signal" ]
+then
+    windows_runtime_root=$(cygpath -m $runtime_root)
+    $mingwtestdir/cygrun "$exe $windows_runtime_root/cygwin1.dll"
 else
     # Executables beside their private DLL need no extra testing namespace.
     case "$exe" in
diff --git a/winsup/testsuite/mingw/Makefile.am b/winsup/testsuite/mingw/Makefile.am
index 1f14a0240..0a55449fb 100644
--- a/winsup/testsuite/mingw/Makefile.am
+++ b/winsup/testsuite/mingw/Makefile.am
@@ -16,7 +16,7 @@ override CC = @MINGW_CC@
 override CXX = @MINGW_CXX@
 AM_CPPFLAGS =
 
-noinst_PROGRAMS = cygrun cygload winchild pty-native-input
+noinst_PROGRAMS = cygrun cygload dynload-signal winchild pty-native-input
 
 cygrun_SOURCES = \
 	../cygrun.c
@@ -25,6 +25,10 @@ cygload_SOURCES = \
 	../winsup.api/cygload.cc
 cygload_LDFLAGS=-static -Wl,-e,cygloadCRTStartup -Wl,--disable-high-entropy-va
 
+dynload_signal_SOURCES = \
+	../winsup.api/dynload-signal.cc
+dynload_signal_LDFLAGS = -static -Wl,-e,dynload_signal_CRTStartup -Wl,--disable-high-entropy-va
+
 winchild_SOURCES = \
 	../winsup.api/posix_spawn/winchild.c
 winchild_LDFLAGS=-municode
diff --git a/winsup/testsuite/winsup.api/dynload-signal.cc b/winsup/testsuite/winsup.api/dynload-signal.cc
new file mode 100644
index 000000000..8e84cff64
--- /dev/null
+++ b/winsup/testsuite/winsup.api/dynload-signal.cc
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
cygwingitgadget
