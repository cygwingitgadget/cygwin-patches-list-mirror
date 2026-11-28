Return-Path: <SRS0=WEyG=JR=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	by sourceware.org (Postfix) with ESMTPS id 9882A477CE6B
	for <cygwin-patches@cygwin.com>; Sat, 28 Nov 2026 16:00:50 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 9882A477CE6B
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 9882A477CE6B
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::42a
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1795881650; cv=none;
	b=ZK8A8Bgu9Hz7qoMy2krFFKAb5ieoWHHKoeGmY1NOt+W4lyGJ1iRytB4EZzGEpgg95RkzLTSi4LvFw1EUQMvR3I6tBh0/wSjBm9yUTArzqhW3sC1Sp/F+LF0BX+egk4AnaBfafpPCbj0NCjJ1F4O0/U0SAqqQ3R9qHEQHgLC6+og=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1795881650; c=relaxed/simple;
	bh=dOP78/d/TzIX8WXW4jRGQ6N0hGNlJdd+YoBK8E9kg74=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=UEjZcpDhSjib+bVFerFR0ale4NFI60thFkjCXYEFCbxTnC1kXQLf0j2Yl/wQJaNIZHYJOKSVRXnCHmYZ+TXbJ3EK6GC9Cs3HTttrKCPxT19QpgT2x4R//W410aVX8crfeDSy7+pqjz/bE6JGzAF4fA8+ZKbMMDXYtW9VLHwIrSY=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKHgIS5H
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 9882A477CE6B
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKHgIS5H
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so4422105b3a.2
        for <cygwin-patches@cygwin.com>; Sat, 28 Nov 2026 08:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795881649; x=1796486449; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yKn2YcYaDrD8X/OByeFs9lpuzf77HRjnBjrDpKrmaKg=;
        b=NKHgIS5H3G5sza3atCBOr6VeqlFQa1lEeY0tmA75VDdfjHLzRnI0y8CTc4I+PHCWah
         Nj3tGgkVMKimCnm7SJp/5PEz/D5ibJPaN180x+U/IUAwaM3O2yK6oKgD1LOdDGebxlDU
         jpemWDd85DkbWokDtJT2jSDZnJN9OLb+/vy1K/G8Op8t+o9PQyfIBFrB44ADfuBQs0AL
         n2VuVqdZhinp2ItlxLCQi5kBE68YRwTOXrYZAnijG+OcCXwgmzffIiaOdLmsol4FTVAy
         4iFHQNGvnTevdodCayWZyXVEF925HPeB7yRI5ztNo4iDa++P8bvgAOwoq0KokgtiunYo
         30JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795881649; x=1796486449;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yKn2YcYaDrD8X/OByeFs9lpuzf77HRjnBjrDpKrmaKg=;
        b=HIP4bGRx2wT5upRI7TNzY6N7XtMdXxaBkFaWx1W5e9tSfvxPHQ0DZoQ8YVGkauIz0U
         A1SK0lGL1esLpLjWU6SLXcsfSvxjdXZGixzqZ4yDX9ykEZ0ugREprhMLDOx94ZOjPrDJ
         znkCMDiubkZ/je3jskA6B2ENBo/c4QOBDuO/PoVKrrljSssMxH9j3ENpOdovoT2WsWYE
         YhgBph2lg7mKU2wN2uGhHCKsrQbxjaBRkQBsZ2Q5XEbptGDU2qvVrc0tBuMwADIu9dGl
         QM+6rslP1327Xwl857Af6dXtVdVyxPS+5TUhMMUmGYr7JyS4RUtIpBom7HiGAa2zDTIo
         wlpA==
X-Gm-Message-State: APuU4Z8/0zbw2ml6CHaB0QzTDkgFA7PE76QYUC8Sm3XXS9zA1BXatJxV
	vrJglFe+AJiRxFfentXpjvPiV89T5ocWii/vAAs18qn6QpetHt/kEN1KUDk7Nw==
