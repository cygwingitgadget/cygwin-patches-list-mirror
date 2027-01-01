Return-Path: <SRS0=Guxq=KT=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com [IPv6:2607:f8b0:4864:20::62d])
	by sourceware.org (Postfix) with ESMTPS id BEF9543FA79B
	for <cygwin-patches@cygwin.com>; Fri,  1 Jan 2027 21:12:29 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org BEF9543FA79B
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org BEF9543FA79B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::62d
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798837949; cv=none;
	b=gj+jZK8IISPsqf3aoSaNHh3yohb5JDWChBDHyLmn5QWRhtkppN7UelWRdpuxArnTyM/53yGmiLUtz2BpV0z6Rvji6o8ixDeOrEpbjAcOqYlJQo7Pqmmkbywd/pWUW6LUeNAjnoN1nazRlEugM9I2qyO0DFsxoRw84+GTQ7SyZwA=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798837949; c=relaxed/simple;
	bh=yRgKedtGFRX+XUd6oH/04KuwLBLHqM3ySHeBQzEKcS0=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=CYwyyNPBRe9lvrLe8m8wPQ4lp+/xz2hxhsAWbRHHW0TcWgjmfTJLt7ab7Xq6tqYiCrAUAVhH1Te4D8mIKeZhZxOABUJ5huuyN9BQIfRYecuJIsQ6Uq8nRc/1VBGf5xsCFkbLgTpGaseUNWYcYXtgJ7ovuo09xQwc0P6zaXN9N70=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkIJZ5yt
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org BEF9543FA79B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkIJZ5yt
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f712c0186cso50990175ad.3
        for <cygwin-patches@cygwin.com>; Fri, 01 Jan 2027 13:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837949; x=1799442749; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ir3cuTduLvRJF/G23B2SOQaOi7T077mq4I7/XEflxYs=;
        b=EkIJZ5ytraSwPAD9SKCPTAFReE5/rKE6n5E8Kxbhc7NGLdf3rYfenVrMCUJZUxk97r
         5JR0eWm30t71PGFQD/ScKyXUq9EO11NLBBt8MTJgV77NLIbby4r+XK5b5X3rF9DGuJUV
         UMqLkk3waIaFWBZyOcbW1/q8XpIgBt1Jt24ClL1tYDBHuRpwqHvmpFp2RonloDK17xqo
         mWqP3XIn9AkpsxQ/ZMtjigDxlc8cPm66uJPLTL1HSQrXa/lKr25PuXZ2K6MSaZnZ60VF
         CMadmDPg/FFPs0pBFzcPEe3bfgh2medY4Q7tc00xQxWNVR/pKVsovIxY4isqLogUqYka
         GDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837949; x=1799442749;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ir3cuTduLvRJF/G23B2SOQaOi7T077mq4I7/XEflxYs=;
        b=TXn36pC99lCmSQuQpvBJ1eG0PdMdoXm0hg4pIbF9MXa/sFhsILOytZu5NaEtw8NZ5S
         bzmsUvshSGIxZEpIypemgI12BI8JiIC2JdblzyPuTGb9FbMKjxSI2WW4h+A7ocj96eYt
         zxpFJLpz2u57lNPhfnjgjcNoUfUJxE8czlh2Q9hoGkGU7Gxn+VbIemC6bPRSyVPfUkVr
         bM3RTW0Tc9/dh5tCPO3MDSjMfwapD0To6OpwEAbkJK6Yt18D4VumyHwXSiYv3mqIAO6C
         CeTroOs0u8C/iw7/lB4pcU0/UN8WWrINoI5EfIdBj9D7RPbiIj7ueMtdaH0kG00nvvyr
         Pt2w==
X-Gm-Message-State: AB4q+uH6Ugd67UdilDTh6O8K1j8WIUNx+qxJG446h0Cego4E4nh/pEtE
	y33goY8f6FF1ZL7+MaFcxvdHIoaWGCopzgWMzYlpfpgH94DAXBz3iKp5EZZdOw==
