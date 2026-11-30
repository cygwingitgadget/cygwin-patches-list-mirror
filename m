Return-Path: <SRS0=rZ5b=JT=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo012.btinternet.com (btprdrgo012.btinternet.com [65.20.50.237])
	by sourceware.org (Postfix) with ESMTP id C52EA4B8BB32
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 22:38:17 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C52EA4B8BB32
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C52EA4B8BB32
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.237
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796078298; cv=none;
	b=sLw4DBK941ZNlLxOUh51Wpb+isQkHAaFEWvAHfyAmnXwP00lJckBI/h3TFlcmdOcbvPBSOXFtsjleKE23qL8zU/+yozzLmytIxse4Lp3nAvSJTEh0Ai7IjOuWZJwfQSyjs0FEPKP3Hb4CKXQMaRtPX/jHdKLSnFakEsncOAa1yg=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796078298; c=relaxed/simple;
	bh=pTnFvRi10Y4/oEO3aMxchTaRF6P+Lgadhyv1HfwmFdY=;
	h=Message-ID:Date:MIME-Version:From:Subject; b=m394z/3dEiIyH3g084LjgpKcoND6+3bKliU0SFj7jqoDUkvOushEgtJ7hg6QoAzk/kWaH4/74dBLy9H3j/hONUYx/ghKovLNn9E45p+X0im/C46H0Lh4aLYoeRFvHVisZd2pBjU28ISvCXeGU06VGicsnUi0kuWBuN8REZJzmzk=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C52EA4B8BB32
Authentication-Results: btinternet.com;
    auth=pass (PLAIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6A7161CE190B296E
X-VadeSecure-score: verdict=clean score=30/300, class=clean
X-RazorGate-Vade: dmFkZTG2/65a9qbm/wToKi4cFeRZVaLc+7RHS6SmnAJdMolPPEeDZSWyKcIyAT3cyzydyuRYHBjGcMUowBLLOkvkLMFAvC+Vn56p0gCDPAHj7xmDak7ETt1/WBgARJGAsiTDaGDMbGCUHV28B11qnOlCyUWmtsSBDyyYJJENEuEHN9gLmseYd6NI00dOVJBcylgs70qIRicke89baXjf/X1PFDy6M7NmyNlw0Qg4paSToIdDa4Ha3BViRQRV+iXM0n6fiUoVTU4lkYPYeFsL8cQ8wfA8UxH3AAbs8IrzrMrZL8lsHdOrqyLhkrm1ctzt1KqiTY4CNAa9PsD4GbEObsfEh83Kg5bjHhuq9ME10znunFZxOdLvuPoNVFu+tHxzIrsZkfJaG40TRsxKdqOhz8D51ye7jzr5m4HbvwcjqQG43gxegUL1ZYs1PLRnwxK+JaBgYltqd6ooUOQcXNScyc+GqcMU1X8p5Y+09RKU+lXVwxz4LrOQl/828w6qYZ22mIgfPeWHda2m19nLhuZw8ygV4TyILXGXztuKwqhsyHglDmpmIXmqH7TMkd5+GWbInIip7DXvzB+fLtgwVJsY7lZhZvid/5AcWViEws6Uw9DKVQsNQoq/GIQkgzlIHZwDXJ+hqqQQbmnEaIGAvprcB5vQFnpVdXcAYCAllcjn3jWJufGxMg
X-RazorGate-Vade-Verdict: clean 30
X-RazorGate-Vade-Classification: clean
Received: from [192.168.1.109] (62.49.58.142) by btprdrgo012.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6A7161CE190B296E for cygwin-patches@cygwin.com; Mon, 30 Nov 2026 22:38:16 +0000
Message-ID: <40e98854-4981-49d6-b195-af86fe56cb1f@dronecode.org.uk>
Date: Mon, 30 Nov 2026 22:38:15 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jon Turney <jon.turney@dronecode.org.uk>
Subject: Re: The meaning of "Signed-off-by:" in patches
Cc: cygwin-patches@cygwin.com
References: <636bc5ac-7500-4d18-966d-ffb73d87da3c@dronecode.org.uk>
 <96aba361-6358-403e-b2e8-a9f39000f4a4@SystematicSW.ab.ca>
 <e9b5add5-05f6-4911-95fc-eca7384aa195@dronecode.org.uk>
 <afdc1d88-4c58-4fc6-b2f2-4105b0f83c08@SystematicSw.ab.ca>
Content-Language: en-GB
In-Reply-To: <afdc1d88-4c58-4fc6-b2f2-4105b0f83c08@SystematicSw.ab.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.3 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,MISSING_HEADERS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H4,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 23/10/2026 03:03, Brian Inglis wrote:
> On 2026-10-22 10:22, Jon Turney wrote:
>> On 18/10/2026 18:53, Brian Inglis wrote:
>>> On 2026-10-18 04:56, Jon Turney wrote:
>>>>
>>>> I've made a (long overdue) revision to the "Contributing the the 
>>>> Cygwin DLL" page [1], to state what we think "Signed-off-by:" in a 
>>>> patch means (going forward), by reference to the DCO [2].
>>>>
>>>> Hopefully, this is uncontroversial and unproblematic, but please let 
>>>> me know if you think otherwise...
>>>>
>>>> [1] https://cygwin.com/contrib/dll.html#before_starting_legal
>>>> [2] https://developercertificate.org/
>>>
>>> Ignoring the DCO Copyright which does not imply it applies there, but it
>>
>> I don't understand what you are trying to say here.
> 
> The copyright is (c) Linux Foundation, which was confusing for me, and 
> required re-reading everything to be sure what it meant.

That (only) applies to the text on that page.

>>> would be worth while stating something like where the DCO is applied 
>>> to the Cygwin project, authors, and contributors; also newlib licence is
>>
>> Sorry. Rather than being explicit, I assumed that it was clear from 
>> context that I am only talking about changes to the winsup/ 
>> subdirectory of the newlib-cygwin repository.
> 
> I think you have to be clear and distinguish here for new contributors.

I am mindful of the point you make, but sometimes, context matters.

This discussion is taking place on a mailing list called 
"cygwin-patches", whose express purposes is for "submitting patches to 
the Cygwin DLL".

Also see the title of the page [1].

>> Yes, as previously discussed ([1]), we should do something about 
>> packages and ancillary programs in cygwin-apps and everything else, 
>> but that is a task for another day, and preferably for someone who is 
>> not me.
>>
>> [1] https://cygwin.com/pipermail/cygwin-apps/2024-November/043939.html
>>
>>> BSD, but Cygwin is LGPL3+?
>>
>> And?
> 
> We provide a BSD release which covers newlib, but should not really be 
> necessary for just Cygwin winsup, should it, or is there some other reason?

The reason is Red Hat. This is touched upon in [1].

But I'd apparently forgotten about [3], which says that's no longer a 
concern. So we can probably move to simply asking people to license 
their changes for the Cygwin DLL under the LGPL.

But I'm not going to change that unilaterally, so this will have to wait 
until Corinna is available.

[3] https://cygwin.com/pipermail/cygwin-patches/2025q3/014182.html

>>> What should we be doing about GnuPG2 signed -S commits?
>>> I could easily add that, but unsure what the infra and tooling is 
>>> like for repo writers?
>> I don't think there is any reason not to use signed commits.
> 
> So we should recommend -s -S and the other relevant headers?

This already mentions -s for 'Signed-off-by:'

The use of signed commits is, I think, a detail for the patch applier, 
not the patch author.

(Yes, everyone who can push should be using signed commits, but that's a 
different topic for another discussion...)
