Return-Path: <SRS0=vbKq=J3=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.117])
	by sourceware.org (Postfix) with ESMTPS id 15D73430CAE5
	for <cygwin-patches@cygwin.com>; Tue,  8 Dec 2026 03:56:56 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 15D73430CAE5
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 15D73430CAE5
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.117
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796702218; cv=none;
	b=exXSHgoEbJ6ksgKhpS2Sxt3rOts/N9/Y5j6T6uYuHeCy7WbSkW1WiIKHQU11xIsDWs1eVccYiiElNineFHpUzME65zW8GY+s7G/tj5mFr5q2IVJyvQJBqrT+YFib2bhii6Jw4rz2chS9vhpx8iz9tBOAsh0M+PsqHtJqYIQwYqo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796702218; c=relaxed/simple;
	bh=poNgOHhbTB9wiXtPWlS+EnRmOkHiDepk6hcQcKk71PQ=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=chz/dvLKC6RLvlCCR6AzqbQKHEbp9iu5PwORO3VAtPrihj6C5b/BTfABAAMFLcMh/CY+DiLJaUo9XBLMXd8Ab8ofXxwhrv1OAG4nPoAdw5daoI7g4bt2CBUBnGw6Dl8063MQQXWvYLdZW0/6ym+Hl9oA6ecudug8X+DQo73smk4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=qk7NDT8z
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 15D73430CAE5
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=qk7NDT8z
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261208035654469.BCGK.102121.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Tue, 8 Dec 2026 12:56:54 +0900
Date: Tue, 8 Dec 2026 12:56:53 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: signal: Clear deltamask for masked signal as
 well
Message-Id: <20261208125653.215a257dd4e74a5db5ed4c43@nifty.ne.jp>
In-Reply-To: <10121e21-0e40-46b7-aec9-4997b039bd2f@maxrnd.com>
References: <20261208022032.1575-1-takashi.yano@nifty.ne.jp>
	<10121e21-0e40-46b7-aec9-4997b039bd2f@maxrnd.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796702214;
 bh=2og+Sq9oNJJHTi+gLSKM0NdhLkRPpDE1qo4QEZ8uOGE=;
 h=Date:From:To:Subject:In-Reply-To;
 b=qk7NDT8zaous0gONm75imq521qVDZfQ+l+X9jyVAjAAMlAuIUgXXhHwgn3RuWBY6uqLYLBAY
 H+MUQPDnW4XXTvKEFBWwMhiMjYVvG9WF+enOvyMC7aX+KZMFdAkVzmRQgztz5wS1LNdMowlTjI
 JYTusIyEQ0qbS9U6nMHwL8gy88gpln9E6xaSJj69wskEFbSvHqoGdEzEg/2iP7CiPFQRvD4HPV
 veipO81pisyotEN7Z5V9qUq9vGG7JLxZgjBlYPDWp2AcWdztYln7Z5puCekZlhhIy5xUsGj6s0
 A1IgL2rcwYBB5I6Yzh7wCMEKKllUnXCZk+hn+Il0InyGWBpQ==
X-Spam-Status: No, score=-11.3 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Mark,

Thanks for reviewing quickly!

On Mon, 7 Dec 2026 19:29:27 -0800
Mark Geisert wrote:
> Hi Takashi,
> 
> On 12/7/2026 6:20 PM, Takashi Yano wrote:
> > The commit 364226a4caaa ("Cygwin: signal: Enable the signal mask
> > earlier") introduced a deltamask check in find_tls(). It clears
> > deltamask after use, but misses the case where the signal is masked.
> > As a result, deltamask is left uncleared in that path. This patch
> > clears deltamask for masked signals as well.
> > 
> > Addresses: https://cygwin.com/pipermail/cygwin/2026-December/260291.html
> > Fixes: 364226a4caaa ("Cygwin: signal: Enable the signal mask earlier")
> > Reported-by: Tom de Vries <tdevries@suse.de>
> > Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> > Reviewed-by:
> > ---
> >   winsup/cygwin/signal.cc | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/winsup/cygwin/signal.cc b/winsup/cygwin/signal.cc
> > index 544f9489e..d13a9cee7 100644
> > --- a/winsup/cygwin/signal.cc
> > +++ b/winsup/cygwin/signal.cc
> > @@ -643,6 +643,7 @@ do_wait:
> >   		*info = _my_tls.infodata;
> >   	      res = _my_tls.infodata.si_signo;
> >   	      _my_tls.current_sig = 0;
> > +	      _my_tls.deltamask = 0;
> >   	      if (_my_tls.retaddr () == (__tlsstack_t) sigdelayed)
> >   		_my_tls.pop ();
> >   	      _my_tls.unlock ();
> .
> This patch LGTM.  Please apply.

Pushed.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
