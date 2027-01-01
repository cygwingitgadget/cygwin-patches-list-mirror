Return-Path: <SRS0=lUaF=KT=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w10.mail.nifty.com (mta-snd-w10.mail.nifty.com [IPv6:2001:268:fa30:831:6a:99:e3:2a])
	by sourceware.org (Postfix) with ESMTPS id 7663F46B8473
	for <cygwin-patches@cygwin.com>; Fri,  1 Jan 2027 07:29:36 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 7663F46B8473
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 7663F46B8473
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa30:831:6a:99:e3:2a
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798788577; cv=none;
	b=FwisLo1WNikDBnHmvi+IT7wngQTxyBpDm34jZiKG1XqRJhvfGFLbS3C5r94HGhKgHak3NWCzyvg/kTOrFcMzfNUgjaWooNL7XtnUDVm6gUP205s79MJ6+D+f+Ncdb25HeK3fBFAa4L0WKXRAzsnmVY0zOWOTF0zy/uA4eMumU/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798788577; c=relaxed/simple;
	bh=0a4bWU1blLmg2cP8ly5RWpZSqvAXDnZzvDYK9I17tF4=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=qecN6R4vLjwXH9EA2Wy2Myc5I/Ng+KWk/vokFn2ygo6uzT9PZH2b3r1Axg1KOq7aEXz9zfyp3tPB1YPJylB2q9/Rlczje1d9IubeEgelz1muWs8u37yNUrODj9sx6D+Cal2gWKv93qd/UkflAfM8Tke72eDatj1JbCJAYhMVtws=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fGasE6cJ
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 7663F46B8473
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fGasE6cJ
Received: from HP-Z230 by mta-snd-w10.mail.nifty.com with ESMTP
          id <20270101072933686.VEWB.44671.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Fri, 1 Jan 2027 16:29:33 +0900
Date: Fri, 1 Jan 2027 16:29:31 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: Status of patches I proposed recently
Message-Id: <20270101162931.9b1ea9a3004a266e23ae1737@nifty.ne.jp>
In-Reply-To: <20261231052730.86140f24b20c8b5464bb58ac@nifty.ne.jp>
References: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
	<20261229103620.c6ae386811f60568f84c5ffa@nifty.ne.jp>
	<612fd606-28f7-4852-8cc7-6c264233d160@maxrnd.com>
	<20261231052730.86140f24b20c8b5464bb58ac@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798788573;
 bh=2nvOLO4YE1XQk0S092qCaPXwFFeqceitwyTHOxK1A/8=;
 h=Date:From:To:Subject:In-Reply-To;
 b=fGasE6cJXuid+jfBTmek1CSUSelbIHOGMVkwjPC12bE3w00vCPdk/zr5l6ANEwccSCHo7aXn
 w1g+/XZf6ZGFAX9tugKkcd0KaubX++8FDs0skSkQG2FwzexVFPDHfDrq5eNJ/J/32OHib8ZdBd
 gzk8toABWgCWdUqjhVUFa83zZq5x0qABA38AndWqsXhax14qgAUJUYUzwOjBnqSGDxtv4vuqbG
 Oe+1Oyh3tZN+Dks3bb5/2eS/qUEgGu3QKNg36rBdRRgl9AvlXh1qVfmjZw7Lf9cnMB78TbtW4/
 ms93Hmzrh3A1yaZo5zr5ZUI/5f9AV3ovC/1vMGzI3corj+AA==
X-Spam-Status: No, score=-4.8 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi all,

As announced, I've applied the three patches.
As for the win32 input mode patch, I've pushed it only to the
master branch, considering the relatively extensive changes
and the fact that the review is not yet complete. 

I'll apply the pipe_sw_mutex patch if no objections by Jan. 6.

Under review:
(none)

Waiting for review:
[PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock (Dec. 15)
[PATCH] Cygwin: pty, console: Make sure attach_mutex corresponding to CTTY (Dec. 29)

Applied:
[PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode (Dec. 3)
[PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well (Dec. 7)
[PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability  (Nov. 30)
[PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it (Dec. 6)
[PATCH] Cygwin: pty: Stop to resume attached console to the parent process (Dec. 7)

Withdrawn:
[PATCH] Cygwin: pty: Make sure attach_mutex specific to the process (Dec. 29)

* Date in () is the last action

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
