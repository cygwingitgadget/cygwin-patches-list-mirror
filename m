Return-Path: <SRS0=tMiW=KR=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [IPv6:2001:268:fa04:731:6a:99:e2:29])
	by sourceware.org (Postfix) with ESMTPS id 5E251439BEFA
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 19:56:53 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 5E251439BEFA
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 5E251439BEFA
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa04:731:6a:99:e2:29
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798660614; cv=none;
	b=QqJFAvUtVJRugTnKoT8OsqjNTMAs9fCiq8Vm4KiJItF+swch0x980AH56CDUOy+wo/c2MEmdHQ+Gac8kOekTKxdVo1s/7kjTh+Zea866tk+dWrmVaViK3sm+D4M7cXlGKcO3Jmuo68inaAC0ThbiXVZvGXYNBCO9fwp+XWqk3OI=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798660614; c=relaxed/simple;
	bh=e9+kFiR+5sTSsRkFJCXMUub63OpzYd1nUJAI2bnkDuU=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=HkiU49krozMNM57a81VqwmePTV3uQhF5zwZugGVoaV1QlQaWBVabEhrJCYmZSF68BJNK8V8cUUcmuiaORSEIvbsHq2VRkcSPVd3PtWC7GoENS7Mtu8/z+V95vOEseGTzTD13hGr7AYh8WHMPZS90ZeBLElHZ2HM/l3t7WbxrPSQ=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=hu0YfAri
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 5E251439BEFA
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=hu0YfAri
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261230195650974.ELNX.60338.HP-Z230@nifty.com>;
          Thu, 31 Dec 2026 04:56:50 +0900
Date: Thu, 31 Dec 2026 04:56:50 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: johannes.schindelin@gmx.de, Federico Elia <federico.elia.majo@gmail.com>
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
Message-Id: <20261231045650.fc1f703963b371a1188c2291@nifty.ne.jp>
In-Reply-To: <nh-9d4840ad-9a3b-4bd2-9a4b-6bf8e5d6bbbb@google.com>
References: <nh-9d4840ad-9a3b-4bd2-9a4b-6bf8e5d6bbbb@google.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798660611;
 bh=rfLpIjxP5KKmdhZY88eLMSNciVWdPhqWxYh6OE1r6YM=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=hu0YfAriK0VGimHNEkxsY91KFMRlkv6c//6LPX4ne+HpDp6jgJauybr99FtCOsIQPv0cdnLw
 XDrQzcAxMJXQs0/C4R7mUM1rGk6U/TusX04+ZJJPbzK6ZCAE3N/U8wMw1ZBDDg9fhxeFQGF6py
 4xlErFAj4OzIW3LXFmBoW/xjVwU2tmli9dQJnlEhv/ZCnt7LrdCcsoZcU/v/LSA842+MZXLJLq
 zR70Ye1o1WATzOiirZOSYg3u59f1r1Z8Ep3uYdABsf1AbVqX61rr6rPtAYd7bh4pZ4BatIW9C1
 Zx8n/yf4J6snx/DZmpfiFCaz0D/DP8UgjTmdJZHoDwaE4XAw==
X-Spam-Status: No, score=-5.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Federico,

On Wed, 30 Dec 2026 02:25:53 -0800
Federico Elia wrote:
> Hi Takashi,
> 
> > I have just submitted the patch set which merged your additional
> > patches. I'd appreciate it if you could take a quick look.
> 
> Thank you for merging them. I read all nine patches and they look good
> to me.

Thanks for checking.

> I applied v2 on current main (75ac875b8) and compared it with the tree
> that I had tested before, which was your v1 with my patches on top.
> The code of the DLL is the same, except for a comment and the order of
> the two unregister calls in dll_entry(). The tests are the same too,
> without the SleepEx() loop.
> 
> The GitHub workflow of the repository is green with v2: 298 tests pass,
> 4 are expected failures, none fails. All 63 stress tests pass on x86_64
> and on ARM64.
> 
> There is one typo: the trailer in patch 3/9 says "Revewed-by".

Fixed.

> My Reviewed-by on patches 1, 2 and 7 is fine. You can also add this to
> the series:
> Tested-by: Federico Elia <federico.elia.majo@gmail.com>
> 
> Patches 5, 6, 8 and 9 replace the two series that I sent on December 22
> (015646 and 015647), so nobody needs to look at those any more.

I'll push the seriese shortly.
Thanks.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
