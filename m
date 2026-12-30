Return-Path: <SRS0=tMiW=KR=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [106.153.227.42])
	by sourceware.org (Postfix) with ESMTPS id EE3CF437D69F
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 20:06:11 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org EE3CF437D69F
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org EE3CF437D69F
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.42
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798661172; cv=none;
	b=EjH67WGNI/Zl9BUE2AVQRt0RYJo1dTxxIt/TfMby3G70yA/rrkxSBVF9hlwhSq9u7hMs6nIRwUlrfosnjcjRJtWVciryZ5PjhoDKCyleyn/+CKOXApMAwc3e3LcmfQPXssOW7mPb+Vw/grf/0SVxc0vUYGoCxbdsasreGkXOxig=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798661172; c=relaxed/simple;
	bh=ZC5mwCMNJoFDt4VkzXPsbEFgZ2MyhjrJA3l4z4jjS00=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=sAVOglEaPqUV0oKcvkOrxdGwSTe9KrdI9ExEQs7sNfr3Uo5SbPO3AT7ZKYzgJN5GDuqv2c6A6E2KvzL/LZwiiCXbZJXzgs3LUBCTLIEZ4xe8entil0cP+enb6TGNl9a8nnY+YBrSuoH7IauSnviz3lNckPiX+WSmrzCTUXCxpHM=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=VJPU2ZSc
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org EE3CF437D69F
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=VJPU2ZSc
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261230200610028.YSGS.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Thu, 31 Dec 2026 05:06:10 +0900
Date: Thu, 31 Dec 2026 05:06:09 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee
 as well
Message-Id: <20261231050609.360f5655c0d48cc124f68304@nifty.ne.jp>
In-Reply-To: <9daaaf56-2eea-4e65-aaef-e1078595ac0b@maxrnd.com>
References: <20261207073602.4705-1-takashi.yano@nifty.ne.jp>
	<20261207073602.4705-2-takashi.yano@nifty.ne.jp>
	<9daaaf56-2eea-4e65-aaef-e1078595ac0b@maxrnd.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798661170;
 bh=d6wpcQ0Ru+ov1+LOm8UbPuhtUedZxCP4FmqEkFvakqg=;
 h=Date:From:To:Subject:In-Reply-To;
 b=VJPU2ZSccEGL21bO4Ex4ELcnkvlLMA0XjWasM8tkthwc7YvwCIKKGsZP4Jr4leo5NpkEuzYD
 e8gpheyj3CMAA2ypSwkJ6Kh2qI78diJwGQVUd0v4DqIfYKcsaMbNdhppGVoTtCkq7y4JqmEEsx
 GicXH2GxgCH+C8q8Q51CLjdUk0k2UvunZKAskLZW/tlAC9IcPfN4t+kSlZl5LhWWKvdgvhKSat
 +d2D+auFxwOY0++s39X54Hhv7ll4dNRMPJZ9g2XIylQgafIFEsgt2YyEt1p63nmjPvFTX1X3Om
 j7iO7I6Ilh9T9N3JVs6Kvuo6Dx6iphHHg4ZboWBaie766fig==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Mark,

On Wed, 30 Dec 2026 01:03:32 -0800
Mark Geisert wrote:
> Hi Takashi,
> 
> This patch LGTM; please apply at your convenience.
> Regards,
> 
> ..mark
> 
> On 12/6/2026 11:35 PM, Takashi Yano wrote:
> > Currently, a Ctrl-C event is sent to a non-Cygwin inferior being
> > debugged. However, if a non-Cygwin process is running in the
> > background of a PTY, Ctrl-C cannot interrupt the debuggee. Without
> > non-Cygwin process background, this issue does not happen. This
> > patch addresses the issue by also sending Ctrl-C events to Cygwin
> > debuggees.
> > 
> > Fixes: 10a3de565b1c ("Cygwin: pty: Make Ctrl-C work for non-cygwin app in GDB")
> > Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> > Reviewed-by:
> > ---
> >   winsup/cygwin/fhandler/termios.cc    | 4 ++--
> >   winsup/cygwin/local_includes/pinfo.h | 6 ++++++
> >   2 files changed, 8 insertions(+), 2 deletions(-)[...]

Thanks for reviewing!
I'll push the patch.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
