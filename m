Return-Path: <SRS0=edmR=JW=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	by sourceware.org (Postfix) with ESMTPS id 170A14BA9003
	for <cygwin-patches@cygwin.com>; Thu,  3 Dec 2026 12:25:44 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 170A14BA9003
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 170A14BA9003
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796300752; cv=none;
	b=m35yFnJWU0oCRkXDA4PAJpKMB+vCU57/+uTa4wnK5IJHwVJr3kuJtwhV1p9H0dN+niuANaCq7PDKz0ib262xvUQLK0X1xmYWGNvgvhHMXZme5uCHU8K+8ISxYekY2vpol/AsYmk+mGi89zLwhHdWKH72aYKtgvZRlnFxAkrsMAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796300752; c=relaxed/simple;
	bh=U5JIwwCcBgzqmRVwIjBBkqxJ5DbB73oF8/2H+mBAHP0=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=A8RrTD8iYwr7Ol4FH2g0ss5vbd57PoW/uKgsm6dzbi/dMR4KfqQD/InDVgcg1r0BQdUpZOewp9E+sDKeKz6x5iGoe3fuMrCuuM8jf6K2b8kqf6AnjdSeu0dh4Y8P5OGMaDOTn8hjanfRDlVW/x8xzxbB1afj51Pz+C5yiEwqYbk=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=tzgU3nZr
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 170A14BA9003
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=tzgU3nZr
Received: from HP-Z230 by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261203122541170.CGVL.18412.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Thu, 3 Dec 2026 21:25:41 +0900
Date: Thu, 3 Dec 2026 21:25:38 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: termios: Skip process enumeration for ordinary
 characters
Message-Id: <20261203212538.b93890538c07b1aacbd5185b@nifty.ne.jp>
In-Reply-To: <20261203063109.3036426-1-kierenj@gmail.com>
References: <20261203063109.3036426-1-kierenj@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796300741;
 bh=Hr9VsbhpI+omSwrTUs6aEbjyDBcQ/z2dzWUJ7BaL958=;
 h=Date:From:To:Subject:In-Reply-To;
 b=tzgU3nZrEmIAbSBo449v5aIo8gPMEkhHllYu8QpiOjqr5S1ANng1WlatzU58lWOJXe1Pmg9S
 vsjG8HwyKPQgwiL5ZSpf9g2kLiIUEizIwcb3RcWR2DItRUmz3gn4atjwMZoGK1yPs9kWHxGGqi
 mqiTOK7o66/F7O2kYkFKZq0x1xVB7ODEK6eAS51ijA36RZRom//XVdiaoazifD0Df9dhFDodjR
 KQnS28Jk7gdGCddyz/wcqSRAnUz+7lr98JD+VdMU+wrZehkEhdU6L10N2Hnk9taT5YKAO5iiOp
 A+539P+QN8d7+I60XopRPx51lNTzc53eWrOZX2tPtO6FVkBA==
X-Spam-Status: No, score=-11.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Kieren,

On Thu,  3 Dec 2026 06:31:09 +0000
Kieren Johnstone <kierenj@gmail.com> wrote:
> process_sigs() is called for every character written to a pty master,
> from line_edit() and from the pty master's fast path to the native
> pipe, and for every key event read from the console.  Each call starts
> by building a winpids list, which opens every Cygwin process and maps
> its shared memory, before the character is looked at.
> 
> The list is only needed when the character is Ctrl-C, VINTR, VQUIT or
> VSUSP, and for VEOF, where line_edit() needs to know whether a
> non-Cygwin process may be reading the tty.  For any other character
> process_sigs() sends no signal or console event, and its callers treat
> the result as "not signalled".  Yet the enumeration runs for every
> character, so typing or pasting into a terminal such as mintty costs
> time proportional to the number of characters times the number of
> Cygwin processes, about 40 microseconds per process and character.
> With about 200 processes running, writing 2000 characters to a pty
> master took 15.6 seconds.
> 
> Return not_signalled early for all other characters, so that the
> enumeration only happens for the characters whose handling depends on
> it.  With this patch the same write takes 3 milliseconds, whether 5 or
> 200 processes are running, and Ctrl-C, Ctrl-\, Ctrl-Z and Ctrl-D still
> signal the foreground process group or end the input as before.
> 
> Addresses: https://github.com/git-for-windows/git/issues/6587
> Fixes: c05c36a7c8af ("Cygwin: pty, console: Fix Ctrl-C handling for non-cygwin apps.")
> Assisted-by: Claude Opus 5.5
> Signed-off-by: Kieren Johnstone <kierenj@gmail.com>
> ---
> I provide this patch to the Cygwin sources under the 2-clause BSD
> license.
> 
> Testing: I built the MSYS2 runtime from Git for Windows' main branch,
> whose process_sigs() is identical to the one here, with and without
> this change, and wrote to a pty master with 5 and with about 200
> processes running.  Besides the timings above, ^C, ^\ and ^Z still
> signal the foreground process group (SIGINT, SIGQUIT and a SIGTSTP
> stop) and ^D on an empty line still ends canonical input.  I have not
> tested non-Cygwin programs in the foreground, the console or GDB; for
> ordinary characters, the only result the early return changes is
> not_signalled_with_nat_reader, which line_edit() uses only for VEOF.
> 
>  winsup/cygwin/fhandler/termios.cc | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/winsup/cygwin/fhandler/termios.cc b/winsup/cygwin/fhandler/termios.cc
> index 65c5b93df..4abfae1b2 100644
> --- a/winsup/cygwin/fhandler/termios.cc
> +++ b/winsup/cygwin/fhandler/termios.cc
> @@ -334,6 +334,15 @@ fhandler_termios::process_sigs (char c, tty* ttyp, fhandler_termios *fh)
>    bool with_debugger = false; /* GDB is debugging cygwin app. */
>    bool with_debugger_nat = false; /* GDB is debugging non-cygwin app. */
>  
> +  /* Enumerating the processes below is costly, so only do it for the
> +     characters handled there; keep this check in line with them.  VEOF
> +     is included because line_edit() needs not_signalled_with_nat_reader
> +     to decide how to treat it. */
> +  if (c != '\003' && !CCEQ (ti.c_cc[VINTR], c)
> +      && !CCEQ (ti.c_cc[VQUIT], c) && !CCEQ (ti.c_cc[VSUSP], c)
> +      && !CCEQ (ti.c_cc[VEOF], c))
> +    return not_signalled;
> +
>    winpids pids ((DWORD) 0);
>    for (unsigned i = 0; i < pids.npids; i++)
>      {
> -- 
> 2.55.0.windows.5

Thanks for the patch. That's nice idea!

I also confirmed that no regression was found with your patch
as far as I tested using my terminal check program:
https://github.com/tyan0/chk_tty

Applied.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
