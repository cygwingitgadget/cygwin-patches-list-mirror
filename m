Return-Path: <SRS0=k14J=JV=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [106.153.227.42])
	by sourceware.org (Postfix) with ESMTPS id E47EC4BA2E06
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 05:34:35 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org E47EC4BA2E06
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org E47EC4BA2E06
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.42
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796189676; cv=none;
	b=OT9X96n4TRN2C1jAnjoJJN1yHX4wgiTeLfv0t2u+tldybX34/udlKPtpPGkcmq88NM/HDvi/n4ruRg6I/2zxcJXKE0pD9bW6bZHoBXDerTlaKx8i86+1SysW284mMApExtROsosQbpYHX+Pz+9KoO34IbkUFnhoImXUFg/7bz6U=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796189676; c=relaxed/simple;
	bh=sMkBmpXKXprwd+s/zEtfMpqAw0FIub3LDsu29FBOxWA=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=eqCYqCKOCE5KncXJyCJaulRzXVbDX/VWWBm6AwDIMWHuJVE6/m6amNaK6K7ZZRu0SyPs/66pVR9kGuWpBiw/MES6Wk4ENbLYecjLRq3z0WgZLtSJwORdB7lf1dqbeekIg0AvU0qUZ4ejWEs5yXU1RTaGcLGyk5EHHZLj9iKRQF8=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Kqsftvji
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org E47EC4BA2E06
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Kqsftvji
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261202053433431.IKTF.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Wed, 2 Dec 2026 14:34:33 +0900
Date: Wed, 2 Dec 2026 14:34:31 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH v5 2/2] Cygwin: pty: Handle win32 input mode rather than
 omitting it
Message-Id: <20261202143431.d55f1ce4893597e4f6a34af8@nifty.ne.jp>
In-Reply-To: <54be6113-28ee-6059-b6a8-bb33be521cad@gmx.de>
References: <20261104013007.112-1-takashi.yano@nifty.ne.jp>
	<54be6113-28ee-6059-b6a8-bb33be521cad@gmx.de>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796189673;
 bh=J2bkGEa0mMMBmAVXAgmMJQ30rLmqNnl17ZZSlf8Wcu0=;
 h=Date:From:To:Subject:In-Reply-To;
 b=KqsftvjiPXxfQb30WIQOhC/rJ2RZ+OWgQLukaMpg3iFn3C9OljajdIofBCyPLl+vbJFU/eAL
 1PhnB8n0vKSPEhKBixOIT2GpsLsX1ca4pF+dmXeygbJQV6jqr/3QWlkZbUy0tINe0hV7asDs+X
 cqrp+Fe6qMTturcO0/b36SLNw5xUqcUUNTbvf2cqnm8TIl8JC/Y2/fWovS4WuY6cmq0O+Lyjog
 mdT1boN+DiTYx42ic/loT0n2aVK7sLh3r870AiLIlqhEMYTueoiNNfpCgwISPyvX3urcetr6tl
 LyQ2rhkPmAVpozDrlrw1/ujPHzNLkZPbbGV1SGCrgQKp6qyg==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

Thanks for reviewing!

