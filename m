Return-Path: <SRS0=lcoE=JY=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id C06944C0EC50
	for <cygwin-patches@cygwin.com>; Sat,  5 Dec 2026 23:32:53 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C06944C0EC50
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C06944C0EC50
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796513574; cv=none;
	b=G1KcR1jwci4qenz/FVK9P2m8kPDjKH4vMSs6Ol5ucm4w0xOETFmXXoB1yOdmT8Eipi3NgqcpKXqBZhM0pVnPb6YKRRywxUrVIZBH0HBQeicjPP/H1s53PgBivqILEy4jB5Nx2fL0W+mgHpiK+zTAUxqaolBlR4eIZtiTS2FozeE=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796513574; c=relaxed/simple;
	bh=WJjclsS0942gZpfcCPfi1TTbCrrlPzXaetjFqeeWnso=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=ropJHed+1r4ui+axfLD6KBxGvKCXZ1BB+CwAFjLsVPV4y7Quz0E/2BtTul3N8MVjsRTD0zONe1kOVDP3U9mNH8Ol8EH0UMahWi7FV7GnkjfsmoLpWXuT2QSvn0sw6zqLg/hnd068yys7hORdzJ/Q9/gzZ6wZPq08wvGXEIKMABg=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=PJ7znKBU
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C06944C0EC50
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=PJ7znKBU
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261205233251240.HHKG.117312.HP-Z230@nifty.com>;
          Sun, 6 Dec 2026 08:32:51 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it
Date: Sun,  6 Dec 2026 08:32:31 +0900
Message-ID: <20261205233242.182-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796513571;
 bh=iV1LDqbZt1LEZ5TkcygEa/sjjd2HE4fqufg9AycTNmM=;
 h=From:To:Cc:Subject:Date;
 b=PJ7znKBUWu3ybWwR65l7K6OazWe3pyu4MYpJfNUkapEZHUfvGm2+yeY2H3/++STyXbpwPLAk
 o76jRRSTEtO5EMjkLwka5ugAExHUdw3t/9gLaobEA2NAWcZkNg3Gkb0TkXHJCq0NfW074XYinX
 vA0HIaQLhAXZlcanshbNr8n5v7yauDUEKdo0eqqgu2/JrWEJwOqLePUS4t/z+0aitfi16EUlWm
 zad2O1IFB/BS3uQetyqXz0dAmZqVz4jIFU9cbUIuyftXWaFXlby1DPNTTiT1/VazH2pWyT2k7I
 ClfEEuvvGBUXPKFKdgnWYfLyS1pxypJzlXMApQWcRNyBCYag==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP,T_FILL_THIS_FORM_SHORT shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, win32 input mode request from pseudo console is omitted
to avoid incorrect Ctrl-C handling. This patch makes pty handle win32
input mode properly instead of removing that sequence (SCI?9001h/l)
from the output of the pseudo console.

Fixes: b7541ef1242a ("Cygwin: pty: Omit win32-input-mode sequence from pseudo console")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
v2: Remove SCI?9001h/l if the foreground process is cygwin process.
v3: Toggle win32 input mode based on pty_input_state in transfer_input().
v4: Add missing initialization for win32input_mode.
v5: Disable win32 input mode before calling transfer_input() in
    cleanup_for_non_cygwin_app().
    Check if the terminal has win32-input-mode and remember the result.
v6: Filter the response for CSI?9001$p in master::write().
    Decode win32 input mode sequences when a cygwin app is foreground
    instead of toggling win32 input mode.
v7: Wait for CSI?9001l when pcon is closed while win32 input mode is
    enabled.
v8: Clear checking_win32input_mode and eow32i when waiting timeout.
    Make surrogate first fhandler_pty_master member.
    Handle return value of process_sigs() in win32input mode handling.
    Make win32input_mode volatile.

 winsup/cygwin/fhandler/pty.cc           | 321 ++++++++++++++++++++++--
 winsup/cygwin/local_includes/fhandler.h |  18 +-
 winsup/cygwin/local_includes/tty.h      |   4 +
 winsup/cygwin/tty.cc                    |   4 +
 4 files changed, 324 insertions(+), 23 deletions(-)

diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index f06058c13..a6b8ff159 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -2434,6 +2434,16 @@ fhandler_pty_master::close (int flag)
 	      helper_h_process = 0;
 	      helper_goodbye = NULL;
 	    }
