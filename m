Return-Path: <SRS0=yoTz=J3=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id 0C7934099370
	for <cygwin-patches@cygwin.com>; Tue,  8 Dec 2026 03:29:37 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 0C7934099370
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 0C7934099370
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796700578; cv=none;
	b=EFOF70VyIZZbnAfWV+no0sVMFL45i7LzgW/DSkLzqQdD1q9NdmQ5NNqfQsd2whGrxXpN/kr9um3XG9UefKhT7zzettdTan2nlWGA9n4shvXgTcJFf0ZO6iRqOIQe+W89DhdaIkVD0JwuSIwJqs20Q+D4U+wrcnhUnvoVA1QWXSs=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796700578; c=relaxed/simple;
	bh=CVNZ700gzzd6z5hPIlZm+E9var36e0kKXDsqOj8RgA4=;
	h=Message-ID:Date:MIME-Version:Subject:To:From; b=uwlRLBYQanjmIJGZ/mF4bBQqDY2rMN2Mjx81CeYsIW21hIoNENoPVKsqMeXKEWHr6x+cvOp3GQ679w213k8fpWH44vlXOt0gyUXsmwNpdV9wGp4+W8fjkyYkx34znygGJl0HXWT1BDh6AcRingyzMvhJdhQfONgg+Ai2P0vsRNQ=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 0C7934099370
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6B83gMlD020022
	for <cygwin-patches@cygwin.com>; Mon, 7 Dec 2026 19:42:22 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "[192.168.4.101]"
 via SMTP by m0.truegem.net, id smtpdcAGu3p; Mon Dec  7 19:42:13 2026
Message-ID: <10121e21-0e40-46b7-aec9-4997b039bd2f@maxrnd.com>
Date: Mon, 7 Dec 2026 19:29:27 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: signal: Clear deltamask for masked signal as well
To: cygwin-patches@cygwin.com
References: <20261208022032.1575-1-takashi.yano@nifty.ne.jp>
Content-Language: en-US
From: Mark Geisert <mark@maxrnd.com>
In-Reply-To: <20261208022032.1575-1-takashi.yano@nifty.ne.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.4 required=5.0 tests=BAYES_00,GIT_PATCH_0,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

On 12/7/2026 6:20 PM, Takashi Yano wrote:
> The commit 364226a4caaa ("Cygwin: signal: Enable the signal mask
> earlier") introduced a deltamask check in find_tls(). It clears
> deltamask after use, but misses the case where the signal is masked.
> As a result, deltamask is left uncleared in that path. This patch
> clears deltamask for masked signals as well.
> 
> Addresses: https://cygwin.com/pipermail/cygwin/2026-December/260291.html
> Fixes: 364226a4caaa ("Cygwin: signal: Enable the signal mask earlier")
> Reported-by: Tom de Vries <tdevries@suse.de>
> Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> Reviewed-by:
> ---
>   winsup/cygwin/signal.cc | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/winsup/cygwin/signal.cc b/winsup/cygwin/signal.cc
> index 544f9489e..d13a9cee7 100644
> --- a/winsup/cygwin/signal.cc
> +++ b/winsup/cygwin/signal.cc
> @@ -643,6 +643,7 @@ do_wait:
>   		*info = _my_tls.infodata;
>   	      res = _my_tls.infodata.si_signo;
>   	      _my_tls.current_sig = 0;
> +	      _my_tls.deltamask = 0;
>   	      if (_my_tls.retaddr () == (__tlsstack_t) sigdelayed)
>   		_my_tls.pop ();
>   	      _my_tls.unlock ();
.
This patch LGTM.  Please apply.

..mark

