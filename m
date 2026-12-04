Return-Path: <SRS0=/4oG=JX=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-qt1-x82e.google.com (mail-qt1-x82e.google.com [IPv6:2607:f8b0:4864:20::82e])
	by sourceware.org (Postfix) with ESMTPS id DE7274BA79A0
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 15:48:48 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org DE7274BA79A0
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org DE7274BA79A0
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::82e
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796399329; cv=none;
	b=XFKBYGLbb5UFxE0ZS+rHo7FAYyUfc68Ie/PmK5H05epSSgXW74akrBY9HKxRHBOv9Ug7Yx2AUktTOCqt8w95bCZWue+7AIXIDhr0tYwjzxJ9klCNxfe3D2PXlU6aWnJMgXAlyRzJlPDHoln0YnpqzO0bX74+wbpcwELNi6Rhbtw=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796399329; c=relaxed/simple;
	bh=EQzvi1kS95/t14Fuhot5sH6V6Kba+kkWbJsvxnR3mmQ=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=ojSXnvTMp/YnksmhDRvdsmgNM+/4xOyFwzHoMCUGgUxpc4QAh5wsEd8KAwpQdMUycJkAk+S/Gl6/TAssNJwfIyF5wQyo9XbBgGqWZSdd0H9DFN+EnQlspoFWq1bRBf4NkXnsADO/F04tUXReQA5k2vGnZQrxDGSdktkdwYrnVCU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0YyBIPE
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org DE7274BA79A0
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0YyBIPE
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-53664b4860bso11113301cf.1
        for <cygwin-patches@cygwin.com>; Fri, 04 Dec 2026 07:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399328; x=1797004128; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FfHygDQfPKd2wVJnkUf5XpYb97PxtqFH8qr3BZf2kyA=;
        b=e0YyBIPEEbW0JIl/ChZQ9ppMlGUn2mK0aAecBUqK9/aiiq1aYlYFm6tlLja4KNxeuC
         5IaYDVSy1N8xpfT7MgQClbEn6+th6sYYU9mlVhOIyyMeW5VzkVtSletvkKDhOP4F5a5a
         5MbFrteAImOCZhTmJyNnpQZRlhfKAVzSeoIJGXXFNgqv81SBjavW/S3D8aU6Tqni0ZfI
         6ozGFzgvAsvrDfJUgdTu19Ji/aQDw7XgIDnvxx0vRXvsB277Gxd7XxbvMtuFm1wUiPoo
         OylCmEPbHfzLRVltjIooAFude7RO//Pa0BDcb03cxhZFrLSfn2ifGD1hv6zexQRA44wr
         8c/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399328; x=1797004128;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfHygDQfPKd2wVJnkUf5XpYb97PxtqFH8qr3BZf2kyA=;
        b=givKj7G2UZvPj9N//DARvb5mfR9RIOUvAlTn7pm7JdbOPuZKVtOzdbFcOA99UFr9gC
         kFOHr/sYUe4N08ViaSYxgzCWfd5fyxFQgkXsqLuKUvLf/1vXQ+GUIG/wELnczfoTt8hl
         L/NN5czYn1Y8X6+7I+EjFFWLqGkc0HiFuFSy0B+JcGhOHsPHljYwZm7xn4cFtYaz2EsY
         nCly3ACSqxjfXBqH3VIKZZM+LtvavXMoCcZIlvOtpVOyiF/pGitUrHYfidyqoFMEkEsh
         9DyN9dly7b1f/wFpT7nHWRI/f2UipP39cyVzZ1TY3UBPf0+jmwiPo6/Be+/75mJh+XpK
         DGuA==
X-Gm-Message-State: APuU4Z8qu6p68CJim8k3r2NHYIWLPcBGkZfcnSI5s+icH4kgNUKVw3Lh
	XCl2qR3qvcEuMU1GK5WaYlmzJo+rCCntpicoUvuEJt+B3O86rcPGqE/EtR4L7w==
X-Gm-Gg: AZFdTZflWaRTxcqcA0Ls4VLN4L3tsEqLvxPc9tQEr+PwoSiwav61O1Yxk15UtxAgkDh
	fcuKKRt0ir1uEgVafNncp/Og5czccPaS9iho2gddiRgvqaRNAkxlqeUWSFIyIPCuwryqzhKLV8U
	+qC3DrLHY01Pa6m2PPX+RsMNE0absJFi8QBg15WrDcQJbQHdkmunvUI4Ao0J/pA8KcZjuW1XDaG
	kCN0/SZooYU2CP/jTzm8DYoG3hnsqe3o2I+j22j9x0R3bHoykKxS79scokmFfHlBxk0Ime3aNLl
	20qTNubgBK0osavOJyd+OjQ5c/jVeOU/KMhfwzzvyrhHrdITjPIQbYhkwGGCgonkPmIVFtMM6cm
	9KtFJvSYliIniKtXyivamM+6Lmkqz+U2JQU+g/f7uPF903zeS9EpLguNoeKXo8/okc9Pjw2hiIn
	XTFvKwZuvt3sWmrJHSsQxCPKgSNDCvlfscA1wTRgRALQVZFd2yuMLsQxGizpx8uDNMV/oLaqXSB
	2y9lhdGuCBVJsbSct0heADuWA7TWCwb9IYM8cj+LVuwbJpkCAnIE2jn5h5itM7GyZFjBjnf9+W3
	bkY2/57a6R06VWKb7nwJIvzWY6qsIh8=
