Return-Path: <SRS0=02Qz=JZ=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo006.btinternet.com (btprdrgo006.btinternet.com [65.20.50.80])
	by sourceware.org (Postfix) with ESMTP id 970A94AA51D6
	for <cygwin-patches@cygwin.com>; Sun,  6 Dec 2026 14:59:59 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 970A94AA51D6
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 970A94AA51D6
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.80
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796569199; cv=none;
	b=be8hDVW1UR785VzGu4WhYQ7BBoznbM9256aGUsloBBQeyu9qs1BfNv9jvdXqbWABUOkYmL5W16tX2/mIHea6WtwP5GAbGM4lkP0Dtu2C+dcL8c9ybdI3XsByfgsjmrmf+98jUV26kxjCQC7vZvtjlCmvNAGIOVAs4PuBxPAFv78=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796569199; c=relaxed/simple;
	bh=3cVFuj/QZ9ZSrxDpg2NwVVmpl8P3JiU58PbZk+ItOaE=;
	h=Message-ID:Date:MIME-Version:Subject:From; b=HDioJjCJk105ieDdP11KRpgG9JX9jYLhYG1lREda7ecZitXv06yzgevcqZsWsGslrlovDzG51ue6SlAAmeUlF3peM+/XMvd4V2NgtJX4qzKT4rK55MW1a5uz86IWRCOv8BKbHdzLsiH0sWSTTktSQvqjIyg7fYYnN5VRgKSE1pY=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 970A94AA51D6
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6B11F2B2006B92C1
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTEqQEAzeeE+2mpjXCYgDoRoWZRno7dwBpUdTl70i7PI8SCTt6UtXLcC5IKQZDPZyszmrPGi1Qa3RAZKXl4qAH3WIiHQFEI6K8iWe/RrzosqpcdxK5aPVSd6uTN6VYsXFPbrC9Gv4VYq3d5/e6XtORWiwEUQgCteZ28gEecHql9p9ipEP5E1qT/n9xsdgU+ApYswPWdyzNSuywhYLyQBc6K12if5undvAUkCehAh78UkKC6IZYrtQQ4ayfwXEfKH9pfnZ0PBxIj+jTyJZl2AJYyGi/uxneGWZLn0WJZw5w1zOXDD3Y1qsUu37RUzUUe+AAZHqInsR/qEItx+8Ky8gUSpnRTGs5i/STw92yU1F2h6D0FRpLiVoBjFK3iYcAWmK7/tInd1GF3fh1fAn709pYl80l+R2YIhm0hKMzLZrztMWjFTmSXytGmBJiVfcJnMgr7AQphsIjMLhvDYLvLYFB/3f+EgNLO1uvI7KWRswYHPY8UL4paJixjWvDpb0CqblEECGRM5BxoWf34ZHoiIZoN06+BhYZYQAzVj/zaCj7E50Uw9jGTYqSmRtdTQA4UvLjpIBPSpCO9OcVVK0E+iu+gqKqjQN8yUPsIwpHNFLnE+WHHf1P+mpUBaRYx1CnYPFgbI54DpTfpPoWvEYW5Lc6CO2iS4hkJTL+737B4dxgmsnQ
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo006.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6B11F2B2006B92C1; Sun, 6 Dec 2026 14:59:58 +0000
Message-ID: <4db186e6-7d48-48bc-8e80-bf592941e29e@dronecode.org.uk>
Date: Sun, 6 Dec 2026 14:59:56 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Cygwin: gendef: restore incyg in AArch64 longjmp
References: <PN3P287MB1320FF86B79E02E9DF36286FF79E2@PN3P287MB1320.INDP287.PROD.OUTLOOK.COM>
 <0d5a6703-fb83-45ac-93c8-1e114816942e@dronecode.org.uk>
 <PN0P287MB3307038791382893DD232E55F7702@PN0P287MB3307.INDP287.PROD.OUTLOOK.COM>
 <PNZP287MB443159254865C7E95B74A52FF74C2@PNZP287MB4431.INDP287.PROD.OUTLOOK.COM>
From: Jon Turney <jon.turney@dronecode.org.uk>
Content-Language: en-GB
Cc: cygwin-patches@cygwin.com,
 Aswin Kalies Ramkumar Mangayarkarasi <aswin.kalies@multicorewareinc.com>
In-Reply-To: <PNZP287MB443159254865C7E95B74A52FF74C2@PNZP287MB4431.INDP287.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.6 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 02/12/2026 04:54, Aswin Kalies Ramkumar Mangayarkarasi wrote:
> Hi Jon,
> A gentle ping on this one. v2 adds the once3 reproducer to the testsuite and covers the interaction with 7fd5f9c93 that you asked about. I'm happy to rebase or change anything if needed.
> Thanks, Aswin
Thanks for the ping!

I have applied this, and the corresponding x86_64 patch.

Do you have any other outstanding patches still waiting?

