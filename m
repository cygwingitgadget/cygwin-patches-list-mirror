Return-Path: <SRS0=8PJ2=JY=withlootlabs.com=james@sourceware.org>
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com [IPv6:2607:f8b0:4864:20::b12c])
	by sourceware.org (Postfix) with ESMTPS id 031064BA79B9
	for <cygwin-patches@cygwin.com>; Sat,  5 Dec 2026 14:08:32 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 031064BA79B9
Authentication-Results: sourceware.org; dmarc=pass (p=reject dis=none) header.from=withlootlabs.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=withlootlabs.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 031064BA79B9
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2607:f8b0:4864:20::b12c
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1796479712; cv=pass;
	b=sYSZGNsCdb3X2ZTBLTNyLDZ8e92reZhmKWLKLiNgTZ+3JgJpqaI7NQvdE2HmhpyhY+G9WKY2GajcDog7GmQsZceYXatEBzKOM4RWtHDHc4FqHxqLXG54q7WnwyXsura7ZCcNOC+CQJqVOzaWjBMp9lWCgVH9x7byemzo2rL+E+U=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796479712; c=relaxed/simple;
	bh=JPM70KuMJ3mRb7b1H22eC/IvePGiwJDkpuSMG7CQphs=;
	h=DKIM-Signature:From:MIME-Version:Date:Message-ID:Subject:To; b=dnrur7sO2tsAtcLrSC1HXAQrXrIF4ixoQZeesb7Fqptswc0zKuR+UvgdS/NXgZLcNqtcn79gacE0I00/srRAZRmJu3nqdyxQ9YgBuEvlzC4BxyrLEPrp593kQddAR+nTp2GvyU/6wUkotYfP4/BNwp1g1dAd/FHl3sSnlLzEAmk=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=withlootlabs.com header.i=@withlootlabs.com header.a=rsa-sha256 header.s=google header.b=HCWKWruf
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 031064BA79B9
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=withlootlabs.com header.i=@withlootlabs.com header.a=rsa-sha256 header.s=google header.b=HCWKWruf
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67c0c431728so272336d50.1
        for <cygwin-patches@cygwin.com>; Sat, 05 Dec 2026 06:08:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796479711; cv=none;
        d=google.com; s=arc-20260327;
        b=FndYahqwoUsWRTaVh74GbufGNz7Gzu+p2ZlWCNrNKGdVBlcWAMW9ICrpTpJ133geQI
         Bw/640Yv6aTjW0238zM5jWD4S+CZD+OrxH3wm0OsGvab8zRdrv1I4JQXnTcwWhLjzZbP
         1iT3RC1Kg+MdqB6xVXag18dkEdWrQRRA37X0dEjn7UO4EniVbXkBqn/spv6jvDSED6A4
         uXj5XMhIMyNjVdRJM7MsqsgUCxlxUs3lvo4mZvoAcq7YBgkxPXLRw9u7UtDnIVonFtWs
         H65Yb1/pGtFC9YvZunD/5aP23fQf5r0pFubdCdVmhAFD/HZvMRdaJVC2IsvpTVj5u8GS
         /osQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:references:in-reply-to
         :dkim-signature;
        bh=EgM/ezzBh6bCjTDrCn5Ymg3Ydlc5BfxVuCjgo1tq5C8=;
        fh=YLobnwiB6mlxg8mZw4jwzI5+9rNrzFWI954radGPi+I=;
        b=ZzWF5cJjLmtWJBbEhFHuFoWQPWblUlVhPaoof1cSskqpKqHQ0QVaEwBAnPMtoSC0VK
         976aLX3mKAw5C93JNa3LjlExB+fleZTwSBniPFqw3ET/Wh1wbbT5GPIkvpxKH6rizHkT
         MxpKBTVWrBb4BXKQm7dzSyEA0iLT5f8s1Uxf2Vfe/jSFPFawKhcYNihwOKbPnIqCIatl
         rEanSmSv0vV+SnnKLfSha60R0HH3Wu7d9TEkmXL5TaEU1oyeXqe2IEgjUpPhuRTZF0+z
         qtqoL3AK1Hw7ryj2Fa6LojWnqWeH3DBSZEmr4Zu6HuhkKPwidLHNDsfTjqUJ6IbvrFSt
         PeQA==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=withlootlabs.com; s=google; t=1796479711; x=1797084511; darn=cygwin.com;
        h=content-type:to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:references:in-reply-to:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgM/ezzBh6bCjTDrCn5Ymg3Ydlc5BfxVuCjgo1tq5C8=;
        b=HCWKWrufHmQtgfaO9HLq4arGuuLw7o4qO5WnghMlDGxjtiaknbliZPLs9pw0+j2iBz
         OWOKcbf26I3/KCXHrk1wEmCAqiWgUMm9swwFawL6bSgp4v4wRdOXaskC1WYc+o08xT5Z
         YAKTjT25u2btKppeKOIWzRf04f7rWk/44a6lcHV0w+v99Z7PEdikYhCqsL05k91V/+rx
         RFcf0CiTXu/CPeDkNkz8rip4dL2KtSqibdf44qEnc4SCNpu/nWT1Z2bLdYwpJAKeRRMK
         8V/CQ5AgcofYD/ywGzO3gKmIgrQ+q5FhYzUPOa5zYxVJu9bWc1nQBH12RqhCejjD5uQe
         Blcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479711; x=1797084511;
        h=content-type:to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:references:in-reply-to
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EgM/ezzBh6bCjTDrCn5Ymg3Ydlc5BfxVuCjgo1tq5C8=;
        b=KpcSdZpt2BOQRg1+kmrVzzE01K2Jm5dUCjtZhQESlNxqk/kDew5Uk2hzv9KUEJetzL
         BKg0L/LT9mX/bfq2a38spuYSwzuyB1Bg6FCaE2Glmhn0k4m0GenHECoLP6l9bRDUvkQl
         D7Q2rbDr2FwTb2DcwaUBvPRBKo/soRGyBSEL0gBlUcuHSTu/tBb9BNIlV8stN3q6O+Zz
         /EqLJqBMGMtwEGRuasWEdPl1zXIE17JKR8lQvyNtVMh0hGJnU2N1kqXzyag3Xg2WtUtJ
         wX2H+mGivgrYsG83quxXwm5l2PskETl39V79XJqpT4bx1DUr4Yype/LVj3LNu7nZYizj
         C/sw==
