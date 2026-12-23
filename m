Return-Path: <SRS0=EhKc=KK=gmail.com=booleanlabel@sourceware.org>
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com [IPv6:2001:4860:4864:20::2e])
	by sourceware.org (Postfix) with ESMTPS id 793B84BA2E08
	for <cygwin-patches@cygwin.com>; Wed, 23 Dec 2026 13:05:25 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 793B84BA2E08
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 793B84BA2E08
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2001:4860:4864:20::2e
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1798031125; cv=pass;
	b=PxXxntiwHwSbu+14kN4Et0I91ti6JTgVDdLb/dsvKOFz4k5Yr+SIgV7lPlnJBAXPHUiGrDvD55cCW7AxyvcIzy/hULAe0Mwm3iFJjk5y8qgzwK6Hdyutqhpv7yrwizWmjOkJnmBpwVlwbcY1lFPDxHdFrWa4HIj4IEW7fMBAoWw=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1798031125; c=relaxed/simple;
	bh=9lV/bKf/Sm1HOA0ghr+14Cc0HWe9Fe4BYGqI0E4B3OE=;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To; b=dSv/fYPei4FbjBiAJ3WtSTHnzpIJFieKTDMruofiLyGhdNejyp7hZx5nb3+CdQRED+DDO5x1C7I1+yQbl2wNUiRScGbGmVjsqwsx/ryaamIhomd9fTTdrgcAGiVB22QEDIqJIP3iBRUf867PQI0RGTJb2k5vSVnGvrBlkBHYKfo=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8LDSyo
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 793B84BA2E08
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pe8LDSyo
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-51ce447c541so11216fac.1
        for <cygwin-patches@cygwin.com>; Wed, 23 Dec 2026 05:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798031124; cv=none;
        d=google.com; s=arc-20260327;
        b=RzNc+n8s/YGwKf72ryHp3X05snLWXu9x9dBNlW6ZkynUq37kBJfNqwDSWYtXZOLe12
         O2kb3zVSG7OuYQAkBYfduA3lDeuuAFvvbhkV9QNqzAn9tor+pGP/sl+cVtdwZO4T0FjO
         Gzq3IZr59J2XhhbV0TXgeQ3DqoMw+wYYYofhMhGuJOJdZlSYGpRsuhRapDYU2M8RY+xi
         Qsx7bz6n/8XEzYH7JlnsNEa8S9RfaTZ+ceYGEGVn9/Q2U4AeDaDQmKPL4fEMo1V7NlNX
         WXEWuoJFfBK5xKf+PCk0qwABeH/zEBy4WX0/Izdum9q2SXSQLQv4uhZzTA0Bsu9jOCkk
         cv1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=75i9mukGVn4XvNKvcJYiXkv14y5Y/6knUelpEKT7HK8=;
        fh=YLobnwiB6mlxg8mZw4jwzI5+9rNrzFWI954radGPi+I=;
        b=c0vWG9wo/oxCEfII//CsZihxSmbnt2wgMeU5qd9c4o4qYB2bq4WdGE14o6da2aYf3W
         /N+tA0ro8+KcVvo4l2aJFIl95Ryx+0luEFq7izIwKSXEWkN+kCwS1tQ9vN0bDESBTG2H
         H/pthyQqk9biBxI13IgP39T3NafPPGXcK3ndHstN3Mt4wpVjV8ElYsgHGcMwHFVD/Nzy
         a6OOhXXvS7vPo3K/3smQmEInXqGQpIrQN4/mcz+o6CFCtaWMmg/tWODydBzHVC6vO/Ab
         l7Oil1V/UIlVT/dF0xIZJDllxYt9piyAg3bauLt3suVoaPvSQd2O80/hE917D1Hx5WpV
         w4AQ==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031124; x=1798635924; darn=cygwin.com;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=75i9mukGVn4XvNKvcJYiXkv14y5Y/6knUelpEKT7HK8=;
        b=pe8LDSyo4blHVLbV13PMInk+xHIgT/toJ6CN4giSo7haQAt0iC+wSuQFu2ALxlDYlS
         C52fJIcJM2P3EzdIu7NRTI1NBdySiJ07c5/G7wpNKQ05iXA9QIVjxgJtrw2Q2AV0NtjD
         E3jyYn2P6iyyrOJXmI6COV/CoPOBpAs/ZvjXgL/FjOHQFAjbosbZ50gluUEaU7fonQ89
         W3nPyGxD8Q5J8jG5XNkmYYe6xUxnIMLwKbpYJ0GZ/5c/58TT13va0BpqQIH5QWN1OgDb
         mebuI67wKWm1p5/6fKtNgkOdWabqAyvbV/r3anFEXFa9QhvAo33rKBgLSLRzv9BRjG2m
         vCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031124; x=1798635924;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75i9mukGVn4XvNKvcJYiXkv14y5Y/6knUelpEKT7HK8=;
        b=RLTTXy46HHwrJaufegjztl8Z5tTvCzd8ISX01ExE1btaNFeo0LQATZjgrZRjs3vixi
         fRS3d3LTps3kg9dQxSxIbqdEi1//xsglk70cBT5NgClC+a1D7RH4mEM/I9bSjme+5y9D
         GHyt6BXRqZfok0u/k4/88Uc17q+4qEsoWgbAREiAXkmqxdEaMglhmqIeRqManzy+p//A
         rF6IBEaqDyrwbuQzWOouhZ3qTvzAmhW2VIStEwcMRoRQd66yehPl/CkPgd5vQ+pM4r/E
         bG0AkaYaH0R01wg8vy1RrvON+X2KshrW7X2pXv3XGs1dH75IQ6re/ZvUfxek3KmG/Dcp
         TdMA==
