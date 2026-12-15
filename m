Return-Path: <SRS0=TXAR=KC=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.226.37])
	by sourceware.org (Postfix) with ESMTPS id 4ED344BCA42A
	for <cygwin-patches@cygwin.com>; Tue, 15 Dec 2026 11:06:35 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 4ED344BCA42A
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 4ED344BCA42A
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797332796; cv=none;
	b=WEuLoYVpgFvhME16GkBOl0tfMUJKLLFKTd+16OcL02J1jX6J3MUqwOzsRT60VMCeT9ACim9l01GwPuShMvI4LDY0d884n+tH2GVx9kEFQmb9eDopLyFlbJIYEA80Puah5Aw3xu7OpwDf4WEUUEEs3GiAAhtGhyQ7NlAP+jxlVvg=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797332796; c=relaxed/simple;
	bh=WibKiGTz7p1r2pCLP+cWp32sKZR/t50OMH7yEWRCQv4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=fr6OMa8QJDWfzS+L6kzkYjocEQhQOQYY+5XS+aZhIap98RH0uUoaM0yNGi43uTNn0z2Amz28GySChW30qJK+T4VWLyIAyTL5O3/T5F5wMZptEd15W6g656DCp6QY3f4NNxnMVDWWz7dwR3dYk12GRy9CxkuGocdM69LvWqnLNa4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=RWRarIA3
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 4ED344BCA42A
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=RWRarIA3
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261215110632646.YPNJ.102121.HP-Z230@nifty.com>;
          Tue, 15 Dec 2026 20:06:32 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH] Cygwin: pty: Make sure attach_mutex specific to the process
Date: Tue, 15 Dec 2026 20:06:13 +0900
Message-ID: <20261215110624.1753-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797332792;
 bh=mZpib14vpCAN+2bHmXzZFNIaYa7y+kkQvTeW6mO6dBk=;
 h=From:To:Cc:Subject:Date;
 b=RWRarIA3Jlnpn8UmuYetLjkT/F/t1+4rSblNQlDNbdGigRIrv/8BRJ84OC2LOfRg3v6BZjlq
 tQNxeiJUQ6+eib137kQhmAiATT8FnH4dd5BiO0IAQjWa7ewRUufgi3sHvuPB7v1ignhkGl2Hmx
 9e3iEHW3sVrVJmn6KVPnCHZrGg3ZOtvqpIlGvBAUD75UIPxNJFiDOco5QxMKfCTEHkeHpxGQiW
 BoCw4rwMrm2bGSXTypm+EA6BoJcbkvrGJ5xRLsfJYog7P3OEaRbKauriFHXEDezT2yVAh/sXoA
 c4osvGfFHlDw2aoVFOVC/SC7fHVoMoj/6yJx4pa+f5Uxrffw==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

The attach_mutex is used to prevent the process from changing the
console which the process is attaching, because pty code sometimes
calls attach_console_temporarily() which changes the console that
the process is attaching to. For this purpose, the mutex should be
process specific. However, currently, it is a named mutex whose
name includes the pty minor number. With this patch the attach_mutex
is created as a unnamed mutex to reflect the correct meaning.

Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/pty.cc      | 15 +++++++++------
 winsup/cygwin/local_includes/tty.h |  1 -
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index ba23afef4..03cd445dc 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -1034,10 +1034,11 @@ fhandler_pty_slave::open (int flags, mode_t)
       errmsg = "open pipe switch mutex failed, %E";
       goto err;
     }
-  if (!(attach_mutex
-	= get_ttyp ()->open_mutex (ATTACH_MUTEX, MAXIMUM_ALLOWED)))
+  if (!attach_mutex)
+    attach_mutex = CreateMutex (&sec_none_nih, FALSE, NULL);
+  if (!attach_mutex)
     {
-      errmsg = "open attach mutex failed, %E";
+      errmsg = "create attach mutex failed, %E";
       goto err;
     }
   shared_name (buf, INPUT_AVAILABLE_EVENT, get_minor ());
@@ -3141,7 +3142,8 @@ fhandler_pty_slave::fixup_after_fork (HANDLE parent)
   create_invisible_console ();
   /* attach_mutex is initialized not only in the fork() case, but also in
      the exec() case, since fixup_after_exec() calls fixup_after_fork(). */
-  attach_mutex = get_ttyp ()->open_mutex (ATTACH_MUTEX, MAXIMUM_ALLOWED);
+  if (!attach_mutex)
+    attach_mutex = CreateMutex (&sec_none_nih, FALSE, NULL);
 
   // fork_fixup (parent, inuse, "inuse");
   // fhandler_pty_common::fixup_after_fork (parent);
@@ -3816,8 +3818,9 @@ fhandler_pty_master::setup ()
   if (!(pipe_sw_mutex = CreateMutex (&sa, FALSE, buf)))
     goto err;
 
-  errstr = shared_name (buf, ATTACH_MUTEX, unit);
-  if (!(attach_mutex = CreateMutex (&sa, FALSE, buf)))
+  if (!attach_mutex)
+    attach_mutex = CreateMutex (&sec_none_nih, FALSE, NULL);
+  if (!attach_mutex)
     goto err;
 
   /* Create master control pipe which allows the master to duplicate
diff --git a/winsup/cygwin/local_includes/tty.h b/winsup/cygwin/local_includes/tty.h
index a7cce3c77..507da493b 100644
--- a/winsup/cygwin/local_includes/tty.h
+++ b/winsup/cygwin/local_includes/tty.h
@@ -22,7 +22,6 @@ details. */
 #define OUTPUT_MUTEX		"cygtty.output.mutex"
 #define INPUT_MUTEX		"cygtty.input.mutex"
 #define PIPE_SW_MUTEX		"cygtty.pipe_sw.mutex"
-#define ATTACH_MUTEX		"cygtty.attach.mutex"
 #define TTY_SLAVE_ALIVE		"cygtty.slave_alive"
 #define TTY_SLAVE_READING	"cygtty.slave_reading"
 
-- 
2.51.0

