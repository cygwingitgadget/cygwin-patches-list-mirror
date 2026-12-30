Return-Path: <SRS0=Q30Z=KR=gmail.com=federico.elia.majo@sourceware.org>
Received: from mail-ed1-x531.google.com (mail-ed1-x531.google.com [IPv6:2a00:1450:4864:20::531])
	by sourceware.org (Postfix) with ESMTPS id B40854297B1D
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 10:25:56 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org B40854297B1D
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org B40854297B1D
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2a00:1450:4864:20::531
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1798626356; cv=pass;
	b=HFP68PN7BqfKfEFnXKZ2TvxJOikUnS9l9Il6F9/PzUNKulWNCU9frQiCddO3t4e4lxrufiLp2OSI1Df09AJkEA3/+h8wrfp2j4YURY44rVsD25OrjxctOqORcTFtpW4Ih7fJPl4+6xaqMgLDvU4iXaaePHN+n4mOSaaqVJ7UZ9o=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798626356; c=relaxed/simple;
	bh=yRYOFWSSe1DxbHHIoZ8Emm/xwP4ZjeOiiDsBVHj1FNE=;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To; b=j2IQcH3NfrKMxueUqLakBzCgr/mZ+NSr9ImOS3wRJd0aLzPrT8m1Db0/skng70yrNApr3Qo1fbcVsW86lFltsGN2APP9I7TmbhtfBKO9UoTbIJN/CcVPw3WMvp3OHEDuFliC8nZasTz0goyMRf8Z2QylxCnn5UK+M9nFSBe1Nyw=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSnolDfI
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org B40854297B1D
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSnolDfI
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so8524756a12.2
        for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 02:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798626355; cv=none;
        d=google.com; s=arc-20260327;
        b=Mm8QqTg2A5MC7PH/lcXaaZ63alY6vL6ueDqhlVEwBJk/Eufe1DsXwDB9aq/aP/UzCY
         GfcZLET4x18LcTNcloYC6SvdZMN7vgxHmfw5Xu+zvVGOw6dj31acd9QqDhex96TvrNJO
         Jk7fRvepBi9yrFuUzz3nncgcVsXtf3rEAh4kVf3KRJ2uJH4iZIqzL4pwV+dbM7hvyXod
         WtAwn2cY3ZFtCIBDzeX+4kh88WxMtWCYIdURhLfIS4qPGbkenAN76/Z/k7rXRpqHbrNu
         QmUsd8tuCQW+FjQdTigXEqAe1v04v4cjz/9c+AAXP5qFYaqaM9XiKflGqct6idNkSgVd
         CK1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KnP0v4KaSGh7SgSZd+Z+/uEanKmTtBAdON277q6lv1o=;
        fh=80qkmXOIfLIZ+dMzWTLvXiuDaqe+D9b9GlTgvSfe6IA=;
        b=mNLPYXxlmEuHPnXZV/nmgWO9AKcKgEesxO+6lnp+Blvb2LXPVGXZnrR12utd4iZrtC
         A/IF+HM0xSxk6gbSS9LW2aPyV+ftcoHJMYmxs2Gw6rOkZqr9F90Z2x4n4xlttdBzHCav
         XJ8a9lo6vBTZ6Xy0EiJojhqvm2GW5hhR2LvkAoUf5oWoAyXUPBjPwbYKT5Q09xILC2Bn
         po16512KjjCBsh5FX2UP1SWkKetO/Lr4gSEvWcB9g0cABNO1crAa6L82Lf7KkQL+fPOf
         vBqOahXD5C/81prUeyphtgyp5ki1KEriEgGQSdD2TsekFTqAo7e2RbzsiZElu1DiMO3D
         eSBg==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798626355; x=1799231155; darn=cygwin.com;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KnP0v4KaSGh7SgSZd+Z+/uEanKmTtBAdON277q6lv1o=;
        b=eSnolDfIanwjOmngg1bD7CfJDrm+hhtf+1N8LMdJds7midOvzcFryHLkRYmWEthaAi
         5ax1Ym2KP9Nv4fEMZBtvJElepvd1ydZkxBuk6LyjuvonyUhfjtwRyDkd8Zwtqui+rVXN
         UYQc0bO0YSyGu+svIMLmHmzLLpwJ2oFhSaPAconCV4ij2cFkNfz0SQKFjOl/j0M0tiEa
         /XZH5XPUjvJMu8/vpr53zPEg/c7gxkd9k1suRuhA60VmCMffpIifmWSoUNU25xWQsGRO
         0fupzqu413oTgp6ohPOj06w2aDIPEvWgRc+62DVcur61ZaLcYI2B9gZfXTCrhg692BoE
         cFmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626355; x=1799231155;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KnP0v4KaSGh7SgSZd+Z+/uEanKmTtBAdON277q6lv1o=;
        b=M2M4FJn2y/ZtAmBJew88N6hH79/gFfyVAzC/uzO6o08f/Mo3W0n7ZtgWI0R5/bbkl4
         KRfu0whKs7Nh4f95hTzsbXQc3w+bO7222H9EoqlNor9q92faxYA9BHBowqWda9xu+4JO
         SlRXXmXt10z5uMPkORuk1zRIC/eLxQ/XZgUMeSr5Xt0yWcZMO6xcsCnv0ymfH1tGQvKS
         pHfDmne/JZhsfE750yVTcA24TFCkeyZD5GMcR1Pc3T5YM7lA9sxK2wjASq3+4Jl1Nkhm
         nIXXnYpUNGsj+Xv/UKhkkmDy5lEPnKz+yGjMlGyH7VAu/j5cI/47YbFF/l5o1RhOCeoI
         tvgg==