+	  /* If master is closed without client cleanup, the master
+	     process no longer forward the data from master pty to
+	     parent tty because it is on the closing phase. So it
+	     is necessary to write to parent tty directly here. */
+	  if (get_ttyp ()->win32input_mode && cygheap && cygheap->ctty)
+	    {
+	      DWORD n;
+	      WriteFile (cygheap->ctty->get_output_handle (),
+			 "\033[?9001l", 8, &n, NULL);
+	    }
 	}
     }
 
@@ -2513,13 +2523,175 @@ fhandler_pty_master::line_edit_maybe (const char *ptr, size_t len,
     return line_edit (ptr, len, ti, n);
 }
 
+#define ALT_PRESSED (LEFT_ALT_PRESSED | RIGHT_ALT_PRESSED)
+#define CTRL_PRESSED (LEFT_CTRL_PRESSED | RIGHT_CTRL_PRESSED)
+
+static bool
+decode_win32input (char *buf, int a[6], size_t &len,
+		   tty *ttyp, fhandler_pty_master *fh)
+{
+  len = 0;
+  char tmp[16];
+  INPUT_RECORD r;
+  r.EventType = KEY_EVENT;
+  r.Event.KeyEvent.wVirtualKeyCode = a[0];
+  r.Event.KeyEvent.wVirtualScanCode = a[1];
+  r.Event.KeyEvent.uChar.UnicodeChar = a[2];
+  r.Event.KeyEvent.bKeyDown = a[3];
+  r.Event.KeyEvent.dwControlKeyState = a[4];
+  r.Event.KeyEvent.wRepeatCount = a[5];
+  if (r.Event.KeyEvent.bKeyDown == 1
+      /* Do not check bKeyDown for surrogate
+	 pair because it is 0 in legacy console */
+      || r.Event.KeyEvent.uChar.UnicodeChar > 0xff)
+    {
+      DWORD ctrl_key_state =
+	r.Event.KeyEvent.dwControlKeyState;
+      WCHAR wc = r.Event.KeyEvent.uChar.UnicodeChar;
+      int nread = 0;
+      if (fh->surrogate_first ()  && wc && (wc < 0xdc00 || wc > 0xdfff))
+	{ /* Broken surrogate pair. Flush surrogate_first. */
+	  nread = sys_wcstombs (tmp, 16, &fh->surrogate_first (), 1);
+	  memcpy (buf + len, tmp, nread);
+	  len += nread;
+	  fh->surrogate_first () = 0;
+	}
+      if (wc && wc <= 0xff)
+	{
+	  /* Allow Ctrl-Space to emit ^@ */
+	  if (r.Event.KeyEvent.wVirtualKeyCode == ' '
+	      && (ctrl_key_state & CTRL_PRESSED)
+	      && !(ctrl_key_state & ALT_PRESSED))
+	    buf[len++] = '\0';
+	  else
+	    {
+	      if ((ctrl_key_state & ALT_PRESSED)
+		  && wc <= 0x7f)
+		buf[len++] = '\033'; /* Meta */
+	      buf[len++] = r.Event.KeyEvent.uChar.AsciiChar;
+	    }
+	}
+      else if (wc)
+	{
+	  nread = 0;
+	  if (fh->surrogate_first ())
+	    {
+	      /* handle surrogate pairs */
+	      WCHAR pair[2] = { fh->surrogate_first (), wc };
+	      nread = sys_wcstombs (tmp, 16, pair, 2);
+	      fh->surrogate_first () = 0;
+	    }
+	  else if (wc >= 0xd800 && wc <= 0xdbff)
+	    fh->surrogate_first () = wc;
+	  else
+	    nread = sys_wcstombs (tmp, 16, &wc, 1);
+	  if (nread)
+	    {
+	      memcpy (buf + len, tmp, nread);
+	      len += nread;
+	    }
+	}
+      else
+	{ /* arrow/function keys */
+	  /* FIXME:
+	     The current code generates cygwin terminal
+	     sequence rather than xterm sequence. */
+	  const char *add =
+	    fhandler_console::get_nonascii_key (r, tmp);
+	  if (add)
+	    {
+	      size_t add_len = strlen (add);
+	      memcpy (buf + len, add, add_len);
+	      len += add_len;
+	    }
+	}
+    }
+  return true;
+}
+
+static bool
+handle_win32input_for_pcon (char *buf, int a[6], size_t &len,
+			    tty *ttyp, fhandler_pty_master *fh)
+{
+  bool ret = false;
+  decode_win32input (buf, a, len, ttyp, fh);
+  for (size_t i = 0; i < len; i++)
+    {
+      fhandler_termios::process_sig_state r =
+	fhandler_termios::process_sigs (buf[i], ttyp, fh);
+      if (r == fhandler_termios::done_with_debugger ||
+	  (r == fhandler_termios::signalled
+	   && !(ttyp->ti.c_lflag & NOFLSH) && buf[i] != '\003'))
+	ret = true;
+    }
+  len = 0;
+  return ret;
+}
+
+bool
+fhandler_pty_master::handle_win32input (char *buf, char c, size_t &len,
+	bool (*func)(char *, int *, size_t &, tty *, fhandler_pty_master *))
+{
+  len = 0;
+  if (c == '\033' || w32i_idx)
+    {
+      if (c == '\033')
+	{
+	  if (w32i_idx)
+	    {
+	      memcpy (buf, w32i_buf, w32i_idx);
+	      len += w32i_idx;
+	    }
+	  w32i_idx = 0;
+	}
+      w32i_buf[w32i_idx++] = c;
+      w32i_buf[w32i_idx] = '\0';
+      bool do_flush = false;
+      if (c == '_')
+	{
+	  int a[6];
+	  if (sscanf (w32i_buf, "\033[%d;%d;%d;%d;%d;%d_",
+		      a, a + 1, a + 2, a + 3, a + 4, a + 5) == 6)
+	    {
+	      size_t inc;
+	      if (func (buf + len, a, inc, get_ttyp (), this))
+		w32i_idx = 0;
+	      else
+		do_flush = true;
+	      len += inc;
+	    }
+	  else
+	    do_flush = true;
+	}
+      else if (c == 'R' && get_ttyp ()->eow32i)
+	{
+	  int x, y;
+	  if (sscanf (w32i_buf, "\033[%d;%dR", &y, &x) == 2)
+	    {
+	      get_ttyp ()->eow32i = false;
+	      w32i_idx = 0;
+	    }
+	}
+      else if (isalpha (c))
+	do_flush = true;
+      if (do_flush || w32i_idx == sizeof (w32i_buf) - 1)
+	{
+	  memcpy (buf + len, w32i_buf, w32i_idx);
+	  len += w32i_idx;
+	  w32i_idx = 0;
+	}
+      return true;
+    }
+  return false;
+}
+
 ssize_t
 fhandler_pty_master::write (const void *ptr, size_t len)
 {
   size_t orig_len = len;
 
   ssize_t ret;
-  char *p = (char *) ptr;
+  const char *p = (const char *) ptr;
   termios &ti = tc ()->ti;
 
   bg_check_types bg = bg_check (SIGTTOU);
@@ -2531,7 +2703,9 @@ fhandler_pty_master::write (const void *ptr, size_t len)
   get_ttyp ()->discard_input = false;
 
   int pcon_start_mode =
-    get_ttyp ()->pcon_start ? 1 : (get_ttyp ()->pcon_start_csi_c ? 2 : 0);
+    get_ttyp ()->pcon_start ? 1 :
+    get_ttyp ()->pcon_start_csi_c ? 2 :
+    get_ttyp ()->checking_win32input_mode ? 3 : 0;
 
   /* This input transfer is needed when cygwin-app which is started from
      non-cygwin app is terminated while pseudo console is disabled. */
@@ -2559,6 +2733,7 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 	 pseudo console sometimes does not recognize it.  Therefore,
 	 put them together into wpbuf and write all at once. */
       /* Do the same for CSIc. */
+      /* Do the same for CSI?9001$p as well */
       static const int wpbuf_len = 64; /* Enough space for CSIc response */
       static char wpbuf[wpbuf_len];
       static int ixput = 0;
@@ -2604,6 +2779,11 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 	      get_ttyp ()->pcon_start_csi_c = false;
 	      state = 2;
 	    }
