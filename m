Return-Path: <SRS0=ASnT=KR=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id DF23A4407169
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 09:03:34 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org DF23A4407169
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org DF23A4407169
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798621415; cv=none;
	b=C0PA6Fs97OHwkf6bw9K3OA6Bc7DhRGhc8bpUK8UajU6MUg5ouCQc+qJZU7nADtjfqs2SX1+rwN199PYKHdvRL71xNA42UG3b/C+J0V8LhyHGrlHjmyV7i1VTdeO1fGvHvcKJR3SvTkipYzt26o+ANyYU1uZlMng03BcNL7Dz+QY=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798621415; c=relaxed/simple;
	bh=a6GYN4opaFrCJmKpcKTxkHCefuCic0voXajm6orE6eg=;
	h=Message-ID:Date:MIME-Version:Subject:To:From; b=rfLTzBFoKct2nB8vD5qBSnOFEUXBYc7ad1ecIfX7BJTddZ6c1/HlsXDTSmIy7Ro0Tqzf4AUvNwBslUXP2a2SZ4m40JrFj2494o7nwlUEKped0R43wOzEXnwRtK1JDMJqbG2yPz8YGRc7bY/xTrjZADlbbjpaaDwRiHeVK/35q5E=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org DF23A4407169
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6BU9G3df033903
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 01:16:03 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "[192.168.4.101]"
 via SMTP by m0.truegem.net, id smtpdIbcYt0; Wed Dec 30 01:15:58 2026
Message-ID: <9daaaf56-2eea-4e65-aaef-e1078595ac0b@maxrnd.com>
Date: Wed, 30 Dec 2026 01:03:32 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as
 well
To: cygwin-patches@cygwin.com
References: <20261207073602.4705-1-takashi.yano@nifty.ne.jp>
 <20261207073602.4705-2-takashi.yano@nifty.ne.jp>
Content-Language: en-US
From: Mark Geisert <mark@maxrnd.com>
In-Reply-To: <20261207073602.4705-2-takashi.yano@nifty.ne.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

This patch LGTM; please apply at your convenience.
Regards,

..mark

On 12/6/2026 11:35 PM, Takashi Yano wrote:
> Currently, a Ctrl-C event is sent to a non-Cygwin inferior being
> debugged. However, if a non-Cygwin process is running in the
> background of a PTY, Ctrl-C cannot interrupt the debuggee. Without
> non-Cygwin process background, this issue does not happen. This
> patch addresses the issue by also sending Ctrl-C events to Cygwin
> debuggees.
> 
> Fixes: 10a3de565b1c ("Cygwin: pty: Make Ctrl-C work for non-cygwin app in GDB")
> Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> Reviewed-by:
> ---
>   winsup/cygwin/fhandler/termios.cc    | 4 ++--
>   winsup/cygwin/local_includes/pinfo.h | 6 ++++++
>   2 files changed, 8 insertions(+), 2 deletions(-)[...]
