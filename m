Return-Path: <SRS0=aVDB=KE=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.181])
	by sourceware.org (Postfix) with ESMTPS id A5CEA4BA2E13
	for <cygwin-patches@cygwin.com>; Thu, 17 Dec 2026 13:49:15 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A5CEA4BA2E13
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A5CEA4BA2E13
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.181
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797515356; cv=none;
	b=Lq5vPkBp1behzv8Z4hg0XJueLRuxRX2WSl0hRWaMYLejkWhdUTxS3ipLBgmid2KsQ59fWc92jjFYVQ5PSufxxJtEgKPlMoYINHFbl3g2RNOIw2+UAt+e/hXkUvmSUR8F5wRO51IMlopaR+Kb9k5Ux0/Tm0aLozIa2zCgwA74gUc=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797515356; c=relaxed/simple;
	bh=zHPVBfqqs9Tq+bJ2vIhximSgSufKZror2SlzN1LNS5A=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=GVDKavN1cI+QUFfqulh+SAlPJ3NFRdC4Zs2KelJlRB15nNCpQyjmPA8Pelf5EZzEH3nBDbHxFJk5D58sXV5QMqshTpvpD3dcKmEASFqPqxonwKV8HNgmC3euTTZ6c4feXCi8eRicEuDg290OMRiI9gCDmNfFNew6jxIAckPE6lU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Rm04+PJq
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A5CEA4BA2E13
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=Rm04+PJq
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261217134912603.KHAU.102121.HP-Z230@nifty.com>;
          Thu, 17 Dec 2026 22:49:12 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: [PATCH 0/2] Cygwin: signal: Deliver non-incyg signals from a permanent VEH on x86_64
Date: Thu, 17 Dec 2026 22:48:44 +0900
Message-ID: <20261217134902.147-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1797515352;
 bh=tZ+ys3j9f5afuT2tdD4eP58OdwDlL8ewGPjTljs4zw0=;
 h=From:To:Cc:Subject:Date;
 b=Rm04+PJqkebqBLHG8yjMKow+Yg5fzG3vS+iXY0Pn56hfomWGmG3d1pHYanVG0Tv6sUwcCG1v
 b2wNFBRM4e5rN6jdyzjUpCrCi2qfmq2uPdsHOcc/sbubLkw3xw9ja2fEH+EuABEdqAu/5Ze6pf
 xaU3ZKMmCW+oFM0+BFiBtS3lZVYcjVMojUiWv5ieb6GGaD0QNNzXdVSLAVnPUxuRbE5N51yzug
 +BHLzRP3bKrVQ7D4Ipg8mduPxPa4a32E1bAlS2/uRy3RNSw3s8HImBp2ebK0zjQGrqBotxfOeY
 6mFFpDtazQbwpgaWZN27lwMizq0SSyDe4oKtoHxTF7rO4skw==
X-Spam-Status: No, score=-4.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Takashi Yano (2):
  Cygwin: signal: Deliver non-incyg signals from a permanent VEH on
    x86_64
  Cygwin: testsuite: Test the single-step handling in interrupt_now

 winsup/cygwin/cygtls.cc                       |   2 +
 winsup/cygwin/exceptions.cc                   | 195 +++++++++++---
 winsup/cygwin/init.cc                         |  11 +-
 winsup/cygwin/local_includes/cygtls.h         |   5 +-
 winsup/cygwin/local_includes/exception.h      |   3 +
 winsup/testsuite/Makefile.am                  |   6 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 winsup/testsuite/mingw/singlestep-unload.cc   | 243 ++++++++++++++++++
 .../winsup.api/singlestep-inflight.c          | 148 +++++++++++
 .../winsup.api/singlestep-other-handler.c     | 148 +++++++++++
 .../testsuite/winsup.api/singlestep-timeout.c | 208 +++++++++++++++
 12 files changed, 933 insertions(+), 46 deletions(-)
 create mode 100644 winsup/testsuite/mingw/singlestep-unload.cc
 create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c

-- 
2.51.0

