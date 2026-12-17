Return-Path: <SRS0=aVDB=KE=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [106.153.226.39])
	by sourceware.org (Postfix) with ESMTPS id B32D84BA2E15
	for <cygwin-patches@cygwin.com>; Thu, 17 Dec 2026 13:48:27 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org B32D84BA2E15
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org B32D84BA2E15
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797515308; cv=none;
	b=AjcHSktwytyZ5volErH5+B0dElT16jaZuZPL42/UFMXahWXp8xon1v4kHMtaf0bEd3lTzMyt9cDHKda2RYuKsu8iKSQaMyi3K8XVTEFQ5br/jiPExRxix1PpTSaYqGNav1JpG/pjSGPqdZhdgzeltGlqYQWosMPWIUHm/D0qOwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797515308; c=relaxed/simple;
	bh=8eQBMfW15l0xVyiPVYXtBYnT1q1JcAHnrcRjmXdzUfU=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=Ko2RFql2/cQZme+Ofy9sNaNnlUDel8ExUC/iXpEc9T7xOKVgh2YwaKdi2bGn1tvp3OLkQ5Nj2RqQAsuXtoQaCrjR/l5hsmlBlmAzgZFFQTwFF+7vijxFPnp1jYj2Q7Fybfx/2urEMmWGnly3MdMyKL2IQbEYq8gAudFYsk1O71c=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=d7kKgFcX
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org B32D84BA2E15
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=d7kKgFcX
Received: from HP-Z230 by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261217134823915.SMDM.17441.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Thu, 17 Dec 2026 22:48:23 +0900
Date: Thu, 17 Dec 2026 22:48:22 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH 0/2] Cygwin: signal: Consume a single step that is in
 flight at timeout
Message-Id: <20261217224822.ded5735808bd00a80c2413b1@nifty.ne.jp>
In-Reply-To: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
References: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797515303;
 bh=h4BlgoWzYW55awAqHtJHls3X43kubYlr6PDogpAkAFQ=;
 h=Date:From:To:Subject:In-Reply-To;
 b=d7kKgFcXPZI3Ax6cqd9Nxa7AfGfF62OsnFD4jXZkM8G3aheNaEwahHEmaXP2/ZOLpOqz9kNN
 u3X9V3ObDsruz6subdhOyZssb5ITQ95j3BUI1iiH0x3tBAdzW7dAIcmZzk4YHawT4USa4XFOp0
 CRstKIr5K/Vd7OgzrivGHcl0WYI4wayxYDVCwjVnW73+YLOrjxYemfuvrYYRyelthcvcHxYIxY
 FdJ3rnyHsYXRsm+Es6OdtOtbUXNk361ykjHqgfaxhfkqTiSJp0BxvkPVs6amrUZR0T+ZrK4yHA
 UaRgnmFiRJsWT42f8A6dxa05k5eTjMbzAeb5QU4blSI59HQg==
X-Spam-Status: No, score=-5.1 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Federico, Johannes,

Thank you for investigating this and for providing the patches. I agree
that the patch addresses the problem well and is on the right track.

