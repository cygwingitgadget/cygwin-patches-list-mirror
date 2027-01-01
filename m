Return-Path: <SRS0=Guxq=KT=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com [IPv6:2607:f8b0:4864:20::429])
	by sourceware.org (Postfix) with ESMTPS id 9291F43FE7FF
	for <cygwin-patches@cygwin.com>; Fri,  1 Jan 2027 21:12:26 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 9291F43FE7FF
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 9291F43FE7FF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::429
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798837946; cv=none;
	b=gF0b1gZD03+GQBzjNx90XXwo7z5aVxMAdqNEyd7/zEaTHclWsduVAF8lscYRrzAzYsmv+fC4DWyEZ3k6XTuzMf/efLufnKlUOmAaVv7lOK8d0iseCHCMWDhSBrP0X3+mPBueSbiyi5/c27VQdKTgCRDHxCvU9+G49LmH4DUmSns=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798837946; c=relaxed/simple;
	bh=cCVaUoGuYQzhcF1KbI2XzvYM/AO/gMzlXLIZrXyxZuw=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=YJqLRGDR0etvIx2DL4BfQFyuetgXI6jeuqQfNz8vGvAcRdDWd9qSDTN3HDl0XrgUsYOW9JZkG0A0IkT/pKIrtkvT2b1z2084h9TIoI/TC0EVbdo4y1asRjMCVxtMuLMEIuFeuh+gIDCsNmY13MwXxBHvLRMRw750UkZ7YZX3D0s=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJFucAxb
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 9291F43FE7FF
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJFucAxb
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso5864816b3a.2
        for <cygwin-patches@cygwin.com>; Fri, 01 Jan 2027 13:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837945; x=1799442745; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m4cDbjR/uDc0JiVNUmdRiwPtJYwxxxigTHXBhM8vGxM=;
        b=JJFucAxbQqP8be4GrgWvmLdQUe8/dLir3ftRt5gRJi9j0fBWHu0stTQZTSBrlC1PMF
         h2cofKNxSsx+ddmUJI2m2yetCJ8I+prieVMoSahuKUR7N9zi2p6CdYH/JNHSeJ4BDi9t
         XxBIqBOY7dyzG8UbB0WTw1+ph0z1uRI/GYEh3CqXTNii3A4E5yTCGDXQIGvbRop5EB1L
         Zua8gEM0kk8UEdN82pWWrtDyJEcr8AqWzpibl8FegsWD2TIpzOsCGWzbXBoWAAMBSaDV
         sCOvHaAeX5uVzHrIkWpnW4knW2NL+I4WCUKm7ZeP5rYKjaTKl5h5IUKUKBr+5Xm26YgF
         5M7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837945; x=1799442745;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4cDbjR/uDc0JiVNUmdRiwPtJYwxxxigTHXBhM8vGxM=;
        b=jDSDYNDK+lfCFrDy4E6tfCOCgaG8JSk61wc2Z/f5rLpdUuUQSjRma5QBPUnlJn4ibc
         P9kA34IdhgN0nCkQXikv22i0W3en2US9GkvtUJUpcb9ScoyeYVHVxVeORMYe1Qr9zH2o
         PYYxFq5Sgq125FyriGKZtYnun4/m5EOXdVjO4tRL7yBTfLarzcqrJoRTUSC2Qcz6HuOl
         NGkQhLY4bOid0DymYQN8FfB9sj6XIn0IuKgSEK1lDqdktwLOjbPGCvgkR4AyrnCF1IF6
         UIvxFtmLsggU7WCYBR5R/LjkOwvgCER/vuC0+tS4cUGKGPWTyX9cY286tc+J7nJCQmjG
         +xNQ==
X-Gm-Message-State: AB4q+uF74N/xEmtUvPFiwSCdQe/UTW+AH1Smqk2V4OkMbr230Vs0DD2+
	Xq4uzk0FhbA3/btb5PWrnx2kI6MSCSw0vub4plv+ago2K22E5hwI5U7tEefGZw==
X-Gm-Gg: AZFdTZeX2odPATdSVTL17GoHDlFFsWxmrRMRY4nvDaZ2pnQDjWRcF91VOKhh/j6rMl8
	xo23IpETd+utRXsx012DnWkEvCX0GmEtrY+1iOTSYwnL7QB7m3EuuEbwJjqNs8Do7KFuPAh3kjZ
	PZqpfds7+ZcUrEwhkGd0deDk+Rw2sUKIVhYFz8YCgTs2c+6dpWgPtWlS7blhyui3XuuIa8gE43Z
	kBGfJnWa0Tdpxce5ewXgOm8qlFo064duLm8qV48u+kyoguUdmR6vlYJ/ms6QMr29NWhtnWXGYXG
	mWcOrUrL032SJtXBqP1ULDDdcC36Lug+U8R9mHyJFq7rJkZeu8pRXpTucb3BEicWvSmgBKDgK/f
	quGuqcmDCr4PlGirJ047zCjistMrodYtSJRVncMnti2E+4AgMN1yseAPHGmo0Ut8Yf2MgEMuhkN
	EOLKVXg7mzLWcCTR/jA3+PhD1NivrGoKFeEn/tOSUN2UZ8meNUYvVgKv9UdMMdxvdXE/vvjyeM7
	wZEEyk38h7AaDrfCK/Xy4bT8B345TCOQiibnoe9BMcz+6l0JA7vrlA1SoH5tuTBqjFJPBRxmuHt
	A/uGIvipM4mj8lTPK1r2iZ55T+7F5RZm+/43DtQoqmmH0PvumBbL
