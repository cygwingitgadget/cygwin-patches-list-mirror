Return-Path: <SRS0=MwKm=J7=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qv1-xf31.google.com (mail-qv1-xf31.google.com [IPv6:2607:f8b0:4864:20::f31])
	by sourceware.org (Postfix) with ESMTPS id 603E34C320F3
	for <cygwin-patches@cygwin.com>; Sat, 12 Dec 2026 02:57:59 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 603E34C320F3
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 603E34C320F3
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::f31
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797044279; cv=none;
	b=Dz4eBSIJj91xBCxyCKOp9X7tXJBITCtBFoRsUwq1g1ynqEktAp7ChWzOaj0YmCTYg/bvm7yaH8pZ7xSng62Ct1XK46z2xhxKQ6pXadWH1sg0M+gPNrbn+wlA/wQACtfkjnX8RfdQHCP+wS3sqMcV3kbAx5FoNWA7O5gxvTPuq1o=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797044279; c=relaxed/simple;
	bh=qyAvbmyB6E2PnNQ4ExO7ZPQJcXp8F8lqkND8Stei8iM=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=heQpxSksvEpr1i6j2LhGJDhl09wOwEO7DPrGRL1yL5jaYtcJgpdNB8B+bGgbIHlOr5kFTCvdhESqmih9IJBM0K9oWs0TKIyG6MjzgCHORf9GVhCsBZr2pe6ZinuperiIBDvdqif929L6ayM+hQjVwqrZ6tZ2kmQtBPXUiW05HMY=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLbGx0O9
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 603E34C320F3
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLbGx0O9
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-923b32790c6so17048986d6.3
        for <cygwin-patches@cygwin.com>; Fri, 11 Dec 2026 18:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797044279; x=1797649079; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pxoSiEBkDcL5mUo3pn5AGLvPOdpzqv2vawTzAYclgwY=;
        b=XLbGx0O9CjPcjmtKzGbTqJxa6rGUYgGSBkhecBSmb4N8xrBB3GIjO7rPdd5JuwbBry
         eItBQ2h3N+uE6CI+DwmaQquf3vUYUkEsxBsQxvxT5F3bsiQd3TYwfm8/k0cdIxoftH7J
         T6WEUyAR4ZSxFccY6XtiCnZxJcDlLEZSm/sfdmJn+PmkAF6Oj4Hg3wbyHFOl1iyVVJxg
         +csgJb5v89rsDmj0fNpuobIpB6S92PCjziuQZj+McdMrorUROKiZWn73uFJdx9zB78Wc
         Jb4lkBKfK+DDUwsFb2NVDzxVTUxeUE+NarDGuTpm1b9w9TyIvIV2NVTYLbJOq8TTauoG
         gfgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797044279; x=1797649079;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pxoSiEBkDcL5mUo3pn5AGLvPOdpzqv2vawTzAYclgwY=;
        b=ATTpPBzRcUF+DlbrbfiriDhgW2gP/4dV2MU+2F/K6jR4i0RuS06yoNfRFUDLX4gjR8
         8UY1tLKjYrAufxA3QBZGkQWohyZkgB6IsPnJpCVZjoBlmIpYFIx5yuthnjkHsyAAgLdi
         cWdOWnAj11LxtvOx8Msfv4utszpJLiY8bkOZ/yHYdFZorz3xUUT/GJKXtDpsDTA4VWSc
         FXHSrNa6xju9qXiiTL2aBa1gM7H1B7VnL7FI1HQe1Q7t9qYFIGjPES9XOSGGwIX3Actm
         b9voa8H/c5sldA7SLt7pMsfAP6hInHxm3PVON++mXe3CmjjQFr5puijjR9zx7qXQnOTe
         O8kA==
X-Gm-Message-State: AB4q+uH4fnp+WAkFI7rNc1Fl+d+AQIPxbFyJOUbVGm3CEFyCB2T6vSDJ
	zpNP6nIFcq1Dr9JlIcyoFDtUWu2LLNd2U0IWreVdealDmvsYwZGjtIxPahunp+Bz
