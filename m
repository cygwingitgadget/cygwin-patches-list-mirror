Return-Path: <SRS0=KZKO=JT=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [106.153.227.121])
	by sourceware.org (Postfix) with ESMTPS id F0C1F4B7A1DF
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 11:43:08 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org F0C1F4B7A1DF
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org F0C1F4B7A1DF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.121
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796038989; cv=none;
	b=I5PFU/oJbYrPGi+iWT3QTHrWA8ddObkCwD4qwnHEU3Gzv6dqWTO9xdUDGrC4tzirzyyf5eQnXLX/XIdMeUTsVQQNuyMA1PVjz9sR0m40SEV4J9dr90wWia0yIaFoHHNDpjqvvWM9l41bNxNdQkUtVFMWB9RvTaL1J88OqXGsKc0=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796038989; c=relaxed/simple;
	bh=HZBcC1YCtuziJuUsHFT30JDrCN39VnCzd3xi3Wajo90=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=auoRX92NBFX+Ju6jpdkJAyK37nhbYh4nRPeTs2vyJU5YOetCcD61Y1uGbBFBLTYjsdV4O0PMz5Nhdo/YfJgjMvYdwKow6dy1kPJKhxh+T3cwJ+GZtPx2gprwuvyWITXRxFzTcoIcAT7GI/re1yhIkxfIS+u2LM0rcIxtE4tFqEA=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=IYW992au
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org F0C1F4B7A1DF
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=IYW992au
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261130114306327.YEAM.60338.HP-Z230@nifty.com>;
          Mon, 30 Nov 2026 20:43:06 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability
Date: Mon, 30 Nov 2026 20:42:44 +0900
Message-ID: <20261130114259.192-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796038986;
 bh=+sgWqofUN4hOTMtiV2AEi/cL5VIXjWfZvVoJHe+HiZM=;
 h=From:To:Cc:Subject:Date;
 b=IYW992auZ6PVQoIAjP/HXM781QFGN9JxCVndD8RNjCEdTg8NBgLR5Vbo0Yob2Z/m6zFWNHq+
 KpS3zQ6VRQdJtZIufKJeDozyZTLk7wOj7Y5i68MhXefRDmaYaD4FrtA5o2q95ybp4ewu2zxvkq
 SJG7M/IMdgY2vmVMBdfVD3fEd7qWszVqejdwqCG8EqnK3KP1RFQs9FjW5LVkAds/NjVbltIDFz
 GhhAowzuJ3XMIeg9shQ3ayCjowqB6dbFdvflj/mdlKnkr8D00U3EOnNBLuIoV5zBA86Fa9xUoP
 MaWIi3MgP15047NngjoxvSZNST2HNhXbT82KNtU5YiNALSDw==
X-Spam-Status: No, score=-10.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, pty checks whether the terminal has ANSI escape sequences
support which is needed by pseudo console using terminfo. If not, pty
does not start psuedo console. However, it does not seem natural for
a POSIX emulation layer to refer to terminfo. This patch disables
terminfo lookups and relying solely on checking the CSI6n responce
with a timeout.

Fixes: 4e08fe42c9f3 ("Cygwin: pty: Disable pseudo console if TERM does not have CSI6n.")
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/pty.cc | 85 +++++++----------------------------
 1 file changed, 16 insertions(+), 69 deletions(-)

diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index 6d0183f5d..f06058c13 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -4274,80 +4274,32 @@ fhandler_pty_slave::close_pseudoconsole (tty *ttyp, DWORD force_switch_to)
     }
 }
 