X-Received: by 2002:a17:90a:d888:b0:3bc:8da:925a with SMTP id 98e67ed59e1d1-3bc08daac49mr21690855a91.12.1798837945468;
        Fri, 01 Jan 2027 13:12:25 -0800 (PST)
Received: from [127.0.0.1] ([20.64.223.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm66439494a91.8.2027.01.01.13.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:12:24 -0800 (PST)
Message-Id: <pull.19.v2.cygwin.1798837944.gitgitgadget@gmail.com>
In-Reply-To: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
References: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 01 Jan 2027 21:12:22 +0000
Subject: [PATCH v2 0/2] Cygwin: fork: preserve FIFO client handles across fork
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    David Declerck <david.declerck@ocamlpro.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-3.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

This fixes hangs and failures that can occur when another process opens a
FIFO for writing at just the wrong moment during child process creation.

It was contributed to the MSYS2 project by David Declerck to fix for the
reported FIFO/fork regression
[https://github.com/msys2/msys2-runtime/pull/402], and I added a regression
test.

These patches are based on the Cygwin 3.6 branch.

Changes since v1 (as posted in
https://inbox.sourceware.org/cygwin-patches/ecec75e2-25da-4bd1-931b-7e5a6e3739eb@ocamlpro.com/
this time as plain emails just in case it is easier to apply):

 * Avoids an unnecessary loop, as suggested by Takashi.
 * A code comment and the commit message were adjusted accordingly.

David Declerck (1):
  Cygwin: fork: lock FIFO client handler lists until the child copied
    them

Johannes Schindelin (1):
  Cygwin: testsuite: cover FIFO handle loss across fork

 winsup/cygwin/dtable.cc                 |  13 ++
 winsup/cygwin/fork.cc                   |  12 +
 winsup/cygwin/local_includes/dtable.h   |   1 +
 winsup/cygwin/local_includes/fhandler.h |   6 +
 winsup/testsuite/Makefile.am            |   1 +
 winsup/testsuite/winsup.api/fifo-fork.c | 294 ++++++++++++++++++++++++
 6 files changed, 327 insertions(+)
 create mode 100644 winsup/testsuite/winsup.api/fifo-fork.c


base-commit: 1244d32dad414e42fe3930991c913e20eb927d72
Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-19%2Fdscho%2Ffifo-fork-lock-regression-v2
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-19/dscho/fifo-fork-lock-regression-v2
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/19

Range-diff vs v1:

 1:  d62679ee4 ! 1:  71820623d Cygwin: fork: lock FIFO client handler lists until the child copied them
     @@ Commit message
          the reader thread can reallocate its list while holding its client lock,
          so the opposite order could deadlock.
      
     -    The descriptor table must remain stable while identifying the readers,
     -    and a shared handler must not be locked twice. The child already resets
     -    its copied client-list lock during FIFO fixup after fork.
     +    The descriptor table must remain stable while identifying the readers.
     +    The child already resets its copied client-list lock during FIFO fixup
     +    after fork.
      
          Matched private MSYS2 3.6.12 builds corroborate the failure and fix:
          the unpatched build fails when exercising FIFO churn alongside forks
     @@ winsup/cygwin/dtable.cc: dtable::fixup_before_fork (DWORD target_proc_id)
         unlock ();
       }
       
     -+/* Lock or unlock the client handler list of each FIFO reader, once per
     -+   fhandler, while a child is being forked. */
     ++/* Lock or unlock the client handler list of each FIFO reader while a
     ++   child is being forked. */
      +void
      +dtable::fifo_fork_lock (bool lock_it)
      +{
     @@ winsup/cygwin/dtable.cc: dtable::fixup_before_fork (DWORD target_proc_id)
      +  fhandler_base *fh;
      +  for (size_t i = 0; i < size; i++)
      +    if ((fh = fds[i]) != NULL && fh->isfifo ())
     -+      {
     -+	size_t j;
     -+	for (j = 0; j < i && fds[j] != fh; j++)
     -+	  continue;
     -+	if (j == i)
     -+	  ((fhandler_fifo *) fh)->fork_lock (lock_it);
     -+      }
     ++      ((fhandler_fifo *) fh)->fork_lock (lock_it);
      +  unlock ();
      +}
      +
 2:  b703e8e93 = 2:  bf053335b Cygwin: testsuite: cover FIFO handle loss across fork

-- 
cygwingitgadget
