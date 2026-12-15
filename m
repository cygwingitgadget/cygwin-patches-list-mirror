Return-Path: <SRS0=5fNb=KC=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id 258034B9FA2B
	for <cygwin-patches@cygwin.com>; Tue, 15 Dec 2026 07:24:13 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 258034B9FA2B
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 258034B9FA2B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797319453; cv=none;
	b=Q6UdGO2Utrc89/MTBW0DgjogzrnxTpYwZwOYJmFXp5m15qLOYJ++KYjZnspcNJQv3iKZe0ffSu7m/ED9YuBrz4XZBhlDt/k0zvhrxPxsHtyRNvgHY/1xN1B44WdcwsXfH+VeMBv67tUo4KAWvQAwYEk+DkmRhhQvO3ZzCpvrAa4=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797319453; c=relaxed/simple;
	bh=rsay715fmbd90z783NHH5kdHQc9TEfLNdsG1z0kfFHs=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=YuZRCT5KJ1GiFmceZakbeghQJd8ByBDBw4f2wma7RoAPlQDGF6lIr/XjtHXidN1BhIGC4LCnhonNTAH4VlwBfVAM286EWuqYoagrpVN1N6bS3quO+M4IJwBKxJ1DAMoKxkaXKmeF2XhKwXJ2g0YlY5DSOgwbx+Oxv/aDgleKi/8=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 258034B9FA2B
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6BF7apGL083769;
	Mon, 14 Dec 2026 23:36:51 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "zotac"
 via SMTP by m0.truegem.net, id smtpddYjp0c; Mon Dec 14 23:36:48 2026
From: Mark Geisert <mark@maxrnd.com>
To: cygwin-patches@cygwin.com
Cc: Mark Geisert <mark@maxrnd.com>, Daisuke Fujimura <booleanlabel@gmail.com>
Subject: [PATCH] Cygwin: Fix waitpid(-1) hang after last child reaped
Date: Mon, 14 Dec 2026 23:23:43 -0800
Message-ID: <20261215072401.4324-1-mark@maxrnd.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.5 required=5.0 tests=BAYES_00,GIT_PATCH_0,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

[In the words of Daisuke Fujimura <booleanlabel@gmail.com>...]
When two or more threads block in waitpid(-1, ..., 0) and one of them reaps
the last child, another waiter can stay blocked forever, although there are
no children left.  I would expect it to fail with ECHILD.

I found this because Ruby's test suite (bootstraptest/test_ractor_nt_switch.rb,
concurrent Process.waitall) times out on Cygwin.

Observations while a waiter is stuck:
  - gdb shows it in cygwait(), called from wait4() (wait.cc), with
    intpid=-1 and options=0.
  - Calling waitpid(-1, NULL, WNOHANG) from another thread returns -1, but
    does not wake the stuck thread.
  - Forking a new child does wake it, and it reaps that child.

In proc_subproc() (sigproc.cc), the loop at scan_wait unlinks an entry from
the wait queue, either in stopped_or_terminated() or in the "found no
children" branch.  After that, w->next already points to the following
waiter, but the for loop still executes "w = w->next", so that waiter is
never examined.  If no child is left, no further SIGCHLD arrives to trigger
another scan.  The same code is in the current main branch (checked on the
GitHub mirror, 2026-12-07).

I am aware of the comment above wait4() saying that using wait in multiple
threads will not work correctly.  However, POSIX requires waitpid() to be
thread-safe, and this case looks fixable.

Addresses: https://cygwin.com/pipermail/cygwin/2026-December/260296.html
Fixes: 1fd5e000ace5 ("import winsup-2000-02-17 snapshot")
Reported-by: Daisuke Fujimura <booleanlabel@gmail.com>
Reviewed-by: Mark Geisert <mark@maxrnd.com>
Signed-off-by: Daisuke Fujimura <booleanlabel@gmail.com>

---
 winsup/cygwin/sigproc.cc | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/winsup/cygwin/sigproc.cc b/winsup/cygwin/sigproc.cc
index 4ff05967b..ee5d5c75a 100644
--- a/winsup/cygwin/sigproc.cc
+++ b/winsup/cygwin/sigproc.cc
@@ -332,8 +332,9 @@ proc_subproc (DWORD what, uintptr_t val)
     scan_wait:
       /* Scan the linked list of wait()ing threads.  If a wait's parameters
 	 match this pid, then activate it.  */
-      for (w = &waitq_head; w->next != NULL; w = w->next)
+      for (w = &waitq_head; w->next != NULL; )
 	{
+	  waitq *cur = w->next;
 	  if ((potential_match = checkstate (w)) > 0)
 	    sigproc_printf ("released waiting thread");
 	  else if (!clearing && !(w->next->options & WNOHANG) && potential_match < 0)
@@ -351,8 +352,10 @@ proc_subproc (DWORD what, uintptr_t val)
 		system_printf ("couldn't wake up wait event %p, %E", oldw);
 	      w->next = w->next->next;
 	    }
-	  if (w->next == NULL)
-	    break;
+	  /* Advance only if cur is still queued.  If it was unlinked,
+	     w->next already points to the next, unexamined waiter. */
+	  if (w->next == cur)
+	    w = cur;
 	}
 
       if (!clearing)
-- 
2.51.0

