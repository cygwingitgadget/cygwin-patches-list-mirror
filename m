Return-Path: <SRS0=5VGh=KK=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [IPv6:2001:268:fa30:831:6a:99:e3:2a])
	by sourceware.org (Postfix) with ESMTPS id C61794DC717B
	for <cygwin-patches@cygwin.com>; Wed, 23 Dec 2026 11:33:06 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C61794DC717B
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C61794DC717B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa30:831:6a:99:e3:2a
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798025587; cv=none;
	b=cTTkhDe21wHMbbGN32li2XfaXOrm2rLSXkLWvVxBnw1x4xN7sbfpHdF1st9+wl8mXZ7WSCmXZ7ZFVymJAyeS+AStyJ2fs3BfujVIhGxgn/XPTnwpSwzP3J3kbT5I7pnu9/EctG19mTcX7Y2fuu2/gMLXajQKAT87PLpi7QmDXbw=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798025587; c=relaxed/simple;
	bh=Yv/0NqWsbK8DdXbcrRoBaWk/0EbO0EjT+5QPawoVI2M=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=BEmI1MqIh7mHwCh1Ck8kB2RhLxBXIprrlP1ae6BMJXcop5LJaJx60UmNzisHBtaxLWqYNgmjVQTGbQZslkr3I2l8NEKGiJ8cU9KPieVmiI0mpQ6B1nUCNuMhYM3YFfqHjn/rTq97IC/8iEp6wjHCgnO5eXFYsEJcg8zqDVW1gYA=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=HFYxBldp
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C61794DC717B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=HFYxBldp
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261223113304222.QJZ.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Wed, 23 Dec 2026 20:33:04 +0900
Date: Wed, 23 Dec 2026 20:33:03 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
Message-Id: <20261223203303.46ffd5fa6b95760797cc2d34@nifty.ne.jp>
In-Reply-To: <nh-112f4c51-013c-43df-9587-395a3bf87703@google.com>
References: <nh-112f4c51-013c-43df-9587-395a3bf87703@google.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798025584;
 bh=r05KXoC/1Xdqsftm8X0TXEhrd/86edE8Es9KAE6SH3Y=;
 h=Date:From:To:Subject:In-Reply-To;
 b=HFYxBldpWGB7bhD0nEHlAUwE10PuHF3H7StuIRaCpc56uUqfp0hmKKNMrpu6OYskuLEBgEGC
 0q40GZE8FxUYlFWrzPGUgM6WjR37hCfvivxu5cnZxm1jOXulzz/qyT+1qld7qCWcyjNG+cnpLl
 MWk7mH5HoTWgLAMQMy58ZsWt9x1Tfb+Ees5ecpYlp1uvS5m63GoP41+vd3rop0IkfnWYaBQFU5
 N68zGQSXz2NeIQKdDZXZp2kGLBZYTlR4dMEdOdxVYnVvh7Aer6+GPOLbCXwviu5E5LKDoJYid0
 Yqo401Vwfz5/d31FSLxycjPyoP58yoej7jEOBsK4v8xxbKcA==
X-Spam-Status: No, score=-4.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,KAM_GOOGLE_REDIR,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Federico,

Thanks for testing and additinal patches!

I'd like to incorporate your patches into the patch set,
separating them into patches for cygwin1.dll and the testsuite.

I'll submit the revised patch set shortly.

