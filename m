Return-Path: <SRS0=TXAR=KC=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e09.mail.nifty.com (mta-snd-e09.mail.nifty.com [106.153.226.41])
	by sourceware.org (Postfix) with ESMTPS id D5E824B746A9
	for <cygwin-patches@cygwin.com>; Tue, 15 Dec 2026 11:39:46 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org D5E824B746A9
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org D5E824B746A9
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.41
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797334787; cv=none;
	b=l7bfJXeApEupQjYO2hgbBIS3GJvA0ZSuoBRfUOEq6I/bSx9isdRDj/1qjpHbYbEKX2MUCPeZl9a9uiBcaFuhjT+kLm1neBv8QShStbIsA8hsul647U8muM0w1Mjf6FxZFcT2vnHxAh8kAAfTwRY2MhSdeVsIiMiCw/GjB8VogkA=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797334787; c=relaxed/simple;
	bh=fnkaUIjNfzEi0gbyfbZ0OTB2de9qPfawhlNvHLv5GE8=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=m4SJa05+HOCiOU+Kw4PnFVUcn2oZ8GXybN9moXvVzuhNfZAOAeNjBR0eUFA6Kv+pqxbrpY59XEhWQUHBN6B2wutzcln3tXrlgQolm9Nxn4iqZum9WrUZa/UMHaiOTNM/Pi5ZvFSb0jJib41qGjVg2Lj1NsTwT32GjAOmMqib6SY=
ARC-Authentication-Results: i=1; sourceware.org
Received: from HP-Z230 by mta-snd-e09.mail.nifty.com with ESMTP
          id <20261215113944825.FBUL.60338.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Tue, 15 Dec 2026 20:39:44 +0900
Date: Tue, 15 Dec 2026 20:39:44 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Status of patches I proposed recently
Message-Id: <20261215203944.81668fde242a8bf7ebada2b8@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797334784;
 bh=BSuXdtomE6ffB2E+/ibSlo7xMGmqgiqAJ19A1jodDp4=;
 h=Date:From:To:Subject;
 b=DRHDEHv1wdG9sx15AqxdqeOYasqgzEMUn0Y7d5rZ+BK79kvUTO8MbVIqnawtLWFwx6EjOzZ7
 jELLGLpFrQg2XiOP5bH8tDHqvDWl535fOsgmGukBKdmioU/00rjIeuGdbiuNQiH4nRoXqmtrDk
 O0Xk5NcLFXkSS2gr1vV9znSperQsjLZZmn66SesxNlttSqwDIqRfaVFglEPPq1eEoaOVZs8tXf
 QF5U360iu7frSgKjUf9AgwxuxBeHZxWmW0mS7Ve2/IDkUu5FeHf9dG8QpLtNr8pLMVr72mty0i
 VWfer4evpk/a7oBFVTD996ZeqvaqINRqjwpwUd9daJ7sCCQw==
X-Spam-Status: No, score=-4.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>


Under review:
[PATCH v2] Cygwin: pty: Do not use terminfo to determine the terminal capability  (Nov. 30)
[PATCH v8] Cygwin: pty: Handle win32 input mode rather than omitting it (Dec. 6)

Waiting for review:
[PATCH v2] Cygwin: console: Fix keytable for xterm compatible mode (Dec. 3)
[PATCH] Cygwin: pty: Stop to resume attached console to the parent process (Dec. 7)
[PATCH] Cygwin: termios: Send Ctrl-C event to cygwin debuggee as well (Dec. 7)
[PATCH] Cygwin: pty: Use mutex_timeout for pipe_sw_mutex to avoid gdb deadlock (Dec. 15)
[PATCH] Cygwin: pty: Make sure attach_mutex specific to the process (Dec. 15)

* Date in () is the last action

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
