Return-Path: <SRS0=yvIy=J2=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [106.153.227.121])
	by sourceware.org (Postfix) with ESMTPS id DAAAF4BB2462
	for <cygwin-patches@cygwin.com>; Mon,  7 Dec 2026 07:36:12 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org DAAAF4BB2462
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org DAAAF4BB2462
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.121
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796628973; cv=none;
	b=ZaJcM7auLfAi0drODHCjoL7hZJnesSGMdarnLV8R4+iYv1HK+gn5zz4vMBuE4kBo7EkYSFG4mHf0DBlQqodTVDSTID3sPM46u8TTrafg4D6a3Fxfnb8vUK914D6p0s/VQzTXxm0ZFQpauZIh5i3wjBjWVWQKxcbr2XOjFAaVbbk=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796628973; c=relaxed/simple;
	bh=2bhMGA5s1DSKsW/JBcXarEsKH3xhhW0SLPnTksisJBg=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=OhC2kvprygq8DGi5iPcgLry5D0yCBQ8DUlwehhDOu4bJIgKbHixo/IbXZALRyFAGCrxJPj3KZ3Toav64Fd+7XsqQXeAx7O6xF83eXu7LLMIMuNxha5clae/3jmx+iewp6p4EovjbIVHZQD6KNT9wqtyHIzxmJ62TT3q0M9Z7FvY=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=rKAp7UOq
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org DAAAF4BB2462
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=rKAp7UOq
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261207073610828.RIQK.60338.HP-Z230@nifty.com>;
          Mon, 7 Dec 2026 16:36:10 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH] Cygwin: pty: Stop to resume attached console to the parent process
Date: Mon,  7 Dec 2026 16:35:50 +0900
Message-ID: <20261207073602.4705-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796628970;
 bh=EyDs9Px8o+1abtSUgOcSUF+n2g3+A90PY0fmua5iS4Q=;
 h=From:To:Cc:Subject:Date;
 b=rKAp7UOqd5S1IbJgvhwIJ2sKZ/XXj0zmZEnbjcLbo8DcNH56XWpiMj4/HPEhJvYCKGXSVClc
 ZMvf6gxDW5Patgu1ekjvPb1kvm3d1ttQyzZkCejPnbzHlE62g00srC+q4nb5eTEJgotXXWaT6Y
 TC+cAUuykHd5EbNiU394wKRwuj9Gz2RHYGsnu1tPfbjyOg694Tf7tXDjcsdHo9Q5/0Qe8ZWfXD
 Ls3e1h0OgUK7njtIZpYJiqDYE73qSgknl5aoQCPBppbDr1XKBH79zq46xi2cZRCMgmMyj38B6R
 IjiOzWXDNWC3BUKwfj3Bnlxg9/DmT20gvV18lMzHs6ivnTCA==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Currently, attach_console_temporarily() uses the parent process as the
resume target if one exists. However, the parent is not necessarily
attached to the same console as the current process, and it may not
be attached to any console at all. This patch stops using the parent
process as the resume target.

Fixes: df24c3d3c6b1 ("Cygwin: pty: Communalize the code for temporary attach to console.");
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/fhandler/pty.cc | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/winsup/cygwin/fhandler/pty.cc b/winsup/cygwin/fhandler/pty.cc
index 9394f3194..53790d8a2 100644
--- a/winsup/cygwin/fhandler/pty.cc
+++ b/winsup/cygwin/fhandler/pty.cc
@@ -5099,15 +5099,10 @@ fhandler_pty_slave::release_ownership_of_nat_pipe (tty *ttyp,
 DWORD
 fhandler_pty_common::attach_console_temporarily (DWORD target_pid)
 {
-  DWORD resume_pid = 0;
   acquire_attach_mutex (mutex_timeout);
   if (target_pid == GetCurrentProcessId ())
     return target_pid;
-  pinfo pinfo_resume (myself->ppid);
-  if (pinfo_resume)
-    resume_pid = pinfo_resume->dwProcessId;
-  if (!resume_pid)
-    resume_pid = get_console_process_id (myself->dwProcessId, false);
+  DWORD resume_pid = get_console_process_id (myself->dwProcessId, false);
   bool console_exists = fhandler_console::exists ();
   if (!console_exists || resume_pid)
     {
-- 
2.51.0