X-Received: by 2002:a05:622a:5e1b:b0:535:f20:c828 with SMTP id d75a77b69052e-55e389565e0mr39252881cf.24.1796399327652;
        Fri, 04 Dec 2026 07:48:47 -0800 (PST)
Received: from [127.0.0.1] ([48.217.36.54])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e359d0b28sm23866241cf.0.2026.12.04.07.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:48:47 -0800 (PST)
Message-Id: <pull.21.v2.cygwin.1796399326763.gitgitgadget@gmail.com>
In-Reply-To: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 15:48:46 +0000
Subject: [PATCH v2] Cygwin: pipes: nt_create: stop retrying after unexpected
 errors
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-11.5 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

From: Johannes Schindelin <johannes.schindelin@gmx.de>

The `nt_create()` function keeps calling `NtCreateNamedPipeFile()` with
a fresh pipe name as long as the read handle is NULL, so a name
collision does not make `pipe(2)` fail. Any other unexpected status is
supposed to end the attempt: the status is recorded and the read handle
is reset.

Before 82643bd18e (Cygwin: pipes: nt_create: set read handle to NULL in
error case, 2021-09-03), after that reset, the read handle was
`INVALID_HANDLE_VALUE`, which ended the loop. That commit changed it to
`NULL` so that callers would not get `INVALID_HANDLE_VALUE` back. But
`NULL` is exactly the loop's retry condition. As a result, `pipe(2)`
never fails with an `errno` on such errors. It spins forever trying new
pipe names instead.

Stop looping once an error has been recorded. That way, the error is
returned as intended and the read handle stays NULL.

Fixes: 82643bd18e20 ("Cygwin: pipes: nt_create: set read handle to NULL in error case")
Assisted-by: Claude Opus 5.5
Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
---
    Cygwin: pipes: nt_create: stop retrying after unexpected errors
    
    While working with Safet on supporting running inside MXC containers
    [https://learn.microsoft.com/en-us/windows/apps/develop/mxc/] (yes, I
    know, the "C" in MXC already stands for "containers", but... I want to
    be clear which MXC [https://en.wikipedia.org/wiki/MXC] I am talking
    about), I noticed this bug. It is a straight-up fix for a bug introduced
    in 2021, unrelated to AppContainers and MXC, so here it is as a separate
    contribution.
    
    Just to be clear, this patch is based off of cygwin-3_6-branch, but it
    also applies cleanly to main.
    
    Changes since v1:
    
     * Made it more readable, as suggested by Takashi, by moving the
       condition and early exit into the loop.

Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-21%2Fdscho%2Flet-nt_create-not-hang-v2
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-21/dscho/let-nt_create-not-hang-v2
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/21

Range-diff vs v1:

 1:  91ed4d9f4 ! 1:  b8e736c35 Cygwin: pipes: nt_create: stop retrying after unexpected errors
     @@ Commit message
      
       ## winsup/cygwin/fhandler/pipe.cc ##
      @@ winsup/cygwin/fhandler/pipe.cc: nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
     -      Retrying will probably never be necessary, but we want
     -      to be as robust as possible.  */
         NTSTATUS err = STATUS_SUCCESS;
     --  while (!r)
     -+  while (!r && !err)
     +   while (!r)
           {
     ++      if (!NT_SUCCESS (err)) {
     ++        {
     ++	  r = NULL;
     ++	  return err;
     ++	}
     ++
             static volatile ULONG pipe_unique_id;
             LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
     +       __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);


 winsup/cygwin/fhandler/pipe.cc | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
index 2ff5dfa2f..96928c109 100644
--- a/winsup/cygwin/fhandler/pipe.cc
+++ b/winsup/cygwin/fhandler/pipe.cc
@@ -1075,6 +1075,12 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
   NTSTATUS err = STATUS_SUCCESS;
   while (!r)
     {
+      if (!NT_SUCCESS (err)) {
+        {
+	  r = NULL;
+	  return err;
+	}
+
       static volatile ULONG pipe_unique_id;
       LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);
       __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);

base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
-- 
cygwingitgadget