+	  if (state == 1 && wp_tid == _my_tls.thread_id && p[i] == 'y')
+	    {
+	      get_ttyp ()->checking_win32input_mode = false;
+	      state = 2;
+	    }
 	  if (state == 2)
 	    {
 	      /* req_fixup_pcon_cur_pos is true if "ESC[6n" was sent
@@ -2625,13 +2805,14 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 	      ixput = 0;
 	      state = 0;
 	      wp_tid = 0;
-	      if (!get_ttyp ()->pcon_start && !get_ttyp ()->pcon_start_csi_c)
+	      if (!get_ttyp ()->pcon_start && !get_ttyp ()->pcon_start_csi_c
+		  && !get_ttyp ()->checking_win32input_mode)
 		break;
 	    }
 	}
       ReleaseMutex (input_mutex);
 
-      if (pcon_start_mode
+      if (pcon_start_mode && pcon_start_mode <= 2
 	  && !get_ttyp ()->pcon_start && !get_ttyp ()->pcon_start_csi_c)
 	{ /* Pseudo console initialization has been done in above code. */
 	  WaitForSingleObject (input_mutex, mutex_timeout);
@@ -2674,6 +2855,9 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 	return orig_len;
     }
 
+  tmp_pathbuf tp;
+  char *buf = tp.c_get ();
+  size_t nlen;
   /* Write terminal input to to_slave_nat pipe instead of output_handle
      if current application is native console application. */
   WaitForSingleObject (input_mutex, mutex_timeout);
