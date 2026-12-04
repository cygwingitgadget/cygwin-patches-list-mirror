Return-Path: <SRS0=pSQy=JX=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [IPv6:2001:268:fa30:831:6a:99:e3:2a])
	by sourceware.org (Postfix) with ESMTPS id 020064BA7992
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 12:08:43 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 020064BA7992
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 020064BA7992
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa30:831:6a:99:e3:2a
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796386124; cv=none;
	b=L6HgSXeP+bHJgUpSM2Pv28aDn/npwrtIzJmnQOZHB+XP7kkiaZVpzE5qNF+TTkp209bNSE2KrDmaX6vJAUGhpSugWdT8+tlCZcb+/qMK9VZPrqMb6WlxsbpX3MEKC4v6lF5idu0NBvYEkWZ2nWanOx/S1HvAW+UaFpOiYUFNe0s=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796386124; c=relaxed/simple;
	bh=SH/laXuubW9Y5BWNupy+aZmRS9OQpENGMiZt29yAKFE=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=NcDa6NuRGd9sOiqiwLmAoXUXs5Wiysas80TuH2nIcBzMUgKJCQxw6zLLWmadcEX06NLPh/GxvcdVF2QG0xuRJ9UNnR42j/nQAQL96rwqpsmu8XNhFkXqpDgietO05QSYui5wO3hAU3s1vtD7DR2UGQTKa8fE1KY74XiKm7mhaeU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=b7KVfi7C
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 020064BA7992
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=b7KVfi7C
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261204120841687.BBNP.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Fri, 4 Dec 2026 21:08:41 +0900
Date: Fri, 4 Dec 2026 21:08:39 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pipes: nt_create: stop retrying after
 unexpected errors
Message-Id: <20261204210839.3454340d395d7dd22c00ad27@nifty.ne.jp>
In-Reply-To: <20261204202609.cbdfbef4b6e8f849ade8b199@nifty.ne.jp>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
	<20261204202609.cbdfbef4b6e8f849ade8b199@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796386121;
 bh=bMhQHwQq1BOQTg+RTXffA5CP5nd4FmHUHjvEQvqiL3Q=;
 h=Date:From:To:Subject:In-Reply-To;
 b=b7KVfi7CGDCQkLcEpBzonT14y1igG05KoDcCJ14ebNi6OgPRJ2j4+UM2Vh02J16GTN+kXz1/
 1JI2iuSxLz3FnMNyBgScmiSH58tDCApZsT2SRjNIIJTTC7FY2jo3M5kcBAZehb1BQwwHWkkSKm
 KMQg1dYYSA6dxuZlIWI5lTPjwQxPTqXciB7rDKFZzfVoHzFoOLOZxn/k9iIn5zZxlQz7vpdSmz
 lkWwY+N0kz4YucuXaiQS0gNkDaFVoMHtdJz4pKlZJbZypZDCxP8SqGLBKEx8RNO3x7FxHyXF22
 CH3YuLUcMvTJzMcOJgCFRZZhRofercBT1FIWYSgfzCaj1F6Q==
X-Spam-Status: No, score=-11.2 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On Fri, 4 Dec 2026 20:26:09 +0900
Takashi Yano <takashi.yano@nifty.ne.jp> wrote:

> Hi Johannes,
> 
> Thanks for the patch.
> 
> On Fri, 04 Dec 2026 08:29:06 +0000
> "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> wrote:
> 
> > From: Johannes Schindelin <johannes.schindelin@gmx.de>
> > 
> > The `nt_create()` function keeps calling `NtCreateNamedPipeFile()` with
> > a fresh pipe name as long as the read handle is NULL, so a name
> > collision does not make `pipe(2)` fail. Any other unexpected status is
> > supposed to end the attempt: the status is recorded and the read handle
> > is reset.
> > 
> > Before 82643bd18e (Cygwin: pipes: nt_create: set read handle to NULL in
> > error case, 2021-09-03), after that reset, the read handle was
> > `INVALID_HANDLE_VALUE`, which ended the loop. That commit changed it to
> > `NULL` so that callers would not get `INVALID_HANDLE_VALUE` back. But
> > `NULL` is exactly the loop's retry condition. As a result, `pipe(2)`
> > never fails with an `errno` on such errors. It spins forever trying new
> > pipe names instead.
> > 
> > Stop looping once an error has been recorded. That way, the error is
> > returned as intended and the read handle stays NULL.
> > 
> > Fixes: 82643bd18e20 ("Cygwin: pipes: nt_create: set read handle to NULL in error case")
> > Assisted-by: Claude Opus 5.5
> > Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> > ---
> >     Cygwin: pipes: nt_create: stop retrying after unexpected errors
> >     
> >     While working with Safet on supporting running inside MXC containers
> >     [https://learn.microsoft.com/en-us/windows/apps/develop/mxc/] (yes, I
> >     know, the "C" in MXC already stands for "containers", but... I want to
> >     be clear which MXC [https://en.wikipedia.org/wiki/MXC] I am talking
> >     about), I noticed this bug. It is a straight-up fix for a bug introduced
> >     in 2021, unrelated to AppContainers and MXC, so here it is as a separate
> >     contribution.
> >     
> >     Just to be clear, this patch is based off of cygwin-3_6-branch, but it
> >     also applies cleanly to main.
> > 
> > Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-21%2Fdscho%2Flet-nt_create-not-hang-v1
> > Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-21/dscho/let-nt_create-not-hang-v1
> > Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/21
> > 
> >  winsup/cygwin/fhandler/pipe.cc | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
> > index 2ff5dfa2f..cbeaecb08 100644
> > --- a/winsup/cygwin/fhandler/pipe.cc
> > +++ b/winsup/cygwin/fhandler/pipe.cc
> > @@ -1073,7 +1073,7 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
> >       Retrying will probably never be necessary, but we want
> >       to be as robust as possible.  */
> >    NTSTATUS err = STATUS_SUCCESS;
> > -  while (!r)
> > +  while (!r && !err)
> >      {
> >        static volatile ULONG pipe_unique_id;
> >        LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
> > 
> > base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
> > -- 
> > cygwingitgadget
> 
> The patch looks OK to me. However, I feel it makes the code a bit
> harder to read.
> 
> What about moving
>   if (err)
>     {
>       r = NULL;
>       return err;
>     }
> inside thee `while (!r)` loop? IIUC, that should work as well.

I also wonder whether `if (err)` should be `if (!NT_SUCCESS (err))`.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