On Sat, 12 Dec 2026 02:57:55 +0000
"Johannes Schindelin wrote:
> Federico Elia reported that Git Bash sometimes exits without a message with
> 0x80000004 while the tr child in mapfile -t A < <(tr -d '\r' < file) exits
> on a busy Windows Server 2025 runner:
> https://github.com/git-for-windows/git/issues/6595 He developed the fix in
> https://github.com/git-for-windows/msys2-runtime/pull/151 The same signal
> code is in Cygwin. I replayed his two commits onto cygwin-3_6-branch.
> 
> Cygwin sets the trap flag to advance an interrupted thread by one
> instruction, then waits up to 10 ms for Windows to report the step. At
> timeout, the step may not have happened yet, or Windows may already be
> delivering its exception. Clearing the flag covers only the first case. The
> first commit keeps Windows handlers registered so the step can still be
> handled, including when an earlier handler resumes the thread. The second
> adds tests for both timeout cases, an earlier handler, and unloading the
> DLL. This replay uses the upstream Fixes: reference and adapts the test
> paths and DLL names to Cygwin.
> 
> A debugger or another handler can still consume the exception without either
> Cygwin handler seeing it, leaving a signal pending. The first commit
> documents that limit.
> 
> Federico offered these changes "under the 2-clause BSD license":
> https://github.com/git-for-windows/msys2-runtime/pull/151#issuecomment-7633716991
> 
> Federico Elia (2):
>   Cygwin: signal: Consume a single step that is in flight at timeout
>   Cygwin: testsuite: Test the single-step handling in interrupt_now
> 
>  winsup/cygwin/cygtls.cc                       |   2 +
>  winsup/cygwin/dcrt0.cc                        |  15 +-
>  winsup/cygwin/exceptions.cc                   | 226 +++++++++++++++-
>  winsup/cygwin/globals.cc                      |   2 +
>  winsup/cygwin/init.cc                         |  11 +-
>  winsup/cygwin/local_includes/cygtls.h         |   6 +
>  winsup/cygwin/local_includes/exception.h      |   4 +
>  winsup/testsuite/Makefile.am                  |   6 +-
>  winsup/testsuite/cygrun.sh                    |   4 +
>  winsup/testsuite/mingw/Makefile.am            |   6 +-
>  .../testsuite/winsup.api/singlestep-common.h  | 246 ++++++++++++++++++
>  .../winsup.api/singlestep-inflight.c          |  84 ++++++
>  .../winsup.api/singlestep-other-handler.c     |  91 +++++++
>  .../testsuite/winsup.api/singlestep-timeout.c | 103 ++++++++
>  .../testsuite/winsup.api/singlestep-unload.cc | 188 +++++++++++++
>  15 files changed, 979 insertions(+), 15 deletions(-)
>  create mode 100644 winsup/testsuite/winsup.api/singlestep-common.h
>  create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
>  create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
>  create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c
>  create mode 100644 winsup/testsuite/winsup.api/singlestep-unload.cc
> 
> 
> base-commit: fd727c66d05a39664ca38ed6bde7e66e76f65c6a
> Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-22%2Fdscho%2Ffix-single-step-timeout-v1
> Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-22/dscho/fix-single-step-timeout-v1
> Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/22
> -- 
> cygwingitgadget

However, I feel that the underlying commit b0a9b628aad8 ("Cygwin:
signal: Do not suspend myself and use VEH") itself is not very refined,
and your patch makes the code even more complicated. Based on your
investigation, I would therefore like to propose a different
implementation as an alternative.

Please find the patch set I'll submit shortly.

Instead of waiting for the single step in interrupt_now() and handing it
over on timeout, the x86_64 path can avoid modifying the target's Rip at
all. For a thread that is not incyg and not inside a Windows DLL,
interrupt_now() arms the signal with interrupt_setup(), sets TF and
returns. A permanent vectored exception handler, registered on first use
and removed when a dynamically loaded DLL is unloaded, runs on the target
thread, clears TF, calls call_signal_handler() and cleans up the TLS
signal stack like aarch64's sigdelayed_impl. If another vectored
exception handler registered ahead of ours consumes the single step with
EXCEPTION_CONTINUE_EXECUTION, a permanent vectored continue handler
completes the delivery. This removes the timeout path and the in-flight
single step entirely. If a debugger owns TF, interrupt_now() declines
the interrupt and lets setup_handler() retry.

The second patch adds tests for this without any DLL test hooks. All
of them are based on your idea. It covers the in-flight single-step
timeout case, another VEH consuming the single step, a delayed single
step past the timeout, and unloading a dynamically loaded DLL after
signal delivery.

I confirmed that the tests fail as expected on the current code and pass
with this implementation. This is only one possible approach; I would
appreciate your comments.

There is also a separate issue I found while stress-testing this (the
incyg handling around set_signal_mask()). I have sent that patch
separately, since it is independent of this series.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