X-Gm-Gg: AZFdTZdDWJXpI4nKjhDytpeS2315xOPmuHfAPpB0rOMz+Y58GPVv2/PlvOJrAkbk/+1
	7kG1LpLpbEAAV6Ad3qx1QkZOaHY65CmjSr1pjV/Mmz0DyAKm4N7I9FeBbvI7XSyMS7QkeE2ugId
	jjbngUs9/1Jn9VOReLWte9GWXufluhWsErg9Ca8kHIXA9SACDHzyvTRL1yZp3SxeK5ckcAIxJHl
	pwZlNh3jDlEIgMQCyPXApgAoN3W3nil6XfYw8QH5cT/Ap1Z7H/1bN1aFiuanWiPD7MyhKxrJclG
	8mh/ncUVUk4PnJFC81dj/GWSi/Q3M83TK0fQaUCob/w+JwPfbKcRf9cf1v8p37dEMGy4BWcvAOm
	0vZQtwLltUzjvQ+C2S93iMiw42c0/eLxRpV5VCCvVsxgRQBOzAJP5+722ipfIOQza9jxSBg4PYF
	uShP5jF8RD4UYuavKKQkxGSZzwf5SYFvls5FkCsu++mW9VjG4poxPFDtpjZvGK/lOWGmlfuYn6K
	f2dAM+dQ0KKzxQnJmEkNMmGCs9RyQUMr4scikwCtnFQa5h1EG52rQRmiUkHUoCuAmoaeliZBkie
	+3CzP4Ohh1lRDlPLgJep3eWc58Ci/7WGuR/V+P5/L5pl7gTTKnfhStmCUpP6iEzphKfWHAHoQw=
	=
X-Received: by 2002:a17:902:d587:b0:2f7:7126:4ccd with SMTP id d9443c01a7336-2f77230e507mr247893675ad.58.1798837948668;
        Fri, 01 Jan 2027 13:12:28 -0800 (PST)
Received: from [127.0.0.1] ([20.64.223.81])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm251247405ad.36.2027.01.01.13.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:12:27 -0800 (PST)
Message-Id: <71820623d6d47545d682ea3f78458cbe0e348b90.1798837944.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.19.v2.cygwin.1798837944.gitgitgadget@gmail.com>
References: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
	<pull.19.v2.cygwin.1798837944.gitgitgadget@gmail.com>
From: "David Declerck via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 01 Jan 2027 21:12:23 +0000
Subject: [PATCH v2 1/2] Cygwin: fork: lock FIFO client handler lists until the
 child copied them
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    David Declerck <david.declerck@ocamlpro.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    David Declerck <david.declerck@ocamlpro.com>
X-Spam-Status: No, score=-10.7 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: David Declerck <david.declerck@ocamlpro.com>

Forking while a FIFO reader creates new pipe instances can leave the
child with handle values it never inherited. Windows snapshots inherited
handles at CreateProcessW(), but the child copies the FIFO bookkeeping
later. Changes between those two operations can therefore make the
child's client list inconsistent with its inherited handles.

Those stale values can coincide with newly allocated child event
handles. Closing the inherited FIFO then closes unrelated events,
causing subsequent operations to fail with ERROR_INVALID_HANDLE.

Keep each FIFO reader's client list frozen from before process creation
until the first child synchronization confirms that copying is complete.
Protecting only CreateProcessW() would leave the later copy exposed.
Acquire the FIFO client locks before the allocator and cygheap locks:
the reader thread can reallocate its list while holding its client lock,
so the opposite order could deadlock.

The descriptor table must remain stable while identifying the readers.
The child already resets its copied client-list lock during FIFO fixup
after fork.

Matched private MSYS2 3.6.12 builds corroborate the failure and fix:
the unpatched build fails when exercising FIFO churn alongside forks
and child event allocation, while the patched build passes. The focused
100-fork, 1000-event regression also passes with the patch under the
native test runner and fails without it.

Addresses: https://github.com/msys2/msys2-runtime/pull/402
Assisted-by: GPT-6.1 Sol
Signed-off-by: David Declerck <david.declerck@ocamlpro.com>
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
 winsup/cygwin/dtable.cc                 | 13 +++++++++++++
 winsup/cygwin/fork.cc                   | 12 ++++++++++++
 winsup/cygwin/local_includes/dtable.h   |  1 +
 winsup/cygwin/local_includes/fhandler.h |  6 ++++++
 4 files changed, 32 insertions(+)

