Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [106.153.227.121])
	by sourceware.org (Postfix) with ESMTPS id AC0D543FA795
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 01:36:23 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org AC0D543FA795
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org AC0D543FA795
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.121
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798508184; cv=none;
	b=WHE8NYDIN4pfBAnsxA1PClBZQe4GxE06l8F4aZYOnhQARtJeIa+DHCsk7zd0ssY7og+HgCvYjI/90Zpxmr6dpl4K5sKiJlVeg9oK01ZyNeP1GaCnxRDAfucNh/3nlxzFNVPwR/5rPl7uDnPjE1s17pPwrHDRTAZIEijjhETgNCo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798508184; c=relaxed/simple;
	bh=a7VIOTTe0upU/nga4AARu0jzB72K07gfu0DKM0SVjDA=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=IGDRcBPOEnUTz/fawJ2WbLpNEtENtOqZKv55kRl4WR8pnx92ewBo+oANxz5kfPWnFkfzLJL+dL+ZRQO9w/9giYKClsFZPOmZ/DDP+zsn4DeBKBQmrZCpGOU+dJ0oJSIWabM/5Dg/ScvzQJXjEhXLuRiGehfmPN4AEL5XC+bS2/k=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=rnKGZK/1
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org AC0D543FA795
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=rnKGZK/1
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261229013621603.CRTV.60338.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 10:36:21 +0900
Date: Tue, 29 Dec 2026 10:36:20 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: Status of patches I proposed recently
Message-Id: <20261229103620.c6ae386811f60568f84c5ffa@nifty.ne.jp>
In-Reply-To: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
References: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798508181;
 bh=JM+9Pub+JQs56eZPN3Dhgr4qQXoJr0xiTnKPqAgBPJg=;
 h=Date:From:To:Subject:In-Reply-To;
 b=rnKGZK/1yTDqVBISzcARBLKIqOif6co3y9YlMdkbjp8VWnLslX6coLDv8UY9Oe16uVVsbf5L
 U0KYB2NuTQn8VoQoBy/PHFN9KXvcqEaGWFkZDh1uuPsokM8H+M2yMrD8za6q/0BpiGApkx4mMj
 ziqQdgNZd1xulDrI+itlWGH3Ov9zi4PGeRj9/rNLJZLRZ3zsRUs9J0dYFXc9UNPbkaASQsH2J2
 M7c/cwVFMzuQSEUmkm5qaezzQxU8zwB2XVdXjYd6SUL9aTqszHPGOH10um6r7jEhglN81a9n38
 ImLjVv1i6pGbjq32tSZF9ZRND10LPRuvMQU+TEwjkD4qDH3w==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi all,

If no objection, I'd like to apply the patches that haven't
received any feedback for over three weeks by the end of this
year. I'll take responsibility for applying these patches.

If anyone intends to review these patches, please let me know.

Under review:
[PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability  (Nov. 30)
[PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it (Dec. 6)

Waiting for review:
[PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode (Dec. 3)
[PATCH] Cygwin: pty: Stop to resume attached console to the parent process (Dec. 7)
[PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well (Dec. 7)
[PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock (Dec. 15)
[PATCH] Cygwin: pty, console: Make sure attach_mutex corresponding to CTTY (Dec. 29)

Withdrawn:
[PATCH] Cygwin: pty: Make sure attach_mutex specific to the process (Dec. 29)

* Date in () is the last action

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
