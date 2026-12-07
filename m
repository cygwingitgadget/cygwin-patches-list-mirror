Return-Path: <SRS0=yvIy=J2=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [106.153.227.185])
	by sourceware.org (Postfix) with ESMTPS id A48A648F5248
	for <cygwin-patches@cygwin.com>; Mon,  7 Dec 2026 07:36:27 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A48A648F5248
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A48A648F5248
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.185
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796628988; cv=none;
	b=KEhTKJnD4afA3BG3BBlQ4lkL35TNRuXnFynicIwTW/3khGIR/2rb7YnLNAY2WvSUcEx3pJugZXSMXGuqR4yV98UoxaECMnPbaWGZ0XYEbpISt717kdvWuiSrLK4HE/JJNAdl08hxf7XN50EADqWceSDJmOmThGbyoyUTbUKbRNI=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796628988; c=relaxed/simple;
	bh=hIEfQJiidtb+Kn2vn9uTcmJO/nQAWwI1NyI4xIKYFrU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=PA7DBgBLH2QqAmbSHY0Ffcnii6YK7qmFd3PvFz0p0Bp66mqLeqYzOJHkdFrPj4nDWVXJH3EzMZa+fQLNhUVa1A0DLkt/YicR00JQBpdnKhETO4uObnmXhH8eK8DxDQXFpjqFMSoG8SN9EeMgNmKvNP5jjZqrHnzyJvKN+Mlq/uU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=P7R+iVq/
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A48A648F5248
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=P7R+iVq/
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261207073625899.RISW.60338.HP-Z230@nifty.com>;
          Mon, 7 Dec 2026 16:36:25 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well
Date: Mon,  7 Dec 2026 16:35:51 +0900
Message-ID: <20261207073602.4705-2-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261207073602.4705-1-takashi.yano@nifty.ne.jp>
References: <20261207073602.4705-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796628985;
 bh=nbzHpguCJ+nZmmDfVlmtD7iOavE4OcAa67Ug56jU3tk=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=P7R+iVq/tKm8alC3BCi+MRFqyeFWHaKInYNy5Yj7+z2Xmt70/5OLT3ZMoZnjH72fP8Da0vao
 grws7NBjGzU7J5rTJybbiSu1yA590RE1f2vBPYJ2qJ1lYH4/Jg5tE+kxjJUZP6FdYuRGb9z14M
 Sg9ueeCC8HNUmBRASCUmfOPjNxQ1MyeclLrQBOiUGTreMoHHvQMCKpAmD6hQED2sxNp+yE+TNZ
 FMlw5XzIsNSoE90M8KaHMlaqEkErv1lsOGNXVUT4E5SSR9DpnAnspyfE/m40K+6fjgaBZ2UCdh
 fu5dXquDQl5rTcHMnNNZzHAwF/fqxjZfPO8E+NS5o6lMUxMg==
X-Spam-Status: No, score=-10.2 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, a Ctrl-C event is sent to a non-Cygwin inferior being
debugged. However, if a non-Cygwin process is running in the
background of a PTY, Ctrl-C cannot interrupt the debuggee. Without
non-Cygwin process background, this issue does not happen. This
patch addresses the issue by also sending Ctrl-C events to Cygwin
debuggees.

Fixes: 10a3de565b1c ("Cygwin: pty: Make Ctrl-C work for non-cygwin app in GDB")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/termios.cc    | 4 ++--
 winsup/cygwin/local_includes/pinfo.h | 6 ++++++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/winsup/cygwin/fhandler/termios.cc b/winsup/cygwin/fhandler/termios.cc
index 4abfae1b2..c12ec8042 100644
--- a/winsup/cygwin/fhandler/termios.cc
+++ b/winsup/cygwin/fhandler/termios.cc
@@ -349,7 +349,7 @@ fhandler_termios::process_sigs (char c, tty* ttyp, fhandler_termios *fh)
       _pinfo *p = pids[i];
       if (c == '\003' && p && p->ctty == ttyp->ntty
 	  && (p->is_foreground_special_process (pgid)
-	      || p->is_gdb_with_foreground_non_cygwin_inferior (pgid)))
+	      || p->is_gdb_with_foreground_inferior (pgid)))
 	{
 	  /* Ctrl-C event will be sent only to the processes attaching
 	     to the same console. Therefore, attach to the console to
@@ -374,7 +374,7 @@ fhandler_termios::process_sigs (char c, tty* ttyp, fhandler_termios *fh)
 	  if (p->process_state & PID_NEW_PG)
 	    GenerateConsoleCtrlEvent (CTRL_BREAK_EVENT, p->dwProcessId);
 	  else if ((!fh || fh->need_send_ctrl_c_event ()
-		    || p->is_gdb_with_foreground_non_cygwin_inferior (pgid))
+		    || p->is_gdb_with_foreground_inferior (pgid))
 		   && !ctrl_c_event_sent)
 	    {
 	      GenerateConsoleCtrlEvent (CTRL_C_EVENT, 0);
diff --git a/winsup/cygwin/local_includes/pinfo.h b/winsup/cygwin/local_includes/pinfo.h
index 2bf3eb3bd..ee7cdee77 100644
--- a/winsup/cygwin/local_includes/pinfo.h
+++ b/winsup/cygwin/local_includes/pinfo.h
@@ -154,6 +154,12 @@ public:
     /* Below is true for GDB with non-cygwin inferior */
     return !cygwin_pid (wpid_debuggee_maybe);
   }
+  inline bool is_gdb_with_foreground_inferior (pid_t tty_pgid)
+  {
+    if (pgid == tty_pgid) /* GDB is the foreground process */
+      return false;
+    return !!wpid_debuggee_maybe;
+  }
   inline bool is_cygwin_inferior_being_debugged ()
   {
     if (cygstarted)
-- 
2.51.0

