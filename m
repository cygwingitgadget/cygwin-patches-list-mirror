Return-Path: <SRS0=qyBj=KL=gmail.com=federico.elia.majo@sourceware.org>
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com [IPv6:2a00:1450:4864:20::634])
	by sourceware.org (Postfix) with ESMTPS id 493F351A3B98
	for <cygwin-patches@cygwin.com>; Thu, 24 Dec 2026 19:52:48 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 493F351A3B98
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 493F351A3B98
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2a00:1450:4864:20::634
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1798141968; cv=pass;
	b=BnOnoqVqN+QRQ5iuoLwnOnLOA/ezWFAiC3hFoIYfVyhok1afkNQmwPk49HyRWd2c4+XswXZFoK50aLraG3dcqg1WqHG+GngJjlJbqLmvpPXVfHIT+7Ui2PSFKPQjWx9WWd87I1o+gDbfz/2FJYK/nFxV6c+6+6y12HGRKvj2Jxw=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798141968; c=relaxed/simple;
	bh=iFoAX381m/Jll0L3ismSxtkWaw7sOaEKZAZWUfBSIuE=;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To; b=UfoMqj6rn7beLYqdloj9LORCXcy5QCoh16dMPPsJQAA1b3Cb+DLGDf7vkFBvTnWwyuGEtidynEYPGWmk3wwjC49jdvytHZ8/Sh0el73TV/tJilcRykwxi2ZG5rX/y4KcmTy7PSZVjyjtBmVVENYlUu3wesvl07SZz8GREdOzp5s=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MadQVn4T
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 493F351A3B98
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MadQVn4T
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c56b64846dbso575061566b.1
        for <cygwin-patches@cygwin.com>; Thu, 24 Dec 2026 11:52:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798141967; cv=none;
        d=google.com; s=arc-20260327;
        b=DgeAA0lsTo4dkAEDA9v8K4SVHk0K0GzQ4L8WWwcGLn6Evu933bSAWhZIc7SExGz2kb
         42uVg35BP4gUFt7Wz/uw9+kJvPbGWCyautAP8UrAz/HIY9zPuirMqfsPrPRxu12j2uqi
         hWHB7eGNRyU/7E7TzXindV9z+d2po7hbldwIq1y5pM0xve/euCGRqD39O6kImpJw3uly
         hYDxJnW6YUAA7+qAhg2owPHi3frK3WlJXwC1EHY/arxT8W8pwxx1dKMKcM1VEHeFtag+
         qimk+23dwrpg0f+DALj+xuy8YrQ8r7FNRZWaHmhji4vhTGuVF3i6UyNXgi+KfJlJeSZl
         vmCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IY+ZUHpa7q7FrO3USgyEx74Xwt68V4rP62KGC7UH6Fw=;
        fh=80qkmXOIfLIZ+dMzWTLvXiuDaqe+D9b9GlTgvSfe6IA=;
        b=lh4vA/7eMaeDcR9WFjGwLrO090huCbnlHHtL7uJUffoEoyJuUlU4y/FKipQLWRFA7o
         O3qqMEWv59WDOBlaKpiab+sUrhia0RzTxouVb+JSNYAW4RxZ+YFnFAgCMOlmZ1mosR5b
         G+CYl3tw5dqId+B87zTmUd0KpvWJ4INH0xG9R8m3ko4oH3r64S76oFjUnlhxnSN6GaKf
         hAfWI0iMjml/gsBzbMdcmVXuN+9Swb173RpcFcteMSjPALEglfFAPGaIltQ85HlulrBn
         Y7N2mOw5LCb/pigMvTDvYFu2HcHUcmX8glFr4PSGjm+LZUejnSeCy2SCLvpAo/+wzA0C
         lZ+g==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798141967; x=1798746767; darn=cygwin.com;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IY+ZUHpa7q7FrO3USgyEx74Xwt68V4rP62KGC7UH6Fw=;
        b=MadQVn4TFYyXyDVCJT7Gc59cZHDcmGLFHwrMatzeemm+FwjEpRe/XJldVl+I1mRfWz
         X3cp57NuSL5bVT3114WsOSfUjmn3gJHABMC224aDp3+qbezY35oeufwfB+YuhiLYQfsv
         7CK5VDwLGR10amsVALzyYYuNT1S0YTVwFPyu9LUcIopElP5bq1wHYjxt5hEyqyVM3Nz7
         jc/lDvkiR2cKkgb7ZovxdrVunhEc+e5+J64GAt7HBeaj0WVCiUHOnoVhRx02h4CEAMvm
         rKldXz5bWdKQ5KVRi7Rb5TSzeL6DH82Jd2KznFAy5XLvuH+fRZ1BEpgCZKGP0AWJ6uP7
         33oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798141967; x=1798746767;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IY+ZUHpa7q7FrO3USgyEx74Xwt68V4rP62KGC7UH6Fw=;
        b=RqELwpXvk9Bpdq88GkjST9vQH7Zo+QlTqHFAZl2GZGCnhIduD7on18x6Rl0TWqkiGF
         AcsIXXAE4F8YW84nBtwtusCJoTo19kVXr7p/hclkG0/q72eWoJjbkvhNjoeWISYB5kuE
         gct0Jwxhw6V/Rc3miibSqcghvInfieYHZCzOEgfaakwPHHS0XZYLnRcr53J5Vkf4HKd8
         FBpL+dUpB7O3KRIeMWIzCFGh32WeQFKJXaSjYTzATVoBbdcv+6P2+zwXKtnXHhk38mOs
         fgoBtCydskZrNTNYVUc+ABABix2lxvR8bpKKjR1+0LSVs0YAQQQIcuqx1LRi1fDD231y
         S2Lg==
