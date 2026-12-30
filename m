Return-Path: <SRS0=tMiW=KR=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [106.153.227.42])
	by sourceware.org (Postfix) with ESMTPS id BA66943E57F3
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 20:06:13 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org BA66943E57F3
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org BA66943E57F3
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.42
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798661174; cv=none;
	b=VevggJBzBXKZwTn8k26BoqLV0dl2+KOmdzXr5SChqlysn2a6ienvyeq+/ZYFG54pmiq0f2FO7O5gyvbTJfSntYZlEKyFIg5XkeXPdZO+TUYH5ba9NP8uOUv21vmW6+mf6zu3O+hg9pljR8Qr8xOTQNVmGAF3dWuEqMUjsW1p0ew=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798661174; c=relaxed/simple;
	bh=IAfwPuCfY5u9bh8cv9xtdD6HceY6Iy4MiEWJsFDjWwk=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=ueKNPA53VclxqTNYFT1PPauKgX9zYpkfgULF0jjyWD7tMtg+ZLLSFGhqnT5rutaXS7JQgkDoNzyK+1bwtlzohLTQ+AjQOOYa+g14fGUMni559EWYy9CwWNR6JK8M+u0PBRXUIVjwlo14TmT58nQAdOP0MrJbclie8Co5ayqKh/Y=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=S3RdeeFO
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org BA66943E57F3
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=S3RdeeFO
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20261230200612066.YSHA.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Thu, 31 Dec 2026 05:06:12 +0900
Date: Thu, 31 Dec 2026 05:06:11 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH v2] Cygwin: console: Fix keytable for xterm compatible
 mode
Message-Id: <20261231050611.ff243cdd07b1f03f9d3f4f0a@nifty.ne.jp>
In-Reply-To: <8353611d-0c7c-42c1-b7ff-3ff529fc58da@maxrnd.com>
References: <20261203070505.180-1-takashi.yano@nifty.ne.jp>
	<8353611d-0c7c-42c1-b7ff-3ff529fc58da@maxrnd.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798661172;
 bh=2BTZNpwgkEmjjvSrmV5vIihFdD/9z8MjQhfirl8WasM=;
 h=Date:From:To:Subject:In-Reply-To;
 b=S3RdeeFOtUokuBO1gyjsE1mk2Qm2l0Qrmt3YyGiAKv+R8/sfKQucsy1uTDLCiChLGpAlkebe
 vfgr3dY0qaLwnRuLo15Bd0ay5HizhKu+02t1DSBk7B/xMcERHYJrIt7m9nKd1NMnJpqpbRXvK0
 8+Fawgr9X8vXeLrRmqgY6OBZFP9MqQ8SmlR51ycRqMUz0R5VVGAMLR9bdd/bgXH3KlTgFgQUWg
 7jnJMwxXB50YNdMi82nJOKsR2XgHYrTrFW0b84XuOHZiWzB0nStidaFz4txxDZlPT9RPSEli+S
 useT+cIxWKht76XKSk9MvUApBohw4RNHUwh9eI729j7zLirg==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Mark,

On Wed, 30 Dec 2026 01:01:35 -0800
Mark Geisert wrote:
> Hi Takashi,
> 
> This v2 patch LGTM; please apply at your convenience.
> Regards,
> 
> ..mark
> 
> On 12/2/2026 11:04 PM, Takashi Yano wrote:
> > Currently, get_nonascii_key() uses keytable that is incompatible
> > with the xterm compatible console. This patch extends keytable
> > used when the xterm compatible mode is enabled.
> > 
> > Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> > Reviewed-by:
> > ---
> > v2: Fix VK_NUMPAD5, VK_CLEAR, and VK_END.
> >      Fix comment in the table.
> > 
> >   winsup/cygwin/fhandler/console.cc | 96 ++++++++++++++++++++++++++++---
> >   winsup/cygwin/fhandler/pty.cc     |  5 --
> >   2 files changed, 87 insertions(+), 14 deletions(-)[...]

Thanks for reviewing!
I'll push the patch.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
