Return-Path: <SRS0=6GOq=JW=withlootlabs.com=james@sourceware.org>
Received: from mail-yx1-xb12a.google.com (mail-yx1-xb12a.google.com [IPv6:2607:f8b0:4864:20::b12a])
	by sourceware.org (Postfix) with ESMTPS id D8EDF4BA799B
	for <cygwin-patches@cygwin.com>; Thu,  3 Dec 2026 08:52:28 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org D8EDF4BA799B
Authentication-Results: sourceware.org; dmarc=pass (p=reject dis=none) header.from=withlootlabs.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=withlootlabs.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org D8EDF4BA799B
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2607:f8b0:4864:20::b12a
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1796287949; cv=pass;
	b=U1tTelBn+y07BcurmSYF22kbls8FrqouAoiv62TaxbEDXEsJakRmpwUam+3f+VZO0meP86WImvSNGo0J2uvTiruqUeAfgF3XEq4Dv+R2h6KvDps9dXasuU35d6LADW8Rd103Fr0JmSSbUyR+7URmk7pKo2NCCxkMK+JeaLnzEos=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796287949; c=relaxed/simple;
	bh=Ptk9u3K9kTSxxx3+H/4quJwNB/8sKW1FcvO4XsaheKs=;
	h=DKIM-Signature:From:MIME-Version:Date:Message-ID:Subject:To; b=LpIZwgR+HEFhwBavtfOydFnvwRkkEoYlNE8rj6xMKgVSVeuO2NBiR4qfhvPOLbwkk1dQDrZ76xqDirgWz0klF3HZrQkb/b7126K9HInKlKVllOe6ttgK6DGFiU49n+7P9/lzTvT+P5yWcbzt1Ok5x3egvPdpDZG0uw90c1Vgd7Q=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=withlootlabs.com header.i=@withlootlabs.com header.a=rsa-sha256 header.s=google header.b=ziwhvTFN
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org D8EDF4BA799B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=withlootlabs.com header.i=@withlootlabs.com header.a=rsa-sha256 header.s=google header.b=ziwhvTFN
Received: by mail-yx1-xb12a.google.com with SMTP id 956f58d0204a3-67e722a6200so1129553d50.0
        for <cygwin-patches@cygwin.com>; Thu, 03 Dec 2026 00:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796287948; cv=none;
        d=google.com; s=arc-20260327;
        b=noCeLw8cS7Wt8biHW04oPBZpI1iWfAELM0PORfusrf87o4JAlmb7xYoefX94nTV5iP
         pEfdWEFRXDdu4WUJDrSeio70d1XSCMcJizVad0fvxUfKqITFeAsVNccfj3oG1m+Okl2N
         Bx59RebYZHO2BluuxBcyi5sXZCZS5/ZIWVY1y4rbhoTmjhRKM353ctphPxgrvkj7Oqii
         RjkaWhGB4GSQUkuTKDSsKXi2eEDL8yb265XyaeSyXqIaquCv8Gn77yi7d4Bh1LoWZYsU
         WceGc+z8PjU6/OtPwqiEc5JM7/KZBQhKtRewtlbkZEclUPg0U62luT8SYjjJu9/+iCZk
         Nk2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:dkim-signature;
        bh=Ptk9u3K9kTSxxx3+H/4quJwNB/8sKW1FcvO4XsaheKs=;
        fh=YLobnwiB6mlxg8mZw4jwzI5+9rNrzFWI954radGPi+I=;
        b=dR+vwvaMYwopL0pxe3hdbyNDKjKcmLfWMw6zy3ppamAGFJLT/wZuwVYTDCeDZzXrfc
         F2o57JFDHcdtK590lC27Q5fFYb1CmLjVqtual7ZZMusx/GXl9jr/8m2WDT5mGClrgM1n
         CUGEg3QI0zOPgPmGsbHPVj2R2f+K1KWum/iPn0VSTHMOJOXSfyMRUNGp4WxYo/AEnXRy
         HTE+PeEGk3NZ019lZmaHcSbjUdPkqrH0d+HctxeQzdLBJAkhxEm2xc7tHSK0I4xA3UL0
         yDq1+PNdLBfDbUYjTkaq1rRfeIBkDSGAfrUVJR08rvFM930txDv2QKd4MOt+UVzKdczn
         1lng==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=withlootlabs.com; s=google; t=1796287948; x=1796892748; darn=cygwin.com;
        h=content-type:to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ptk9u3K9kTSxxx3+H/4quJwNB/8sKW1FcvO4XsaheKs=;
        b=ziwhvTFNtrekVva9pI164BSCsXoTOCX3oezYq9VccB3QMbnPMeOnI1uH+B0v6JG2MR
         E4nFQeME64KFo5gCzSd6UtJ1EAY4RVIm+GyQkU6lyAJb3+JDhA7ED31GSRGyxPniR9aK
         6dl6/ZgTi67Wt8TpuiC5nWd73PbkTbihEcbOIdSEFasN/kKVrlfoBHgWz+4fjFhk8B9E
         +lAToauEeyRv+pgrpFizJQqFd/fMBYM0w/lewKr03tpRuCaqjrHuIRwtKR/4RjpO+s+M
         v5vAMERbv8WRipwbaRtzqNq3Luo6BOLyx/EMyOn76m9o5ZJx8/zv4YwQDFNcz0LoVX6Y
         b05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287948; x=1796892748;
        h=content-type:to:subject:message-id:date:mime-version:reply-to:from
         :list-unsubscribe-post:list-unsubscribe:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ptk9u3K9kTSxxx3+H/4quJwNB/8sKW1FcvO4XsaheKs=;
        b=PByUmnDpw6pe2Y/EYzaDr+XiWo8lH7A/6zmIKCvPFtHR0zF2C5h6QiptEgjytPtGBP
         fZvSQPLQf96IkO8xy0t9ooi49DMIPGLZrV0o+7PpsefHeuH1Itr9d+nH7eUN1QUTeeDJ
         SgSmWopAHMAuvZ52Ps2r8xLH631cqv8Wv3p1yM6WL440TbvC+imtqzHMpAbjidt72IE2
         SeqDPGne2TX+Wz4fk+SF5J7X8d4GbrdSrFJprL9NHumqxoPH995c+QgSrhsNSNdgJoEC
         CaY3KswLSt6LNfJbgeATV2E4YMFoF/OLY3YoQZCjIzlidRIHh4tYIo2WcPNDI9310dGN
         c0kQ==
