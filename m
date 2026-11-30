Return-Path: <SRS0=rZ5b=JT=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo001.btinternet.com (btprdrgo001.btinternet.com [65.20.50.6])
	by sourceware.org (Postfix) with ESMTP id 35D224BCA412
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 22:15:30 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 35D224BCA412
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 35D224BCA412
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.6
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796076930; cv=none;
	b=AbBAp30q+u6kgEAk0PsDMwH6ftqdt1pkr97lwPM66PM9ZZmFwxlQhS8AiDWg1bOez8C1ccHbSFBJLpUJuWfbtBc6UQfpTGGtcFh4QkCF6fPASl42YvL5Ue6wG3lr47BMs7Ano3mZuQQJpgIF7JOFze98lQ4G3DxYT8DTkAK74NY=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796076930; c=relaxed/simple;
	bh=hTkmiXTNIAX4X32beuMjg/d+Hc8PLkVnT5IsINdvPPc=;
	h=Message-ID:Date:MIME-Version:Subject:From; b=WveemP8wnbHR35CbyrkNn7/hqrqLZeoNTJF7YQH/2QqsyL0jDxQU0kXplenxvWyODvXdDsie7S5sstLDvk6GRzK35XbLvTGcCbW7B3fcXSd6r44TtpdLhK22Avw3X8jarUqpWD7eSVJclO1K7DsxcPy0gxP5pLX9zKwC37pSwhI=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 35D224BCA412
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6A700E341965D6CE
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTEC+ooXSBrh7Infy4l2XZEr/zuS3DiDMFm78Wp3yBFBlMCQ7kPzabte/TncKZXiwE0JfBVgY2pyCFNS+Txl5SVuB6sydTCEs5IRSkESN1LgC2ZY7bCHgxjG6G8rywsK0PcrhUsUw9v0QOip+RM2+5PY/ZPSK3RPr1LyqVqy2LNhfXx5y89lYOnX5bsSCTUJMXMSfhS2hJFaJJE3TjiG6yk7M5FFBXJbgeNZMYGD/QadJv1Q+UqvWxljtEjwhtLLMgvZbFAVKqETHhstsU1zSJHSz39erVMjg/5Ukvn/tQT0yVr2XW3/RMGcHyoI+I3JKumB2fMNPkFaXBfRcl47KYjqjbWLWAQ4da5ayL99Do034ygfUMNAyZEQkM2rCZ8waRy5tpFWVSCHrWSjqfvP7zKGENt1PX3rDtCAR+g4IaVZxVvrWEPt15NiQKcvjECCXdEFQXF+8tDrPR7BcgciGxbpIlh0OTV4GPJYjUfnQce9i6Ojh+2UlET+rBoUSOYbrau7ehfpm2U7Vqnsk7SqgFVKUqxebZOY+6YEFD+gBHCJQ6n09IjgEW5KPUlLB5Rehc5N6Eldawe4+5B+onT+Bv3FygTHK3Eh6e8vbHbOtfizuom/dCSHDFzlggSHokbq4zwJL61cy9m7KCwBZk3XgLOzMgIyeVGtgXCHv/qw7XqVag
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo001.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6A700E341965D6CE; Mon, 30 Nov 2026 22:15:24 +0000
Message-ID: <263b7041-1ad3-42aa-b3a7-1297e5621921@dronecode.org.uk>
Date: Mon, 30 Nov 2026 22:15:22 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gendef: fix SEH directives in AArch64 sigdelayed
References: <9eed0ee5-428c-420a-9788-67d14368f3b1@arm.com>
 <69bf89b9-73dd-40eb-951f-356fbb7ff3d3@arm.com>
 <99c4757d-b886-411b-9887-464999d363a7@dronecode.org.uk>
 <58a2c092-09a0-4c61-944e-b29d5d27b257@dronecode.org.uk>
 <c301e89b-ae2a-4296-a538-df27c7a100eb@arm.com>
From: Jon Turney <jon.turney@dronecode.org.uk>
Content-Language: en-GB
Cc: cygwin-patches@cygwin.com, Mate Dimand <Mate.Dimand@arm.com>
In-Reply-To: <c301e89b-ae2a-4296-a538-df27c7a100eb@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-1.3 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 24/11/2026 10:34, Máté Dimand wrote:
> Hi Jon,
> 
> Sorry for the delayed response. I can confirm that all Cygwin patches 
> contributed by Arm employees (Máté Dimand, Evgeny Karpov, Igor 
> Podgainoi), including past and future ones, follow the 2-clause BSD 
> license (BSD-2-Clause).

Thank you.
