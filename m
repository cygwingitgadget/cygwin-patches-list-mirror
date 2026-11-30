Return-Path: <SRS0=JZZd=JT=gmx.de=Johannes.Schindelin@sourceware.org>
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	by sourceware.org (Postfix) with ESMTPS id 633EB4BB246C
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 10:23:13 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 633EB4BB246C
Authentication-Results: sourceware.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmx.de
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 633EB4BB246C
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796034193; cv=none;
	b=lxWzNfZGXhMiOswyOZDqc5WAzJRp+bApJa6+CMo4OKg9Mx/mKCGU96it+tojgcT0hlVsXRJDVzw6MGshmHwZRAIue/y/TKAMRK2hFkTiuh1m73B/4bP1x/otpqKAfbCyp0w4eLWYKlul2GFHfYTQnekL7B9bK25fLeGV5KBtrW4=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796034193; c=relaxed/simple;
	bh=zvsdRkI5T9v2gn4+cYOBruXF9oiXrbhzGnpNRDB/LDc=;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version; b=qnQpNPKzzQw5KdfEgrhtf5mlW2WA3fPNgHqdw+SDm18Xaa84dJN+bbSrOzA3hpCF8pEFIW/6PhMpAmdRC3wxbty0T/AwZwa3uI5jwDOeIIutsmTkfbWjPCr3RznBwIn6uYSNgOUaIXXacxYA9egqgpENcGnl18tSuNL/6ItKErU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rDw429Ao
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 633EB4BB246C
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=rDw429Ao
DKIM2-Signature:  i=1; m=1; t=1796034192;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGN5Z3dpbi1wYXRjaGVzQGN5Z3dpbi5jb20+;
 d=gmx.de;
 s=s31663417:rsa-sha256:fDqteNziaYtbXjH0/EI1JctJj7sS
   bOu8Mo79tx4kAX5WNBe2AZTar1h3ylsveWx9CqrOKmNe7oZZao+WBTTT/IJXZy/51dLAEUF901h
   6ZWKbi3s+yLNWiR8DChJlqgLYDdJvHziUN6d8DfG7oC6B6SLzGgCTU/nuibEZaclZhBfKNRMw0W
   fzOnBFQl3dkCmEh3RRIt4oZOU9V14chRnNzX7WH+VF56+Wycts/RTuT8l2doW+KRjpIJDIWlagx
   thWk74hZv9EUEYm7cyfroyMF+VVe/AbuEY58+Mm8OA/yUKtdX5BcoZQfEiBsS7NgC8ltSAKuKwf
   biH10LZq3RCCPQ==;
Message-Instance:  m=1;
 h=sha256:
   57Ar0XkR9ootVsXulZiS+8PoG96fPUGKi5jj52udVCI=:
   zvsdRkI5T9v2gn4+cYOBruXF9oiXrbhzGnpNRDB/LDc=,
  sha512:
   +yjQr28MXR66MXCI4Dkn6DC0LFu8IIBRDjlcAqAbZrLu9w7l+TCrRbwFXEt09sOKESu51IA4KoYa7bjkwm4Mmw==:
   jlDPrNviK5wZTbgFLsjwwD4u5pfbt4P+ij4JlmI/wxGFEwO5Pd3a1wLGW0yHhnNkkAEFd0pbmIBAE/HGHWLKfw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796034185; x=1796638985;
	i=johannes.schindelin@gmx.de;
	bh=l5K1yBEIf376N000fqgPJzOQ5vlNZhjLjTjVWZnDDX8=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=rDw429AoSQM8iBEV0sWmpKGxBM1v+RJarVWY5SdMWG2AEyDyxw/J+0dQ+FUvYmIb
	 hRr+vSKpE3ihOulOGFOAEwL6+J5IW23ALjhqJQYmcRwQ3dsw2l/pN8Fu/4dz74lcE
	 0t0pt4grb/G4C278fvZSE2FyIK/ZH+AqBrSPAOejLJfH4VND9aaOQAGNf6CbFfTL6
	 Bx8AkQI5n7joqFQBLlKZ58msuxIx8YrFgRMZ3XD+xnts9yo07ofqZohb0vy3kOWKV
	 BBb+sdhBOnm6IlH4pwI8YC4OIQmZ8t+SD5BZh40MP86D93yutq9TT/h9PrM1ssDkB
	 nI3CXk9LEF6oBDAGnA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mnpnm-1yItsp2wvK-00i1E7; Mon, 30
 Nov 2026 11:23:05 +0100