On Fri, 27 Nov 2026 16:36:08 +0100 (CET)
Johannes Schindelin wrote:
> Hi Takashi,
> 
> On Wed, 4 Nov 2026, Takashi Yano wrote:
> 
> > Currently, win32 input mode request from pseudo console is omitted
> > to avoid incorrect Ctrl-C handling. This patch makes pty handle win32
> > input mode properly instead of removing that sequence (SCI?9001h/l)
> > from the output of the pseudo console.
> > 
> > Fixes: b7541ef1242a ("Cygwin: pty: Omit win32-input-mode sequence from pseudo console")
> > Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> > Reviewed-by:
> > ---
> > v2: Remove SCI?9001h/l if the foreground process is cygwin process.
> > v3: Toggle win32 input mode based on pty_input_state in transfer_input().
> > v4: Add missing initialization for win32input_mode.
> > v5: Disable win32 input mode before calling transfer_input() in
> >     cleanup_for_non_cygwin_app().
> >     Check if the terminal has win32-input-mode and remember the result.
> 
> Sorry, I ran out of time to give this a proper review. So I will just give
> you a couple of comments that are mainly coming from my AI assisted
> investigation (read: I did not really manage to wrap my head around the
> entire patch, so those findings might actually be wrong, from the brief
> time I had to look over this rather large patch, though, I think that
> there is something to them):
> 
> - Temporary handoffs can deliver encoded packets as text. With encoded
>   mode active, a Cygwin reader's `mask_switch_to_nat_pipe()` or a
>   foreground change through `setpgid_aux()` can call
>   `transfer_input(to_cyg)`. That drains ConHost, commits Cygwin routing,
>   then requests mode disable without acknowledgement. An already-generated
>   packet can wait behind `input_mutex` and arrive afterward.
>   `master::write()` decodes only on the native route, so `line_edit()`
>   receives packet syntax. Earlier draining cannot recover it; v5's
>   cleanup-only barrier misses these callers.

To resolve this issue, v6 decodes win32 input mode sequence instead
of toggling the mode when a cygwin app become foreground.
The decoded results are sent to cyg pipe when win32 input mode is
enabled.

> - Concurrent launchers can corrupt setup. Unlike before this patch,
>   `term_has_pcon_cap()` now runs before acquiring `pipe_sw_mutex`. Two
>   launchers sharing the PTY can enter unchecked and consume the same
>   native-pipe responses. Furthermore, `pcon_cap_checked` becomes true
>   before Win32 negotiation finishes. Another launcher's
>   `setup_pseudoconsole()` can mistake the probe's temporary
>   `pcon_activated` for an existing ConHost, before the probe resets
>   routing/activation. Per-read input locking does not reserve the whole
>   negotiation.

v6 patch moves the term_has_pcon_cap() call inside pipe_sw_mutex guard
as before.

> - Mixed input is reordered inside one write. Ordinary bytes wait in the
>   compacted buffer while complete encoded packets are written immediately.
>   `P` followed by encoded `q` becomes `qP`. Holding the input lock cannot
>   repair ordering broken within that locked operation.

v6 does not use immediate-write and always buffers both sequences
and flush the buffer after all input are processed to resolve this.
 
> - Negotiation destroys typeahead. The new probe drains input into a
>   private buffer, locates a report using the last escape, and never
>   replays unrelated bytes. A preceding key is irretrievably consumed; a
>   following packet can hide the report from `strrchr()`.

The input sequence is filterred and only the resonse for CSI?9001$p
is sent to nat pipe. Other input is sent to line_edit instead as for
CSI6n and CSIc.

> - Partial packets cross PTY boundaries. `w32i_buf` and its index are
>   function-static. Sequential calls on A then B can flush A's partial
>   packet into B's pipe. Per-PTY mutexes cannot isolate shared state;
>   closing a PTY does not reset it.

v6 makes w32i_buf staff class member to resolve this issue.

> - Encoded signal handling loses existing semantics. For encoded events,
>   `process_sigs()` is called only for C/key-down/exact modifier 8,
>   requiring six explicit integers. With `ISIG` and a foreground Cygwin
>   member not reading the PTY, configured `VQUIT` and remapped `VINTR`
>   therefore miss dispatch. Native handling cannot substitute. Right
>   Control, NumLock combinations and protocol-permitted omitted defaults
>   also defeat the special Ctrl+C match.

Modifiers other than 8 are taken into account in v6. In addition, the
win32 input mode sequences are decoded and all decoded chars are passed
to process_sigs() as well when cygwin app is foreground that does not
read the pty.

> My sincerest apologies for this not quite finished review; I wish I had
> more resources available for Cygwin! I just hope that this list is better
> than no review at all...

Your reviews are always very helpful. Thanks for helping us!

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
