Return-Path: <SRS0=4Bcs=KJ=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qt1-x82f.google.com (mail-qt1-x82f.google.com [IPv6:2607:f8b0:4864:20::82f])
	by sourceware.org (Postfix) with ESMTPS id 96F474BA2E08
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 20:43:35 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 96F474BA2E08
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 96F474BA2E08
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::82f
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797972215; cv=none;
	b=JWWZx5w9C83YVPnwIcNAfNp+nm3Yy2upI8+QcNZ+7ZiKIqCpCXF3J00Bx72nCCeS8R/MAsN/GQEMf8oJbOcRFAjWyoHSyX5TTup53hEsSidojTt2IHYGY23//HDzkAJsCumohq5K0uFeARx5oBul1GhoBMXmX4Ua2zL+pj3Kbjk=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797972215; c=relaxed/simple;
	bh=hJAcGzK48Qd4XV5u/X2B4PCUy85UXEmVYdBKCy2gWsI=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=p+pAuQGhPcDW0pGdWjUgYq0CwhThqPb0IZokYWb6xh+cubFqrP8ZuFckQEGgenjIaKjXaD0oPTxIyGoEwN281+o6c1/gu6uHP8oNCayVGwDoDxgfyqC7lU8zQ354ZJnxcAKyot1HThKPLNYlm72Q5zBG5ljYMLKlFLwXTNSde00=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvw5BNGi
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 96F474BA2E08
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvw5BNGi
Received: by mail-qt1-x82f.google.com with SMTP id d75a77b69052e-55f19d45cf4so11045101cf.0
        for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 12:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972215; x=1798577015; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9tVpbey13UYbBPXHfkYU3r8EHoRNBySwL0vsqS4ypvs=;
        b=vvw5BNGi6B1Ike5mdSaCDekGBpUdykkyy8JaKr7VxShgG7tkfnjow8D6VCVsXX1sNC
         qQaVd8bdYEd1wqBfJ6QDSPF6tankBCVFiVpi7GycOEdXgd3cON0qj/7iyUcavWy2dRBM
         X81gM5zKPrjcznB1oh0o21BAoKio1nxeWpy8KV83QDex/YTM26U40dxngE4/5zpreSt6
         dK9kfxz7bJozorKeuNfJV9XO++Fq9ZXNJCEIFF/Y0Wd179soyuJ18a5DwBw3yMTD7bHO
         nslYUX7xdodZzCoOO1vy2idZ16qlomWn5Bkqw13BVRsWs2kK6XMsZRay0X5C4AdQ5mwj
         X/Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972215; x=1798577015;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9tVpbey13UYbBPXHfkYU3r8EHoRNBySwL0vsqS4ypvs=;
        b=qjxG2u/faKSkQfS4n6kmeEkqzjchCp+5zFEM0PEZnQpTQoaxzm++xDIaNmMsJ+Ayf2
         KEXvRNlnUn1ZyYyc03EFvXw8DipxcBFf5/Z36dF/R7kF6hoQ0a6CUlKBZ6FDzzFTn/1b
         mbM+Wxxsk6oo3IYlAMeuFjuXcCEJvjpo0K2v113WqNwjf1MYc5jm3WxjFirRJkIxe8FJ
         R1V12sjw+TswI4BK5AlxbB6u0zPO4IwUK9jrSN+VS26SX0smqoRw2SpVtm4ezv5ots1p
         aZ+5458kjbhhs+795TvL6kDZd80Pwqdxs42Uo3s9CsqtUm0twIlrJfbnCd5eD53DcLv3
         LApQ==
X-Gm-Message-State: AB4q+uExo6k3l5LPYIVIU0z9FIRPiqNXImGWiI6VnPpRC57dM9mrk6i9
	PrwiHFc305rgQeVbuiJM2kMMWNgJiB+OtR6ETLOAaild4smPOiPRGlTVW0jlCg==
