Return-Path: <SRS0=edmR=JW=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.117])
	by sourceware.org (Postfix) with ESMTPS id 30EBA4BA9009
	for <cygwin-patches@cygwin.com>; Thu,  3 Dec 2026 07:05:15 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 30EBA4BA9009
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 30EBA4BA9009
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.117
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796281518; cv=none;
	b=xI4NQR9qb2R/39kKq6+lvFfPAjNMSRNJh8FfmRLBhi70/8FYyT+PXcqgKqiOKLzY2HC35i/ZHPfZDggnjWEAFkbVKtfteOkkcSBrdLZYgafwbUNM5d6rMBrQ7fIz333tyPwWGUw4LYZ4rVVdtSoH/ydQjFEOHibMBvav31/6lxM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796281518; c=relaxed/simple;
	bh=U/yJNt7hW7hGzpjVMDWSgOE25Dmex/V2yJpPbbizYBA=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=gmf35W7ezwSIVDXMIoFXMe63Re+rGZjRpROYdNzUOHIiGguKcNz0Aib1HKRlKJSUPFwXhbG2kmvVhZk7NWt5turzWTpCIqmTMlYwOfUNjUKvYczJIXT9BJyFzeYvjQNzNDBGjse7siJp+03dNLU6WwW+qc9QYBzMgSgik7iIwYw=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fAsbYKOW
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 30EBA4BA9009
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fAsbYKOW
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261203070513561.SMDE.102121.HP-Z230@nifty.com>;
          Thu, 3 Dec 2026 16:05:13 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode
Date: Thu,  3 Dec 2026 16:04:54 +0900
Message-ID: <20261203070505.180-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796281513;
 bh=Fb/1VPicdXU0Q3ojvTlMGoNXZpg0G0DRn0GDhYdZ/Fg=;
 h=From:To:Cc:Subject:Date;
 b=fAsbYKOWR2ZmEYepfnSGuc9A9RCuMp9h5zIbpf0Ua22I5sRn2eAa1Us8rqdZLkd7oNS99JNL
 /uA/ptnhAphMSLvjG5X7KuRAImJtcv5yrvTxc5+67xrl3hlIjUl9gQCjR67oOTmEDWfcxsB/Cj
 kezv+y3U9uZTX6wxW65iapy/V+8w0Phb+TOrAWF7tezU2gODMHDvV372YoGBelNfue8NIFslIG
 Okf2ERiBOSmLh+8hVFKGp94Vmzj/Zv+EnauAOMGBb1jL06n2249ko6UPD8HtD2mWfdmX4eDmKo
 8YsqG2yHAw5p6hZ/dwuZNskXouCjz+b0SG9IJeeD/mLj4w4A==
X-Spam-Status: No, score=-10.7 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, get_nonascii_key() uses keytable that is incompatible
with the xterm compatible console. This patch extends keytable
used when the xterm compatible mode is enabled.

Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
v2: Fix VK_NUMPAD5, VK_CLEAR, and VK_END.
    Fix comment in the table.

 winsup/cygwin/fhandler/console.cc | 96 ++++++++++++++++++++++++++++---
 winsup/cygwin/fhandler/pty.cc     |  5 --
 2 files changed, 87 insertions(+), 14 deletions(-)