X-Gm-Message-State: AB4q+uHHWkZk9Oe+n9qIZPtfCycNTOhYN3P0gDuqXOi/TVdHO3Q5lX54
	sFBf/T8cN4LBXr/GNdtxmqOTVQUGWs4wHJY0HXqselgn41Lf0yoYYmqOW7AEWEdWSAJiFUvua9n
	jGtEeM728tu/a84Ff3FTujYYvfQRTTlNWbOFt1rM=
X-Gm-Gg: AZFdTZdnU/GECKz467fi2qS0iyGD8VLKXkIZBTMDHHw+vG+CghGcXoHc9DnF3BGHjgs
	8jBs3OeIrl+38GlJ94NegdnoBG7mUinNFKLR3F0/oTWHGfo6/xGEbxfUYceXREiFu+H34q+P7ub
	2F1LG/MVJJ5+pPgdDqDGZWIL7tdEJ9mGJc8cdD/mLGYMYwuH9O/63+y9K730m3GQAZt0clKNGMd
	rh7fay9MPouoK6nK+QQuSIwwCEM6wmGlaZNkjjTj5f/K517ZSjoKPLvu0Qclp7iZjq665kwWDhQ
	FehubmuCivltx2excvJK7r0A+Uy07XbzVP+KJhU32Ntt8XL+Z+Nf6yTSFkqWtBauIe/FJjJzBG5
	dpd5hWEEXT1iVV+M0Nd+1/9NvNpMKtfv/Ubsyx9yer5qkurCkmuRMjz8CnGc=
X-Received: by 2002:a05:6871:42c9:b0:51a:620:c42e with SMTP id
 586e51a60fabf-51a77bfe534mr7149900fac.4.1798031124392; Wed, 23 Dec 2026
 05:05:24 -0800 (PST)
MIME-Version: 1.0
From: Daisuke Fujimura <booleanlabel@gmail.com>
Date: Wed, 23 Dec 2026 22:04:47 +0900
X-Gm-Features: Aa3M54oKXB7oSZkPNx07PYrUtDc94hRe4XESh_Srjp97fpKGE7pugYMdH3YmJBs
Message-ID: <CAA3frXSf7MWZqXjDbZUoyRp9G0krXd41OyF5O2ux_bqy5DFP_Q@mail.gmail.com>
Subject: [PATCH] Cygwin: getentropy: use ProcessPrng to speed up process startup
To: cygwin-patches@cygwin.com
Content-Type: multipart/mixed; boundary="00000000000077064706634cbe11"
X-Spam-Status: No, score=0.3 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--00000000000077064706634cbe11
Content-Type: text/plain; charset="UTF-8"

Hi,

The attached patch speeds up process startup.  I found this while
investigating why configure scripts are slow on Cygwin.

Every process calls getentropy() at startup, because the constructor
initializing the stack protector guard calls arc4random_buf().
RtlGenRandom is exported by advapi32.dll, so this loads advapi32.dll and
its dependencies into every process, even if nothing else needs them.

