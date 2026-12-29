Return-Path: <SRS0=51/7=KQ=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-w05.mail.nifty.com (mta-snd-w05.mail.nifty.com [106.153.227.37])
	by sourceware.org (Postfix) with ESMTPS id AD88D4407E0A
	for <cygwin-patches@cygwin.com>; Tue, 29 Dec 2026 07:00:07 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org AD88D4407E0A
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org AD88D4407E0A
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.37
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1798527610; cv=none;
	b=gdC96w+sSt3utwKonirct7NTPf4tNgf60uuH84B4W/iuTDgHqKJX4fxG3+2IbQxTR2pWRKHekeqv98WVPcr3q/WV6Z8aLixXD8rjdYaTcFcIqtemejM667hffxWfLD58io8FjUpUFvc7fym8fWzKwCTt9EcXs0fJMyxVe5ZSS0U=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798527610; c=relaxed/simple;
	bh=eAQueRmDMrgCrCUDslECdi/66N8uRnvRw4yaLue2w2Y=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=Y/fuyCGP6yxmMCPymbyJpINjwWcQlFDYlVwulqZheek6zO4Ti8SG6GX4vRgeQHLu5FwxeTxS/jPfNqjFuUV3y0CVK5WeC6/nAiHjqEM47qN8/Dd9cT3VjRq6etyL+DLkMjyAPIcDOCQ+8T9tdYiX3WHpFmJyKh6+s3Igau7GPYk=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Ex3QYB96
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org AD88D4407E0A
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Ex3QYB96
Received: from HP-Z230 by mta-snd-w05.mail.nifty.com with ESMTP
          id <20261229070005183.JCFQ.117312.HP-Z230@nifty.com>;
          Tue, 29 Dec 2026 16:00:05 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH v2 0/9] Several signal fixes and corresponding testsuite
Date: Tue, 29 Dec 2026 15:50:46 +0900
Message-ID: <20261229065956.36173-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1798527605;
 bh=ZhA6hcfKLG+2ko0/3HMSBaXO5v6Uj1DjCjKZubKHxPU=;
 h=From:To:Cc:Subject:Date;
 b=Ex3QYB96+eRI9i7l86LLviPxtZfD+wqViDQBkNtDhGhBwQQGMXAV7hLqOdANPZG/rpPVsChT
 z5O2iTTriJbkup9uDbRcaFg5LBRHOHOE/pTzVnGgSTgKNjSLGCdkJ1vOkdU1lqAAGL1co9iR/j
 7HDWIjBno1X8k/bvcTbh92mWKATQ0MH0/lOri8wKzP569oXMw5XCIrGSuzYUUY4EpGGJxCWlK/
 /CksxOQZyxnt4ZNkWHgRZwLzM4hRjPeacx7UeFPuxcCufyFhN0rT7+tx7zGyrXP/HTD3JBum7A
 I5mPLHS/iEVpCCeFXqKkHpakuMES9w/VXEMyhQ4dPGJLUwgw==
X-Spam-Status: No, score=-4.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Federico Elia (6):
  Cygwin: signal: Ignore exceptions raised while our step is dispatched
  Cygwin: signal: Run the signal handler after the exception dispatch
  Cygwin: cygthread: Start detached threads at once if loaded
    dynamically
  Cygwin: exceptions: Remove the continue handler when the DLL is
    unloaded
  Cygwin: testsuite: Test the signal thread when loaded dynamically
  Cygwin: testsuite: Add unload-continue

Takashi Yano (3):
  Cygwin: signal: Keep incyg set while restoring the signal mask
  Cygwin: signal: Deliver non-incyg signals from a permanent VEH on
    x86_64
  Cygwin: testsuite: Test the single-step handling in interrupt_now

v2: Merge additional patches from Federico

 winsup/cygwin/cygthread.cc                    |  14 +
 winsup/cygwin/cygtls.cc                       |   2 +
 winsup/cygwin/dcrt0.cc                        |   2 +-
 winsup/cygwin/exceptions.cc                   | 253 +++++++++++++++---
 winsup/cygwin/init.cc                         |  14 +-
 winsup/cygwin/local_includes/cygthread.h      |   5 +-
 winsup/cygwin/local_includes/cygtls.h         |   7 +-
 winsup/cygwin/local_includes/exception.h      |   5 +
 winsup/testsuite/Makefile.am                  |  11 +-
 winsup/testsuite/cygrun.sh                    |  12 +
 winsup/testsuite/mingw/Makefile.am            |  14 +-
 winsup/testsuite/mingw/dynload-signal.cc      | 139 ++++++++++
 winsup/testsuite/mingw/singlestep-unload.cc   | 237 ++++++++++++++++
 winsup/testsuite/mingw/unload-continue.cc     | 181 +++++++++++++
 .../winsup.api/signal-fork-handler.c          | 121 +++++++++
 .../testsuite/winsup.api/singlestep-fault.c   | 139 ++++++++++
 .../winsup.api/singlestep-inflight.c          | 148 ++++++++++
 .../winsup.api/singlestep-nested-handler.c    | 156 +++++++++++
 .../winsup.api/singlestep-other-handler.c     | 148 ++++++++++
 .../testsuite/winsup.api/singlestep-timeout.c | 208 ++++++++++++++
 20 files changed, 1766 insertions(+), 50 deletions(-)
 create mode 100644 winsup/testsuite/mingw/dynload-signal.cc
 create mode 100644 winsup/testsuite/mingw/singlestep-unload.cc
 create mode 100644 winsup/testsuite/mingw/unload-continue.cc
 create mode 100644 winsup/testsuite/winsup.api/signal-fork-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-fault.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-nested-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c

-- 
2.51.0

