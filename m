Return-Path: <SRS0=kLDN=JU=gmail.com=elennaro@sourceware.org>
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com [IPv6:2a00:1450:4864:20::536])
	by sourceware.org (Postfix) with ESMTPS id 64BD04BA5433
	for <cygwin-patches@cygwin.com>; Tue,  1 Dec 2026 19:16:48 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 64BD04BA5433
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 64BD04BA5433
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2a00:1450:4864:20::536
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796152608; cv=none;
	b=dYEfOwh/F25gixDVECXSSQ3Ny5w5SCAHHkiCvYJZm4niZeeVYNn/WP+gOB0GQzsVji0K5VNT9NBGDM7OU7Fp3qsv066GSs2l1xeSG2jjiORYECSJpRUGfG83Nvh09weMmo9nkeCwZ7BxE5cdmAkxsVvExd7RfPh1roisrAAFa28=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796152608; c=relaxed/simple;
	bh=AuwEyN+0yLFOISi9wyaYNHXPSPMpA0rkYW17XJz4uUE=;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version; b=i2WrBcN/EHo+0gK+PkjgLCEJkHXUlQPO85SAO3miICesewGzb+N/0fZwZ2Hys3auFPtTifBJCfeA610FEZlqd3ri7k4u1BXQNWKgedCBWW4RAXmLqjqE7qf1L1jCXaHG4v4oZarkdJmUp5WFQ8qlV/l8lQL0TuCtG5npkI5Ohps=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnRlY2xF
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 64BD04BA5433
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnRlY2xF
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8124008a12.2
        for <cygwin-patches@cygwin.com>; Tue, 01 Dec 2026 11:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=cygwin.com;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Le35tO4hhKx51iKHrkDi9DfPi7onxBf+ZrA47FfHDXY=;
        b=qnRlY2xFflv2XJ3LP71L0hFYqY9S9BSJc1po822LQa2+xFoah8SvMEtEdHLoqwET9M
         LRsckeTDy6CQjuSRLYhANrZGyLupGFAioMav+TR7uHleRuYB8VPh4LyIVbBa1pKCaEo7
         Vi1oA+5eMAjWPZVhYOkTnUYAsI+viejcCce+rCtcrQUk1AfNyjNMD6cmskUu5QFdTg+Y
         qMx9RASIZ3YM1aFfaF+eNex2XQZvvsctw+x/0290FUQROXvRh5zZgmuSj6Ut6PxtBLTz
         1ERxpxAfQrZffZiNSLiYI4jVI+jyFdDgcDF42Zlanl7egqEQ4KZHy3C4jWgc6iI1tHtz
         DTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Le35tO4hhKx51iKHrkDi9DfPi7onxBf+ZrA47FfHDXY=;
        b=GxCaLjYnQgnn0mBqt2zuKAjoiZTPqllor57eiPlBLT0yMAFmtWlLtbkcKho6MWJv0K
         4DnSAk7qG0qcArxgwQGlFdzCcbKMKuW+dbcH7wtVHwMdEs/z5JPHbzrBGVMYG8PCbaZN
         BmziNrt3wNipR+RQZ9MfSwKXoQqVRgsUo58ecxUgOCAZj0xFLG8lLkF0vGtQKsRFUyUS
         G81TxnQFK5RguC6IlJJkHDj85vw6SjGTGd3gLqQ3xP6aoq3zWWBEFiGO4Q4C/dp5sbl0
         b5G6iRRkX1dIeaum4+M/jhNiJi6QQGolZbarqdPGPXHIqx4k7CDX267fKYMiWAMl05mn
         lXCA==
X-Gm-Message-State: APuU4Z+YjS8iz0g7dCxn7KFW+ResTRs1RJBXRchgwZTcyvet7F87AR/L
	jMc5rpx/uyM8N9xdECID2Gbke47YV7+XQBSuzu5ErZoBx4IVotr9Es1ZwbKcAB8h