X-Gm-Message-State: AB4q+uHBUcCzuNSY4l1hj671RzgwHd161ypfl262bEyxL1AFbSgvNWEZ
	GE2vilWSnVyYNEsjTraH+dVDbBg6fGAARmzIijIKuD7/49W32WV4s07ljl7Y+Ai7f4MmGBRg9mu
	S22Rgz9+P9cdanSUV+/Ruc39+n5YM6lUjuN6zAvGfzQDMtJgJ9ZNXUA==
X-Gm-Gg: AZFdTZdyH9vKCqK4/+3smINu9bZ4VL6XQJerSwiK+BkxL6LJv2/wWau1V1lMjLvWSA9
	W09AKZImXxdyOOnIsk3rx0+STgzCP+SY5OKBtDupW7uZgCU3oIGcgVFDFBn6vZ+FJB+JXVhpbEa
	bilkyXWkKnLoqcEq26Lht824WuXFrEuokL+vAlAAAD4oN4SzQ94cLMjHUR2bQEkSw6Xj7XjXd8a
	Jo2j5TU8tuHbLvdGNl9HuOeAonShps6veohshxU02/ns+H2rKsp/hBPbd1koVjXPgb2+Yb4iF+P
	Qmz4E01wMoIo4CRAvCVSfAlKJdncasIXMNA4Ie04iNe7ECqEp7M/V3hB+7woQDCFTrhM6lCCxrj
	SXsx8NAqUrR81zaSmdRwuVP5sOUYU8gLyXx0X362srNszTFKbufF+/aduig==