X-Gm-Message-State: AB4q+uHTKnVBNwDP2JYhdd++ysxu3Wjq2oKAu9bS/xm+D+YTbyYfbb0Q
	l7xaK7HX7f0vut3MWrqewdfTAHtumMmyMHA/6Uk06Yp6MNXuYhAzp62thhNtWKp3iZUcvjefx7s
	KNPN/mmTgVI3sUU1YW6AyeChpEXnJeYA=
X-Gm-Gg: AZFdTZf5/vx0ZyvZqv/pqOj78d5WD3KrE0aBuMcJFS1eTeUbLgRIbq4lqs+cZ0qM6Hq
	sW/XaAzOy0meRbvjlLn7JnnrUtMFeML5eBrKa1cWj8wq18m4kVnG/7F8t+VJ5J58xbX73OlfX+h
	fY91H9bwIzR10CYClTuHDdjikXiA4SB8iMXaXMx8b5OqWW4j/3unP/fhHUDzWyDJYBrWZ4YYXem
	11JfQYyR+6k+CYeiu7CQCBKcb1LZ9U189jEL+mEMArdGZJnkTYCtcoTuaFIWWuNSifvnIkQCFRt
	E9IiSAE4ph8iq6KarOaIw+aYCJh+VW75TAMp8DrPe5RptQJ8McYKuYzSeUtzXTqOr9ikBoGeRR8
	T/CJKSNltcF+x0TkROM293NM8VixMYZHfBlxeV9ziI8nfrbGFvZoXGgNyrbDUmdH432xQjLB/Ot
	Py8nWiLgPPE4sqOJrLVpR++gS6X2QeWjP2M200ru7IeR0jifqC5mvZamOYDaiuYNWAn7sYiawU8
	mThc/b4EHmM0Ixitn5HMfjnwrtHtIP6CDIFujGvkPOnbU5DwrdA
X-Received: by 2002:a05:6402:5110:b0:6d2:980:e661 with SMTP id
 4fb4d7f45d1cf-6d2fcc614fdmr13707844a12.6.1798626355498; Wed, 30 Dec 2026
 02:25:55 -0800 (PST)
Received: from 403260846847 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 02:25:53 -0800
MIME-Version: 1.0
From: Federico Elia <federico.elia.majo@gmail.com>
X-Google-Nh-Sender: AW_J_UrHA3BKbnKREbcWv73QDO_b7szOsSKVTyTg59K1ihISNIEUy2QRTt1JdV5bY2KBc14pwI5qu2zJPxYrMCas7suHuLd-39FBumPGNlOC8JCLWruYkP5KIEF2K8PJQQ9yQCJmiVIY4FubXU_kv14urv4-cbo39nCOBhrorDITOv74pt6aL9aSdn3mC4D277Sjt3X1nAvL29dZW_6qeCtU8d9hNwiZuq0zEW_MlKtldhw4PlyPDQCE0Vw5VxTnkmKodaenjPPyv8wdfXhFpmCSBw
Date: Wed, 30 Dec 2026 02:25:53 -0800
X-Gm-Features: Aa3M54qMo71TBaWbNkKGfmMKdpg1KcPuzxayBhVV_A3HG3mPhba8esD-8ej-Im0
Message-ID: <nh-9d4840ad-9a3b-4bd2-9a4b-6bf8e5d6bbbb@google.com>
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
To: takashi.yano@nifty.ne.jp
Cc: cygwin-patches@cygwin.com, johannes.schindelin@gmx.de
Content-Type: multipart/alternative; boundary="00000000000000d3fe0663d755f7"
X-Spam-Status: No, score=-0.2 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,HTML_MESSAGE,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--00000000000000d3fe0663d755f7
Content-Type: text/plain; charset="UTF-8"

Hi Takashi,

> I have just submitted the patch set which merged your additional
> patches. I'd appreciate it if you could take a quick look.

Thank you for merging them. I read all nine patches and they look good
to me.

I applied v2 on current main (75ac875b8) and compared it with the tree
that I had tested before, which was your v1 with my patches on top.
The code of the DLL is the same, except for a comment and the order of
the two unregister calls in dll_entry(). The tests are the same too,
without the SleepEx() loop.

The GitHub workflow of the repository is green with v2: 298 tests pass,
4 are expected failures, none fails. All 63 stress tests pass on x86_64
and on ARM64.

There is one typo: the trailer in patch 3/9 says "Revewed-by".

My Reviewed-by on patches 1, 2 and 7 is fine. You can also add this to
the series:
Tested-by: Federico Elia <federico.elia.majo@gmail.com>

Patches 5, 6, 8 and 9 replace the two series that I sent on December 22
(015646 and 015647), so nobody needs to look at those any more.

Regards,
Federico

--00000000000000d3fe0663d755f7--
