Return-Path: <SRS0=NqHE=JV=gmail.com=elennaro@sourceware.org>
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com [IPv6:2a00:1450:4864:20::532])
	by sourceware.org (Postfix) with ESMTPS id 87BCA4B99F64
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 13:50:23 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 87BCA4B99F64
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 87BCA4B99F64
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2a00:1450:4864:20::532
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796219423; cv=none;
	b=I0NAGMgqBAu9FK0Wih+L0lgNwtjUJBMWsJfuvgeTWfZrNgcyQOXEoW3k4Jco5NPsz9D4NfX7m6CYGF2fBxSWyzRbAECmi5v03s0i5KyGgaL+nwRau9ENo2+dGrT207/+EIGPcq9p2dpGSk1KYcUwUSHIBGdqgEG2ap4DmqQ2auI=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796219423; c=relaxed/simple;
	bh=FR7vx/QD1bddUq6/5TUeZI+ZKWX6pWte91ndVFvHYBA=;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version; b=GFbD1fibj/XjAgHVgki6spBJPphT5WQH7zGV+twHzTsqCDCX6PIqEo0vRd38WyRbsNoJeNsLkc57zJ+5pm0u3uEHeQOt/sxDEG5hEob4OrxpllzvQwcznCNvdqF+CVpTvMHrFuF7ChgK59gtRcJOKgvaIaaNKqzVv55aDpV1dIc=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whU1YvY6
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 87BCA4B99F64
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whU1YvY6
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so15141639a12.3
        for <cygwin-patches@cygwin.com>; Wed, 02 Dec 2026 05:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219422; x=1796824222; darn=cygwin.com;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7HCC2gt64H6sbmprF4wy8YswCZRC+A02ywj7z+UpdLA=;
        b=whU1YvY6I5Y+GlsiGi907y5Has2LiKEg6tARZkIoaWRsYFwckJ0MsAr3wpgMjnr/dD
         4CQEhCEcKlIuUD52Xm41KivMEHdYEIWr5tMW4pdLQ7BQSc9/jaRPya32AUe/6UUsZHq1
         NUmSR6O5zCzj+qqc9QMI6b/ltHhCYfbT8774YS80k46CHaT6kH7KhIYfipqnuRvnpRn7
         kadJWf+SSXw1FAbXm6sZGj6xZHSn52zYS7ZnwMWg1qGNhfaGIhREBJu2A5MmcKot4c4e
         dAVu50bsoEr53apPMKC3LNE3j4PrcsZTQCsdaCdqMGbwvqW2I7wdoReuI3deLz6ptCFU
         7jbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219422; x=1796824222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7HCC2gt64H6sbmprF4wy8YswCZRC+A02ywj7z+UpdLA=;
        b=AJ19UE2oSZ+aXxe0jR2/zUhdxo9NVbQK/JZ46hCvpTGT38EU5CpesXdEEQDAovlXBy
         5lBpHVkwj6BKTJZZBA+7BPQHvTjhKSD3E2ZhDxKp6EIKzQzFKjtn7wIYJcGHqeDuKIHF
         d7smJ89bae4zAyfM8HBuA0nY3xHT2E2s0gXd1Sc3mr2L2QNpIv5zQEK8FEN/kKgYzC1J
         ynCgEvaA0RsSj+Lq+3JvTGg1YRF/3muOoezRg/78AGElFVeFDnYYwVW6b1Gt/RK+fj7l
         vN5G2ErRKSGYObvBjcuDpi28BIuvDDI91h8G7NglSXoO4MZUBC9p0V+67KnhcGKnMFcr
         a0XA==
X-Gm-Message-State: APuU4Z+KwgqJcQm08sxcJ9zjZuQoNdgpKVV2MLDLcUt3gvMFf/dGABD1
	1OVmijE3d95To+hJxR/PvlrpnlZTwLbHstKhOo0P7kqTErJ/fiYPATzOrfWiwBPp
