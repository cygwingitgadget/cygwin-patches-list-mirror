Return-Path: <SRS0=4kZs=JW=gmail.com=kierenj@sourceware.org>
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	by sourceware.org (Postfix) with ESMTPS id 466764B9FA17
	for <cygwin-patches@cygwin.com>; Thu,  3 Dec 2026 06:31:28 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 466764B9FA17
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 466764B9FA17
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2a00:1450:4864:20::331
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796279488; cv=none;
	b=XKiqTgmqROVGPO1iORxeynsnCoBw83qwVbt2PdghpYGYbmWPj1IKRv2P8JTUYVFXn5j/ks4uH2lCMZKS4YC7ggEOrIIMQyYlXoDUUiK1f2mZutfDgsNuJ4JG1uLD8tW0khq0qyoCsDt8AprS+WN8cN2NdgTED7DpkM8wAoWLd/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796279488; c=relaxed/simple;
	bh=Q1CbazSWhF9f1RLN+Tu97ZFvqleMIo96BWhl/2n/7wE=;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version; b=ciXVtnuMHV3jutmRDi7OS8eINH+lMrmVrGtwtNxcj2TmlCKDqmveC86bSrR7xx0b6vi9WtU2JSlAzbKUGXIqNkXalwYpcGmdYv/Dm1HAcDVkoKcxaiX95WZFiEPNIl+KB5HAQQ79hFDS7WovZJJUcJl5omJG7oHHXOOUCx4j2CU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6DtwpNT
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 466764B9FA17
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6DtwpNT
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso121343105e9.3
        for <cygwin-patches@cygwin.com>; Wed, 02 Dec 2026 22:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279486; x=1796884286; darn=cygwin.com;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xx3tPeaBd/i1HMlhVrjWHrUDU8nitlWUBWaxGXSwXU=;
        b=I6DtwpNTj8zFIUfVN0hBf35vmvhPw66dT++fplZFySIgKQBNMeOwOWm39gkwR2Z24e
         +fqyHewKEXoKHRl2lIeeVmz13HxfZ0KPKfRPYnbQNSgK0KI2XWap8E0ngUYFz8G+x3Am
         HKrlLNH1vJwlUvWhCktMAhrV/9uYeEat/szX8fW89H+ku0QF5VvwA3crnwgeYru3HvYn
         CdmaStOyI1z9zwwk/EOzfQDU3+sCP7zEE694eTUs8WA04b05lTzmYUObUMq0908rEwpo
         9P3Ax26uLml84frPGU3giPQR3kB4HjIZoZLoIzEUZUdcPBbjDg/BTmSKJsn4r18v6lnV
         hMwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279486; x=1796884286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7xx3tPeaBd/i1HMlhVrjWHrUDU8nitlWUBWaxGXSwXU=;
        b=I5JBKl2+eK2EVnMTp93Lc/ijG0g047nVc3rL7RScR9q9OUBhcGhw74Vi1e0mgtSXR8
         ygU01UGjDiNALQEtrsDDDwpTBPI1dSHqHp/XsJdFLvSXj2PuYij6D6SR2rbBj72tNlc1
         xfa9Vhgfd8XlX+iH0ZpjxV1hN4AYysMxnHkzjb9rBQZ51Qo37XuC9NMHy8YdmZJI6Xni
         twZ3cFfl6BLews+s55FTStFJPqrvnEoGHm/lVXAC6NrbMVSX802hDWkmN/oZ/0VhtMnA
         ZYDHbewn4TZjH3DJEAKzw4YhMNSxe5WSAQEtXlp3Ruvo5zbxwUjRA5Ufoh37K0OGPAve
         2O8w==
X-Gm-Message-State: APuU4Z8dVv4z5eI/v9N1IgqFTK50BVd9+JWkP38KX0NbURAX3HpB+tbc
	taJAgjqyPVkBSUwqphYsLOtcYF4zuGmNKJ0FFTEMOP4KZu7S6BYGuaIueQHzf3Rd
