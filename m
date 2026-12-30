Return-Path: <SRS0=tMiW=KR=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.181])
	by sourceware.org (Postfix) with ESMTPS id 74AD1438FDF2
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 19:40:27 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 74AD1438FDF2
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 74AD1438FDF2
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.181
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798659628; cv=none;
	b=WKBFeVhJ/pQS04TTduqvtZcj3VR1jbnvRts3h3jn2F8dnZ2JD131QLhSMc2xfamvSn8RTKP/vj0007ogJDr9Q36PV0xqjZGWFT1UQ2roZHuH6n67sZVnwL5b1+TIambZoqpHUskpy5kUFE01JGQYiEJBHL6na10UzWlnnGZeOQs=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798659628; c=relaxed/simple;
	bh=bEtAEZh8P8HCI+65cid//tSpGeCk6MI/xBzKRnhmMeI=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=YwXWyaiNnEN+y/+RfjpvZZem0RpfNYBmVaKpI/2G8FhxQJL4JFs8RMAC9tBl7kfb33cTwxoU//Iba0FFpkScfXlxtHRshRFgxFTZAfB6c6yXDzQUuC9TFE/Oxfhlz1UBwr+sIcHttBClPJouHFPlj8qM8LaLUdx0SpoD17Ikgqs=
ARC-Authentication-Results: i=1; sourceware.org
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261230194023570.ZAZM.102121.HP-Z230@nifty.com>;
          Thu, 31 Dec 2026 04:40:23 +0900
Date: Thu, 31 Dec 2026 04:40:22 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: David Declerck <david.declerck@ocamlpro.com>, Johannes Schindelin
 <johannes.schindelin@gmx.de>
Subject: Re: [PATCH 1/2] Cygwin: fork: lock FIFO client handler lists until
 the child copied them
Message-Id: <20261231044022.5d7dfcf480109da6b8ada96d@nifty.ne.jp>
In-Reply-To: <3a637ac1-5b75-4859-b9d0-a628f22bb4c2@ocamlpro.com>
References: <pull.19.cygwin.1795849462.gitgitgadget@gmail.com>
	<d62679ee4e4a79c636e44d57f6ca22b8e5d651d2.1795849462.git.gitgitgadget@gmail.com>
	<20261214154901.d57096abe2d9c7a4e645b914@nifty.ne.jp>
	<20261229105112.5d935dab63bffdd5c01328cc@nifty.ne.jp>
	<3a637ac1-5b75-4859-b9d0-a628f22bb4c2@ocamlpro.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798659623;
 bh=Yd7ImSxHnUK6oFBsW5oafMtqG+nqaeN4CNRAGKLP0XQ=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=asOZr0e8R4bHVZwa9xWvsEArC5/Oed/gX5sXk6lJ9x7ytGmm6VFO1zTgiZi7MIeIcXVBPIlm
 ksyDuVuwIy6AU3uHM/84gLyOCC1f4PkEQ4P3D++Sjerf1abC2W1Ug9yUZL+8owIv7JOm8pB4SJ
 jsFmhvGMBstjiLRZhSYMReLciY+TbE0hNziDQNOmg+ZsUKmNUww0632x1h1EWTveyQNh9jhrx2
 h5sbSYT8eOFEPIiQIEsDPzvRjRQBciA9qIDL414Z5LLvxnkX0WW3ljsR14LZCo7lfQ+L7DbhO0
 UjfXHCEYWZoYwAVO38GyPP99qJn81Clkz1ALvaxZ1F35wl+w==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi David,

On Wed, 30 Dec 2026 17:20:47 +0100
David Declerck wrote:
> Hi Takashi,
> 
> Sorry for late reply, it seems I missed that message.
> 
> Regarding the complexity, I got a bit overcautious, and checking the 
> code again, it turns out the inner loop is unnecessary. By construction, 
> no two fd slots ever point to the same fhandler. So we could just 
> rewrite `fifo_fork_lock` as follows:
> 
> void
> dtable::fifo_fork_lock (bool lock_it)
> {
>    lock ();
>    fhandler_base *fh;
>    for (size_t i = 0; i < size; i++)
>      if ((fh = fds[i]) != NULL && fh->isfifo ())
>        ((fhandler_fifo *) fh)->fork_lock (lock_it);
>    unlock ();
> }
> 
> I left the tests running a few hours without any hangs.

LGTM.

> Regarding the other points :
> 
> What if the FIFO was already locked before calling fifo_fork_lock (true) ?
> 
> Then fork_lock(true) waits until the lock is released. The FIFO code 
> always releases it before returning to the caller, so the thread calling 
> fork() never holds it at that specific point, and there is no deadlock.
> 
> Is the FIFO unlocked unconditionally here?
> 
> Yes, but it unlocks exactly what fork_lock(true) locked, nothing more, 
> nothing less: nothing can change what is locked between fork_lock(true) 
> and fork_lock(false).

Ah, fork_client_lock() is a spin lock, so a thread cannot
acquire the lock when being locked by itself. You are right.

Would you please submit v2 patch removing the inner loop
from fifo_fork_lock?

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