The patch uses ProcessPrng instead, which only requires
bcryptprimitives.dll.  If it's not available, the autoload code returns
FALSE and we fall back to RtlGenRandom.

Median of 7 runs on Windows 11, x86_64:

                          before    after
  fork                    19.9 ms   17.2 ms
  fork + exec             44.1 ms   37.3 ms
  dash, 100 x cat          4.80 s    4.01 s
  dash, 100 x subshell     2.15 s    1.68 s

Testing: I checked getentropy, getrandom, arc4random and the stack guard
across fork and exec with a small test program.  I also tested the
RtlGenRandom fallback, using a DLL patched so that ProcessPrng can't be
found.  I only tested on Windows 11 x86_64, and I have not run the Cygwin
testsuite.  Testing on Windows 8.1 and ARM64 would be appreciated.

The patch was written with the assistance of Claude Opus 5.6.

Thanks,
Daisuke Fujimura

--00000000000077064706634cbe11
Content-Type: application/octet-stream; 
	name="0001-Cygwin-getentropy-use-ProcessPrng-to-speed-up-proces.patch"
Content-Disposition: attachment; 
	filename="0001-Cygwin-getentropy-use-ProcessPrng-to-speed-up-proces.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my055k5x0>
X-Attachment-Id: f_my055k5x0

