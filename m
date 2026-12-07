Return-Path: <SRS0=yvIy=J2=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w07.mail.nifty.com (mta-snd-w07.mail.nifty.com [106.153.227.39])
	by sourceware.org (Postfix) with ESMTPS id A86A04844FA0
	for <cygwin-patches@cygwin.com>; Mon,  7 Dec 2026 06:57:22 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A86A04844FA0
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A86A04844FA0
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796626644; cv=none;
	b=F/r1XcV2QuMYN0Jt4zt3/4wWWwORuSoILiGwAwgnLqga+jb3lpOcQjjcIrlJdINSo3foPA+wgmvI0Sk9PjcXuCm3s+uRWXutBP8O4sluXBvp1vTgMihbek+xW/EU2VsFuXS+A71sSFa1TzwY9vu8CQPXUbjEhWHv2sd2oXWyygU=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796626644; c=relaxed/simple;
	bh=vfUg/LB9PkZKTqikMojAe7vvHH/qUt2d2DjgxAk96dU=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=fehV43uYk02h/E4WwN+8PosBQFtJym/Lfd+CKk19pUp8n8bt/gNv0ZO+rB/jxjHxNNk+bDW/3ON+MkIGByKV42D2g6em6U5dckifXd5PtZGltFRslGZXLfIY7rx+JDsvE4qsfvobWnhjxGPOhw4QxIFUPijxd+jgULx1RimZ1tw=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=gYW0ZbU/
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A86A04844FA0
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=gYW0ZbU/
Received: from HP-Z230 by mta-snd-w07.mail.nifty.com with ESMTP
          id <20261207065719960.RDVN.18412.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Mon, 7 Dec 2026 15:57:19 +0900
Date: Mon, 7 Dec 2026 15:57:17 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH v2] Cygwin: pipes: nt_create: stop retrying after
 unexpected errors
Message-Id: <20261207155717.9126e61f19ceeeaf2a738898@nifty.ne.jp>
In-Reply-To: <D930AA4D-D13A-4F99-8C6B-6F26552F8756@gmx.de>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
	<pull.21.v2.cygwin.1796399326763.gitgitgadget@gmail.com>
	<20261205082555.418532c79421610dafa1d4f3@nifty.ne.jp>
	<D930AA4D-D13A-4F99-8C6B-6F26552F8756@gmx.de>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796626640;
 bh=39dtGaWoK5Bs9DpejEVBFJO0cdD2UihdEf5bVDY9Y+4=;
 h=Date:From:To:Subject:In-Reply-To;
 b=gYW0ZbU/lI7aGVqPKRL3USVDowLBgKxOwMa0PRq8dKYfIlbgb8Q1prhR1xCtuDdQP8jHGJS7
 8GZhxvqds8F0iWB3NFmMYkIn/xCcZjEpv7ieWxUYWVUU1CIWHchyxuXVDjQAsQ1TO1BlGzRSCC
 F0miwXysaF6gwJyCD314saaORZGrsbI3GP77nxvf5jECl3TaKszNZ4xkl2MzqoXDRA3vM+KKr4
 ilRCIy3H1Yp+kO84KLvEt2D6HqAyHiDGJdZLaQHRb6Sp5jiy/HJRYSF+OKPAKcIAu2JSlvfUTa
 DGxZ3wh/ve1Ea/UOz5PdXWKXCwBKJ/1R9Sjz75CIlJFgxiOg==
X-Spam-Status: No, score=-5.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

On Sat, 05 Dec 2026 07:57:02 +0100
Johannes Schindelin wrote:
> Hi Takashi,
> 
> [Sorry for top-posting, I'm not on my computer]
> 
> Yes! This is a great simplification! Could you make that change and push, or do you need me to send a v3? I could do that on Monday.
> 
> Thanks,
> Johannes

Thanks! Pushed.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
