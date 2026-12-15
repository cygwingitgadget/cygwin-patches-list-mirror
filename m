Return-Path: <SRS0=TXAR=KC=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.181])
	by sourceware.org (Postfix) with ESMTPS id 51C434C08F94
	for <cygwin-patches@cygwin.com>; Tue, 15 Dec 2026 11:06:52 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 51C434C08F94
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 51C434C08F94
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.181
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797332812; cv=none;
	b=YihFz2Fc+vc8k3Spmvxr2sTwGn0KxC1CRvfmKElcURO64tcCBnB+1q93ymAgA+1O+06NbuL+UuJgNdYq5wtwff0ETCxYkbCw8TUsP1nhc7jUUC0p5Hu5IE8dojyDs8Kv2h4Onk7rpqCqx9pFbbMXjr8khKWYeLflDU0nbjkwnyg=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797332812; c=relaxed/simple;
	bh=kf/UG3RFlYs2hPZUc2y8tgjPZNiO28loUHMCeFIw3WA=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=IWVs9FOhDCzuKpDxQTlFoqAcnxcSrN8lyDe1GnxJ3pkPt2kdDXqKqVt2KYajpnweC+Hhca2+Z0sRyQt7xlEzwiqLqKLo9aeMSbTnDR9Vt25tbACs4ve2exsKSTI4uNJCu3tDk4GHPd8CIHhvZFkUoU7egB1bfMYSbbED5gsx+rc=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=QNADP542
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 51C434C08F94
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=QNADP542
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261215110650373.YPQC.102121.HP-Z230@nifty.com>;
          Tue, 15 Dec 2026 20:06:50 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock
Date: Tue, 15 Dec 2026 20:06:14 +0900
Message-ID: <20261215110624.1753-2-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261215110624.1753-1-takashi.yano@nifty.ne.jp>
References: <20261215110624.1753-1-takashi.yano@nifty.ne.jp>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797332810;
 bh=vZTITOSuhUVFp9hAL9KWeKFAq+ETI47lOffe7Wqkfvw=;
 h=From:To:Cc:Subject:Date:In-Reply-To;
 b=QNADP542E8+tIjVfAZzo+iG0US9jw9iKXFNYpp3kDAz6ZYFg8gh9lWB7nudUYyOTrq4n+TIU
 wdIWNUkP+d+UheZYXsw+bzKOaRiFPIqcAoRx/z/CRmH4qaUIg23FU+0YlQMiiaEtqj53j5wRh9
 pJY5pWu+I8p33ZyAkoCGPkUN6DP6rJlRfIUpGGl5wH7s1XUfoME8bgoFaYtYyZuFGnLMRw2kv7
 bX91Z4AgePq3KtmDvMIGjCvfsle+k7BYr+e5lUqbCtkJBXGbkbwviFy+se8QkBnw/4bJevx8Nv
 iOy5DJN9ILXH36dFw5mKLDySwcx1BkzWx1GMPWnUMG24yvhg==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, mutex_timeout is used for waiting timeout of input_mutex.
This addresses gdb deadlock occured when gdb suspends its degubbee
while the debuggee owns input_mutex. However, for pipe_sw_mutex,
the cygwin code uses INFINITE though the same can potentially happen.
Gdb usually calls setpgid() when it suspends/resumes debuggee which
attempt to acquire pipe_sw_mutex as well as input_mutex, so there is
a risk of deadlock. This patch adopts mutex_timeout for pipe_sw_mutex
as well.

Fixes: f20641789427 ("Cygwin: pty: Reduce unecessary input transfer.")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/pty.cc | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index 53790d8a2..ba23afef4 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -1422,7 +1422,7 @@ fhandler_pty_slave::reset_switch_to_nat_pipe (void)
 		   Therefore, never close pseudo console here. */
 		return;
 	      bool need_restore_handles = get_ttyp ()->pcon_activated;
-	      WaitForSingleObject (pipe_sw_mutex, INFINITE);
+	      WaitForSingleObject (pipe_sw_mutex, mutex_timeout);
 	      if (get_ttyp ()->pcon_activated)
 		close_pseudoconsole (get_ttyp ());
 	      else
@@ -4947,7 +4947,7 @@ fhandler_pty_slave::setup_for_non_cygwin_app (bool nopcon,
 					      const WCHAR *envblock,
 					      bool stdin_is_ptys)
 {
-  WaitForSingleObject (pipe_sw_mutex, INFINITE);
+  WaitForSingleObject (pipe_sw_mutex, mutex_timeout);
   if (disable_pcon || !term_has_pcon_cap (envblock))
     nopcon = true;
   /* Setting switch_to_nat_pipe is necessary even if pseudo console
@@ -4988,7 +4988,7 @@ fhandler_pty_slave::cleanup_for_non_cygwin_app (handle_set_t *p, tty *ttyp,
 						DWORD force_switch_to)
 {
   ttyp->wait_fwd ();
-  WaitForSingleObject (p->pipe_sw_mutex, INFINITE);
+  WaitForSingleObject (p->pipe_sw_mutex, mutex_timeout);
   WaitForSingleObject (p->input_mutex, mutex_timeout);
   if (nat_pipe_owner_self (ttyp->nat_pipe_owner_pid))
     {
@@ -5026,7 +5026,7 @@ fhandler_pty_slave::setpgid_aux (pid_t pid)
 {
   reset_switch_to_nat_pipe ();
 
-  WaitForSingleObject (pipe_sw_mutex, INFINITE);
+  WaitForSingleObject (pipe_sw_mutex, mutex_timeout);
   WaitForSingleObject (input_mutex, mutex_timeout);
   bool was_nat_fg = get_ttyp ()->nat_fg (tc ()->pgid);
   bool nat_fg = get_ttyp ()->nat_fg (pid);
@@ -5085,7 +5085,7 @@ fhandler_pty_slave::release_ownership_of_nat_pipe (tty *ttyp,
       && nat_pipe_owner_self (ttyp->nat_pipe_owner_pid))
     {
       fhandler_pty_master *ptym = (fhandler_pty_master *) fh;
-      WaitForSingleObject (ptym->pipe_sw_mutex, INFINITE);
+      WaitForSingleObject (ptym->pipe_sw_mutex, mutex_timeout);
       if (ttyp->pcon_activated)
 	/* Do not acquire/release_attach_mutex() here because
 	   it has done in fhandler_termios::process_sigs(). */
-- 
2.51.0

