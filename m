Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e07.mail.nifty.com (mta-snd-e07.mail.nifty.com [106.153.226.39])
	by sourceware.org (Postfix) with ESMTPS id 49D0B4163B20
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 01:23:52 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 49D0B4163B20
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 49D0B4163B20
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.226.39
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798507433; cv=none;
	b=fEt4/guje+T6DHdugmNNTbY7t89ggiHYoFM9XW2b3Y9P/Pi7EoT7pUk7HqsQ6P1PWA8bPunfDT7shtJuJrVTkDuGCXidRPGC4W1P7Es22bVymYw0h1XWiRUdhBAxEUQtAuVPqlBq/saVRRlU0IetaWnXCzcsOc4bpsRAOS/umBk=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798507433; c=relaxed/simple;
	bh=v24mGHfORJJ+0+yw/goztOQxUfnwVYqD4IpgNLEJmPQ=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=TWJ/Px6JVgbfGQQwRBrU4F64lBmy1O1PFL3+iIsIlTTxZGX6ZPz01IPESG61MR0Gki6aqvYDnZd0t3EZWUck5daLXw+wDIR+kLXAtL6sW5Y1tqRcgeYe67KjpZE0TFsOvCAcjx45VsmmPsr8+v02RmcBc50Z34NaEmS1Fs2sKN4=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fogcSg4b
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 49D0B4163B20
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=fogcSg4b
Received: from HP-Z230 by mta-snd-e07.mail.nifty.com with ESMTP
          id <20261229012349598.FHIC.17441.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 10:23:49 +0900
Date: Tue, 29 Dec 2026 10:23:48 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pty: Make sure attach_mutex specific to the
 process
Message-Id: <20261229102348.8d76b0ef3be06d5d01979893@nifty.ne.jp>
In-Reply-To: <20261215110624.1753-1-takashi.yano@nifty.ne.jp>
References: <20261215110624.1753-1-takashi.yano@nifty.ne.jp>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798507429;
 bh=9THuZzXS9M757g/MJPwRhhbAfLNwNM9qN/i2V36nYsI=;
 h=Date:From:To:Subject:In-Reply-To;
 b=fogcSg4blTTLUvBmVQEYrthZCGjYViqVx9A21HR81qTVePM1QH4AHxMXL6x4/RIABS2kY3pJ
 qcxlDGJbPQ0f/mq+pGBcHJg2H1kLMabDFJiw5YsXXzCL28Z8jdaNTIdXa6KMMT4I9Jd25ElRNq
 KaYEd6b2Gp1u7xEVNtY8E+JdlzdtoBHUCsifVCOMei4v1KB3/lDI301UO8rjvlwGtIvs8BjcvB
 9CpumTrVcb5wczwsZvHYi/nrJEJofPZh41HFCsbRUr7SpLF9NqtpYNcBSVhMzNxCuQRS7vgVXH
 1Sh/qVzkPyr4JAuXpYRnzJoxDD1TJlxRIkvCgIzsLyes6wGA==
X-Spam-Status: No, score=-5.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On Tue, 15 Dec 2026 20:06:13 +0900
Takashi Yano <takashi.yano@nifty.ne.jp> wrote:
> The attach_mutex is used to prevent the process from changing the
> console which the process is attaching, because pty code sometimes
> calls attach_console_temporarily() which changes the console that
> the process is attaching to. For this purpose, the mutex should be
> process specific. However, currently, it is a named mutex whose
> name includes the pty minor number. With this patch the attach_mutex
> is created as a unnamed mutex to reflect the correct meaning.

No, this was wrong. attach_mutex also prevents the process selected
for restoring the original console attachment from changing its own
console attachment while the current process is temporarily attached
to a different console. For this purpose, the attach_mutex should be
shared by both the current process and the selected process for
restoring.

I'd withdraw this patch, and will propose new one instead.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
