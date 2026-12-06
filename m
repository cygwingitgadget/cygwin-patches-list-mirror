Return-Path: <SRS0=02Qz=JZ=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo010.btinternet.com (btprdrgo010.btinternet.com [65.20.50.244])
	by sourceware.org (Postfix) with ESMTP id 449324AA51AB
	for <cygwin-patches@cygwin.com>; Sun,  6 Dec 2026 15:04:09 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 449324AA51AB
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 449324AA51AB
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.244
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796569449; cv=none;
	b=icj+dM8xcrZ/zQmNZY+ub4IGAOpJP/Kpcy1s3aMQH20lPfbNPJLnJKu7pclG6YIwNmZddpRns/CpNcpfaPDEY1Cac+HWSr6vaAaJUGTVC4ZrjYKOKdezv/5kY15PFV/d7fu7FWsVTyQMxhyM36E+jOKmQDcDIj5z2GUPuXYnNZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796569449; c=relaxed/simple;
	bh=S5Aq1Mx5zfY9VVYa5AZqyNoktzpYUkc3V3Hoz0gQ0A8=;
	h=Message-ID:Date:MIME-Version:Subject:From; b=riFPwOleU4FQ0XG+pFTIJ+nm3T7iIjjKkC3S/CQAZ1gOf6WGt/47RzTMV2PkWpfRzsPgCxSb47lLNwuB1dvfqFH/MA+aQK0xKniwwsyUcr3kHV4Pj/jvM8R3lZmi7B2qNxbhbiSKUuhY2ogErupjE1691fuM1g/U9BOiAGd9dxo=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 449324AA51AB
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6B15426A00074238
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTFRrRMv71mjmVjCkYjK9xBUmVv+2YGCTN/ISojXCrNrPYc8doVRzA2/cybE6hORul1l+ciI5k51Jzo0GKECV9yDVHAEafZ8ZM0BdeJfi21BWu/LXk+PuUgxlc+ayYBrR+eVRKuWtUAPMetdc1Gfac3J6wYPGlxRAdkTitvqnRHpwuoymgf9e4KYlG3BRHG2GBjTwrslt318EpkZTXuV/h3fV9lhKGCKl/qs6ovgHEzC9DG36FfWzxm0OqZg7IoRrY81pIR9N8j4XIodcfD49jz/Y2CqidfTk5kqiXBNypdv/NCNAbZHo3mw1zSHrnMWPJdbJ2xGH/LDSKGSSj7ulIGsqdV050M2Cpo7kzlYL1JPDgXP1gQqHT4tHJPn185aOb1pdssZeBZ7Be3L2eBvOb7sm811aGR5EXNxEQhwJbMpgMEt1BA4NA73C/OdpWrpWJt8piGmhHNzAL3WiR2K35Tlbd8I3ln5lCIUyDHOEZf536Q9qT4ZfOaTB7gkXGoBkNIq0JYzPIPH9SFf/aDUQSjvQ+wUxWrD/wJqB26hIHjek8Ujgm0w5YFeVAnOKhoK+CpHj1MLDo/KJ3Nm/zxX4VmEjkyuASuUz87rRQA6zEXCQQNt6AH72pDWNIa6pQsbkhC/kohoXyFwhUCCX7gll9YoNYNkw5pYi1WtT+fFOi9WCQ
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo010.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6B15426A00074238; Sun, 6 Dec 2026 15:04:06 +0000
Message-ID: <1dec61c8-70bd-438c-85b9-0e38044d58f9@dronecode.org.uk>
Date: Sun, 6 Dec 2026 15:04:03 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: resolve AArch64 linking by linking to onecore
 instead of kernel32
From: Jon Turney <jon.turney@dronecode.org.uk>
Cc: cygwin-patches@cygwin.com,
 Aswin Kalies Ramkumar Mangayarkarasi <aswin.kalies@multicorewareinc.com>
References: <DB9PR83MB09239F1F48DD7D215E1A0B6E9248A@DB9PR83MB0923.EURPRD83.prod.outlook.com>
 <aHUCHQvK7UKMepvh@calimero.vinschen.de>
 <2549df98-c96f-48b7-9ddf-f1272ff505c2@dronecode.org.uk>
 <ecebaf4b-7558-41b1-ad80-a7fe52995673@dronecode.org.uk>
 <c6f2d178-7b2c-44b6-9d70-8f3e4ce461cc@dronecode.org.uk>
Content-Language: en-GB
In-Reply-To: <c6f2d178-7b2c-44b6-9d70-8f3e4ce461cc@dronecode.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-1.6 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 06/09/2026 23:10, Jon Turney wrote:
> On 13/06/2026 21:03, Jon Turney wrote:
>> On 05/06/2026 15:37, Jon Turney wrote:
>>> On 14/07/2025 14:11, Corinna Vinschen wrote:
[...]
>>
>>>   I assume that -lpdh has been added here because the autoload stubs 
>>> used during aarch64 development translate into direct linkage.
>>>
>>> Hopefully, it's not necessary with a full autoload implementation .
>>
>> So, my speculation seems to be correct.
>>
>> The other issue here is that we can't link against non-well-known DLLs 
>> here without making ourselves vulnerable to DLL hijacking attacks. 
>> (This detail probably needs to be noted in a comment here).
>>
>> It's unclear that to me that the onecore umbrella import library makes 
>> that guarantee? (So we could accidentally introduce the use of an API 
>> from a non-well-known DLLs without noticing)
>>
>> So maybe this needs to be conditional on the arch? Or perhaps the 
>> solution is to autoload the problematic APIs here?
> 
> CC'ing recent aarch64 contributors, as this seems to be the remaining 
> outstanding aarch64 patch without a resolution.
> 
> When I try to build with '-lkernel32 -lntdll'
> 
>>   CXXLD    new-cygwin1.dll
>> libdll.a(exceptions.o): in function `__unwind_single_frame':
>> /home/jon/src/newlib-cygwin/build_aarch64/aarch64-pc-cygwin/winsup/ 
>> cygwin/../../../../winsup/cygwin/exceptions.cc:329:(.text+0x420): 
>> relocation truncated to fit: IMAGE_REL_ARM64_PAGEOFFSET_12L against 
>> symbol `__imp_RtlLookupFunctionEntry' defined in .idata$5 section in / 
>> usr/aarch64-pc-cygwin/sys-root/usr/lib/w32api/ 
>> libkernel32.a(libkernel32s01253.o)
[...]
>> libdll.a(exceptions.o): in function `getcontext':
>> /home/jon/src/newlib-cygwin/build_aarch64/aarch64-pc-cygwin/winsup/ 
>> cygwin/../../../../winsup/cygwin/exceptions.cc:2222:(.text+0x3e28): 
>> additional relocation overflows omitted from the output
> These are relocation truncation rather than undefined symbol errors.

So, I'd assumed this issue was resolved as I was managing to link 
successfully without it occurring.

But it seems to have resurfaced.

Recent commits have built successfully for aarch64 in our CI [1], but 
are then failing with these "relocation truncation" errors during the 
automatic generation of a test package [2] (which probably uses 
different compiler flags).

[1] https://github.com/cygwin/cygwin/actions/runs/47304441228
[2] https://github.com/cygwin/scallywag/actions/runs/47304441291


Aswin,

I think you wrote elsewhere about some outstanding issues with 
relocations. Is this symptomatic of those? Or some other known issue?

