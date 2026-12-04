Return-Path: <SRS0=pSQy=JX=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	by sourceware.org (Postfix) with ESMTPS id 26F9C4BA23DF
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 23:25:58 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 26F9C4BA23DF
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 26F9C4BA23DF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796426760; cv=none;
	b=Jfu/cMB4baQGKx8ctT/yac1K13T3vAiug9I0u6Mr4jNrC46KMe0hEqhYWT7t6JZ8vhU8pZ+mt2hgm5NRFpLPognJAc3apT+XSyy4Cjez0KhttmNVP8mySDyLxaNbOM/hFwqkF5S1rJM36p+yzDJNAth6BwP0u8Bhilaaz9LwBVM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796426760; c=relaxed/simple;
	bh=eshoSEU7DuWupHhdEqVFiyELNnaCy1pTzlWft+PnTiY=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=MJyvZtMt7KFMV3qUm0PmxoJlM6dVplteeD0mgTBGpX+2qOludSq125q5Q6WS7NnXVDv5tfZdvEAXnXKd9dSST9Q5itOz4NsLiz8ve0xEYVJAxBOeTOIo6sxDgj1udgyr0rsC/mPTTlMaIu2RhSOlAzpSmUkgUvcJ7VGhjUdfJls=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ThoiccCf
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 26F9C4BA23DF
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=ThoiccCf
Received: from HP-Z230 by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261204232556295.CJPQ.18412.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Sat, 5 Dec 2026 08:25:56 +0900
Date: Sat, 5 Dec 2026 08:25:55 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH v2] Cygwin: pipes: nt_create: stop retrying after
 unexpected errors
Message-Id: <20261205082555.418532c79421610dafa1d4f3@nifty.ne.jp>
In-Reply-To: <pull.21.v2.cygwin.1796399326763.gitgitgadget@gmail.com>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
	<pull.21.v2.cygwin.1796399326763.gitgitgadget@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796426756;
 bh=DZSHsBL5fH9AVaN84S3CcKNpITSraAvMttNUgge5gDs=;
 h=Date:From:To:Subject:In-Reply-To;
 b=ThoiccCfOCPwdmBCOlBmgl1qyx+OIMlz5wJ1Ivr3Ckqbg8vJkknaj/daml9A4Adc6nzlIr0f
 4iWyFgWlXF8yEoPHFHXoOs9je75UFRvnTgSYD2q0uCyumMikbw9SoGeCJ8w+cYkRqu/4DPbysH
 Yi9B6pmHhOy4w/cZO2U1LzZmRaqL37vb4KPjM3Vh7DmJTzzd9Yf13FFws//twJcmKAxY9t1QgF
 yMDn4muZAfSNsNvjvoVEd0RqhrFKR7XD/p1VRZWvBa5QepisQi3c5/UvgEqAPzbEdnoyIpn5tH
 MN7PWlwTwqgB6efM8PVontpMCFBdYnB2I8jA6Q4JXY4yTAOQ==
X-Spam-Status: No, score=-11.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

Thanks for the v2 patch!

On Fri, 04 Dec 2026 15:48:46 +0000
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
>     Changes since v1:
>     
>      * Made it more readable, as suggested by Takashi, by moving the
>        condition and early exit into the loop.
> 
> Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-21%2Fdscho%2Flet-nt_create-not-hang-v2
> Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-21/dscho/let-nt_create-not-hang-v2
> Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/21
> 
> Range-diff vs v1:
> 
>  1:  91ed4d9f4 ! 1:  b8e736c35 Cygwin: pipes: nt_create: stop retrying after unexpected errors
>      @@ Commit message
>       
>        ## winsup/cygwin/fhandler/pipe.cc ##
>       @@ winsup/cygwin/fhandler/pipe.cc: nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
>      -      Retrying will probably never be necessary, but we want
>      -      to be as robust as possible.  */
>          NTSTATUS err = STATUS_SUCCESS;
>      --  while (!r)
>      -+  while (!r && !err)
>      +   while (!r)
>            {
>      ++      if (!NT_SUCCESS (err)) {
>      ++        {
>      ++	  r = NULL;
>      ++	  return err;
>      ++	}
>      ++
>              static volatile ULONG pipe_unique_id;
>              LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
>      +       __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);
> 
> 
>  winsup/cygwin/fhandler/pipe.cc | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
> index 2ff5dfa2f..96928c109 100644
> --- a/winsup/cygwin/fhandler/pipe.cc
> +++ b/winsup/cygwin/fhandler/pipe.cc
> @@ -1075,6 +1075,12 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
>    NTSTATUS err = STATUS_SUCCESS;
>    while (!r)
>      {
> +      if (!NT_SUCCESS (err)) {
> +        {
> +	  r = NULL;
> +	  return err;
> +	}
> +
>        static volatile ULONG pipe_unique_id;
>        LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
>        __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);
> 
> base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
> -- 
> cygwingitgadget

Looks better to me.
On second thought, though, I think the following code makes
the intent clearer.

diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
index 2312688e1..b47895d32 100644
--- a/winsup/cygwin/fhandler/pipe.cc
+++ b/winsup/cygwin/fhandler/pipe.cc
@@ -1066,7 +1066,6 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
   /* Retry NtCreateNamedPipeFile as long as the pipe name is in use.
      Retrying will probably never be necessary, but we want
      to be as robust as possible.  */
-  NTSTATUS err = STATUS_SUCCESS;
   while (!r)
     {
       static volatile ULONG pipe_unique_id;
@@ -1098,7 +1097,6 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
       if (NT_SUCCESS (status))
 	{
 	  debug_printf ("pipe read handle %p", r);
-	  err = STATUS_SUCCESS;
 	  break;
 	}
 
@@ -1120,19 +1118,13 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
 	  break;
 	default:
 	  {
-	    err = status;
-	    debug_printf ("NtCreateNamedPipeFile failed: %y", err);
+	    debug_printf ("NtCreateNamedPipeFile failed: %y", status);
 	    r = NULL;
+	    return status;
 	  }
 	}
     }
 
-  if (err)
-    {
-      r = NULL;
-      return err;
-    }
-
   debug_printf ("NtOpenFile: name %S", &pipename);
 
   access = GENERIC_WRITE | FILE_READ_ATTRIBUTES | SYNCHRONIZE;

What do you think? Does this make sense?

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