@@ -2681,9 +2865,7 @@ fhandler_pty_master::write (const void *ptr, size_t len)
       && get_ttyp ()->pty_input_state == tty::to_nat)
     { /* Reaches here when non-cygwin app is foreground and pseudo console
 	 is activated. */
-      tmp_pathbuf tp;
-      char *buf = tp.c_get ();
-      size_t nlen = len;
+      nlen = len;
       if (get_ttyp ()->term_code_page != CP_UTF8)
 	{
 	  static mbstate_t mbp;
@@ -2731,9 +2913,18 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 	    GetConsoleMode (h_pcon_in_dupped, &cons_mode);
 	}
 
+      char *buf2 = tp.c_get ();
       len = nlen;
-      for (size_t i = 0, j = 0; i < len; i++)
+      nlen = 0;
+      for (size_t i = 0; i < len; i++)
 	{
+	  size_t inc;
+	  if (handle_win32input (buf2 + nlen, buf[i], inc,
+				 handle_win32input_for_pcon))
+	    {
+	      nlen += inc;
+	      continue;
+	    }
 	  process_sig_state r = process_sigs (buf[i], get_ttyp (), this);
 	  if (r != done_with_debugger &&
 	      (r != signalled || (ti.c_lflag & NOFLSH) || buf[i] == '\003'))
@@ -2745,20 +2936,48 @@ fhandler_pty_master::write (const void *ptr, size_t len)
 		   not happen if ENABLE_VIRTUAL_TERMINAL_INPUT is set. */
 		if (c == '\010') /* Ctrl-H */
 		  c = '\177';  /* Backspace */
-	      buf[j++] = c;
+	      buf2[nlen++] = c;
 	    }
-	  else
-	    nlen--;
 	}
 
       DWORD n;
       if (nlen)
-	WriteFile (to_slave_nat, buf, nlen, &n, NULL);
+	WriteFile (to_slave_nat, buf2, nlen, &n, NULL);
       ReleaseMutex (input_mutex);
 
       return orig_len;
     }
 
+  p = (const char *) ptr;
+  if (get_ttyp ()->win32input_mode
+      && get_ttyp ()->pty_input_state == tty::to_cyg)
+    {
+      nlen = 0;
+      for (size_t i = 0; i < len; i++)
+	{
+	  size_t inc;
+	  line_edit_status status;
+	  if (handle_win32input (buf, p[i], inc, decode_win32input))
+	    status = line_edit (buf, inc, ti, &ret);
+	  else
+	    {
+	    /* not a win32 input mode sequence */
+	      inc = 1;
+	      status = line_edit (p + i, inc, ti, &ret);
+	    }
+	  if (status > line_edit_signalled && status != line_edit_pipe_full)
+	    {
+	      ReleaseMutex (input_mutex);
+	      return -1;
+	    }
+	  if (ret < (ssize_t) inc)
+	    break;
+	  nlen = i + 1;
+	}
+      ReleaseMutex (input_mutex);
+      return nlen;
+    }
+
   /* The code path reaches here when pseudo console is not activated
      or cygwin process is foreground even though pseudo console is
      activated. */
@@ -3238,8 +3457,7 @@ fhandler_pty_master::workarounds_for_pseudo_console_output (char *outbuf,
 	      }
 	    state = 0;
 	  }
