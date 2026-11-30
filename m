Return-Path: <SRS0=KZKO=JT=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [IPv6:2001:268:fa04:731:6a:99:e2:25])
	by sourceware.org (Postfix) with ESMTPS id 73E3D4BA23C9
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 11:41:53 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 73E3D4BA23C9
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 73E3D4BA23C9
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa04:731:6a:99:e2:25
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796038914; cv=none;
	b=rhM58V2mPtolmYyRu+Kl0ZTGVfhjXsF0HFJSSCiMZdShPudUjzslz13PXUkAUKl833/6PiJIo/gDB3lqiy8q+ggKuEShcEdHMPVPf7Qre1L//u71cMbaq3qKvyR8u1DgRRZkrXzx1rubgxU5Y3Wi/e0NciQN++l2e5hq2cRXsO4=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796038914; c=relaxed/simple;
	bh=DAfOL7OY8s4wATU5H8b6aBtpxZo6EiKa/QXBcZS84hE=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=oh6tC3MRaHQjkoDNfeuApokhy3rFHLAmVAXpdDXna0/fdfv2wbsRp4b9gwssf+4l1tHWbpx/hW9koF4nCLL+eVAGHQ0zRLNVZVFy1J4gab+F2L2iyfGl4E6znp7WgjxzGszMtDYTnhLMOcYfiL3XE/gKsK1t9LYIrY3/hNuZhS8=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=kGE6dZU3
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 73E3D4BA23C9
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=kGE6dZU3
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261130114150856.SCKE.102121.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 20:41:50 +0900
Date: Mon, 30 Nov 2026 20:41:48 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pty: Do not use terminfo to determine the
 terminal capability
Message-Id: <20261130204148.946b2f5dd3827af3fc8d3eda@nifty.ne.jp>
In-Reply-To: <ce2cecea-9ae6-52c0-c9ae-59cabcb7052a@gmx.de>
References: <20261030141034.11993-1-takashi.yano@nifty.ne.jp>
	<c91b3be9-3f14-8baf-7fd6-825a2cbce1be@gmx.de>
	<20261130110710.77a1d0a254ec9e34e8543d23@nifty.ne.jp>
	<ce2cecea-9ae6-52c0-c9ae-59cabcb7052a@gmx.de>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796038910;
 bh=TFawyU+AND1onPZcQcBzc6nc3VvMKUj6Sa1BVNhfFtc=;
 h=Date:From:To:Subject:In-Reply-To;
 b=kGE6dZU3MeyRxAFmd/mfBTDC3n9DQ6KZcCK15w7fO0HI4Yv9M7brIvaJSEQHNTFvjxSVBB8S
 hjdZDH/JW7qGDZ6eN0tr4UidPVYDCDcGH+IYZPWou/qEe05OLaIniCAf1Oj3v+druNvcf/L28n
 pkn65YiWc2/CsBJqjJGtidni9mQmCLZc7GhUlAm+r7frMMhpElNZnNbn9spPBvicxLa/B380+2
 VclfOlqhmooeJDUPVRUrpZ+Oq96+KRmVqKDF/+21Ez3gQnlD7n7f9PaMYL2TRfEGMoB550KB1M
 75HfJdDyYqczXbDguW5zb5JaVay+lv7CjiamN6Kc0SH/Pp0g==
X-Spam-Status: No, score=-5.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

On Mon, 30 Nov 2026 11:23:07 +0100 (CET)
Johannes Schindelin wrote:
> Hi Takashi,
> 
> On Mon, 30 Nov 2026, Takashi Yano wrote:
> 
> > On Fri, 27 Nov 2026 14:18:11 +0100 (CET)
> > Johannes Schindelin <Johannes.Schindelin@gmx.de> wrote:
> > 
> > > On Fri, 30 Oct 2026, Takashi Yano wrote:
> > > 
> > > >    /* Check if terminal has CSI6n */
> > > >    WaitForSingleObject (input_mutex, mutex_timeout);
> > > >    /* Set pcon_activated and pcon_start so that the response
> > > > @@ -4410,7 +4337,8 @@ not_has_csi6n:
> > > >    get_ttyp ()->pcon_start = false;
> > > >    get_ttyp ()->pcon_activated = false;
> > > >    ReleaseMutex (input_mutex);
> > > > -maybe_dumb:
> > > > +  for (int i = 0; i < 4; i++)
> > > > +    WriteFile (get_output_handle (), "\b \b", 3, &n, NULL);
> > > 
> > > In the failure path, this now _always_ sends backspaces, even if the ANSI
> > > sequences were processed by the terminal?
> > > 
> > > Another writer can print legitimate text that this cleanup code would then
> > > erase.
> > 
> > Do you have any idea about this? Are you OK with simply leaving
> > the CSI 6n sequence on the screen instead of erasing it as before?
> 
> Yes. With the guard restored when TERM is unset, empty or "dumb", I would
> accept possible residual probe text rather than blindly erase legitimate
> previous or intervening output.
> 
> > If we revive the TERM check, it may not be necessary to erase the
> > CSI 6n sequence.
> 
> A failed probe does not tell us whether any cells need erasing, and other
> output can arrive in the meantime.
> 
> The guard cannot guarantee a response from every other terminal, read:
> that tradeoff remains. I would love to keep the capability detection like
> that, without depending on terminfo again.

Ok. I'll submit v2 patch reflecting the feedback.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
