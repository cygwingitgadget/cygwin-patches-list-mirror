Return-Path: <SRS0=YSog=JV=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo002.btinternet.com (btprdrgo002.btinternet.com [65.20.50.70])
	by sourceware.org (Postfix) with ESMTP id A578C4BB2477
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 12:28:17 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org A578C4BB2477
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org A578C4BB2477
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.70
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796214497; cv=none;
	b=QNhTutehmOH7OVwYAfF710E5O6FySPIb65oyzwbxfVHA29IBpnCgMMqUqShzjNIKa3lLSeAoPSfAuJfzJ/dn0t/LWpe37XY68mMFWBOrGCUjE8N8F2JoJVPtWJHpQm0qirFmznbiXDi153STM4KZkUZ6em0sDO0jmTcWVdsoNqM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796214497; c=relaxed/simple;
	bh=4wRqJTCh0TDpPVC9asZ//zNYs6swijOphdLAF4h/tcY=;
	h=Message-ID:Date:MIME-Version:Subject:From; b=taYCrknzngg6oRBVAsEA2vVAGnpMr6cnsap1NR8EbirMQa5unNYcH4iCXmt0IRVVgZE35ohDPVTZ/7BEapG1wX5KiG+VIg2WOzd+q9cJQ2pHdGzI1RxelQ8OQmHFPJfKcNOoj3D+cbrLJz4bh/PjweJOcHfNqqSBaf7zrMCyMBE=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org A578C4BB2477
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6AB2D6E50FFC19C4
X-VadeSecure-score: verdict=clean score=30/300, class=clean
X-RazorGate-Vade: dmFkZTEBMyryD9FRq4x/CcEs+tbRVn0YS82f9TrHsubA67rubDeylzY4sTM101f2bBSKAgfBqy/jJ/0v25ako3mCuFqUf5B2tSra8K7V5ToOLaSeptwMjJU6GUT2zvOI/P6oic426raK7a+7o01XpLrPmfU+6K18MmmYMH5vde6bG/Byuj5Ht8Z3ByJWxgwdJg1dikSQxlZO0TMKKqt6tLgSPdnCxUj+DYuhN8WlGTvYi4tmlC3nLJNo4wEPnThXRR9MvaXTcOfsEG6vyrh41oic4C4HEIRZ4P/3dLpmXb3vCGJyB2zU5nS2OdMXyw32Fq6f16jwnLKd1Lx1nRM4dd7VfALsFj9wdcF6N0PALwJCfGJTGJBRLhZwMV6E1nRU1uwG7/jwaMs0Sq3Yvqm1sZxRCHc39UkT7+FWHne73bSAAuxuiOLfHHYxHHYqZ6f6/Mj/sVQ6i+M1hvnHsFdzlh2cEA3fUTsOohgwa6EhzOStlXogAiMpYjuDYBReTxsqUHjBYR4Tha9CoJXX6cSEUaJ82MieIIO1yOcn0Z2h3r7N8z9NhpHpN3e47oz78d7amb/8jJ8hNaMkTmfh1Hmu56JqrQaYerHZfJZanXCliTAD4M/PH3SCfpn28fgzZNUApkpRYWdm0fJrWbRzKAQSzo6EFDiT/1OrGlv66P0ZPG/oeV6B0A
X-RazorGate-Vade-Verdict: clean 30
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo002.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6AB2D6E50FFC19C4 for cygwin-patches@cygwin.com; Wed, 2 Dec 2026 12:28:15 +0000
Message-ID: <917fcce0-4ead-429c-8ac4-5edf39c32411@dronecode.org.uk>
Date: Wed, 2 Dec 2026 12:28:13 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: Fix pinfo comparision operator which is ambiguous
 under C++20 rules
References: <20260924152106.116672-1-jon.turney@dronecode.org.uk>
From: Jon Turney <jon.turney@dronecode.org.uk>
Content-Language: en-GB
Cc: cygwin-patches@cygwin.com
In-Reply-To: <20260924152106.116672-1-jon.turney@dronecode.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-1.3 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H5,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 24/09/2026 16:21, Jon Turney wrote:
> ../../../../src/winsup/cygwin/pinfo.cc:1254:27: error: C++20 says that these are ambiguous, even though the second is reversed: [-Werror]
> In file included from /wip/cygwin/src/winsup/cygwin/local_includes/fhandler.h:10,
> /wip/cygwin/src/winsup/cygwin/local_includes/pinfo.h:231:8: note: candidate 1: ‘bool pinfo::operator==(pinfo&) const’
> /wip/cygwin/src/winsup/cygwin/local_includes/pinfo.h:231:8: note: candidate 2: ‘bool pinfo::operator==(pinfo&) const’ (reversed)
> 
> Notes:
> 
> Under C++20 rules, the compiler synthesizes a reversed candidate of this
> operator. However, since neither is an exact match when two const
> arguments are compared, an ambiguity error is reported.
> 
> Fix this by making the argument const. This makes the normal order
> candidate an exact match under those circumstances, breaking the
> ambiguity.
Pushed.

