Return-Path: <SRS0=ASnT=KR=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id 0EABA44080FF
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 09:01:34 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 0EABA44080FF
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 0EABA44080FF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798621295; cv=none;
	b=eAWl9wKj1EB/hAWjIzKnvZahqsBVRy0yGjVFq1Ym8rt0txgOtv+Al2pUBQcRTJZaoWJDTQNd/4ZjB9RODpSozOCWvY0ESFyc1wQ0/r+RdDtxB0hj3o/9IF0J6R2tu1DcuSr7Qe8M2A4CtjnvaOiDd0S08q7B58PVZ7eJzt4Kb0w=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798621295; c=relaxed/simple;
	bh=HNdaEcEqzIouVFM6Eoie8f7/ScQzkOHUWn2p9OynDBY=;
	h=Message-ID:Date:MIME-Version:Subject:To:From; b=nEztscbE1KMkcykfgMNAeKuFNnn6fcUDhpls2D6/ADZfSwBUm+saU12HajD0GQB065UvFVOrHd9Q2YQQ8iPdVpPG4JXhU+qBcXYS6EVc29jEE4x31SVtkEo+ccdaDZ0Nwbu+WcqGA7vKG/7LKlqMY4mb2lumkPRVgOafYIFvkXM=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 0EABA44080FF
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6BU9E3mq033672
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 01:14:03 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "[192.168.4.101]"
 via SMTP by m0.truegem.net, id smtpdoqKFxS; Wed Dec 30 01:14:01 2026
Message-ID: <8353611d-0c7c-42c1-b7ff-3ff529fc58da@maxrnd.com>
Date: Wed, 30 Dec 2026 01:01:35 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Cygwin: console: Fix keytable for xterm compatible
 mode
To: cygwin-patches@cygwin.com
References: <20261203070505.180-1-takashi.yano@nifty.ne.jp>
Content-Language: en-US
From: Mark Geisert <mark@maxrnd.com>
In-Reply-To: <20261203070505.180-1-takashi.yano@nifty.ne.jp>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

This v2 patch LGTM; please apply at your convenience.
Regards,

..mark

On 12/2/2026 11:04 PM, Takashi Yano wrote:
> Currently, get_nonascii_key() uses keytable that is incompatible
> with the xterm compatible console. This patch extends keytable
> used when the xterm compatible mode is enabled.
> 
> Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
> Reviewed-by:
> ---
> v2: Fix VK_NUMPAD5, VK_CLEAR, and VK_END.
>      Fix comment in the table.
> 
>   winsup/cygwin/fhandler/console.cc | 96 ++++++++++++++++++++++++++++---
>   winsup/cygwin/fhandler/pty.cc     |  5 --
>   2 files changed, 87 insertions(+), 14 deletions(-)[...]