diff --git a/winsup/cygwin/fhandler/console.cc b/winsup/cygwin/fhandler/console.cc
index 41489bd7c..85455bbab 100644
--- a/winsup/cygwin/fhandler/console.cc
+++ b/winsup/cygwin/fhandler/console.cc
@@ -4541,9 +4541,10 @@ fhandler_console::doecho (const void *str, DWORD len)
 static const struct {
   int vk;
   const char *val[4];
-} keytable[] = {
+} keytable[3][26] = {{
+  /* Table for TERM=cygwin */
 	       /* NORMAL */    /* SHIFT */     /* CTRL */     /* CTRL-SHIFT */
-  /* Unmodified and Alt-modified keypad keys comply with linux console
+  /* Unmodified keypad keys comply with linux console
      SHIFT, CTRL, CTRL-SHIFT modifiers comply with xterm modifier usage */
   {VK_NUMPAD5,	{"\033[G",	"\033[1;2G",	"\033[1;5G",	"\033[1;6G"}},
   {VK_CLEAR,	{"\033[G",	"\033[1;2G",	"\033[1;5G",	"\033[1;6G"}},
@@ -4571,11 +4572,77 @@ static const struct {
   {VK_F10,	{"\033[21~",	"\033[34~",	"\033[21^",	"\033[34^"}},
   {VK_F11,	{"\033[23~",	"\033[23$",	"\033[23^",	"\033[23@"}},
   {VK_F12,	{"\033[24~",	"\033[24$",	"\033[24^",	"\033[24@"}},
-  /* CTRL-6 complies with Windows cmd console but should be fixed */
+  /* CTRL-6 complies with Windows cmd console */
   {'6',		{NULL,		NULL,		"\036",		NULL}},
   /* Table end marker */
   {0}
-};
+},
+{
+  /* Table for TERM=xterm */
+  /* All keypad keys comply with xterm compatible mode of WindowsTerminal */
+	       /* NORMAL */    /* SHIFT */     /* CTRL */     /* CTRL-SHIFT */
+  {VK_NUMPAD5,	{"\033[E",	"\033[1;2E",	"\033[1;5E",	"\033[1;6E"}},
+  {VK_CLEAR,	{"\033[E",	"\033[1;2E",	"\033[1;5E",	"\033[1;6E"}},
+  {VK_LEFT,	{"\033[D",	"\033[1;2D",	"\033[1;5D",	"\033[1;6D"}},
+  {VK_RIGHT,	{"\033[C",	"\033[1;2C",	"\033[1;5C",	"\033[1;6C"}},
+  {VK_UP,	{"\033[A",	"\033[1;2A",	"\033[1;5A",	"\033[1;6A"}},
+  {VK_DOWN,	{"\033[B",	"\033[1;2B",	"\033[1;5B",	"\033[1;6B"}},
+  {VK_PRIOR,	{"\033[5~",	"\033[5;2~",	"\033[5;5~",	"\033[5;6~"}},
+  {VK_NEXT,	{"\033[6~",	"\033[6;2~",	"\033[6;5~",	"\033[6;6~"}},
+  {VK_HOME,	{"\033[H",	"\033[1;2H",	"\033[1;5H",	"\033[1;6H"}},
+  {VK_END,	{"\033[F",	"\033[1;2F",	"\033[1;5F",	"\033[1;6F"}},
+  {VK_INSERT,	{"\033[2~",	"\033[2;2~",	"\033[2;5~",	"\033[2;6~"}},
+  {VK_DELETE,	{"\033[3~",	"\033[3;2~",	"\033[3;5~",	"\033[3;6~"}},
+  {VK_F1,	{"\033OP",	"\033[1;2P",	"\033[1;5P",	"\033[1;6P"}},
+  {VK_F2,	{"\033OQ",	"\033[1;2Q",	"\033[1;5Q",	"\033[1;6Q"}},
+  {VK_F3,	{"\033OR",	"\033[1;2R",	"\033[1;5R",	"\033[1;6R"}},
+  {VK_F4,	{"\033OS",	"\033[1;2S",	"\033[1;5S",	"\033[1;6S"}},
+  {VK_F5,	{"\033[15~",	"\033[15;2~",	"\033[15;5~",	"\033[15;6~"}},
+  {VK_F6,	{"\033[17~",	"\033[17;2~",	"\033[17;5~",	"\033[17;6~"}},
+  {VK_F7,	{"\033[18~",	"\033[18;2~",	"\033[18;5~",	"\033[18;6~"}},
+  {VK_F8,	{"\033[19~",	"\033[19;2~",	"\033[19;5~",	"\033[19;6~"}},
+  {VK_F9,	{"\033[20~",	"\033[20;2~",	"\033[20;5~",	"\033[20;6~"}},
+  {VK_F10,	{"\033[21~",	"\033[21;2~",	"\033[21;5~",	"\033[21;6~"}},
+  {VK_F11,	{"\033[23~",	"\033[23;2~",	"\033[23;5~",	"\033[23;6~"}},
+  {VK_F12,	{"\033[24~",	"\033[24;2~",	"\033[24;5~",	"\033[24;6~"}},
+  /* CTRL-6 complies with Windows cmd console */
+  {'6',		{NULL,		NULL,		"\036",		NULL}},
+  /* Table end marker */
+  {0}
+},
+{
+  /* Table for TERM=xterm (DECCKM on) */
+  /* All keypad keys comply with xterm compatible mode of WindowsTerminal */
+	       /* NORMAL */    /* SHIFT */     /* CTRL */     /* CTRL-SHIFT */
+  {VK_NUMPAD5,	{"\033OE",	"\033[1;2E",	"\033[1;5E",	"\033[1;6E"}},
+  {VK_CLEAR,	{"\033OE",	"\033[1;2E",	"\033[1;5E",	"\033[1;6E"}},
+  {VK_LEFT,	{"\033OD",	"\033[1;2D",	"\033[1;5D",	"\033[1;6D"}},
+  {VK_RIGHT,	{"\033OC",	"\033[1;2C",	"\033[1;5C",	"\033[1;6C"}},
+  {VK_UP,	{"\033OA",	"\033[1;2A",	"\033[1;5A",	"\033[1;6A"}},
+  {VK_DOWN,	{"\033OB",	"\033[1;2B",	"\033[1;5B",	"\033[1;6B"}},
+  {VK_PRIOR,	{"\033[5~",	"\033[5;2~",	"\033[5;5~",	"\033[5;6~"}},
+  {VK_NEXT,	{"\033[6~",	"\033[6;2~",	"\033[6;5~",	"\033[6;6~"}},
+  {VK_HOME,	{"\033OH",	"\033[1;2H",	"\033[1;5H",	"\033[1;6H"}},
+  {VK_END,	{"\033OF",	"\033[1;2F",	"\033[1;5F",	"\033[1;6F"}},
+  {VK_INSERT,	{"\033[2~",	"\033[2;2~",	"\033[2;5~",	"\033[2;6~"}},
+  {VK_DELETE,	{"\033[3~",	"\033[3;2~",	"\033[3;5~",	"\033[3;6~"}},
+  {VK_F1,	{"\033OP",	"\033[1;2P",	"\033[1;5P",	"\033[1;6P"}},
+  {VK_F2,	{"\033OQ",	"\033[1;2Q",	"\033[1;5Q",	"\033[1;6Q"}},
+  {VK_F3,	{"\033OR",	"\033[1;2R",	"\033[1;5R",	"\033[1;6R"}},
+  {VK_F4,	{"\033OS",	"\033[1;2S",	"\033[1;5S",	"\033[1;6S"}},
+  {VK_F5,	{"\033[15~",	"\033[15;2~",	"\033[15;5~",	"\033[15;6~"}},
+  {VK_F6,	{"\033[17~",	"\033[17;2~",	"\033[17;5~",	"\033[17;6~"}},
+  {VK_F7,	{"\033[18~",	"\033[18;2~",	"\033[18;5~",	"\033[18;6~"}},
+  {VK_F8,	{"\033[19~",	"\033[19;2~",	"\033[19;5~",	"\033[19;6~"}},
+  {VK_F9,	{"\033[20~",	"\033[20;2~",	"\033[20;5~",	"\033[20;6~"}},
+  {VK_F10,	{"\033[21~",	"\033[21;2~",	"\033[21;5~",	"\033[21;6~"}},
+  {VK_F11,	{"\033[23~",	"\033[23;2~",	"\033[23;5~",	"\033[23;6~"}},
+  {VK_F12,	{"\033[24~",	"\033[24;2~",	"\033[24;5~",	"\033[24;6~"}},
+  /* CTRL-6 complies with Windows cmd console */
+  {'6',		{NULL,		NULL,		"\036",		NULL}},
+  /* Table end marker */
+  {0}
+}};
 
 const char *
 fhandler_console::get_nonascii_key (INPUT_RECORD& input_rec, char *tmp)