diff --git a/winsup/cygwin/dtable.cc b/winsup/cygwin/dtable.cc
index c1c153a1b..c46761951 100644
--- a/winsup/cygwin/dtable.cc
+++ b/winsup/cygwin/dtable.cc
@@ -1110,6 +1110,19 @@ dtable::fixup_before_fork (DWORD target_proc_id)
   unlock ();
 }
 
+/* Lock or unlock the client handler list of each FIFO reader while a
+   child is being forked. */
+void
+dtable::fifo_fork_lock (bool lock_it)
+{
+  lock ();
+  fhandler_base *fh;
+  for (size_t i = 0; i < size; i++)
+    if ((fh = fds[i]) != NULL && fh->isfifo ())
+      ((fhandler_fifo *) fh)->fork_lock (lock_it);
+  unlock ();
+}
+
 void
 dtable::fixup_before_exec (DWORD target_proc_id)
 {
diff --git a/winsup/cygwin/fork.cc b/winsup/cygwin/fork.cc
index 2aa52737c..e3e6e365a 100644
--- a/winsup/cygwin/fork.cc
+++ b/winsup/cygwin/fork.cc
@@ -326,6 +326,12 @@ frok::parent (volatile char * volatile stack_here)
   si.lpReserved2 = (LPBYTE) &ch;
   si.cbReserved2 = sizeof (ch);
 
+  /* Keep FIFO readers from changing their client handler lists until
+     the child has copied them.  Before the malloc lock: the reader
+     thread may realloc while holding its lock. */
+  cygheap->fdtab.fifo_fork_lock (true);
+  bool fifos_locked = true;
+
   /* NEVER, EVER, call a function which in turn calls malloc&friends while this
      malloc lock is active! */
   __malloc_lock ();
@@ -418,6 +424,10 @@ frok::parent (volatile char * volatile stack_here)
       break;
     }
 
+  /* The child has copied cygheap and heap. */
+  cygheap->fdtab.fifo_fork_lock (false);
+  fifos_locked = false;
+
   /* Restore impersonation */
   cygheap->user.reimpersonate ();
   fix_impersonation = false;
@@ -574,6 +584,8 @@ cleanup:
       cygheap->unlock ();
       __malloc_unlock ();
     }
+  if (fifos_locked)
+    cygheap->fdtab.fifo_fork_lock (false);
 
   /* Remember to de-allocate the fd table. */
   if (hchild)
diff --git a/winsup/cygwin/local_includes/dtable.h b/winsup/cygwin/local_includes/dtable.h
index 89c776c2d..93ae4fa40 100644
--- a/winsup/cygwin/local_includes/dtable.h
+++ b/winsup/cygwin/local_includes/dtable.h
@@ -99,6 +99,7 @@ public:
   void delete_archetype (fhandler_base *);
   void fixup_before_exec (DWORD win_proc_id);
   void fixup_before_fork (DWORD win_proc_id);
+  void fifo_fork_lock (bool);
   void lock () {lock_process::locker.acquire ();}
   void unlock () {lock_process::locker.release ();}
   inline void reserve (int fd) { fds.reserve (fd); }
diff --git a/winsup/cygwin/local_includes/fhandler.h b/winsup/cygwin/local_includes/fhandler.h
index b7341f277..24cbcad28 100644
--- a/winsup/cygwin/local_includes/fhandler.h
+++ b/winsup/cygwin/local_includes/fhandler.h
@@ -1490,6 +1490,12 @@ public:
   DWORD fifo_reader_thread_func ();
   void fifo_client_lock () { _fifo_client_lock.lock (); }
   void fifo_client_unlock () { _fifo_client_lock.unlock (); }
+  /* Held by fork until the child has copied fc_handler. */
+  void fork_lock (bool lock_it)
+  {
+    if (reader)
+      lock_it ? fifo_client_lock () : fifo_client_unlock ();
+  }
   void record_connection (fifo_client_handler&, bool = true,
 			  fifo_client_connect_state = fc_connected);
 
-- 
cygwingitgadget

