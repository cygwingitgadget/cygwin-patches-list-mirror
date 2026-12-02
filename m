Return-Path: <SRS0=NqHE=JV=gmail.com=elennaro@sourceware.org>
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com [IPv6:2a00:1450:4864:20::529])
	by sourceware.org (Postfix) with ESMTPS id 82F844B99F61
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 10:12:34 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 82F844B99F61
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 82F844B99F61
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2a00:1450:4864:20::529
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796206354; cv=none;
	b=Ggsq47qL4+NXKVx+fy09Ys13lzwOEdR4JqOIEy36uLoiUS0SlFINZ+LzzYOKZu1WnllQxsjkoNxRUZM6OxiD+kD5RV4Cz6N6wn4VA/IRfuVUUWPoWdT4ND7ObQhg1RQBzokvybSFRWL5LuyE6OV0nBv/FuzoHPDxgJs1nyvcufc=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796206354; c=relaxed/simple;
	bh=AuwEyN+0yLFOISi9wyaYNHXPSPMpA0rkYW17XJz4uUE=;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version; b=mPgdQ0ddM10H4R83m3N2kXpIw6hmSPOKR50lvJ9ETbc9015AlPiSx3fipnZbWmLzQLixV0ss15XiN/mHSNWojdEQQDUoX6aJLtDykPy30SaxRTVhaH+of3WvaMsKPRLSgTLB00gq2/LxipqlGWPDo3XSAaAZnjNzWqfU2z9aChI=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oe17jZw3
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 82F844B99F61
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oe17jZw3
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so9288378a12.1
        for <cygwin-patches@cygwin.com>; Wed, 02 Dec 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206353; x=1796811153; darn=cygwin.com;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Le35tO4hhKx51iKHrkDi9DfPi7onxBf+ZrA47FfHDXY=;
        b=oe17jZw3QhlCTsLwWSewCujJw0Q8399Z0lHdScRWpksD9iLQgQnHaqUnjlTaV0K1DS
         DpUZhsbPssJ4s2GJFve6K1kGfpM0MTbUM0h+tPAkCwoDc6dca54HTFhp6OwihEbDE5sk
         zWUVGebl6PS+kZyda1pVCdx+AKF6OBGfb21pV0Xlg76oJ1XnwVQgeM5Ohnzn4HqHuxdl
         xKqYp2LWnn/0ycdwX4zSIZjr0/gkSBf3XbRT+4eiv1CJZ8cx3XBucm8Mk5MkJIL0tOsN
         XVDJAoVYon5Eir3nyHWiHKeyCQQtVHY9FiJttqEEZYEIZbWp1512lqNuGOeO34X+5iy9
         REEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206353; x=1796811153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Le35tO4hhKx51iKHrkDi9DfPi7onxBf+ZrA47FfHDXY=;
        b=1/S03Wxmyq7SIMYoSTTTMjOqzjb2sF4ZDd/O9P3DjKXskKX+auhWUO2+oIc5CF6p/M
         x7NK70tbWGia8mOPuFQqVDFoHixBClSo6EiMFYnLTf7V/CNqb9Qs/h0zAyx8RGAoxH+o
         9/hqaYzKbVHxLY9mzPQ5L/1HZhwj6PA6cWufQhqWOpZiFcpM4Il8b8ZBNdxgofqzgzod
         PKLa49M3Od71ClIK1XS7v92jmvMBokDXLfxf0I3bmk5IAiv9IuHFwHWCOcUoelpmpbnk
         kA6ixKXzB0bsba/2112pDO0ELNLZEXLLNSjUIMx4Wu1POnF6G9AYFumetnX+2Nwi97oa
         BRMg==
X-Gm-Message-State: APuU4Z/vCNwAo47KG9H8yswaPkYH3ytSPH7Gr8FJklsn6lEKqZHWcFQI
	rBiNcUf/HKa4XjXl2TAf1WHbA6mqA7kAAHYYC2FHXlOQsEpr4I7aT99rr1JUyWgA
X-Gm-Gg: AZFdTZfcPpak2mY9UKxqq5MOBh3x0QZ69topn4nMOrOBae9TIVG8dB+CediowaTIasZ
	4KRP77DgDbJoTOHkxWMYtFg7glS+C9mmC+uiLz8w1sMDHrbGokJrnTUuZlsyRKQO7YbzsWPNxEd
	xAzB1Al9HyVujkVEZt1sOb+J0K7SKNCPBaFdJB38z1Mk9Mato2Vp5Xz5N+c3dL9od3qr82CAAFm
	bY6acDKsytZPs5UkS7QqvGoxqek4PRrKpK/vDmCrkPhQJ0dJyDk2lPwEDInqq9v7QSG8M6/GdSy
	juadD46P1iHJSsyEmb+W9id8QVVvLrgk9sKf2L4etxQk2uho1VyOejZ8vhCJVRyAW3Ao/wMrvea
	MI2TjfFS6ip70GEN7FKMukeLN4k+Mmn/tt5rt84YD9E3JKI7/aAcaLqQersbSpicUN+TOr5yCdr
	ZzavFUbHueEqASRfjCpcI1RHL2IhC8+56uTnmQbx3ijNIgNEE+VEQaXHFlUzddoybLRGrpSlBtP
	U8bq3ZafvNvj1eFdG9djjTXVwjnrDyyNdBim3DdkkKr7+vV4IokQATIhlB0E71w1/OYZ6JSzAJc
	0zjaP1RGVvU1X6JAmdEZMifrzdFP0VqJsQ==
X-Received: by 2002:aa7:d7ca:0:b0:6bb:1f67:1788 with SMTP id 4fb4d7f45d1cf-6bb1f671d6fmr13784382a12.24.1796206352724;
        Wed, 02 Dec 2026 02:12:32 -0800 (PST)
Received: from SAN-PC ([188.123.131.92])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710601esm16036887a12.27.2026.12.02.02.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:12:32 -0800 (PST)
From: Elennaro <elennaro@gmail.com>
To: cygwin-patches@cygwin.com
Cc: Elennaro <elennaro@gmail.com>
Subject: [PATCH] Cygwin: /proc/registry: close root key handle in open_key
Date: Wed,  2 Dec 2026 12:35:27 +0400
Message-ID: <20261202083527.1876-1-elennaro@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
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