RnJvbSAwYTQ4ZDg5YWUzYjY5OWE2N2M5ZmYyMDU0OTkwYmJiMjM3MDQxNzkzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiAiRGFpc3VrZSBGdWppbXVyYSAoZmQwKSIgPGJvb2xlYW5sYWJl
bEBnbWFpbC5jb20+CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTc6NDk6MzcgKzA5MDAKU3ViamVj
dDogW1BBVENIXSBDeWd3aW46IGdldGVudHJvcHk6IHVzZSBQcm9jZXNzUHJuZyB0byBzcGVlZCB1
cCBwcm9jZXNzCiBzdGFydHVwCgpFdmVyeSBwcm9jZXNzIGNhbGxzIGdldGVudHJvcHkoKSBhdCBz
dGFydHVwLCBiZWNhdXNlIHRoZSBjb25zdHJ1Y3Rvcgppbml0aWFsaXppbmcgdGhlIHN0YWNrIHBy
b3RlY3RvciBndWFyZCBjYWxscyBhcmM0cmFuZG9tX2J1ZigpLgpSdGxHZW5SYW5kb20gaXMgZXhw
b3J0ZWQgYnkgYWR2YXBpMzIuZGxsLCBzbyB0aGlzIGxvYWRzIGFkdmFwaTMyLmRsbCBhbmQKaXRz
IGRlcGVuZGVuY2llcyBpbnRvIGV2ZXJ5IHByb2Nlc3MsIGV2ZW4gaWYgbm90aGluZyBlbHNlIG5l
ZWRzIHRoZW0uCgpVc2UgUHJvY2Vzc1BybmcgaW5zdGVhZCwgd2hpY2ggb25seSByZXF1aXJlcyBi
Y3J5cHRwcmltaXRpdmVzLmRsbC4gIElmCml0J3Mgbm90IGF2YWlsYWJsZSwgdGhlIGF1dG9sb2Fk
IGNvZGUgcmV0dXJucyBGQUxTRSBhbmQgd2UgZmFsbCBiYWNrIHRvClJ0bEdlblJhbmRvbS4KCk1l
ZGlhbiBvZiA3IHJ1bnMgb24gV2luZG93cyAxMSwgeDg2XzY0OgoKICAgICAgICAgICAgICAgICAg
ICAgICAgICBiZWZvcmUgICAgYWZ0ZXIKICBmb3JrICAgICAgICAgICAgICAgICAgICAxOS45IG1z
ICAgMTcuMiBtcwogIGZvcmsgKyBleGVjICAgICAgICAgICAgIDQ0LjEgbXMgICAzNy4zIG1zCiAg
ZGFzaCwgMTAwIHggY2F0ICAgICAgICAgIDQuODAgcyAgICA0LjAxIHMKICBkYXNoLCAxMDAgeCBz
dWJzaGVsbCAgICAgMi4xNSBzICAgIDEuNjggcwoKQXNzaXN0ZWQtYnk6IENsYXVkZSBPcHVzIDUu
NgpTaWduZWQtb2ZmLWJ5OiBEYWlzdWtlIEZ1amltdXJhIChmZDApIDxib29sZWFubGFiZWxAZ21h
aWwuY29tPgotLS0KIHdpbnN1cC9jeWd3aW4vYXV0b2xvYWQuY2MgICAgICAgIHwgIDIgKysKIHdp
bnN1cC9jeWd3aW4vbGliYy9nZXRlbnRyb3B5LmNjIHwgMjEgKysrKysrKysrKysrKysrKystLS0t
CiB3aW5zdXAvY3lnd2luL3JlbGVhc2UvMy43LjAgICAgICB8ICAzICsrKwogMyBmaWxlcyBjaGFu
Z2VkLCAyMiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3dpbnN1
cC9jeWd3aW4vYXV0b2xvYWQuY2MgYi93aW5zdXAvY3lnd2luL2F1dG9sb2FkLmNjCmluZGV4IDM3
YzRhMzQzOC4uYmQ4YTdhOTM1IDEwMDY0NAotLS0gYS93aW5zdXAvY3lnd2luL2F1dG9sb2FkLmNj
CisrKyBiL3dpbnN1cC9jeWd3aW4vYXV0b2xvYWQuY2MKQEAgLTU3Miw2ICs1NzIsOCBAQCBMb2Fk
RExMZnVuYyAoQXV0aHpJbml0aWFsaXplQ29udGV4dEZyb21TaWQsIGF1dGh6KQogTG9hZERMTGZ1
bmMgKEF1dGh6SW5pdGlhbGl6ZUNvbnRleHRGcm9tVG9rZW4sIGF1dGh6KQogTG9hZERMTGZ1bmMg
KEF1dGh6SW5pdGlhbGl6ZVJlc291cmNlTWFuYWdlciwgYXV0aHopCiAKK0xvYWRETExmdW5jRXgg
KFByb2Nlc3NQcm5nLCBiY3J5cHRwcmltaXRpdmVzLCAxKQorCiBMb2FkRExMZnVuYyAoRG5zUXVl
cnlfQSwgZG5zYXBpKQogTG9hZERMTGZ1bmMgKERuc0ZyZWUsIGRuc2FwaSkKIApkaWZmIC0tZ2l0
IGEvd2luc3VwL2N5Z3dpbi9saWJjL2dldGVudHJvcHkuY2MgYi93aW5zdXAvY3lnd2luL2xpYmMv
Z2V0ZW50cm9weS5jYwppbmRleCBjMzU4YjUyODcuLjNkMGRmOTdhNyAxMDA2NDQKLS0tIGEvd2lu
c3VwL2N5Z3dpbi9saWJjL2dldGVudHJvcHkuY2MKKysrIGIvd2luc3VwL2N5Z3dpbi9saWJjL2dl
dGVudHJvcHkuY2MKQEAgLTEzLDYgKzEzLDE5IEBAIGRldGFpbHMuICovCiAjaW5jbHVkZSAiY3ln
dGxzLmgiCiAjaW5jbHVkZSAibnRkbGwuaCIKIAorZXh0ZXJuICJDIiBCT09MIFdJTkFQSSBQcm9j
ZXNzUHJuZyAoUEJZVEUsIFNJWkVfVCk7CisKKy8qIFJ0bEdlblJhbmRvbSByZXF1aXJlcyBhZHZh
cGkzMi5kbGwsIHdoaWNoIHB1bGxzIGluIGEgY291cGxlIG9mIG90aGVyIERMTHMuCisgICBUaGlz
IGlzIGV4cGVuc2l2ZSwgZ2l2ZW4gZ2V0ZW50cm9weSBpcyBjYWxsZWQgYXQgc3RhcnR1cCBvZiBl
dmVyeSBwcm9jZXNzCisgICB0byBpbml0aWFsaXplIHRoZSBzdGFjayBwcm90ZWN0b3IuICBQcm9j
ZXNzUHJuZyBvbmx5IHJlcXVpcmVzCisgICBiY3J5cHRwcmltaXRpdmVzLmRsbC4gIElmIGl0J3Mg
bm90IGF2YWlsYWJsZSwgdGhlIGF1dG9sb2FkIGNvZGUgcmV0dXJucworICAgRkFMU0UsIHNvIGZh
bGwgYmFjayB0byBSdGxHZW5SYW5kb20uICovCitzdGF0aWMgaW5saW5lIGJvb2wKK2dldF9yYW5k
b21fYnl0ZXMgKHZvaWQgKnB0ciwgc2l6ZV90IGxlbikKK3sKKyAgcmV0dXJuIFByb2Nlc3NQcm5n
ICgoUEJZVEUpIHB0ciwgbGVuKSB8fCBSdGxHZW5SYW5kb20gKHB0ciwgbGVuKTsKK30KKwogZXh0
ZXJuICJDIiBpbnQKIGdldGVudHJvcHkgKHZvaWQgKnB0ciwgc2l6ZV90IGxlbikKIHsKQEAgLTI2
LDkgKzM5LDkgQEAgZ2V0ZW50cm9weSAodm9pZCAqcHRyLCBzaXplX3QgbGVuKQogICAgIH0KICAg
X190cnkKICAgICB7Ci0gICAgICBpZiAoIVJ0bEdlblJhbmRvbSAocHRyLCBsZW4pKQorICAgICAg
aWYgKCFnZXRfcmFuZG9tX2J5dGVzIChwdHIsIGxlbikpCiAJewotCSAgZGVidWdfcHJpbnRmICgi
UnRsR2VuUmFuZG9tKCkgPSBGQUxTRSIpOworCSAgZGVidWdfcHJpbnRmICgiZ2V0X3JhbmRvbV9i
eXRlcygpID0gRkFMU0UiKTsKIAkgIHNldF9lcnJubyAoRUlPKTsKIAkgIHJldHVybiAtMTsKIAl9
CkBAIC01NCw5ICs2Nyw5IEBAIGdldHJhbmRvbSAodm9pZCAqcHRyLCBzaXplX3QgbGVuLCB1bnNp
Z25lZCBpbnQgZmxhZ3MpCiAgIGxlbiA9IE1JTiAobGVuLCAoZmxhZ3MgJiBHUk5EX1JBTkRPTSkg
PyA1MTIgOiAzMzU1NDQzMSk7CiAgIF9fdHJ5CiAgICAgewotICAgICAgaWYgKCFSdGxHZW5SYW5k
b20gKHB0ciwgbGVuKSkKKyAgICAgIGlmICghZ2V0X3JhbmRvbV9ieXRlcyAocHRyLCBsZW4pKQog
CXsKLQkgIGRlYnVnX3ByaW50ZiAoIlJ0bEdlblJhbmRvbSgpID0gRkFMU0UiKTsKKwkgIGRlYnVn
X3ByaW50ZiAoImdldF9yYW5kb21fYnl0ZXMoKSA9IEZBTFNFIik7CiAJICBzZXRfZXJybm8gKEVJ
Tyk7CiAJICByZXR1cm4gLTE7CiAJfQpkaWZmIC0tZ2l0IGEvd2luc3VwL2N5Z3dpbi9yZWxlYXNl
LzMuNy4wIGIvd2luc3VwL2N5Z3dpbi9yZWxlYXNlLzMuNy4wCmluZGV4IDdkYjc4MDE3OS4uNThl
N2E5ZTc3IDEwMDY0NAotLS0gYS93aW5zdXAvY3lnd2luL3JlbGVhc2UvMy43LjAKKysrIGIvd2lu
c3VwL2N5Z3dpbi9yZWxlYXNlLzMuNy4wCkBAIC0zMCw2ICszMCw5IEBAIFdoYXQncyBuZXc6CiAK
IC0gQWRkICNkZWZpbmUgZm9yIElQVE9TX0RTQ1BfVkEgaW4gPG5ldGluZXQvaXAuaD4uCiAKKy0g
U3BlZWQgdXAgcHJvY2VzcyBzdGFydHVwIGJ5IG5vdCBsb2FkaW5nIGFkdmFwaTMyLmRsbCBhbmQg
aXRzIGRlcGVuZGVuY2llcworICBqdXN0IHRvIGluaXRpYWxpemUgdGhlIHN0YWNrIHByb3RlY3Rv
ci4KKwogCiBGaXhlczoKIC0tLS0tLQotLSAKMi41MS4wCgo=
--00000000000077064706634cbe11--
