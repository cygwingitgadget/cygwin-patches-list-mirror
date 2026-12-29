Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.117])
	by sourceware.org (Postfix) with ESMTPS id A784C40B3362
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:03:20 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A784C40B3362
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A784C40B3362
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.117
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527801; cv=none;
	b=fEnBiPE0YpfBrZ/u2Et3oaSCmuVs6Qucw0OTT1pzHxpX9Kb+AVMC8raPUoUCbk8GHpPzZrJR1URHWfxe3zwCHZtKRqhERobQzesuabJPPWhgciHB49b5Uan88+n0+SoSc0TiB8NMBBcPn9MDvj0U9PLNssw8W4I/qLymd5CUHhQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527801; c=relaxed/simple;
	bh=kE+Jxbd8cs0CBdO7sc/CfMjl2DRr1iANNhXlJ480+9k=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=CAD4JFgK5opwCTbbZLLaQytJY9eC79/E2yl9rQkncYj1he4viAJVusYDI/mbE9t1S8ezajfNheG9wVCM+P1RUtOA8zwueksFBcyQYSmvbzZ21R1+6CKh/JTSqpLz+oITD8GSmpwM9B640iwkeuoclKics53u29CpuZNPU8nGo+I=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=hKZ958lI
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A784C40B3362
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=hKZ958lI
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261229070318826.BKBS.102121.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 16:03:18 +0900
Date: Tue, 29 Dec 2026 16:03:17 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
Message-Id: <20261229160317.9bc53ad136aad09e1e095f16@nifty.ne.jp>
In-Reply-To: <nh-bd64b9ad-1873-447e-abf2-190287b1b127@google.com>
References: <nh-bd64b9ad-1873-447e-abf2-190287b1b127@google.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527798;
 bh=CpnQvt5avvPvvz+zctGFj9pPyDM5c80+SJbQqCPWUgE=;
 h=Date:From:To:Subject:In-Reply-To;
 b=hKZ958lITTcPG6ros9UfMDwH5oIv6VXHLWwSTfsOx06DGebz9Bkyhsvf9qedGSavFjhz+cwT
 1uK3xJ3HC3CfuZPBcSUvO316FaVEEE5s/N9NcJAuZxKhYQNuzqh6Qit0c/KYnc5xGTY8TwNnOB
 1lFDKJ5XWeB3BA0iMzrD3zh8U9qaQTsI++vrY8ptf7wYd8Dak5T2wVSIfBgm+7EnEog1eWdF5i
 crEmpy5XreKwSc/b+/ZLGMJO+9UzIq8AA3Ha9mrGoEokxFkHeGV8+WAX5h6+MgOxkxItuBa6K5
 3opqJyde9ZxcLIGVXD89gricWI2ZJXNIY3xhE1EwZes/Mmww==
X-Spam-Status: No, score=-5.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Federico,

On Thu, 24 Dec 2026 11:52:46 -0800
Federico Elia wrote:
> Hi Takashi,
> 
> > I'd like to incorporate your patches into the patch set,
> > separating them into patches for cygwin1.dll and the testsuite.
> 
> That is fine with me, thank you.
> 
> > Does this mean: [015647 and 015646] ?
> > These do not seem to touch singlestep-unload.cc at all.
> 
> I meant only 015647 ("Start detached threads at once if loaded
> dynamically"). It starts the signal thread inside cygwin_dll_init()
> when the DLL was loaded dynamically. It does not touch
> singlestep-unload.cc because that test is not on main yet.
> 
> With 015647 applied, the test does not need the SleepEx() loop after
> dll_init() any more. I removed the loop and ran the testsuite on main
> with your series and my patches:
> 
> - with 015647: 298 tests pass, 4 are expected failures, none fails
> - without 015647: only mingw/singlestep-unload fails ("child did not
> finish")
> 
> So if 015647 goes in first, you can drop the loop. Otherwise please
> keep it, and I will send a patch that removes it later.
> 
> 015646 ("Remove the continue handler when the DLL is unloaded") fixes a
> different bug: myfault_altstack_handler() stays registered after
> FreeLibrary(). It changes the same place in dll_entry() as your
> series. I can rebase it once your series is in.

I have just submitted the patch set which merged your additional
patches. I'd appreciate it if you could take a quick look.

Thanks.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
