Return-Path: <SRS0=Guxq=KT=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com [IPv6:2607:f8b0:4864:20::1032])
	by sourceware.org (Postfix) with ESMTPS id C326E43BD045
	for <cygwin-patches@cygwin.com>; Fri,  1 Jan 2027 21:12:31 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C326E43BD045
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C326E43BD045
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::1032
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798837951; cv=none;
	b=gT4suwyHnfgmKHOCWpGk2gar7XjXgBbiiOfXW3AuHDU6/POtfLSMjGKIt7jLlwxFgzpeQGTyJkKjiRJ0ZxdDOpzxO36925Wn7Qg68xEgGZiecs1Om4g9BxeIjCoNpPtV3gP2Jp42p6XWfcKgur5J5Vl9F1eR0Tf1mWSg6ejXMcE=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798837951; c=relaxed/simple;
	bh=ExnP/sEn1INiFJ5daGWAB4XiWxQCf9TouNUS1k3DY3c=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=ezXs/pkE7vbdtz3CA0FqxwjqaUrhgPGVlJyy3mOn5bQemvIlk8yWfRiOfu6LVDWZydBndONm4WUcKUsZlJmW3+9h8EeWyqF56/4gY3vzq4AhkGBc/KEDfUJ6r28k0LnVyYizgvR1zLQNxUMStdwJPOuHcO3lK41c+xeQIA6GCDk=
ARC-Authentication-Results: i=1; sourceware.org
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3bed610fb3bso222580a91.2
        for <cygwin-patches@cygwin.com>; Fri, 01 Jan 2027 13:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837951; x=1799442751; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uOy3AnzTQe4vuVN/P0RGhYzf2fknmme/xVSyEEwnwQc=;
        b=cR3fwfDB+W4xQcN5ajxPllic2Fj3uFEBvpUawXnNPq3LzC8TbnhYkPP+Chg+ScnSLT
         j3T0C/EPFoE5XYNuciIr8EdsHRIPVfTMFMURuAIXjb8I0+riEYEK+QOvo4sW3xdsDhi2
         EnmNSCQx1RyBLEf3PuTChJGe1U/VFEEJPq+1MSw3w0JlOfCanlXAUDj90+bZP/LUzvR7
         j/QL2/YIs9bwfVDq5hnRzyvm7HdabmG5wJa/wJYi0h/fZWkSI+ffD5kAzma3op8luzcz
         h/hlHSGVvNRJpocL5CAnMynBgYIe6rKsSQ+Enfd7krvZDxBDlZVYhRq0vFk3EQlIBFZN
         fO1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837951; x=1799442751;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uOy3AnzTQe4vuVN/P0RGhYzf2fknmme/xVSyEEwnwQc=;
        b=HN2UjUUbOCGolvtcgAT+B90qAGLxWZfYad5hOo9TgZLE2YLgju6u+6SQ4Afu2WiOpM
         jM1KZQaEhBmDozo3OKQZQCYhe2/tYAdCn1vn4pP1q8+BGYYIc2HrENn/vcsbtfCnxsur
         zuJNSs+DkLzYqdb0EfgGiTSI4qsA1JqdUCXqsFHQtIzl1NHCAGipDfl1Fn23AVvto2A6
         D7vN58HybGL/IeCW/RrdwP9qDvjW6t6HqB/XHe80R0G4tCySKUqA48Um5owvLctb5Oy8
         Qd0/bhrlt7BUn+XLBfmoccuaJi9iE1eEBqSrQXqCoHGaYR8uIaZIdQFRsVGub61ePs5v
         q54g==
X-Gm-Message-State: AB4q+uHxnyO+UTYAX9kZV0Wctjn5aYYpR21NnIfmDkYf4DDhtMPEuk3O
	guxk4252DVKEuPJkTQCIr09VYUj8KY2kHzYfsbRkq92DpCgLWSFbbxsjPhdAgw==
