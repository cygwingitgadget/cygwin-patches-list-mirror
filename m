Return-Path: <SRS0=/4oG=JX=gmail.com=gitgitgadget@sourceware.org>
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	by sourceware.org (Postfix) with ESMTPS id E4B834BA2E0C
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 08:29:09 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org E4B834BA2E0C
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org E4B834BA2E0C
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2607:f8b0:4864:20::62f
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796372950; cv=none;
	b=UXQ+tSSjbgTlLZj9r53M63/VbydBGl5xbZBgqOViyurF8x7y/625ehU7MES0NC7Eg8fpx1NA9mXj3pbIa4NENCP+IHKj5giU6nTo3VVq83TE5fUo7/75KzfyMSkmNr720BPEUhLJKjngT3aVTXi4nW5XLpBZZp2JZ1auyChPtKs=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796372950; c=relaxed/simple;
	bh=ORwZl27vTgjsup2x52neG1oboajmtFQKvjeConz74x0=;
	h=DKIM-Signature:Message-Id:From:Date:Subject:MIME-Version:To; b=eB/Rvsk9hYQq/cPuYtNjVA+XALjiwu5bDZdOsTVQlyA38Ugp8zosL9+nnocvZrb2A8tW9O6jRis5r5XMmKfQP6GEeaimrJaAy9H4TuGVGCdrZnIO1yIQu9SOyl4nycnU/nG4gQ0TBypGckyEIdiQ4mlxn8Pw0YJ2R6cdVIRBA50=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvuzXos6
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org E4B834BA2E0C
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvuzXos6
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2e9ae391a05so5144615ad.1
        for <cygwin-patches@cygwin.com>; Fri, 04 Dec 2026 00:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372949; x=1796977749; darn=cygwin.com;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Z8alXHnLOA3/HzcpTUAPkhapmUsZ1L5CiX6EtUzQ9g=;
        b=tvuzXos6j7GLUZvlqh0Xr5YshAUqRNpgncs2OxVNqE8Ei4Pt3DvhKuERsKrkURt0vo
         yM2g5LfE/oTUaatna5/XoYwjR8VIALirDLDmlklqGUNDcIVVHoPYg0575zcKvHIenw9T
         E/m+aBsx4gobzGbeNXRZtZBTl2k9CnUTKYbAsqBd1qFLdOlR09w+qvJTXVMQVl2TYpUC
         nxwFLyypd1pSRnb8XgJFI1wS7ClI4AaO416p/B6/WgsjBq1XwUk7VDb57qmmMq73lxNB
         +5P5WFxEdOFMANJ71UHpfKnKpVyeNBg8RbrjxCWeGA01K9Irqnowqba5evPY+rx0BN+H
         cU/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372949; x=1796977749;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Z8alXHnLOA3/HzcpTUAPkhapmUsZ1L5CiX6EtUzQ9g=;
        b=d9m7IQrXQwsyUHLdo17vnypcnqE03iftSPJfKoz6i5C+sUjNLuw7cPjrcJkeYpgBYE
         P3M0Glmoe6RGeRXKu3/cQRmqC3CbR22VcD0RCXm6eoYak9hI5uY0b5DTNjLdqCucVpuz
         qlQxOS30uwApzKx6uF2967CPDvxW8cAC73QJlyL+v3W2mz7LGi88O+9J3v7ezy4n8z1N
         pSahMMn81ZIsFJLjyX8+QZWbBCmpNg2b1/BgfTzLUnGTXIlr5xllByGVhbPLyir+CCDy
         eLYuKyCOJ5rUqZIduDb6Rg27RSBUNYtg92+pwBglmCEjtR8IVGPeFwy50uF7oR3ggIcn
         7sxA==
X-Gm-Message-State: APuU4Z9IZOur6RJ9MgZjsK4lLRE3ApHgzRLljU9GWXE6RTRX9Lx8w5qP
	tr3ked+MO3Xw+3F8qs0xod+FmZIbZFc6QyiTzJs+bLig+73pKzzyLOpOM4fYsA==
X-Gm-Gg: AZFdTZdDHY3dSNJoE4Dicc0VBSE4Xc5HiFfbGh08SbxUWQcNviSii6ycLrphLoElJL7
	HGrP51K6RCrQpJkiXba/Ore9D+y9H3E/TNTWqqgAc4SM9lCqmwL6DVtSTi9AUqXU1z+4hqSPrqK
	ihT0pVkp50QSOy+VljNpnV1epxq80uJarkbf3LR3MkmjpPKP3STycTEo5kM2WhFbz1sR4vgN96y
	Lf0oSobPwz4LRt8OwEaXBNenpUU3FpJgwCUpliUOHomNdI9vdcCYILsGgtIzln+bw6pXOPCUVTf
	K/MHeV0riy5R2vHpr0fKTMwHubWLKocmE8ondN7sClE2OF8CoBA8mMapNM7DTApeyNbjXw3qsBL
	9scrYJ5Bxiu4gyxHkfdhadGSnIRDwngo5/RUlgmqyz5ltorq7L/agW1KhoukjoSeMqtgeG13GvO
	L/xBRCnMlu9rmSmJjLJ2/l93XGHcv1ASZkkPmgy1jMaByC49TAOXao/QnxzjeCwFvoUyz8Gn8a/
	auiD+hY1saHj0LxVoVKZru/yxSeqdRtFIr7k2+IpUO7Ejst+SCQ9DTxHLHkWhtvbGpMTsCSNYL/
	TIOuk4whEhksYzDW6ffte8xdXPjQfzo=
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f1ba05b81dmr8489695ad.3.1796372948194;
        Fri, 04 Dec 2026 00:29:08 -0800 (PST)
Received: from [127.0.0.1] ([13.71.232.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm7440605ad.23.2026.12.04.00.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:29:07 -0800 (PST)
Message-Id: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com>
From: "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 04 Dec 2026 08:29:06 +0000
Subject: [PATCH] Cygwin: pipes: nt_create: stop retrying after unexpected
 errors
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
To: cygwin-patches@cygwin.com
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Johannes Schindelin <johannes.schindelin@gmx.de>
X-Spam-Status: No, score=-11.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP,URI_TRY_3LD shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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

Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-21%2Fdscho%2Flet-nt_create-not-hang-v1
Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-21/dscho/let-nt_create-not-hang-v1
Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/21

 winsup/cygwin/fhandler/pipe.cc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler/pipe.cc
index 2ff5dfa2f..cbeaecb08 100644
--- a/winsup/cygwin/fhandler/pipe.cc
+++ b/winsup/cygwin/fhandler/pipe.cc
@@ -1073,7 +1073,7 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
      Retrying will probably never be necessary, but we want
      to be as robust as possible.  */
   NTSTATUS err = STATUS_SUCCESS;
-  while (!r)
+  while (!r && !err)
     {
       static volatile ULONG pipe_unique_id;
       LONG id = InterlockedIncrement ((LONG *) &pipe_unique_id);

base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
-- 
cygwingitgadget
