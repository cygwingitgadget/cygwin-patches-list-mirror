Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.226.37])
	by sourceware.org (Postfix) with ESMTPS id 6B48D44080CC
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 01:25:30 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 6B48D44080CC
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 6B48D44080CC
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798507531; cv=none;
	b=eqMsxizpSNfFdq7g1kAK1GQi9XWV86pbuH1qe5EnxF72F1c+dOMBQJrrLothEX7lIDOYeSfie7NvkAqqMffi6sh0eLnJWb5gYg+AHgo4X2gLAPbjZmWUyDBVnXR6W1Hnj/4mmQtXX2sAblsMbrED/1J6XQWdCZIV8JspX5sDwV0=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798507531; c=relaxed/simple;
	bh=ptixHHz2k9pDJ5GUUK3vA/fNLJaKAvyFTpIywjZC+HQ=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=JwdkiD1oPtq5sGa27Qg0Uj9StJMXHF1pNnbMlu676qgUPI1cDK7HNC3rRNKhm6310jf28mZ/9DVGB3b+s7zE1oiCm97lAsZZlZlZRa33rWUmCOgxiZbwI2eI9l/7qTDJ00VM5X2Rz5+INmgmN4v7GY1IrTY3wMuPekMzAz6PAsM=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=n33+KCgX
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 6B48D44080CC
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=n33+KCgX
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261229012528425.XCNT.102121.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 10:25:28 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH] Cygwin: pty, console: Make sure attach_mutex corresponding to CTTY
Date: Tue, 29 Dec 2026 10:25:11 +0900
Message-ID: <20261229012519.628-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798507528;
 bh=uC2AHHfF2RZUCFffjbhWWXBvoye5EeLc/ZuqSNX5VnM=;
 h=From:To:Cc:Subject:Date;
 b=n33+KCgXOff3bYG7FMNksvL43Y1Cz1Vf71JfcZL974kVZQ4XAk7EQJ59VoEUIaPHGMxXt9T6
 rpTu0uGXEpyPtU/uWfCIQaQCMHeuelWQFncmY1FXEySk8GOObK7Mk3Z7HL5PMSG6ryTLbFOrMN
 tTwX5AlPHQyeWdg3NxSTyOFn5xozfKJ/fREbeogR8wEmh80jXkq3FALw9kmXznbUYGufIRB4+7
 R5XBZWYoaP/YnAmma9Yf29vTfkuqR/2AY3u2jlmKb7Wm4Mz+3RZluGQkFFP4ZFADRVSkzZFDHC
 dDaNYfW/vnT0YkoxszFfIk7R52ypveioKO378IeoRyhb67ww==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

attach_mutex serves two purposes. First, it prevents other threads
from temporarily changing the process's console attachment during
console API calls. Second, it prevents the process selected for
restoring the original console attachment from changing its own
console attachment while the current process is temporarily attached
to a different console. For this purpose, the attach_mutex should
be corresponding to the CTTY.

However, the current code associates attach_mutex with the opened
pty, regardless of whether it is the CTTY. Worse, if the process
opens another pty, input_mutex can be overwritten with that of a
non-CTTY terminal.

This patch ensures that attach_mutex corresponds to the CTTY.

Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/console.cc  | 13 ++++++++-
 winsup/cygwin/fhandler/pty.cc      | 43 ++++++++++++++++++++++++------
 winsup/cygwin/local_includes/tty.h |  1 +
 3 files changed, 48 insertions(+), 9 deletions(-)

diff --git a/winsup/cygwin/fhandler/console.cc b/winsup/cygwin/fhandler/console.cc
index 85455bbab..bc3015501 100644
--- a/winsup/cygwin/fhandler/console.cc
+++ b/winsup/cygwin/fhandler/console.cc
@@ -1197,7 +1197,18 @@ fhandler_console::setup_io_mutex (void)
 
   extern HANDLE attach_mutex;
   if (!attach_mutex)
-    attach_mutex = CreateMutex (&sec_none_nih, FALSE, NULL);
+    {
+      tty *ttyp = get_ttyp ();
+      const char *mtx_type = CONS_ATTACH_MUTEX;
+      if (cygheap->ctty)
+	{
+	  ttyp = (tty *) cygheap->ctty->tc ();
+	  if (cygheap->ctty->get_major () == DEV_PTYS_MAJOR)
+	    mtx_type = ATTACH_MUTEX;
+	}
+      shared_name (buf, mtx_type, ttyp->get_minor ());
+      attach_mutex = CreateMutex (&sec_none_nih, FALSE, buf);
+    }
 }
 
 inline DWORD
diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index ba23afef4..68e8b816f 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -1034,11 +1034,20 @@ fhandler_pty_slave::open (int flags, mode_t)
       errmsg = "open pipe switch mutex failed, %E";
       goto err;
     }
-  if (!(attach_mutex
-	= get_ttyp ()->open_mutex (ATTACH_MUTEX, MAXIMUM_ALLOWED)))
     {
-      errmsg = "open attach mutex failed, %E";
-      goto err;
+      tty *ttyp = get_ttyp ();
+      const char *mtx_type = ATTACH_MUTEX;
+      if (cygheap->ctty)
+	{
+	  ttyp = (tty *) cygheap->ctty->tc ();
+	  if (cygheap->ctty->get_major () == DEV_CONS_MAJOR)
+	    mtx_type = CONS_ATTACH_MUTEX;
+	}
+      if (!(attach_mutex = ttyp->open_mutex (mtx_type, MAXIMUM_ALLOWED)))
+	{
+	  errmsg = "open attach mutex failed, %E";
+	  goto err;
+	}
     }
   shared_name (buf, INPUT_AVAILABLE_EVENT, get_minor ());
   if (!(input_available_event = OpenEvent (MAXIMUM_ALLOWED, TRUE, buf)))
@@ -3141,7 +3150,15 @@ fhandler_pty_slave::fixup_after_fork (HANDLE parent)
   create_invisible_console ();
   /* attach_mutex is initialized not only in the fork() case, but also in
      the exec() case, since fixup_after_exec() calls fixup_after_fork(). */
-  attach_mutex = get_ttyp ()->open_mutex (ATTACH_MUTEX, MAXIMUM_ALLOWED);
+  tty *ttyp = get_ttyp ();
+  const char *mtx_type = ATTACH_MUTEX;
+  if (cygheap->ctty)
+    {
+      ttyp = (tty *) cygheap->ctty->tc ();
+      if (cygheap->ctty->get_major () == DEV_CONS_MAJOR)
+	mtx_type = CONS_ATTACH_MUTEX;
+    }
+  attach_mutex = ttyp->open_mutex (mtx_type, MAXIMUM_ALLOWED);
 
   // fork_fixup (parent, inuse, "inuse");
   // fhandler_pty_common::fixup_after_fork (parent);
@@ -3816,9 +3833,19 @@ fhandler_pty_master::setup ()
   if (!(pipe_sw_mutex = CreateMutex (&sa, FALSE, buf)))
     goto err;
 
-  errstr = shared_name (buf, ATTACH_MUTEX, unit);
-  if (!(attach_mutex = CreateMutex (&sa, FALSE, buf)))
-    goto err;
+  {
+    tty *ttyp = get_ttyp ();
+    const char *mtx_type = ATTACH_MUTEX;
+    if (cygheap->ctty)
+      {
+	ttyp = (tty *) cygheap->ctty->tc ();
+	if (cygheap->ctty->get_major () == DEV_CONS_MAJOR)
+	  mtx_type = CONS_ATTACH_MUTEX;
+      }
+    errstr = shared_name (buf, mtx_type, ttyp->get_minor ());
+    if (!(attach_mutex = CreateMutex (&sa, FALSE, buf)))
+      goto err;
+  }
 
   /* Create master control pipe which allows the master to duplicate
      the pty pipe handles to processes which deserve it. */
diff --git a/winsup/cygwin/local_includes/tty.h b/winsup/cygwin/local_includes/tty.h
index a7cce3c77..5e55dd051 100644
--- a/winsup/cygwin/local_includes/tty.h
+++ b/winsup/cygwin/local_includes/tty.h
@@ -23,6 +23,7 @@ details. */
 #define INPUT_MUTEX		"cygtty.input.mutex"
 #define PIPE_SW_MUTEX		"cygtty.pipe_sw.mutex"
 #define ATTACH_MUTEX		"cygtty.attach.mutex"
+#define CONS_ATTACH_MUTEX	"cygtty.cons.attach.mutex"
 #define TTY_SLAVE_ALIVE		"cygtty.slave_alive"
 #define TTY_SLAVE_READING	"cygtty.slave_reading"
 
-- 
2.51.0

