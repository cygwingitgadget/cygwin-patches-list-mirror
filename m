Return-Path: <SRS0=x1KT=KQ=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id 8A96840B3362
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:02:08 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 8A96840B3362
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 8A96840B3362
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527728; cv=none;
	b=kWfwyL473ZXOgMCfk07j36Fvzan2XjTxq1w/9yku33tFAwaha/R0rnENutanXz7xntK+Hvvxqk0Is762nvnclGrBcXqUFZAUhE+Opj2JIHaal5NFD2OayiDk6+X3aLRdNHbigqjhoN57ju08v+vc9CxjehV+vXC2h/BwWj036qQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527728; c=relaxed/simple;
	bh=NhFpgs6g46o5FiEhXaocuVEsZ2XDXUW7W/MqVmRH8Ro=;
	h=Message-ID:Date:MIME-Version:Subject:To:From; b=AI52H4D4oZiLI/6U/x31wuBe3+jkqgvGO3U+zxYcZNOg/06e67bKneH/ESW9Xt1cxbktOHEbgDDIPruM44RdRf1XjYr88ZiwrnkPOpZWD0WMTB+xAGgVxvt5H/2c4La3sNvvph7yEVGBtiCl3wStmBwFnteHzNKMondLtYGd+5s=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 8A96840B3362
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6BT7EcGd098956
	for <cygwin-patches@cygwin.com>; Mon, 28 Dec 2026 23:14:38 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "[192.168.4.101]"
 via SMTP by m0.truegem.net, id smtpdsIIchE; Mon Dec 28 23:14:37 2026
Message-ID: <612fd606-28f7-4852-8cc7-6c264233d160@maxrnd.com>
Date: Mon, 28 Dec 2026 23:02:17 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Status of patches I proposed recently
To: cygwin-patches@cygwin.com
References: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
 <20261229103620.c6ae386811f60568f84c5ffa@nifty.ne.jp>
Content-Language: en-US
From: Mark Geisert <mark@maxrnd.com>
In-Reply-To: <20261229103620.c6ae386811f60568f84c5ffa@nifty.ne.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-3.4 required=5.0 tests=BAYES_00,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

On 12/28/2026 5:36 PM, Takashi Yano wrote:
> Hi all,
> 
> If no objection, I'd like to apply the patches that haven't
> received any feedback for over three weeks by the end of this
> year. I'll take responsibility for applying these patches.
> 
> If anyone intends to review these patches, please let me know.
> 
> Under review:
> [PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability  (Nov. 30)
> [PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it (Dec. 6)
> 
> Waiting for review:
> [PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode (Dec. 3)
> [PATCH] Cygwin: pty: Stop to resume attached console to the parent process (Dec. 7)
> [PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well (Dec. 7)
> [PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock (Dec. 15)
> [PATCH] Cygwin: pty, console: Make sure attach_mutex corresponding to CTTY (Dec. 29)
> 
> Withdrawn:
> [PATCH] Cygwin: pty: Make sure attach_mutex specific to the process (Dec. 29)
> 
> * Date in () is the last action.
The termios patch LGTM.  I intend to review the keytable console patch 
in the next day or two.  The other patches (involving pty) I don't feel 
that I can review competently myself.

Could you or Johannes write a paragraph or two about how you use Claude 
to review patches?  Starting with how you access Claude for this 
purpose.  I would like to make use of such info for future reviews.
Thanks & Regards,

..mark