X-Gm-Gg: AZFdTZeoMdncLtlykdv26DD+eNSPjrX4idRAMEmS+PmFkedmtYCALldX+sDcR8yXpwo
	n76VgDifkn8xe9ctl+mjywGpQqAuUt0L8D75ftFZ/mS7fcPZjk7ZgoBux2Fi8W1i5sSVyfXHNFL
	2nLNo0eySaK+jA8YTOa15mU5k8/YfS4kpkPjUIXoPdW18f/zFX+BJbIoClShvFUYnpgI4cLOj6h
	rtWVgHEXtEF8i6BbYxRJev2GXobcss4QEa++yQhYKxFVa1/PXDEd/5wk8qzYPvKiRjLK8ILLwS6
	RiPsCDf6iawPeJc64v92XNsgaxuhYxRYqX2LDkTf9CU7c7OGjRXSXtuLbHk/ajZQJ/srusK1pZF
	pfSS3cauRsGtoerdj2rX59bBmG5JaskK1KkIZB8kekNsH5WVF+QuaDfAuX6Q8hZZCt00IIEDE7v
	PjHnk+SVgb4i8JrBASPl2QTxOSXSIfnhfoRAIEhGCEqXH4h5RBfDw19xNgFbmwWXTyrvn+vshyc
	gRmBfk0ARlHAHTKTcN7twOQvmOqraTRn+d23Eh+bqhXg71RBRASTP/almCPdt9pfW/DEaJEe4mQ
	hZGDMcq/QIcj6ryrEIPIJsWjKx5j/jtK
X-Received: by 2002:ad4:5964:0:b0:921:259b:fd05 with SMTP id 6a1803df08f44-923f5cf1d6cmr10809836d6.6.1797044278654;
        Fri, 11 Dec 2026 18:57:58 -0800 (PST)
Received: from [127.0.0.1] ([48.217.28.242])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eed0d5sm35180136d6.34.2026.12.11.18.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:57:58 -0800 (PST)
Message-Id: <pull.22.cygwin.1797044277.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 02:57:55 +0000
Subject: [PATCH 0/2] Cygwin: signal: Consume a single step that is in flight at timeout
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-3.3 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Federico Elia reported that Git Bash sometimes exits without a message with
0x80000004 while the tr child in mapfile -t A < <(tr -d '\r' < file) exits
on a busy Windows Server 2025 runner:
https://github.com/git-for-windows/git/issues/6595 He developed the fix in
https://github.com/git-for-windows/msys2-runtime/pull/151 The same signal
code is in Cygwin. I replayed his two commits onto cygwin-3_6-branch.

Cygwin sets the trap flag to advance an interrupted thread by one
instruction, then waits up to 10 ms for Windows to report the step. At
timeout, the step may not have happened yet, or Windows may already be
delivering its exception. Clearing the flag covers only the first case. The
first commit keeps Windows handlers registered so the step can still be
handled, including when an earlier handler resumes the thread. The second
adds tests for both timeout cases, an earlier handler, and unloading the
DLL. This replay uses the upstream Fixes: reference and adapts the test
paths and DLL names to Cygwin.

A debugger or another handler can still consume the exception without either
Cygwin handler seeing it, leaving a signal pending. The first commit
documents that limit.

Federico offered these changes "under the 2-clause BSD license":
https://github.com/git-for-windows/msys2-runtime/pull/151#issuecomment-7633716991

Federico Elia (2):
  Cygwin: signal: Consume a single step that is in flight at timeout
  Cygwin: testsuite: Test the single-step handling in interrupt_now

 winsup/cygwin/cygtls.cc                       |   2 +
 winsup/cygwin/dcrt0.cc                        |  15 +-
 winsup/cygwin/exceptions.cc                   | 226 +++++++++++++++-
 winsup/cygwin/globals.cc                      |   2 +
 winsup/cygwin/init.cc                         |  11 +-
 winsup/cygwin/local_includes/cygtls.h         |   6 +
 winsup/cygwin/local_includes/exception.h      |   4 +
 winsup/testsuite/Makefile.am                  |   6 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 .../testsuite/winsup.api/singlestep-common.h  | 246 ++++++++++++++++++
 .../winsup.api/singlestep-inflight.c          |  84 ++++++
 .../winsup.api/singlestep-other-handler.c     |  91 +++++++
 .../testsuite/winsup.api/singlestep-timeout.c | 103 ++++++++
 .../testsuite/winsup.api/singlestep-unload.cc | 188 +++++++++++++
 15 files changed, 979 insertions(+), 15 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/singlestep-common.h
 create mode 100644 winsup/testsuite/winsup.api/singlestep-inflight.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-other-handler.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-timeout.c
 create mode 100644 winsup/testsuite/winsup.api/singlestep-unload.cc


base-commit: fd727c66d05a39664ca38ed6bde7e66e76f65c6a
Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-22%2Fdscho%2Ffix-single-step-timeout-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-22/dscho/fix-single-step-timeout-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/22
-- 
cygwingitgadget