X-Received: by 2002:a05:690e:190c:b0:67d:daef:a7d5 with SMTP id
 956f58d0204a3-67febab4284mr2370846d50.3.1796479711169; Sat, 05 Dec 2026
 06:08:31 -0800 (PST)
Received: from 802872706782 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 06:08:29 -0800
In-Reply-To: <CABaC=910bpWaHeGX9eVdmuvDBHLsTLkZTr0zDporxSN2DVHYtw@mail.gmail.com>
References: <CABaC=910bpWaHeGX9eVdmuvDBHLsTLkZTr0zDporxSN2DVHYtw@mail.gmail.com>
List-Unsubscribe: <https://link.withlootlabs.com/c/Ct3ZzgVcD53_vx3QQoZRpw~~.QGBrBmJXzZeBsfwJEq5uL9ekkO5L.C2WodCFKlkUiQZ1tOPrNYw~~?source=header>,
 <mailto:james@withlootlabs.com?subject=unsubscribe>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: James Hacohen <james@withlootlabs.com>
Reply-To: james@withlootlabs.com
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 06:08:29 -0800
X-Gm-Features: Aa3M54qQrC-I4nyKUl7W6jyewl1O-tXsEPJUphRkngw07mZelooD21uqybibYzs
Message-ID: <CABaC=923hSLc4O5f0qzNxgacYXyMXgKu0wJ02U6mcZHNQeDC7g@mail.gmail.com>
Subject: Re: Bringing your site back to Lootlabs?
To: cygwin-patches@cygwin.com
Content-Type: multipart/alternative; boundary="00000000000007f7850661e38701"
X-Spam-Status: No, score=2.9 required=5.0 tests=BAYES_50,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_IMAGE_ONLY_32,HTML_MESSAGE,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP,URIBL_ABUSE_SURBL shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Level: **
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--00000000000007f7850661e38701
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cygwin-patches,

Just bumping this in case it got buried. Payouts are weekly or bi-weekly,
by PayPal ($1 fee), or by Paxum or Capitalist with no fee, and crypto is
available.

Would a short comeback trial on a few links be worth a look?

Best,
James
Discord: jamesdean887


Email: james.h@lootlabs.gg
Discord: @Discord_Lootlabs <https://discord.gg/PABjjqwR>
Discord Handle: @james_lootlabs
<https://discord.com/users/1448589834410004511>
You Can Also Sign up Here: lootlabs.gg/signup <https://lootlabs.gg/sign-up/>

If you'd prefer not to receive email from me, Unsubscribe here
<https://link.withlootlabs.com/c/gtiuN2iYsWOMh7voyesebg~~.I5wehEIRnnahZbbud=
S6L3ASASl6L.B3p5vAFucdHDYWD-RyuvDQ~~?source=3Dlink>
=2E

On Thu, 3 Dec 2026 00:52:27 -0800, James Hacohen <cygwin-patches@cygwin.com>
wrote:
>
> Hi Cygwin-patches,
>
> It's James from Lootlabs. We worked together before on your site, and I
> noticed your links haven't been getting sessions for a while, so I wanted
> to reach out personally.
>
> If you're open to it, I can set you up with a 2=E2=80=933 day comeback tr=
ial at an
> increased rate on your links, so you can see how it performs now with no
> long commitment. Your account is still there, so restarting takes a few
> minutes.
>
> What changed on your side: a different locker, new traffic sources, or a
> pause?
>
> Best,
> James
> Discord: jamesdean887
>
>
> Email: james.h@lootlabs.gg
> Discord: @Discord_Lootlabs <https://discord.gg/PABjjqwR>
> Discord Handle: @james_lootlabs
> <https://discord.com/users/1448589834410004511>
> You Can Also Sign up Here: lootlabs.gg/signup
> <https://lootlabs.gg/sign-up/>
>
> If you'd prefer not to receive email from me, Unsubscribe here
> <https://link.withlootlabs.com/c/VBoSuSkYhkOgYputUf0h-A~~.wkAPd4EtBrRqxtY=
mfC9G8KtqjOtI.RPHbWQLBE2qWmBpSgEyfPw~~?source=3Dlink>
> .

--00000000000007f7850661e38701--