X-Gm-Gg: AZFdTZeOM9SaXrxk48AlyNUia7L2GCOOtRJhXClSsdb82VAEAOOctL+yyW0JCc3eBrj
	P4PkFxrnu+Mr9nFnAagYYDGB7BwE8V/YEcThRV4B1EjmMkx4TP1Wldyb/ynoP3NQGlRU9OWRWb+
	+0KD2brIO1uGrpGxvbzDOjsdKVbVMEveI+pEvCxuV0s+UWmUGg/Z+ykUnp7vZ0VEKVqZw614bR4
	HXmvruK32VpGxhMkL4bW/8C/EVFU3H2orFrO7lEGQmKimZE0F4cnd6Zs5qYhGTCgPQwlSf5VssC
	Qu1R8q3gbODOmMevOG8tckKOx3Gto9qoDGdtFYofMjPi07ioF36xnP0wl9OQCCTGVxGv9FQTTQl
	bDVlXPjx5y6oHnaG2Jq6c6EVhAirl+o34EL9FadS/JepixUq4GiGTdlJgAF0vIjfxBxCN+CNLdY
	9lhnfQfSi/cqS1eVLlT7814ABgy7yLhRqNDcDiIPzcQhovfpYEobuF80WauJhw2AGL6hSrxddPK
	LUr/NGVy/3adMpmGz+YsFIRVVHOAwbm25GG7Ci2e/CS5Zg0cBHZKHI9hl76UuLe9614brVysAgY
	jKbLWkwfGjpWwxt5CTCRj0IClcf1dYTLF1PuHnGMsFGwViWyoGsQ
X-Received: by 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr26237594a91.6.1798837950703;
        Fri, 01 Jan 2027 13:12:30 -0800 (PST)
