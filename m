Return-Path: <SRS0=tMiW=KR=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id B6D3244C4576
	for <cygwin-patches@cygwin.com>; Wed, 30 Dec 2026 20:27:33 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org B6D3244C4576
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org B6D3244C4576
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798662454; cv=none;
	b=x3fTkYBWGksfpiiy+CEVdGd2yqDx7w6Rezfuc7Oj/emER66LiXh4qmlc8GWZW/++PRKohUt/1gAlPFInd5vtbVFzVUfE8e0OQK6l1MfrOhaaw/ybxfOZxTuC834EEc60Q3SJ38k+bY1A2MypA4QUSIFT/a5iVx3parGEPHqvB+c=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798662454; c=relaxed/simple;
	bh=13GL9H8GPK+jcNmfaS7607DzFWYgZwksXgoQtJRQhjU=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=RGAevGgLkYJ9ZSfPiwibKiQmkqdERXaHMOlh7ja4OZzOXxe0bjzg34OJnvyoOmHRMN24mUqLdTnk1ZwAh5fO6nyB/gLLmd2TweK+++4mplBAVlor7JZ8ahOrtGVaTq0T+hb4Rqfhnmt0qS/kDzV9+/b/hpb2m9dq8MV2BD1iFE8=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WfRR9AGg
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org B6D3244C4576
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=WfRR9AGg
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261230202731647.IEBH.117312.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Thu, 31 Dec 2026 05:27:31 +0900
Date: Thu, 31 Dec 2026 05:27:30 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: Status of patches I proposed recently
Message-Id: <20261231052730.86140f24b20c8b5464bb58ac@nifty.ne.jp>
In-Reply-To: <612fd606-28f7-4852-8cc7-6c264233d160@maxrnd.com>
References: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
	<20261229103620.c6ae386811f60568f84c5ffa@nifty.ne.jp>
	<612fd606-28f7-4852-8cc7-6c264233d160@maxrnd.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798662451;
 bh=23aVXTt2dLCoUVX3uX4U4IyFkAuYyA1ioVO60cbCH14=;
 h=Date:From:To:Subject:In-Reply-To;
 b=WfRR9AGgIGicyRejesTe9BzWAq+M+kWzX68etuZYdviqYJkYMIcJ0maPwZ5zOgEFkeZHY4N/
 Z2WfmN9XwzoYjqWb+Qylw8bgvJiEdjIPHKE61bMgEOkTv5XMxQn6X1tv0lrnODB3jZ+5v9PEiH
 VDIs7y8RI5Kz/uIo/ZERWg6Uy5id9SPd5TR+V2bgu0XeZQV+0Glvis+CDaspE5OysBo08qE1nt
 sVCZKbjzR19zgsINgk8AIgwLvMxTdjez+/fcwrGena1/jrnfWQyWy7Jew49KAov8whSYndFV7w
 6VBZo6j8omxJBD9IHYjWydTpvoMUTxk5KgDORxf9RdyauEHQ==
X-Spam-Status: No, score=-5.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi all,

If no objection, I'll apply three more patches tonight.
I'll take responsibility for applying these patches.

Under review:
[PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability  (Nov. 30)
[PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it (Dec. 6)

Waiting for review:
[PATCH] Cygwin: pty: Stop to resume attached console to the parent process (Dec. 7)
[PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock (Dec. 15)
[PATCH] Cygwin: pty, console: Make sure attach_mutex corresponding to CTTY (Dec. 29)

Applied:
[PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode (Dec. 3)
[PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well (Dec. 7)

Withdrawn:
[PATCH] Cygwin: pty: Make sure attach_mutex specific to the process (Dec. 29)

* Date in () is the last action

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