On Mon, 21 Dec 2026 18:00:37 -0800
Federico Elia wrote:
> Hi Takashi,
> 
> Thank you for the review and for the new series. I like your design
> better than mine: without the wait in interrupt_now() there is no
> timeout left to handle.
> 
> I tested the two patches of the series together with your separate patch
> for incyg ("Keep incyg set while restoring the signal mask"). 3.6.x
> below is the MSYS2 runtime, which has the same signal code.
> 
> - Reproducer from git-for-windows/git#6595 on Windows Server 2025, 200
> runs of bash each: 3.6.12 crashed 11 times and hung once, with your
> patches there was no failure.
> - Cygwin main (81b36b7f0) with the GitHub workflow of the repository:
> 293 tests pass, 4 are expected failures, none fails. The stress tests
> kill and sigsuspend now pass, on ARM64 also sigq. Without your
> patches they hang or leave processes behind on the same commit.
> https://www.google.com/url?q=https://github.com/feder-cr/msys2-runtime/actions/runs/50939064586&source=gmail&ust=1797991236882000&sa=E
> - Windows 11 on ARM64 (x64 emulation), 6000 signals to a thread that
> runs a loop: 3.6.12 dies after 10 to 2876 signals with exit code
> 0xc000026f, 5 times out of 5. With your patches all signals arrive.
> - One failure that I could not reproduce: in the workflow run above, the
> stress test sigrt stopped on ARM64 with "Signal stack corrupted
> (-135108001267708886)?". It did not come back in 202 more runs of
> sigrt with your patches, 122 of them on ARM64. Without them, sigrt
> hung in 3 of 202 runs.
> 
> Testing also showed a problem in my own patch which yours does not have.
> If Windows is already dispatching a fault of the thread when
> interrupt_now() sets TF, the step never comes. Yours completes the
> delivery with that fault. Mine can wait for the step forever, and the
> thread gets no more signals. So please go on with your series.
> 
> I found two cases that still fail. I have a patch and a test for each
> of them, on top of your series on main:
> https://www.google.com/url?q=https://github.com/feder-cr/msys2-runtime/commits/ty-cyg-final&source=gmail&ust=1797991236882000&sa=E
> 
> 1) A handler ahead of ours raises an exception of its own.
> 
> While our step is being dispatched, a vectored handler registered ahead
> of ours can raise another exception, for example by calling
> OutputDebugString(). sigdelegate_deliver() takes it for the step. Then
> the real step arrives, nobody consumes it, and the process exits with
> 0x80000004. If SEH handles the nested exception, 3.6.12 fails in the
> same way. If the other handler continues it itself, 3.6.12 survives and
> your series does not.
> 
> The patch saves the stack pointer when it arms the delivery and ignores
> an exception that was raised below the CONTEXT of the step. Checking TF
> in the context does not work, because of the fault case above. I tried
> that first.
> 
> 2) The signal handler calls fork().
> 
> If the signal interrupted user code, the child crashes when it returns
> from the handler (exit code 0xc0000409). It returns into the exception
> dispatch of its parent. This is not new. 3.6.2 works, 3.6.4 and
> 3.6.12 fail, because since f305ca916ad2 the handler runs inside an
> exception dispatch.
> 
> The patch sets ContextRecord->Rip to sigdelayed after the step, so the
> dispatch is over before the signal handler starts. If the stepped
> instruction faults and the exception has to go on to SEH, it calls the
> handler as you do, so fork() still fails in that case.
> 
> With both patches the whole workflow is green on main: 296 tests pass, 4
> are expected failures, and all 63 stress tests pass on x86_64 and on
> ARM64. The reproducer has no failure in 200 runs. The two new tests
> for these cases fail with your series alone.
> https://www.google.com/url?q=https://github.com/feder-cr/msys2-runtime/actions/runs/50941382343&source=gmail&ust=1797991236882000&sa=E
> 
> Feel free to take them into your series. I can also send them to the
> list on top of it, whatever you prefer. Like my earlier patches, I
> offer them under the 2-clause BSD license.
> 
> For the series and the incyg patch:
> Tested-by: Federico Elia <federico.elia.majo@gmail.com>
> 
> One more thing: singlestep-unload.cc has to wait alertably because the
> signal thread is created by an APC. I have a fix for that and will send
> it separately.

Does this mean:
https://cygwin.com/pipermail/cygwin-patches/2026q4/015647.html
https://cygwin.com/pipermail/cygwin-patches/2026q4/015646.html
?

These do not seem to touch singlestep-unload.cc at all.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