X-Gm-Gg: AZFdTZfcbcP1Z4GswA4Xq2pKmAZM/D1Im4+LYG1+EKBjQtDvZF85vDgCALZtu1N+HlE
	RE9l5p7wZc+rrI8biQc5Q0LkMPzQTiCFBVYcQ1Urnok4ljdBjWA7Gb0loskZU4j1FvefvrV/AqN
	TrNgnCS15wAnjy5pHcCuWZPSR5St/TC9gSkSAgDpghl8oOHOKWGXBemiQi4zX+Wz67aSD8Shapu
	0YUseUu93EP+LTrite/udLKsiCco9VGmQ0yF7tqgSx6dzfHKsMvAnS7vZdWd4BR5z+WrqI04Ws+
	8o0IIXFdS1CdtD35tP30AkztS09vF3FQ8ysq+Wt7D+3cdtRDr7NRioRxsdGyOT9/Da+OfYOpfxF
	+4KxzgQ3T/U8IjT0cLLgXTLEJagODj+C/3H1jG1tHxaNurwMuQjtOWpYZHkbqCqy/iL/5b3MV+t
	7Tg8pD5OCjyYxXKU+mPwljy5t+y6Dn5+JYBQ9ee0WW9eq36+NYKxg7TudhRcDkdN3ChOfJqGJuR
	+UFADafwdXz/rxmPy4y76C/otrmo+jp9aDHIByC6Fj7D2GahRE95viREN19uuNxkan+62wt+J9i
	plTuqDhG2x1J1i2VNyXRaGYCRYG2/MiDR8E3BSUNs0JzkMSojD3LGVo=
X-Received: by 2002:a05:622a:3ce:b0:560:2632:c9a4 with SMTP id d75a77b69052e-5608f485740mr59515241cf.49.1797972215005;
        Tue, 22 Dec 2026 12:43:35 -0800 (PST)
Received: from [127.0.0.1] ([145.132.102.55])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm68347031cf.10.2026.12.22.12.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:43:33 -0800 (PST)
Message-Id: <pull.25.cygwin.1797972213.gitgitgadget@gmail.com>
From: "Federico Elia via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 20:43:31 +0000
Subject: [PATCH 0/2] Cygwin: exceptions: Remove the continue handler when the DLL is unloaded
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
    Federico Elia <federico.elia.majo@gmail.com>
X-Spam-Status: No, score=-4.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

dll_crt0_0() registers myfault_altstack_handler() as a vectored continue
handler and never removes it. A program that loads the DLL with
LoadLibrary() and unloads it with FreeLibrary() keeps that handler in the
process-wide list, pointing into unmapped memory. Windows calls the continue
handlers whenever an exception is resumed with EXCEPTION_CONTINUE_EXECUTION,
so the first exception that the program resumes after the unload crashes it.

The first commit keeps the handle and removes the handler in dll_entry() on
DLL_PROCESS_DETACH if the DLL is being unloaded. At process exit the handler
stays in place. The second commit adds a test. On main (81b36b7f0) it fails
without the first commit, with exit code 0xc0000005 in the child process,
and passes with it:
https://github.com/feder-cr/msys2-runtime/actions/runs/50988812625
https://github.com/feder-cr/msys2-runtime/actions/runs/50988812514

Takashi's pending series removes its own handlers at the same place in
dll_entry(), so the two changes overlap there:
https://inbox.sourceware.org/cygwin-patches/20261217134902.147-2-takashi.yano@nifty.ne.jp/
I can rebase this one once the series is in.

I offer these changes under the 2-clause BSD license.

Federico Elia (2):
  Cygwin: exceptions: Remove the continue handler when the DLL is
    unloaded
  Cygwin: testsuite: Add unload-continue

 winsup/cygwin/dcrt0.cc                        |   2 +-
 winsup/cygwin/exceptions.cc                   |  25 +++
 winsup/cygwin/init.cc                         |   9 +-
 winsup/cygwin/local_includes/exception.h      |   2 +
 winsup/testsuite/Makefile.am                  |   3 +-
 winsup/testsuite/cygrun.sh                    |   4 +
 winsup/testsuite/mingw/Makefile.am            |   6 +-
 .../testsuite/winsup.api/unload-continue.cc   | 181 ++++++++++++++++++
 8 files changed, 228 insertions(+), 4 deletions(-)
 create mode 100644 winsup/testsuite/winsup.api/unload-continue.cc


base-commit: 81b36b7f0f3a2807a49a3401a318734cb1953a5e
Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-25%2Ffeder-cr%2Funload-continue-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-25/feder-cr/unload-continue-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/25
-- 
cygwingitgadget