X-Gm-Gg: AZFdTZe3l2bMOyIqFwvh+Vm2zvkQXcgVOWafLh7K3TqY+RVY+/F5MT/WjeOjqYrnKl5
	tMicS4TrbpXYYvQgRtJidySTJoZsdb5XSbVqKdhhHx2Wgj53bpYRUKb6vYVpf3KqgaPrf5uPUSh
	I/h/2YcHCzd6xs7zzDOtU4s1T6snzW0F0+FORQ2HAHhhyOBL9itenZdfjBJqFZF8se4bxqDoZOB
	N/RBkd+p4f1O5ttLCrBwptece/wU+hPSAQHCh85INU3cb7WAKhO0KeISTJOC3ZqGeH7CwoLXwqM
	rzyzHPe8S9sHuSjdyZ/8etvcRewo9LpkM8C4ecQaJJjOU9n6ElFODLyAwTptiRP3GjPK+HuN8yV
	ygRjgjcpVU+QAUPJFI9/Xm9hHhQEvB46WHLqfY0qTozvOQeiyrVIk0FRjPzAtQjUlSZZjMOIP/X
	Mo+aE5k9pK4mQES2AgxVQDDVSteRNXfAyEToreHI1mErDVb+EfewZlG1J0Sbf9wc5TsGmqQCh4z
	4uXwT5CU0DWlkogD8URBGZqZT8/dzRXLJTPLo6NJ7KMqyLiKVHXp0cX6aq4xHmhm53T+QN4FX4b
	LrYPLF8xOCHl08aYF8ZwCZBDdBNzherLKsSiX5t655awxu0SU5aVLkzem1qybl4xhS3U01ekio7
	OcXqLe9GZ2Ux26A==
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr909052655e9.30.1796279485911;
        Wed, 02 Dec 2026 22:31:25 -0800 (PST)
Received: from Urithiru ([193.117.211.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm54305675e9.0.2026.12.02.22.31.25
        for <cygwin-patches@cygwin.com>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:31:25 -0800 (PST)
From: Kieren Johnstone <kierenj@gmail.com>
To: cygwin-patches@cygwin.com
Subject: [PATCH] Cygwin: termios: Skip process enumeration for ordinary characters
Date: Thu,  3 Dec 2026 06:31:09 +0000
Message-ID: <20261203063109.3036426-1-kierenj@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.8 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

process_sigs() is called for every character written to a pty master,
from line_edit() and from the pty master's fast path to the native
pipe, and for every key event read from the console.  Each call starts
by building a winpids list, which opens every Cygwin process and maps
its shared memory, before the character is looked at.

The list is only needed when the character is Ctrl-C, VINTR, VQUIT or
VSUSP, and for VEOF, where line_edit() needs to know whether a
non-Cygwin process may be reading the tty.  For any other character
process_sigs() sends no signal or console event, and its callers treat
the result as "not signalled".  Yet the enumeration runs for every
character, so typing or pasting into a terminal such as mintty costs
time proportional to the number of characters times the number of
Cygwin processes, about 40 microseconds per process and character.
With about 200 processes running, writing 2000 characters to a pty
master took 15.6 seconds.

Return not_signalled early for all other characters, so that the
enumeration only happens for the characters whose handling depends on
it.  With this patch the same write takes 3 milliseconds, whether 5 or
200 processes are running, and Ctrl-C, Ctrl-\, Ctrl-Z and Ctrl-D still
signal the foreground process group or end the input as before.

Addresses: https://github.com/git-for-windows/git/issues/6587
Fixes: c05c36a7c8af ("Cygwin: pty, console: Fix Ctrl-C handling for non-cygwin apps.")
Assisted-by: Claude Opus 5.5
Signed-off-by: Kieren Johnstone <kierenj@gmail.com>
---
I provide this patch to the Cygwin sources under the 2-clause BSD
license.

Testing: I built the MSYS2 runtime from Git for Windows' main branch,
whose process_sigs() is identical to the one here, with and without
this change, and wrote to a pty master with 5 and with about 200
processes running.  Besides the timings above, ^C, ^\ and ^Z still
signal the foreground process group (SIGINT, SIGQUIT and a SIGTSTP
stop) and ^D on an empty line still ends canonical input.  I have not
tested non-Cygwin programs in the foreground, the console or GDB; for
ordinary characters, the only result the early return changes is
not_signalled_with_nat_reader, which line_edit() uses only for VEOF.

 winsup/cygwin/fhandler/termios.cc | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/winsup/cygwin/fhandler/termios.cc b/winsup/cygwin/fhandler/termios.cc
index 65c5b93df..4abfae1b2 100644
--- a/winsup/cygwin/fhandler/termios.cc
+++ b/winsup/cygwin/fhandler/termios.cc
@@ -334,6 +334,15 @@ fhandler_termios::process_sigs (char c, tty* ttyp, fhandler_termios *fh)
   bool with_debugger = false; /* GDB is debugging cygwin app. */
   bool with_debugger_nat = false; /* GDB is debugging non-cygwin app. */
 
+  /* Enumerating the processes below is costly, so only do it for the
+     characters handled there; keep this check in line with them.  VEOF
+     is included because line_edit() needs not_signalled_with_nat_reader
+     to decide how to treat it. */
+  if (c != '\003' && !CCEQ (ti.c_cc[VINTR], c)
+      && !CCEQ (ti.c_cc[VQUIT], c) && !CCEQ (ti.c_cc[VSUSP], c)
+      && !CCEQ (ti.c_cc[VEOF], c))
+    return not_signalled;
+
   winpids pids ((DWORD) 0);
   for (unsigned i = 0; i < pids.npids; i++)
     {
-- 
2.55.0.windows.5