X-Gm-Message-State: APuU4Z9omyBftpg5cJDCJDJWVzS1qsu2ZJk4Yh2cMNEsjfDAb5kCgldn
	FlGoU6ny8HKROZJapi8Tfz+KSWcH/Nxhkyhs8CVPBTfw5Euto2V+PmT/UPGmWwWBDrbtOVqc9n4
	fPa9qyPXaXO54XACDSAB2mretu47osR+Il4W7eX+h65q4hXkrFUwymg==
X-Gm-Gg: AZFdTZcwVV3IbS3MZ7K8jA5Kwr7YVoiys2H8pt+iZOgJ8n9cU9i4Usd+2p1XjlyLkn9
	XKSPiSpkJYH6FEjGC3SLK9n7Nf5hMQ+mBQpda1/PDQLzJ4Fo3xavob6iRvyZGRHnE3M8/FRCVsP
	VXKJSVYTzoc4V47CzHZXy3vQUCD+QnWtAiHjsrq+laxnVl6akOSmbhgfK0LyfIj5KBqIu0EIJ1F
	YCWVFygxmcL+XDk5pDUAfNrePrxZTjQ6lRAlLcRAkjHKdlm7gWHb2THCfXxzLLpxLAqk1NSK+Kq
	3/AH2QIJvjOvSiJ/dDI3GpWxLuVj1QNqBns4RPvct/5Dm8oCmsdcb8q4GBVifGBc3er1oTJHl3Y
	fVEESEoMLnMYgsYwJAntwhWcaGlmyb0k22799ZQ==
X-Received: by 2002:a05:690e:c86:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-67ecfa2a7e2mr1080503d50.2.1796287948225; Thu, 03 Dec 2026
 00:52:28 -0800 (PST)
Received: from 802872706782 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 00:52:27 -0800
List-Unsubscribe: <https://link.withlootlabs.com/c/QUauz0GtvSdrUeVUd-2DBQ~~.IS9LRzOgPT3GxIJtL2sb1pfQyR_o.habBw7cU52C2W3ClmI29Sw~~?source=header>,
 <mailto:james@withlootlabs.com?subject=unsubscribe>
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: James Hacohen <james@withlootlabs.com>
Reply-To: james@withlootlabs.com
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 00:52:27 -0800
X-Gm-Features: Aa3M54o2hBqcT40h9NstqQevMl-K9Mo5C_VH74nsKmtY1YhtnRDPvR10qV-xK-U
Message-ID: <CABaC=910bpWaHeGX9eVdmuvDBHLsTLkZTr0zDporxSN2DVHYtw@mail.gmail.com>
Subject: Bringing your site back to Lootlabs?
To: cygwin-patches@cygwin.com
Content-Type: multipart/alternative; boundary="000000000000118b670661b6e166"
X-Spam-Status: No, score=3.8 required=5.0 tests=BAYES_50,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_IMAGE_ONLY_16,HTML_MESSAGE,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP,URIBL_ABUSE_SURBL shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Level: ***
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--000000000000118b670661b6e166
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cygwin-patches,

It's James from Lootlabs. We worked together before on your site, and I
noticed your links haven't been getting sessions for a while, so I wanted
to reach out personally.

If you're open to it, I can set you up with a 2=E2=80=933 day comeback tria=
l at an
increased rate on your links, so you can see how it performs now with no
long commitment. Your account is still there, so restarting takes a few
minutes.

What changed on your side: a different locker, new traffic sources, or a
pause?

Best,
James
Discord: jamesdean887


Email: james.h@lootlabs.gg
Discord: @Discord_Lootlabs <https://discord.gg/PABjjqwR>
Discord Handle: @james_lootlabs
<https://discord.com/users/1448589834410004511>
You Can Also Sign up Here: lootlabs.gg/signup <https://lootlabs.gg/sign-up/>

If you'd prefer not to receive email from me, Unsubscribe here
<https://link.withlootlabs.com/c/VBoSuSkYhkOgYputUf0h-A~~.wkAPd4EtBrRqxtYmf=
C9G8KtqjOtI.RPHbWQLBE2qWmBpSgEyfPw~~?source=3Dlink>
=2E

--000000000000118b670661b6e166--