X-Gm-Message-State: AB4q+uGG1urb11CnD6+U5kWQA/VUaIg5qJMQCjAt2PhTS3l+zcjaEYtK
	cDqcDFCJXsHFtWAvYKixd88fDZpbUfHgSiyGJK14MGl2eePIsb60hUmkSxC0K82EUOU1IY3vQV1
	OkQwhMBwtREf4LwXiPGqYtXBMoOO3fg4=
X-Gm-Gg: AZFdTZeOOdiR9PW+Q7toNA07BG5mSsojoMQAINIn/L70RH7x8LQPWhbfe7othHRkiPd
	nWU6mGrkiFwc0PHXYtF1tZFT0YBk2rrx6GutxzB+9XhcmP4IJrxRO4x8jG3Qln1BNwsMyOTVbr1
	PU9BLAmmkdUj+tpcvDSXs12953chEFa8l/P/gk13kJK7013sUEQj1yrqXn8GSVtX5Ygzp0/m5I/
	3l4San6zZlufSX77HGAmyy3Kz8R0kEk4tuWcxoP9zukOxFYbsWx8FGUX//fqKufIe9itiMSAUl1
	1FX+8DJEP8d4zOBDtuhAvlQHD7zJeoXsW4OBUxwcmFqjl2lBwMgQFhyPokcHh+DnqldgpHqX9dp
	lyo3dBKg+gpabu4RmZWdfcqIREjm4s0fE1KKMjncBE46nObBfZBWXyw2kYKuTXyFKlPkzvlOmWh
	cPcVZdEWPaIxMXV0f7JRekHTbYR3cAWPxQdwnES58Ynymb84E+7N0mBJNj/FKs1hquDXZYUBdF3
	3Ep1ZIU+C1q549fmCOw6Hxk6WcWoS4=
X-Received: by 2002:a17:906:f511:b0:c56:10ea:6db7 with SMTP id
 a640c23a62f3a-c59ea80cd7amr603356566b.15.1798141967020; Thu, 24 Dec 2026
 11:52:47 -0800 (PST)
Received: from 403260846847 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 11:52:46 -0800
MIME-Version: 1.0
From: Federico Elia <federico.elia.majo@gmail.com>
X-Google-Nh-Sender: AW_J_Up9pRSYl7w7euP7Ij5NOW4_a2TXqCEWsVPgbHmv1IZWplc8MbF4epTBwd0ue08NyQltMOglJKWjJBep3wXNJsK0Vg7ka6OjcvGEZPch5gF6BO0W1f9jO4IHSk9j-ICxiBlxiNLYIZLqrXtKSM8csoe2LDuxC1arI0cVkY5pUb2gZfCny6JcyWZMcOyO59lUGYqEfdu8Kg_zr_4CcizCHf5Q0exlWKUImFSYxj7UxWFm9H5W8snwmcerDccERBssAy3aOBPil0XzTpKyFSP9Ww
Date: Thu, 24 Dec 2026 11:52:46 -0800
X-Gm-Features: Aa3M54r2IdU64MJiekx_HlUGMRo3SjdoJ_jyk8GE-9a5LLMR8cJq0mQzHbFG46U
Message-ID: <nh-bd64b9ad-1873-447e-abf2-190287b1b127@google.com>
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
To: takashi.yano@nifty.ne.jp
Cc: cygwin-patches@cygwin.com, johannes.schindelin@gmx.de
Content-Type: multipart/alternative; boundary="0000000000003334830663668d4c"
X-Spam-Status: No, score=-0.2 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,HTML_MESSAGE,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--0000000000003334830663668d4c
Content-Type: text/plain; charset="UTF-8"

Hi Takashi,

> I'd like to incorporate your patches into the patch set,
> separating them into patches for cygwin1.dll and the testsuite.

That is fine with me, thank you.

> Does this mean: [015647 and 015646] ?
> These do not seem to touch singlestep-unload.cc at all.

I meant only 015647 ("Start detached threads at once if loaded
dynamically"). It starts the signal thread inside cygwin_dll_init()
when the DLL was loaded dynamically. It does not touch
singlestep-unload.cc because that test is not on main yet.

With 015647 applied, the test does not need the SleepEx() loop after
dll_init() any more. I removed the loop and ran the testsuite on main
with your series and my patches:

- with 015647: 298 tests pass, 4 are expected failures, none fails
- without 015647: only mingw/singlestep-unload fails ("child did not
finish")

So if 015647 goes in first, you can drop the loop. Otherwise please
keep it, and I will send a patch that removes it later.

015646 ("Remove the continue handler when the DLL is unloaded") fixes a
different bug: myfault_altstack_handler() stays registered after
FreeLibrary(). It changes the same place in dll_entry() as your
series. I can rebase it once your series is in.

Regards,
Federico

--0000000000003334830663668d4c--