X-Gm-Gg: AZFdTZdZ4Se9QQtBpe1JIrEwhkGiboNbuBkqEZFS2VBhRDI3xC6HBaWplFZ0mu0exFX
	2hAaFIdVsMK7jd8evjnZ9yacLZVaHk2Ezd/QIsfbc3nMX0PeMC1g3angrdSjUaKRQN0z64UX7rL
	aMIXRluU//ycG7igeGztkjdvPqdAaRHuZKtCw/8FPFxex+GwUWQhvO8BcUk7b5KjrDe1uBHlc1X
	TmeeoXT4z0riaFhwoyv3TqhyNa0oiv3TPvMAI9tnN/rYImbvMJa+BFuhCKCuwWM/SoS8Mr2c2lH
	uUm2NVKZNf0VB8PtVEbgP+u3KFdD3cPLUw4njj32yY+g0RDEGUS+aCk2eJ1OwiQA14Z2oaOr6dU
	UigafKkijLkGQezKhqKJ2XFEDyolMwlX5RjkSsPF/wBh2tyhfp1YtxQpm9NekjLzLpQLrvVgyAx
	O09NQAZZMIwdGov/mInAGhyNhIDTyg+x0oQCj5TzZ/8e0joIDEqZzeMKeYP6yCUdz4PTs3bb1zS
	WGbrQ55j9xulcWgg/aLveXnQL1MlxAXyomjFs/Ni9HSgocMl+jiyI8/TAUhVR+PHeN7k9ZPG8cU
	t13Mu/TxkFY+vZyp5nU4lZCiMnLgPKJ53w==
X-Received: by 2002:a17:907:10cb:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c513a8584a9mr2291942166b.25.1796152607088;
        Tue, 01 Dec 2026 11:16:47 -0800 (PST)
Received: from SAN-PC ([188.123.131.92])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm297351266b.32.2026.12.01.11.16.46
        for <cygwin-patches@cygwin.com>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
From: Elennaro <elennaro@gmail.com>
To: cygwin-patches@cygwin.com
Subject: [PATCH] Cygwin: /proc/registry: close root key handle in open_key
Date: Tue,  1 Dec 2026 23:14:16 +0400
Message-ID: <20261201191416.2043-1-elennaro@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.8 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

open_key() fetches the root key via fetch_hkey().  Since commit
b2ec6677eda5, fetch_hkey() returns a real handle for HKEY_CLASSES_ROOT,
HKEY_CURRENT_USER and HKEY_CURRENT_CONFIG, opened with
RegOpenUserClassesRoot(), RegOpenCurrentUser() and RegOpenKeyExW().
open_key() closes the parent key only if parentOpened is set, and that
flag is only set for subkeys, so the root handle leaks as soon as the
path has a second component.

Every stat(), open() and opendir() below these roots leaks a handle.
A tree walk below /proc/registry/HKEY_CURRENT_USER piles up about
10,000 key handles per second, and the kernel paged pool grows with
them (pool tags "Key " and "VReg") until the process exits.
HKEY_LOCAL_MACHINE and HKEY_USERS are not affected, because
fetch_hkey() returns the predefined handle for them.

Set parentOpened for the root key when it is a real handle, using the
same "handle < HKEY_CLASSES_ROOT" test as fhandler_registry::close().
Predefined handles are still never closed.

Addresses: https://cygwin.com/pipermail/cygwin/2026-October/260140.html
Fixes: b2ec6677eda5 ("Fix memory and handle leaks due to fdopendir:")
Signed-off-by: Elennaro <elennaro@gmail.com>
---
I provide this patch to the Cygwin sources under the 2-clause BSD
license.

Measured on msys2-runtime 3.6.9 (Git for Windows, Cygwin 3.6 based),
unpatched: a 20 second tree walk below
/proc/registry/HKEY_CURRENT_USER raised the process's handles on that
key from 0 to about 210,000, pool tag "Key " from 4 to 59 MB and
"VReg" from 1 to 43 MB.  All of it returns to baseline when the
process exits.  The same walk below /proc/registry/HKEY_USERS stays
flat at about 170 handles.  The original reporter says the
3.7.0-0.618 test release leaks as well.

I have not built a patched DLL; the change follows the code path
above and mirrors the existing close() logic.  Downstream report:
https://github.com/msys2/msys2-runtime/issues/369

 winsup/cygwin/fhandler/registry.cc | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/winsup/cygwin/fhandler/registry.cc b/winsup/cygwin/fhandler/registry.cc
index 26ee05f..06f9e37 100644
--- a/winsup/cygwin/fhandler/registry.cc
+++ b/winsup/cygwin/fhandler/registry.cc
@@ -1091,6 +1091,9 @@ open_key (const char *name, REGSAM access, DWORD wow64, bool isValue)
 	  if (hKey == (HKEY) INVALID_HANDLE_VALUE)
 	    return hKey;
 	  hParentKey = hKey;
+	  /* HKCR, HKCU and HKCC are real handles opened by fetch_hkey (),
+	     predefined handles must not be closed. */
+	  parentOpened = (hKey < HKEY_CLASSES_ROOT);
 	}
     }
   return hKey;
-- 
2.54.0.windows.1