-	else if (saw_question_mark
-		 && (arg == 9001 || arg == 1004)
+	else if (saw_question_mark && arg == 1004
 		 && (outbuf[i] == 'h' || outbuf[i] == 'l'))
 	  {
 	    memmove (&outbuf[start_at], &outbuf[i+1], rlen-i-1);
@@ -3247,6 +3465,15 @@ fhandler_pty_master::workarounds_for_pseudo_console_output (char *outbuf,
 	    i = start_at - 1;
 	    state = 0;
 	  }
+	else if (saw_question_mark && ttyp->has_win32input_mode
+		 && arg == 9001 && (outbuf[i] == 'h' || outbuf[i] == 'l'))
+	  {
+	    if (outbuf[i] == 'h')
+	      ttyp->win32input_mode = true;
+	    else if (ttyp->win32input_mode)
+	      ttyp->eow32i = true;
+	    state = 0;
+	  }
 	else if (outbuf[i] == '\033')
 	  {
 	    start_at = i;
@@ -3409,6 +3636,15 @@ wait_event:
 	      ptr += written;
 	      wlen = (rlen -= written);
 	    }
+	  if (p->ttyp->eow32i)
+	    {
+	      WriteFile(p->to_master, "\033[6n", 4, &written, NULL);
+	      DWORD t0 = GetTickCount ();
+	      while (p->ttyp->eow32i && GetTickCount () - t0 < 100)
+		Sleep (1);
+	      p->ttyp->eow32i = false; /* for timeout */
+	      p->ttyp->win32input_mode = false;
+	    }
 	  continue;
 	}
 
@@ -4245,6 +4481,9 @@ fhandler_pty_slave::close_pseudoconsole (tty *ttyp, DWORD force_switch_to)
 	  /* HeapFree() will be called in ClosePseudoConsole() */
 	  ClosePseudoConsole ((HPCON) hp);
 	  CloseHandle (ttyp->h_pcon_conhost_process);
+	  DWORD t0 = GetTickCount ();
+	  while (ttyp->win32input_mode && GetTickCount () - t0 < 100)
+	    Sleep (1);
 	  ttyp->pcon_activated = false;
 	  ttyp->switch_to_nat_pipe = false;
 	  ttyp->nat_pipe_owner_pid = 0;
@@ -4349,6 +4588,46 @@ fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
   get_ttyp ()->has_csi6n = true;
   get_ttyp ()->pcon_cap_checked = true;
 
+  /* Check for win32 input mode */
+  WaitForSingleObject (input_mutex, mutex_timeout);
+  /* checking_win32input_mode will be cleared in master write() */
+  get_ttyp ()->checking_win32input_mode = true;
+  WriteFile (get_output_handle (), "\033[?9001h", 8, &n, NULL);
+  WriteFile (get_output_handle (), "\033[?9001$p", 9, &n, NULL);
+  WriteFile (get_output_handle (), "\033[?9001l", 8, &n, NULL);
+  ReleaseMutex (input_mutex);
+  p = buf;
+  len = sizeof (buf) - 1;
+  wait_cnt = 0;
+  do
+    {
+      if (::bytes_available (n, get_handle_nat ()) && n)
+	{
+	  ReadFile (get_handle_nat (), p, len, &n, NULL);
+	  p += n;
+	  len -= n;
+	  *p = '\0';
+	  char *p1 = strrchr (buf, '\033');
+	  int a1, a2;
+	  char c, d;
+	  if (p1 == NULL
+	      || sscanf (p1, "\033[?%d;%d%c%c", &a1, &a2, &c, &d) != 4
+	      || a1 != 9001 || c != '$' || d != 'y')
+	    continue;
+	  get_ttyp ()->has_win32input_mode = (a2 == 1);
+	  break;
+	}
+      else if (++wait_cnt > 100) /* Timeout */
+	{
+	  get_ttyp ()->checking_win32input_mode = false;
+	  get_ttyp ()->has_win32input_mode = false;
+	  break;
+	}
+      else
+	Sleep (1);
+    }
+  while (len);
+
   return true;
 
 not_has_csi6n:
@@ -4410,8 +4689,6 @@ fhandler_pty_master::get_master_fwd_thread_param (master_fwd_thread_param_t *p)
   SetEvent (thread_param_copied_event);
 }
 