-static bool
-has_ansi_escape_sequences (const WCHAR *env)
+bool
+fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
 {
+  if (get_ttyp ()->pcon_cap_checked)
+    return get_ttyp ()->has_csi6n;
+
   /* Retrieve TERM name */
   const char *term = NULL;
   char term_str[260];
   if (env)
     {
-    for (const WCHAR *p = env; *p != L'\0'; p += wcslen (p) + 1)
-      if (swscanf (p, L"TERM=%236s", term_str) == 1)
-	{
-	  term = term_str;
-	  break;
-	}
+      for (const WCHAR *p = env; *p != L'\0'; p += wcslen (p) + 1)
+	if (swscanf (p, L"TERM=%236s", term_str) == 1)
+	  {
+	    term = term_str;
+	    break;
+	  }
     }
   else
     term = getenv ("TERM");
 
-  if (!term)
-    return false;
-
-  /* If cursor_home is not "\033[H", terminal is not supposed to
-     support ANSI escape sequences. */
-  char tinfo[260];
-  __small_sprintf (tinfo, "/usr/share/terminfo/%02x/%s", term[0], term);
-  path_conv path (tinfo);
-  WCHAR wtinfo[260];
-  path.get_wide_win32_path (wtinfo);
-  HANDLE h;
-  h = CreateFileW (wtinfo, GENERIC_READ, FILE_SHARE_READ,
-		   NULL, OPEN_EXISTING, 0, NULL);
-  if (h == NULL)
-    return false;
-  char terminfo[4096];
-  DWORD n;
-  ReadFile (h, terminfo, sizeof (terminfo), &n, 0);
-  CloseHandle (h);
-
-  int num_size = 2;
-  if (*(int16_t *)terminfo == 01036 /* MAGIC2 */)
-    num_size = 4;
-  const int name_pos = 12; /* Position of terminal name */
-  const int name_size = *(int16_t *) (terminfo + 2);
-  const int bool_count = *(int16_t *) (terminfo + 4);
-  const int num_count = *(int16_t *) (terminfo + 6);
-  const int str_count = *(int16_t *) (terminfo + 8);
-  const int str_size = *(int16_t *) (terminfo + 10);
-  const int cursor_home = 12; /* cursor_home entry index */
-  if (cursor_home >= str_count)
-    return false;
-  int str_idx_pos = name_pos + name_size + bool_count + num_size * num_count;
-  if (str_idx_pos & 1)
-    str_idx_pos ++;
-  const int16_t *str_idx = (int16_t *) (terminfo + str_idx_pos);
-  const char *str_table = (const char *) (str_idx + str_count);
-  if (str_idx + cursor_home >= (int16_t *) (terminfo + n))
-    return false;
-  if (str_idx[cursor_home] == -1)
-    return false;
-  const char *cursor_home_str = str_table + str_idx[cursor_home];
-  if (cursor_home_str >= str_table + str_size)
-    return false;
-  if (cursor_home_str >= terminfo + n)
-    return false;
-  if (strcmp (cursor_home_str, "\033[H") != 0)
-    return false;
-  return true;
-}
-
-bool
-fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
-{
-  if (get_ttyp ()->pcon_cap_checked)
-    return get_ttyp ()->has_csi6n;
+  if (!term || !*term || strcmp (term, "dumb") == 0)
+    {
+      get_ttyp ()->pcon_cap_checked = true;
+      return false;
+    }
 
   DWORD n;
   char buf[1024];
@@ -4355,10 +4307,6 @@ fhandler_pty_slave::term_has_pcon_cap (const WCHAR *env)
   int len;
   int wait_cnt = 0;
 
-  /* Check if terminal has ANSI escape sequence. */
-  if (!has_ansi_escape_sequences (env))
-    goto maybe_dumb;
-
   /* Check if terminal has CSI6n */
   WaitForSingleObject (input_mutex, mutex_timeout);
   /* Set pcon_activated and pcon_start so that the response
@@ -4410,7 +4358,6 @@ not_has_csi6n:
   get_ttyp ()->pcon_start = false;
   get_ttyp ()->pcon_activated = false;
   ReleaseMutex (input_mutex);
-maybe_dumb:
   get_ttyp ()->pcon_cap_checked = true;
   return false;
 }
-- 
2.51.0