X-Gm-Gg: AZFdTZfbdZU0wDaWXYZ0ibHq4b9GBepIYKyuOrhUpOGJi+Fpw4BHSa91Oaw7c5EzX49
	xRcJY4rERdB4FMvNv+bbkBWv0fy/dbxPVvPYW9+BRpotj/9Ui/THHZyBuSTEE6dttJ6ehqtBzKc
	OpaqPydzsodL+7/ER4fijsFevH/7SQFGsk1dLU05hId7vF69svlHdXjyZhm5KQ3UfwGhy8LWZhJ
	IR9sqlzK89+RszojRt2UVPEN4VCcwGGd7Qe+FC7oDLuf2ZzhsfiJrmrwwJx4c1iA9OrCOvTHSwn
	SdVRIyQRWxzyMwQtn3a2ZFfSyMN66w7IcHnLnp5exAAEzNnpqUfFQkvzgcc3kVYyk9v+aaCABK+
	HfKonl6kMS63+dUfloFlEDB/hHsWy2U6Yp/Z/4/mNJ+V2ZmsenjVXToFy6REhdfOB+a0HS13o5B
	4/VdNw5/erJtQ4x85wKslYNNIBI+4cnbeu2lgZLmOvqnkOe/4JiQqGw0PtxTA8atBq8j7Q9hFgr
	KK0QJCV4/vQwERohbhrf2BeSb45S8nhF0Ob0izKNIfYr3fTn0W1bVmFySgBh1a4RNge16tGaZg3
	28fAtqPjvl7GZmLkQWNpaVKfKbrjqJK9
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr35861461637.36.1795881649318;
        Sat, 28 Nov 2026 08:00:49 -0800 (PST)
Received: from [127.0.0.1] ([20.64.255.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm14491730b3a.15.2026.11.28.08.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:00:47 -0800 (PST)
Message-Id: <pull.20.cygwin.1795881647082.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 28 Nov 2026 16:00:47 +0000
Subject: [PATCH] Cygwin: pthread: Fix key-list compilation on the 3.6 branch
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-11.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

The destructor-performance backport makes each List node carry a previous
link as well as a next link. The 3.6 branch still uses this list to track
thread-specific data keys, but pthread_key was left without the previous
link. Instantiating the updated helpers therefore prevents thread.cc from
compiling.

Give the maintenance key type the link required by its existing list.
List_insert already initializes it before publishing a key, so no
additional constructor changes are needed.

The failing maintenance builds are recorded at:
https://github.com/cygwin/cygwin/actions/runs/45732358971

Fixes: 2dc93eb0a905 ("cygwin: pthread: Improve the performance of the
  destructor")
Assisted-by: GPT-6.1 Sol
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
    Cygwin: pthread: Fix key-list compilation on the 3.6 branch
    
    The destructor-performance backport makes each generic List node carry a
    previous link as well as a next link. The Cygwin 3.6 branch still uses
    this list for thread-specific data keys, but pthread_key lacks the
    previous link. Both maintenance CI builds
    [https://github.com/cygwin/cygwin/actions/runs/45732358971] therefore
    fail compiling thread.o.
    
    Restore the missing node link on cygwin-3_6-branch. List_insert already
    initializes it before publishing a key, so no constructor or other
    source changes are needed.

Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-20%2Fdscho%2Ffix-pthread-key-prev-3.6-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-20/dscho/fix-pthread-key-prev-3.6-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/20

 winsup/cygwin/local_includes/thread.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/winsup/cygwin/local_includes/thread.h b/winsup/cygwin/local_includes/thread.h
index dd6c02a70..7f291d1e8 100644
--- a/winsup/cygwin/local_includes/thread.h
+++ b/winsup/cygwin/local_includes/thread.h
@@ -269,6 +269,7 @@ public:
 
   /* List support calls */
   class pthread_key *next;
+  class pthread_key *prev;
 private:
   static List<pthread_key> keys;
   void _fixup_before_fork ();

base-commit: 2dc93eb0a905d557067028e3d5113c9a8fa87be4
-- 
cygwingitgadget