Received: from [127.0.0.1] ([20.64.223.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm72209705a91.10.2027.01.01.13.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:12:29 -0800 (PST)
Message-Id: <bf053335b52439ed237182516fb7c6af430fb6de.1798837944.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.19.v2.cygwin.1798837944.gitgitgadget@gmail.com>
References: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
	<pull.19.v2.cygwin.1798837944.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 01 Jan 2027 21:12:24 +0000
Subject: [PATCH v2 2/2] Cygwin: testsuite: cover FIFO handle loss across fork
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    David Declerck <david.declerck@ocamlpro.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-10.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

Closing an inherited FIFO reader must not invalidate unrelated child
handles. If the reader thread adds pipe handles after Windows captures
inheritable handles but before the child copies the client-handler list,
the copied values can alias events subsequently created in the child.

Keep the regression to 100 forks to fit the stock runner's 60-second
timeout.

Addresses: https://github.com/msys2/msys2-runtime/pull/402
Assisted-by: GPT-6.1 Sol
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 winsup/testsuite/Makefile.am            |   1 +
 winsup/testsuite/winsup.api/fifo-fork.c | 294 ++++++++++++++++++++++++
 2 files changed, 295 insertions(+)
 create mode 100644 winsup/testsuite/winsup.api/fifo-fork.c

diff --git a/winsup/testsuite/Makefile.am b/winsup/testsuite/Makefile.am
index 65320a8aa..cb956242e 100644
--- a/winsup/testsuite/Makefile.am
+++ b/winsup/testsuite/Makefile.am
@@ -36,6 +36,7 @@ check_PROGRAMS = \
 	winsup.api/crlf \
 	winsup.api/devdsp \
 	winsup.api/devzero \
+	winsup.api/fifo-fork \
 	winsup.api/iospeed \
 	winsup.api/mmaptest01 \
 	winsup.api/mmaptest02 \
diff --git a/winsup/testsuite/winsup.api/fifo-fork.c b/winsup/testsuite/winsup.api/fifo-fork.c
new file mode 100644
index 000000000..02c4b138d
--- /dev/null
+++ b/winsup/testsuite/winsup.api/fifo-fork.c
@@ -0,0 +1,294 @@
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <sys/utsname.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <windows.h>
+
+enum { FORKS = 100, EVENTS = 1000 };
+
+static void
+win32_error (const char *operation)
+{
+  fprintf (stderr, "%s: Win32 error %lu\n", operation,
+	   (unsigned long) GetLastError ());
+}
+
+static pid_t
+wait_for (pid_t pid, int *status, int options)
+{
+  pid_t waited;
+
+  do
+    waited = waitpid (pid, status, options);
+  while (waited < 0 && errno == EINTR);
+  return waited;
+}
+
+static int
+drain_fifo (int fd)
+{
+  char buffer[4096];
+  ssize_t n;
+
+  do
+    n = read (fd, buffer, sizeof buffer);
+  while (n > 0 || (n < 0 && errno == EINTR));
+  if (n < 0 && errno != EAGAIN)
+    {
+      perror ("read FIFO");
+      return 2;
+    }
+  return 0;
+}
+
+static void
+writer_churn (const char *path, HANDLE stop)
+{
+  unsigned long writes = 0;
+
+  for (;;)
+    {
+      DWORD stopped = WaitForSingleObject (stop, 0);
+      if (stopped == WAIT_OBJECT_0)
+	{
+	  if (!writes)
+	    fprintf (stderr, "FIFO writer completed no writes\n");
+	  _exit (writes ? 0 : 2);
+	}
+      if (stopped != WAIT_TIMEOUT)
+	{
+	  win32_error ("wait for writer stop");
+	  _exit (2);
+	}
+
+      /* Each open makes the parent's reader thread add a pipe instance. */
+      int fd = open (path, O_WRONLY | O_NONBLOCK);
+      if (fd < 0)
+	{
+	  if (errno == EINTR || errno == EAGAIN)
+	    continue;
+	  perror ("writer open FIFO");
+	  _exit (2);
+	}
+      ssize_t n;
+      do
+	n = write (fd, "x", 1);
+      while (n < 0 && errno == EINTR);
+      if (n != 1 && !(n < 0 && errno == EAGAIN))
+	{
+	  if (n < 0)
+	    perror ("writer write FIFO");
+	  else
+	    fprintf (stderr, "FIFO writer made a short write\n");
+	  _exit (2);
+	}
+      writes += n == 1;
+      if (close (fd))
+	{
+	  perror ("writer close FIFO");
+	  _exit (2);
+	}
+    }
+}
+
+static int
+check_child (int reader, int writer, HANDLE *events, int iteration)
+{
+  for (int k = 0; k < EVENTS; k++)
+    if (!(events[k] = CreateEventA (NULL, TRUE, FALSE, NULL)))
+      {
+	win32_error ("create child event");
+	return 2;
+      }
+
+  if (close (reader) || close (writer))
+    {
+      perror ("close inherited FIFO");
+      return 2;
+    }
+  for (int k = 0; k < EVENTS; k++)
+    {
+      DWORD flags;
+      if (!GetHandleInformation (events[k], &flags))
+	{
+	  DWORD error = GetLastError ();
+	  fprintf (stderr, "fork %d: event %d lost (Win32 error %lu)\n",
+		   iteration, k, (unsigned long) error);
+	  return error == ERROR_INVALID_HANDLE ? 1 : 2;
+	}
+    }
+  return 0;
+}
+
+int
+main (void)
+{
+  char directory[] = "/tmp/fifo-fork.XXXXXX";
+  char path[sizeof directory + sizeof "/fifo"];
+  struct utsname runtime;
+  SECURITY_ATTRIBUTES attributes = { sizeof attributes, NULL, TRUE };
+  HANDLE stop = NULL, *events = NULL;
+  pid_t writer = -1;
+  int reader = -1, persistent_writer = -1;
+  int status, result = 2, fifo_created = 0;
+
+  if (uname (&runtime))
+    {
+      perror ("uname");
+      return 2;
+    }
+  fprintf (stderr, "Runtime: %s %s %s %s\n", runtime.sysname,
+	   runtime.release, runtime.version, runtime.machine);
+  if (!mkdtemp (directory))
+    {
+      perror ("mkdtemp");
+      return 2;
+    }
+  snprintf (path, sizeof path, "%s/fifo", directory);
+  if (mkfifo (path, 0600))
+    {
+      perror ("mkfifo");
+      goto out;
+    }
+  fifo_created = 1;
+  stop = CreateEventA (&attributes, TRUE, FALSE, NULL);
+  if (!stop)
+    {
+      win32_error ("create writer stop event");
+      goto out;
+    }
+  reader = open (path, O_RDONLY | O_NONBLOCK);
+  if (reader < 0)
+    {
+      perror ("open FIFO reader");
+      goto out;
+    }
+  persistent_writer = open (path, O_WRONLY);
+  if (persistent_writer < 0)
+    {
+      perror ("open persistent FIFO writer");
+      goto out;
+    }
+  events = malloc (EVENTS * sizeof *events);
+  if (!events)
+    {
+      perror ("allocate child events");
+      goto out;
+    }
+  writer = fork ();
+  if (writer < 0)
+    {
+      perror ("fork FIFO writer");
+      goto out;
+    }
+  if (!writer)
+    writer_churn (path, stop);
+
+  for (int i = 0; i < FORKS; i++)
+    {
+      pid_t waited = wait_for (writer, &status, WNOHANG);
+      if (waited)
+	{
+	  if (waited < 0)
+	    perror ("wait for FIFO writer");
+	  else
+	    {
+	      fprintf (stderr, "FIFO writer exited early (status 0x%x)\n",
+		       status);
+	      writer = -1;
+	    }
+	  goto out;
+	}
+      if (drain_fifo (reader))
+	goto out;
+      pid_t child = fork ();
+      if (child < 0)
+	{
+	  perror ("fork test child");
+	  goto out;
+	}
+      if (!child)
+	_exit (check_child (reader, persistent_writer, events, i));
+      if (wait_for (child, &status, 0) != child)
+	{
+	  perror ("wait for test child");
+	  goto out;
+	}
+      if (status)
+	{
+	  result = WIFEXITED (status) && WEXITSTATUS (status) == 1 ? 1 : 2;
+	  fprintf (stderr, "%s: fork %d (child status 0x%x)\n",
+		   result == 1 ? "Lost child event" : "Test child failed",
+		   i, status);
+	  goto out;
+	}
+    }
+  result = 0;
+
+out:
+  if (writer > 0)
+    {
+      if (!SetEvent (stop))
+	{
+	  win32_error ("stop FIFO writer");
+	  result = 2;
+	}
+      /* A nonblocking writer open can still wait for a free pipe instance. */
+      for (;;)
+	{
+	  if (drain_fifo (reader))
+	    result = 2;
+	  pid_t waited = wait_for (writer, &status, WNOHANG);
+	  if (waited == writer)
+	    {
+	      if (status)
+		{
+		  fprintf (stderr, "FIFO writer failed (status 0x%x)\n",
+			   status);
+		  result = 2;
+		}
+	      break;
+	    }
+	  if (waited < 0)
+	    {
+	      perror ("reap FIFO writer");
+	      result = 2;
+	      break;
+	    }
+	  Sleep (1);
+	}
+    }
+  if (reader >= 0 && close (reader))
+    {
+      perror ("close FIFO reader");
+      result = 2;
+    }
+  if (persistent_writer >= 0 && close (persistent_writer))
+    {
+      perror ("close persistent FIFO writer");
+      result = 2;
+    }
+  if (stop && !CloseHandle (stop))
+    {
+      win32_error ("close writer stop event");
+      result = 2;
+    }
+  free (events);
+  if (fifo_created && unlink (path))
+    {
+      perror ("unlink FIFO");
+      result = 2;
+    }
+  if (rmdir (directory))
+    {
+      perror ("remove FIFO directory");
+      result = 2;
+    }
+  if (!result)
+    printf ("OK: %d forks preserved %d events per child\n", FORKS, EVENTS);
+  return result;
+}
-- 
cygwingitgadget
