Return-Path: <SRS0=Ir2u=KB=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [IPv6:2001:268:fa04:731:6a:99:e2:27])
	by sourceware.org (Postfix) with ESMTPS id C23254BB99C5
	for <cygwin-patches@cygwin.com>; Mon, 14 Dec 2026 00:20:50 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C23254BB99C5
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C23254BB99C5
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa04:731:6a:99:e2:27
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797207652; cv=none;
	b=gGyefXLjzaA8zLlxsv+Go6WIZP2HbeuLHdMgk6HoMypf/FgpH2zBZXX5e2Din3ib7sWQCXO3i03NOz3P6AjZBrcavU3VdiA4qpV0KM4Aa3Qzhgzz8RfANYZlGQp50Y1FIE4FMjzPj+/7rkSjZ1/yTnEwMADGbP6Y2YDyXSRm4dM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797207652; c=relaxed/simple;
	bh=0PX+Zst3Dl+uF8QP/QcsLToo439iNisjLb9aHOIiA1s=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=K39D7p4H0PFO1Jyi4mq4M52uk2oxRkQCvS3CkyuflattFss2rwFdSBt8YUrNWt0/8E4v3zLFPoKPKNWjhZUCJEIDgghpwzpnr3wpos/C261YP0Tdz9KPVT1Z7oSOCaIH+ics/JrMEc/ldJAsZvEF2uwcIr12/+1mIFQB9plI/8k=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=uC2NNsEc
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C23254BB99C5
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=uC2NNsEc
Received: from HP-Z230 by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261214002046491.EGAI.17441.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Mon, 14 Dec 2026 09:20:46 +0900
Date: Mon, 14 Dec 2026 09:20:45 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH 0/2] Fix volatile deprecation warnings with -std=c++20
Message-Id: <20261214092045.0c2f6419baacc5b35998d4e6@nifty.ne.jp>
In-Reply-To: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
References: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797207646;
 bh=i+GNhChnD9nXlsZYwmkYVFrWT+e4U7L4lbwN6B41xXs=;
 h=Date:From:To:Subject:In-Reply-To;
 b=uC2NNsEcnVqAdLoVnSVjOl3qEh1wgst6pW2NaBNytPmT+6lWqKnigOHvGAW7zVqO3jhxWgXO
 mLuTPlGCbRnXwK0x/yisvuIuCL27FvyRVciQqPBOjRrjk6haF9mdTZUUEYYkJZf4hD6bwhwpjG
 Jj3Fe4yMM+cm7MFUi/uzixi3n+1YqVinyrleZSmDAcdUiOFQ+U49TGbUQuzxDQ32Dz6Q+frbUp
 ZrzcUyYHEM5YHxUg9NPXM5YYAt1J9WKdH8RstEB8lfsh7jL37Q/VnCpcw5qjYhrlNRY3J+VwIh
 PvmEXY6d3OxXeufvrYdIaC0/a/YGAbdDrh/9SG0qaRfA22pw==
X-Spam-Status: No, score=-5.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Jon,

Sorry for late reply.

On Wed,  2 Dec 2026 13:02:40 +0000
Jon Turney wrote:
> Fix volatile deprecation warnings with -std=c++20 (the default in gcc>=16).
> 
> Jon Turney (2):
>   Cygwin: Remove uses of deprecated volatile qualifier in fork.cc
>   Cygwin: Avoid warnings about deprecated volatile incyg
>     increment/decrement
> 
>  winsup/cygwin/dcrt0.cc      |  6 +++---
>  winsup/cygwin/exceptions.cc |  4 ++--
>  winsup/cygwin/fork.cc       | 10 +++++-----
>  winsup/cygwin/signal.cc     |  2 +-
>  4 files changed, 11 insertions(+), 11 deletions(-)
> 
> -- 
> 2.56.0

This patch series LGTM. Please apply. Thanks!

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
