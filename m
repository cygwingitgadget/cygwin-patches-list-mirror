Return-Path: <SRS0=pSQy=JX=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id 7D3FA4BA7999
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 11:26:13 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 7D3FA4BA7999
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 7D3FA4BA7999
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796383574; cv=none;
	b=pz32bT1X4eXfpQypkensT9b4E1T9KArAEo15KPGXQY35wslCRlqZpgnA/BTMErpU2cbANbTHteiUDHaudMKXMJDN1nlv87yrA575nzNgH2gsBXxd3iW8FzNZU8csUAZbB+Vh/0bvAfILaNm1V+277QEigT77mUl7nsuqrybXXWQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796383574; c=relaxed/simple;
	bh=cGfGsvzajsV4HeEcauJDHPKXMPVz2JP4AmaxEVj3KS4=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=uFjHfvDV5NrOTNP6ezuBmG/bp4rm6jpRSjlm/vE9xp/IenU0rJ7GRolKUR9r9Tz/lgN5AGjffpfPDM1AaNy2M5vCtdeu01fRcU6yvjM3FblDP5w/JLs9tcSb5wrRTXLIRC3xmJFmoamCgrrfU5A/huaQe/5N/+B0+/44gN5VXB4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=PWHxL6ym
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 7D3FA4BA7999
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=PWHxL6ym
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261204112611579.JHYC.117312.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Fri, 4 Dec 2026 20:26:11 +0900
Date: Fri, 4 Dec 2026 20:26:09 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pipes: nt_create: stop retrying after
 unexpected errors
Message-Id: <20261204202609.cbdfbef4b6e8f849ade8b199@nifty.ne.jp>
In-Reply-To: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796383571;
 bh=yqscyZTp9f5vGqvxvf4JJ9HBBlX4p7c2oYFF6uW9eL4=;
 h=Date:From:To:Subject:In-Reply-To;
 b=PWHxL6ymnluAelXgJOF+XJFF8nQb6ZUdiE/fFh1QHl5iZmvwk5Q9+m7OECSdaEPelkseh82E
 UOSdgJhj1jG31jfVbLgk8cTjisHm4Tqej/ykh3Af2L+08URV+zQHBbeLec5U8wW+ObkHMOV0SY
 X6JK00Y8ijK5EzI0uqAGtvAeHpgr0XxEI45iye7WtQYVGBCdtGCFk0cbXR7ka53X8zInyXw9vo
 qq3h6FUUiR3T4hmHPDVG/rgW+odyQOMIGZYOYfJhZJvuV96QjeikqTfUbFl1NA6dR6FolSmo5W
 acO6EYtoedE9ojFEH6vGEB8FLtcy9KKHF9bbp4gWK3cxqQEg==
X-Spam-Status: No, score=-11.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

Thanks for the patch.

On Fri, 04 Dec 2026 08:29:06 +0000
"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> wrote:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>
> 
> The `nt_create()` function keeps calling `NtCreateNamedPipeFile()` with
> a fresh pipe name as long as the read handle is NULL, so a name
> collision does not make `pipe(2)` fail. Any other unexpected status is
> supposed to end the attempt: the status is recorded and the read handle
> is reset.
> 
> Before 82643bd18e (Cygwin: pipes: nt_create: set read handle to NULL in
> error case, 2021-09-03), after that reset, the read handle was
> `INVALID_HANDLE_VALUE`, which ended the loop. That commit changed it to
> `NULL` so that callers would not get `INVALID_HANDLE_VALUE` back. But
> `NULL` is exactly the loop's retry condition. As a result, `pipe(2)`
> never fails with an `errno` on such errors. It spins forever trying new
> pipe names instead.
> 
> Stop looping once an error has been recorded. That way, the error is
> returned as intended and the read handle stays NULL.
> 
> Fixes: 82643bd18e20 ("Cygwin: pipes: nt_create: set read handle to NULL in error case")
> Assisted-by: Claude Opus 5.5
> Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> ---
>     Cygwin: pipes: nt_create: stop retrying after unexpected errors
>     
>     While working with Safet on supporting running inside MXC containers
>     [https://learn.microsoft.com/en-us/windows/apps/develop/mxc/] (yes, I
>     know, the "C" in MXC already stands for "containers", but... I want to
>     be clear which MXC [https://en.wikipedia.org/wiki/MXC] I am talking
>     about), I noticed this bug. It is a straight-up fix for a bug introduced
>     in 2021, unrelated to AppContainers and MXC, so here it is as a separate
>     contribution.
>     
>     Just to be clear, this patch is based off of cygwin-3_6-branch, but it
>     also applies cleanly to main.
> 
> Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-21%2Fdscho%2Flet-nt_create-not-hang-v1
> Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-21/dscho/let-nt_create-not-hang-v1
> Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/21
> 
>  winsup/cygwin/fhandler/pipe.cc | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
> index 2ff5dfa2f..cbeaecb08 100644
> --- a/winsup/cygwin/fhandler/pipe.cc
> +++ b/winsup/cygwin/fhandler/pipe.cc
> @@ -1073,7 +1073,7 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
>       Retrying will probably never be necessary, but we want
>       to be as robust as possible.  */
>    NTSTATUS err = STATUS_SUCCESS;
> -  while (!r)
> +  while (!r && !err)
>      {
>        static volatile ULONG pipe_unique_id;
>        LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
> 
> base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
> -- 
> cygwingitgadget

The patch looks OK to me. However, I feel it makes the code a bit
harder to read.

What about moving
  if (err)
    {
      r = NULL;
      return err;
    }
inside thee `while (!r)` loop? IIUC, that should work as well.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
