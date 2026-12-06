Return-Path: <SRS0=02Qz=JZ=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo003.btinternet.com (btprdrgo003.btinternet.com [65.20.50.48])
	by sourceware.org (Postfix) with ESMTP id B22DC4AA51D6
	for <cygwin-patches@cygwin.com>; Sun,  6 Dec 2026 15:00:33 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org B22DC4AA51D6
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org B22DC4AA51D6
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.48
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796569233; cv=none;
	b=gWQY6Pvqy75KZkgFdjmd7q/uyxJmPmPBcB5vwajBWqNFnZqLcU688z1Y2B3zQ5JzP+gRksfMLMC7NsVF6aofVcqrnq+7ma8dAS551af1Z2fYsNDWfX50LO8v6KWrrS24A2vOOTJNFrNz9f5jmnFk9oPexjITLWHzf/OG6iRSgF0=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796569233; c=relaxed/simple;
	bh=z2WmZ4eG5sUe/UjjqU3zyxoTX/1+IKbi28100enhORg=;
	h=Message-ID:Date:MIME-Version:Subject:From; b=lL94uaYiIALgLBXs0x4HLNRWcay9TLuKTohUAM7N6XWCm1g98QXQauPTP5tHWd+WG5Uf6Cc+VA86rUxq2VYEut3OtUWJwQNGqhGVkSo7teeo+QhpXhf4qfSVjYo+Mlc6Z56DezOHHXYAuR2SukEHO6fTxAHvLDKI69ougBdl2qI=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org B22DC4AA51D6
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6B1291A2005B4DC1
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTGzuTDjKyazObW+zZ36QmJ1HnlZ/xfA0P+uFzE+wvy90N7bJFnpSw2rh50zpxY5fa+kJhBZRxhzGPtRu9qBgPtSUW7if6O+msroZBzkkVUD8AkRDtmP+MMn7R4mVChmKuG/I7gIsHNBca3xP2Fert196ZqS27VQ0wX+4oL0MS5PIWlTJmgz9CMKl+aR761bVNiczaT1i/Pw41mT30UbCX6KuDp5xRN2a8TdlUFzSH7XDzMVVicCMaPrvgiu8le/bM3WOlzi/5HZmbcQ83huD4OLDjKcsNa0qmmX68qyWRo4mO2SG/LCqMvxo3TnwQtNmDtXYqkQvj/805dxDzg6Pn0/gKu4LKqKbu4MKLj7AfxppbemRYooZClEGKi1Fi4mggPPJC15w4PpUZGIY08h21v4GITswQ1Urs+a/S7DVvyi+bx8NmvnZIHiHOCAkMe8qlHj+NzOiPvqw7ENZgeppTkv3ZKBdcU48qfBTiF6IAV/kmG7I4GFv6WaQYXWUXFAzOwvsyxehMUzU3jjAWYSWHlqpUWCo2ZAy+r/AbnfAuax/8qc7KS+6nSCWjO3krwWWFmLvuP+/Wd6rLwFPno2BhrJSVpQLzXcQkeFebtSUlu0aU3CCrqAElI/h5/Hca5NgXuNvMeMGcDDqtixh647LFn62PoUQUuYqP7Y0Ud41/BqUQ
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo003.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6B1291A2005B4DC1; Sun, 6 Dec 2026 15:00:32 +0000
Message-ID: <14cea388-d35b-4802-811c-1adaec72d22e@dronecode.org.uk>
Date: Sun, 6 Dec 2026 15:00:30 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: gendef: restore incyg in x86_64 longjmp
References: <PN0P287MB330782994496445071D93613F7702@PN0P287MB3307.INDP287.PROD.OUTLOOK.COM>
From: Jon Turney <jon.turney@dronecode.org.uk>
Content-Language: en-GB
Cc: cygwin-patches@cygwin.com,
 Aswin Kalies Ramkumar Mangayarkarasi <aswin.kalies@multicorewareinc.com>
In-Reply-To: <PN0P287MB330782994496445071D93613F7702@PN0P287MB3307.INDP287.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.6 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 12/11/2026 12:49, Aswin Kalies Ramkumar Mangayarkarasi wrote:
> Hi Everyone,
> 
> This is the x86_64 counterpart of "Cygwin: gendef: restore incyg in
> AArch64 longjmp", as discussed with Jon in that thread.
> 
> x86_64 longjmp also clears _cygtls.incyg instead of restoring the value
> setjmp saw.  When setjmp runs inside Cygwin (a pthread_once initializer,
> a DLL constructor) and a signal handler siglongjmps back, incyg wraps to
> 0xffffffff and signals are no longer delivered while the thread is
> blocked.  It does not show up with OpenSSL on x86_64, which uses cpuid
> rather than a SIGILL probe, but the reproducer from the AArch64 patch
> (winsup.api/pthread/once3) fails there too.
> 
> jmp_buf has no free 8-byte slot on x86_64, so the patch keeps incyg in
> the unused 16-bit Spare field of the Windows _JUMP_BUFFER layout (offset
> 0x5e).  The jmp_buf size and layout do not change.
> 
> Testing, built on the 3.6.12 sources for x86_64:
> 
>    - reproducer: FAIL 5/5 without the patch (SIGALRM not delivered, poll
>      sleeps the full 5 s), PASS 5/5 with it (EINTR after 1000 ms).
> 
Applied, thanks.