X-Gm-Gg: AZFdTZeLgfpZ40pHD58+sK7SyQns/dJNEmb+ob/qZ3LjXddbiKYN4+aD+qca0cgMU+w
	xFYjVLJPXMlskDkoxLw61wBk29yEdtSsxaEZSHsgsk8p1p6hCqqKuZTiVY6DE1hD78Jc5cI2lhf
	06LKy0i1s9LY8DXlO3UbyTztyBbEWrhPh7BNVm/n/0xSzKYFw18HgenYfE2tuBsZI8KaCPRbOHV
	inmAY9ICaxZCqiIEGBk/qTjVNP2b9/VjnGyO+H2MWquKv4lO8G10rA4Mxuln2C0lP6lG+dwyI7T
	aMxacmfYioA7W0V63P5t50YxcZFYHjmUg4lqyZ3tts5ZH9xRYbSLpxtR7AGcqAoB/DmwlZEcHVa
	vKqUtY1zAK8IaTjaNezV+YAdhkiBlp0LLmiuQk60K6HJpcFSSvVHT2d0Jqntyzy/apPEvkmUVny
	8IEIHN4PbJqb/yxG8yPr7XL9ylzMSWegfJ0+Ip82gJDIgFU8gIteZ+j8TY5hdr9sbDmI6gBehM3
	3knyu5OZs7vbLQCWvchNYd6NkykKq6oXrUs4sWUBx8jXsJ+En2nZ0MToNKqGbGMghP8QBHITn4b
	mXXuSwlAvoyyNf4psx2UXPJr5VgMr/QPzw==
X-Received: by 2002:aa7:c689:0:b0:6b5:8695:f838 with SMTP id 4fb4d7f45d1cf-6ba37ec7e1cmr22572323a12.39.1796219422086;
        Wed, 02 Dec 2026 05:50:22 -0800 (PST)
Received: from SAN-PC ([188.123.131.92])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710601esm16225794a12.27.2026.12.02.05.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:50:21 -0800 (PST)
From: Elennaro <elennaro@gmail.com>
To: cygwin-patches@cygwin.com
Cc: Elennaro <elennaro@gmail.com>
Subject: Re: [PATCH] Cygwin: /proc/registry: close root key handle in open_key
Date: Wed,  2 Dec 2026 17:44:31 +0400
Message-ID: <20261202134431.956-1-elennaro@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261202083527.1876-1-elennaro@gmail.com>
References: <20261202083527.1876-1-elennaro@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-4.2 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

A follow-up on testing, since the submission said the patch was only
verified by reading the code: the change has now been built and
tested.

Setup: msys-2.0.dll built with this patch on top of msys2-runtime
3.6.12 (git-for-windows/msys2-runtime PR #149, CI build), placed in
an isolated directory next to a copy of find.exe; compared with the
unpatched DLL of msys2-runtime 3.6.7.  Windows 11.  open_key() is
identical in the msys2-runtime fork and vanilla master.

Handle leak, "find <root> -path '*nomatch*'", process handle count:

  root                  unpatched              patched
  HKEY_CURRENT_USER     21,931 -> 192,162 (20 s)  187 -> 189, max 190 (20 s)
  HKEY_CLASSES_ROOT      1,498 ->   8,837 (10 s)  ~185 flat (20 s)
  HKEY_CURRENT_CONFIG   35 -> 116,789 *           35 -> 185, max 186 *
  HKEY_USERS (control)  flat                      184 -> 187, max 191 (10 s)

  * HKCC is too small for a timed walk, so one process walked it 500
    times (the root passed 500 times as a start point).

Kernel paged pool followed the handles: pool tags "Key " and "VReg"
grew to 55 MB / 39 MB with the unpatched DLL and stayed at baseline
(5.6 MB / 1.3 MB) with the patch.

Correctness: "find <tree> -printf '%y %s %p\n'" over
HKEY_CURRENT_CONFIG (20 entries) and an HKEY_CURRENT_USER subtree
(34 entries) produced byte-identical output with the patched and the
unpatched DLL, and the patched walk visits more paths in the same
time (37,631 vs 32,777 in the 20 s HKCU run).