Date: Mon, 30 Nov 2026 11:23:07 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Takashi Yano <takashi.yano@nifty.ne.jp>
cc: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pty: Do not use terminfo to determine the terminal
 capability
In-Reply-To: <20261130110710.77a1d0a254ec9e34e8543d23@nifty.ne.jp>
Message-ID: <ce2cecea-9ae6-52c0-c9ae-59cabcb7052a@gmx.de>
References: <20261030141034.11993-1-takashi.yano@nifty.ne.jp> <c91b3be9-3f14-8baf-7fd6-825a2cbce1be@gmx.de> <20261130110710.77a1d0a254ec9e34e8543d23@nifty.ne.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:a0vyyeCcUkqFhrll8MQUYet84uCm2lv+MCbzKBJUNfr9f/UMvF3
 SZqRpS4+hgCvXXSWTcafcq+vwc4vATtZqMvDtTe2t+SaLIX0o3F3WZU0yLRDTgSct8Eb4Im
 +2kMkkHlm+PElUnJLJZMnfrRslGCNf22CoubJj1la1c0WgxKRMiNrbiR2AiAPIng8aGzw9R
 GY+PaBjzmlWUmBoMF1+6g==
UI-OutboundReport: notjunk:1;M01:P0:b0Ex66LX4r8=;OkkftV8sLl8vNxCRbIyHMOuyoSp
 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
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-4.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,MALFORMED_FREEMAIL,RCVD_IN_MSPIKE_H2,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

On Mon, 30 Nov 2026, Takashi Yano wrote:

> On Fri, 27 Nov 2026 14:18:11 +0100 (CET)
> Johannes Schindelin <Johannes.Schindelin@gmx.de> wrote:
>=20
> > On Fri, 30 Oct 2026, Takashi Yano wrote:
> >=20
> > >    /* Check if terminal has CSI6n */
> > >    WaitForSingleObject (input_mutex, mutex_timeout);
> > >    /* Set pcon_activated and pcon_start so that the response
> > > @@ -4410,7 +4337,8 @@ not_has_csi6n:
> > >    get_ttyp ()->pcon_start =3D false;
> > >    get_ttyp ()->pcon_activated =3D false;
> > >    ReleaseMutex (input_mutex);
> > > -maybe_dumb:
> > > +  for (int i =3D 0; i < 4; i++)
> > > +    WriteFile (get_output_handle (), "\b \b", 3, &n, NULL);
> >=20
> > In the failure path, this now _always_ sends backspaces, even if the A=
NSI
> > sequences were processed by the terminal?
> >=20
> > Another writer can print legitimate text that this cleanup code would =
then
> > erase.
>=20
> Do you have any idea about this? Are you OK with simply leaving
> the CSI 6n sequence on the screen instead of erasing it as before?

Yes. With the guard restored when TERM is unset, empty or "dumb", I would
accept possible residual probe text rather than blindly erase legitimate
previous or intervening output.

> If we revive the TERM check, it may not be necessary to erase the
> CSI 6n sequence.

A failed probe does not tell us whether any cells need erasing, and other
output can arrive in the meantime.

The guard cannot guarantee a response from every other terminal, read:
that tradeoff remains. I would love to keep the capability detection like
that, without depending on terminfo again.

Ciao,
Johannes