-#define ALT_PRESSED (LEFT_ALT_PRESSED | RIGHT_ALT_PRESSED)
-#define CTRL_PRESSED (LEFT_CTRL_PRESSED | RIGHT_CTRL_PRESSED)
 void
 fhandler_pty_slave::transfer_input (tty::xfer_dir dir, HANDLE from, tty *ttyp,
 				    HANDLE input_available_event,
@@ -4733,7 +5010,17 @@ fhandler_pty_slave::cleanup_for_non_cygwin_app (handle_set_t *p, tty *ttyp,
     }
   ReleaseMutex (p->input_mutex);
   if (ttyp->pcon_activated)
-    close_pseudoconsole (ttyp, force_switch_to);
+    {
+      close_pseudoconsole (ttyp, force_switch_to);
+      if (ttyp->win32input_mode) /* For safety */
+	{
+	  DWORD n;
+	  pinfo master (ttyp->master_pid);
+	  HANDLE to_master = get_handle_from_process (master->dwProcessId,
+						      ttyp->to_master ());
+	  WriteFile(to_master, "\033[?9001l", 8, &n, NULL);
+	}
+    }
   else
     hand_over_only (ttyp, force_switch_to);
   ReleaseMutex (p->pipe_sw_mutex);
diff --git a/winsup/cygwin/local_includes/fhandler.h b/winsup/cygwin/local_includes/fhandler.h
index d37c604f2..a8293df48 100644
--- a/winsup/cygwin/local_includes/fhandler.h
+++ b/winsup/cygwin/local_includes/fhandler.h
@@ -1937,7 +1937,13 @@ class fhandler_termios: public fhandler_base
   virtual void release_input_mutex_if_necessary (void) {};
   virtual void discard_input () {};
   dev_t dev_referred_via;
+  static bool process_alive (DWORD pid);
+  static DWORD get_console_process_id (DWORD pid, bool match,
+				       bool cygwin = false,
+				       bool stub_only = false,
+				       bool nat = false);
 
+ public:
   /* Result status of processing keys in process_sigs(). */
   enum process_sig_state {
     signalled, /* Signalled normally */
@@ -1948,13 +1954,7 @@ class fhandler_termios: public fhandler_base
     done_with_debugger /* The key was processed (CTRL_C_EVENT was sent)
 			  for inferior of GDB. */
   };
-  static bool process_alive (DWORD pid);
-  static DWORD get_console_process_id (DWORD pid, bool match,
-				       bool cygwin = false,
-				       bool stub_only = false,
-				       bool nat = false);
 
- public:
   virtual pid_t tc_getpgid () { return 0; };
   tty_min*& tc () {return _tc;}
   fhandler_termios () :
@@ -2589,6 +2589,9 @@ private:
   HANDLE helper_h_process;
   HANDLE h_pcon_in_dupped;
   DWORD nat_pipe_owner_pid_dupped;
+  char w32i_buf[64];
+  int w32i_idx;
+  WCHAR surrogate_prev;
 
 public:
   HANDLE get_echo_handle () const { return echo_r; }
@@ -2657,6 +2660,9 @@ public:
   line_edit_status line_edit_maybe (const char *p, size_t len, termios&,
 				    ssize_t *n);
   void fixup_pcon_cursor_position (int x, int y);
+  bool handle_win32input (char *, char, size_t &,
+      bool (*func) (char *, int *, size_t &, tty *, fhandler_pty_master *));
+  WCHAR& surrogate_first () { return surrogate_prev; }
 };
 
 class fhandler_dev_null: public fhandler_base
diff --git a/winsup/cygwin/local_includes/tty.h b/winsup/cygwin/local_includes/tty.h
index c5102eb81..a7cce3c77 100644
--- a/winsup/cygwin/local_includes/tty.h
+++ b/winsup/cygwin/local_includes/tty.h
@@ -146,6 +146,10 @@ private:
   bool discard_input;
   bool stop_fwd_thread;
   bool req_fixup_pcon_cur_pos;
+  bool has_win32input_mode;
+  volatile bool win32input_mode;
+  volatile bool eow32i;
+  bool checking_win32input_mode;
 
 public:
   HANDLE from_master_nat () const { return _from_master_nat; }
diff --git a/winsup/cygwin/tty.cc b/winsup/cygwin/tty.cc
index ba65aca3d..e44261c38 100644
--- a/winsup/cygwin/tty.cc
+++ b/winsup/cygwin/tty.cc
@@ -306,6 +306,10 @@ tty::init ()
   last_sig = 0;
   discard_input = false;
   stop_fwd_thread = false;
+  has_win32input_mode = false;
+  win32input_mode = false;
+  eow32i = false;
+  checking_win32input_mode = false;
 }
 
 HANDLE
-- 
2.51.0

