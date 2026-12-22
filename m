Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com [IPv6:2001:4860:4864:20::34])
	by sourceware.org (Postfix) with ESMTPS id 48D744BA2E0B
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:36 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 48D744BA2E0B
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 48D744BA2E0B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:4860:4864:20::34
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972216; cv=none;
	b=a8OPQH5PuikCGfSVldcauTRQBWwPwtzoNmug+Rwi91wOjUYBGONtCOrfb1wL11BpCdUNKSc3LqZ79K9Qjva9U8stpnBOWoJs36/QTVrKPNx9GzriYjS6Y1BqqctnA3uVZlw04IQdyt0zCFjUyczB5Kpr/yKUblRnDRpX6RbvQXk=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972216; c=relaxed/simple;
	bh=yLFPVRYu3vxwyaJ1ObqFiKJRPCw3R87o14VaYTPuz0Y=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=nIJZVTja63Dh1US7MGkY8BID53eYRRyuUjxdXxVZFYCbhmy9y/X+uUOc4GQNLTlDhugPK7uyMKxnms7QHIWx15+xVPVXdReEPv8kFfYbGkvketunM/rPFILWZwL9AAiM0Fov835CmgAsg5tv1acJbJ0ulBapn1y6RSYJZpoAVkA=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhN7r/o/
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 48D744BA2E0B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhN7r/o/
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso758610fac.2
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972215; x=1798577015; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mSswuDcgsnDLUhng0CaJzqndYjrMNyQ5l67BXsqWw4A=;
        b=EhN7r/o/6dDE2DOPcLp2dHZUDyGGW/tWHdynEJls+FvrbMn+cffk8rfI42LcxnnQ27
         UNm6V4KvkugpRNFwOJ6dftnkY4mwbF02pWmoMDzPpx3Ue57PEJdh2NbqfnFwaQcN3NcK
         aNl2GC9eyMqiiSanJM77yuImzhCRTXlxo67BtZby/XYbJPwag24kmSalqB4RxIr8+zPf
         yEoWhmJjTYiOlRWtBMmukXPi5lmUhOFxH52T4uik1PWABfOkxHu++efFVq48F2tMYr1A
         JNpgL8hwAf93yhGUb0qeNTSiYNa2c55Bp8ARVT27hRqOKPfC38Kbn+LvAjykcnQdJWkA
         JNTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972215; x=1798577015;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mSswuDcgsnDLUhng0CaJzqndYjrMNyQ5l67BXsqWw4A=;
        b=xGKLBusDuz+GPGS3DzG0LaNJ0aP1C9XcGLGTXw8f2sQsk91BJ/Q1I2QJvKVnqehKYw
         QQh216nuKKmyKz7+I5idBmkAkdT56ay9sAPLLa412h2Rc2RRRQyVEYNRY1WV7FvMPxQ5
         PorzkjlIGUoEvtM8hN7M2KBqDHKTzKw74Sdzj1uZQJs26/Us6MjsqAuyhLZ8ctHX0EEz
         YwC38k1MR8/8XrwLoTTv5T17eOT6hDgp/43H+Ne0PxdYWENG0QZbWW8V/BSrL6OjcPyM
         wIhG+KqnJWsDRCue/cKpRC8okZSnfQR0OyM07UMU+ig7HNZkMAqMRQzSnjMrSo3QFvj6
         wgUg==
X-Gm-Message-State: AB4q+uFeOMSnKe258on7HG/rHu2nBG+FgdifIc6XMPDBzWO7qrH25lDD
	YqMv9MRLX4n3hoNHDXYW7hhnAGIrBK7JkXubd2hSxeg5y4O5Dr506MjUc8phEA==
X-Gm-Gg: AZFdTZdzUHZFu1dOIhQeD6/HBn0QJ7rm4B14P0rUItiZurOvIgNjgLX8E/sD5WbzJyo
	1Cc2tIcWEXYCttO0D4K7jtfgjeuh9ej1+742EbSCIuKm0hlGDqwh5eNWb+LZ0bwHuGsSnpbp7AN
	1h0WixiQ/dAbEamLocOjEyUYoLSGg8yoqm95CBgwAljH7LkSd9XSzp80FUlZmV597ktZOJFe37e
	Lv+LAUQVbojs91AOivPM9ASudAUMi1/z3JQAR1y+Nh5+c8r8pLJ3vlCoN0gqsSyAoB3ksYLMsCF
	IcDbKSroVSEwTquaVLcKx/krZLGMZ7tvT90glkZL/jMgemmx4aWGZZBFGNqodinggIe7P5uBwDo
	ulc2hmOvXHPXxWsPkN89qEwjAW0yhOSBkyWnvhRyZNqNYhlYrz171oPs6QEaVYjvZddC56mv33/
	I6UJ19XZ0gPxepDx1g972mAtB0N/Avk+Hn8Qhl5VwzziQIpz3WSuvfJJFjt/2M099SurcI9SAiQ
	jD4ETY4nioaKJty1mAuNgTmJl/s040hwMjygsdh3ePV4IoEgl9PQeuRRBlNB1l0967U1IANvqm9
	N5FnjtmiY6IK/EKpm+xvdO1I3TFtSbUCs6NDLjodvNfbbg04rbWRbw==
X-Received: by 2002:a05:6870:9e4a:b0:514:ed1c:2884 with SMTP id 586e51a60fabf-51a76637b2bmr2793859fac.12.1797972214802;
        Tue, 22 Dec 2026 12:43:34 -0800 (PST)
Received: from [127.0.0.1] ([130.131.202.5])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm9899477fac.9.2026.12.22.12.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:34 -0800 (PST)
Message-Id: <pull.24.cygwin.1797972212.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:30 +0000
Subject: [PATCH 0/2] Cygwin: cygthread: Start detached threads at once if loaded dynamically
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-3.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

In a program that loads the DLL with LoadLibrary() and calls
cygwin_dll_init(), the signal thread is not started until the loading thread
waits alertably. Until then kill(), raise() and sigpending() block.

sigproc_init() starts wait_sig with the cygthread constructor for detached
threads. That constructor queues async_create as an APC on the calling
thread. At process start the loader drains the queued APCs before the entry
point. After LoadLibrary() nothing does.

I ran into this while writing a test that loads the DLL dynamically. The
test mingw/singlestep-unload in Takashi's pending series works around it
with an alertable wait:
https://inbox.sourceware.org/cygwin-patches/20261217134902.147-3-takashi.yano@nifty.ne.jp/

The first commit creates the thread at once if the DLL was loaded
dynamically. Nothing changes for a normal process. The second commit adds a
test. On main (81b36b7f0) it fails without the first commit and passes with
it: https://github.com/feder-cr/msys2-runtime/actions/runs/50941244477
https://github.com/feder-cr/msys2-runtime/actions/runs/50941245772

I offer these changes under the 2-clause BSD license.

Federico Elia (2):
  Cygwin: cygthread: Start detached threads at once if loaded
    dynamically
  Cygwin: testsuite: Test the signal thread when loaded dynamically

 winsup/cygwin/cygthread.cc                    |  14 ++
 winsup/cygwin/local_includes/cygthread.h      |   5 +-
 winsup/testsuite/Makefile.am                  |   3 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 winsup/testsuite/winsup.api/dynload-signal.cc | 139 ++++++++++++++++++
 6 files changed, 167 insertions(+), 4 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/dynload-signal.cc


base-commit: 81b36b7f0f3a2807a49a3401a318734cb1953a5e
Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-24%2Ffeder-cr%2Fdynload-sigthread-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-24/feder-cr/dynload-sigthread-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/24
-- 
cygwingitgadget