@@ -4591,18 +4658,29 @@ fhandler_console::get_nonascii_key (INPUT_RECORD& input_rec, char *tmp)
   if (input_rec.Event.KeyEvent.dwControlKeyState & CTRL_PRESSED)
     modifier_index += CONTROL;
 
-  for (int i = 0; keytable[i].vk; i++)
-    if (input_rec.Event.KeyEvent.wVirtualKeyCode == keytable[i].vk)
+  int t = 1;
+  char *term = getenv ("TERM");
+  if (term && strcmp (term, "cygwin") == 0)
+    t = 0;
+  else if (device::major (myself->ctty) == DEV_CONS_MAJOR)
+    {
+      const _minor_t unit = device::minor (myself->ctty);
+      if (con.cursor_key_app_mode)
+	t = 2;
+    }
+
+  for (int i = 0; keytable[t][i].vk; i++)
+    if (input_rec.Event.KeyEvent.wVirtualKeyCode == keytable[t][i].vk)
       {
 	if ((input_rec.Event.KeyEvent.dwControlKeyState & ALT_PRESSED)
-	    && keytable[i].val[modifier_index] != NULL)
+	    && keytable[t][i].val[modifier_index] != NULL)
 	  { /* Generic ESC prefixing if Alt is pressed */
 	    tmp[0] = '\033';
-	    strcpy (tmp + 1, keytable[i].val[modifier_index]);
+	    strcpy (tmp + 1, keytable[t][i].val[modifier_index]);
 	    return tmp;
 	  }
 	else
-	  return keytable[i].val[modifier_index];
+	  return keytable[t][i].val[modifier_index];
       }
 
   if (input_rec.Event.KeyEvent.uChar.AsciiChar)
diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index db2b3d607..de600973c 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -2590,9 +2590,6 @@ decode_win32input (char *buf, int a[6], size_t &len,
 	}
       else
 	{ /* arrow/function keys */
-	  /* FIXME:
-	     The current code generates cygwin terminal
-	     sequence rather than xterm sequence. */
 	  const char *add =
 	    fhandler_console::get_nonascii_key (r, tmp);
 	  if (add)
@@ -4799,8 +4796,6 @@ fhandler_pty_slave::transfer_input (tty::xfer_dir dir, HANDLE from, tty *ttyp,
 		  buf[len++] = '\0';
 		else
 		  { /* arrow/function keys */
-		    /* FIXME: The current code generates cygwin terminal
-		       sequence rather than xterm sequence. */
 		    char tmp[16];
 		    const char *add =
 		      fhandler_console::get_nonascii_key (r[i], tmp);
-- 
2.51.0

