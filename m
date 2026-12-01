Return-Path: <SRS0=lnbL=JU=SystematicSW.ab.ca=Brian.Inglis@sourceware.org>
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by sourceware.org (Postfix) with ESMTPS id 4AEA64BCA2D0
	for <cygwin-patches@cygwin.com>; Tue,  1 Dec 2026 05:51:37 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 4AEA64BCA2D0
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=SystematicSW.ab.ca
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=SystematicSW.ab.ca
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 4AEA64BCA2D0
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796104297; cv=none;
	b=PlFKHVy8ZdVwGFbPhvJdU+TZCv5hCcMlSX9shAtnLjoF3X9yWBie2A1aoQCbm3L6NeCDqb1CzwqNUky4DaDFaFfae+BxNYbzsPKTfLu7PH6KKBTuE9QWYSy8e3lK8wwaxnzF9oxg5iL52d3ru2UbQmgHTCq/9HUyzXTLYmfD5WI=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796104297; c=relaxed/simple;
	bh=TxCUPi8zPoLiLAmnrz9YIgl6p5oiOijkk1qO7mL8p2M=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:DKIM-Signature; b=iMbaKO/ushJXFbnh5a5haxb5aVN/J3kCBpTgEVo1oU8ZY6C1ppZ47VRUVFDF0hq8ROYAlq2/MaBCcI2JV6GK1uGL9g8SpmZXwGSIZaiCh/DxElSmOAoxMIeMnZDyz/8K2FP2DbbdgarnGH9Ufjf/iijZNmPutT8PGsO1+qVdiIo=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=SystematicSW.ab.ca header.i=@SystematicSW.ab.ca header.a=rsa-sha256 header.s=he header.b=Jpstg6Z3
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 4AEA64BCA2D0
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=SystematicSW.ab.ca header.i=@SystematicSW.ab.ca header.a=rsa-sha256 header.s=he header.b=Jpstg6Z3
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CD5E41402B6
	for <cygwin-patches@cygwin.com>; Tue,  1 Dec 2026 05:51:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: Brian.Inglis@SystematicSW.ab.ca) by omf03.hostedemail.com (Postfix) with ESMTPA id 50FAF6000A
	for <cygwin-patches@cygwin.com>; Tue,  1 Dec 2026 05:51:35 +0000 (UTC)
Message-ID: <28284920-33d8-4fc4-9fc9-8db9c5393a54@SystematicSW.ab.ca>
Date: Mon, 30 Nov 2026 23:51:34 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Brian Inglis <Brian.Inglis@SystematicSW.ab.ca>
Reply-To: Cygwin Patches <cygwin-patches@cygwin.com>
Subject: Re: The meaning of "Signed-off-by:" in patches
Content-Language: en-GB
To: Cygwin Patches <cygwin-patches@cygwin.com>
References: <636bc5ac-7500-4d18-966d-ffb73d87da3c@dronecode.org.uk>
 <96aba361-6358-403e-b2e8-a9f39000f4a4@SystematicSW.ab.ca>
 <e9b5add5-05f6-4911-95fc-eca7384aa195@dronecode.org.uk>
 <afdc1d88-4c58-4fc6-b2f2-4105b0f83c08@SystematicSw.ab.ca>
 <40e98854-4981-49d6-b195-af86fe56cb1f@dronecode.org.uk>
Organization: Systematic Software
In-Reply-To: <40e98854-4981-49d6-b195-af86fe56cb1f@dronecode.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 50FAF6000A
X-Stat-Signature: ob7udf4zpk9a7d4fhnkxnxrbdbayz7hg
X-Spam-Status: No, score=-2.4 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP,UNPARSEABLE_RELAY shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Session-Marker: 427269616E2E496E676C69734053797374656D6174696353572E61622E6361
X-Session-ID: U2FsdGVkX1/20oqQ9swz4q/r3CdIRt3ccW3SJJ5l7ig=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=SystematicSW.ab.ca; h=message-id:date:mime-version:from:reply-to:subject:to:references:in-reply-to:content-type:content-transfer-encoding; s=he; bh=UohthSP4OFAHQy8KNOkueH3djFFBE7Fddc78+wvbLhw=; b=Jpstg6Z3J3qXr/9qyN1Sl+3iMeUBpAJonNxnOrsl56Y/UD3vwMU9S5nba74HuQKa/eLgAxLq5lS0fhCOtJWCmebRkyvTw39TLGn5RHuh6brTAHX0cso/i/LDvTAlw0o6P8r3Tmqndr+SDSqY2s6CDewJ2NrSO7Nxxw8tUDKUWCTH++5vaJl9j3NkTSEIDvrOXmbvYJJgVrsuq3MbwKTNlQT5sePVyFkok7h1moDEwuxqXZto6BT/3kSYvTf2HecHS5fipc+VahL3eXhZ0pDakqU05xO0zgToSxP60NJlI3KxOfyVxwYhlw5JKZBVlKeYYA+XAaLwnlC4KKrRoJbY9g==
X-HE-Tag: 1796104295-259424
X-HE-Meta: U2FsdGVkX1+QtARrafr9DrXbDi1J9c18XcWYMC1loVhCUgDEwEEVgYUHqGQR/mhtVQq9wd2CWKnv0QUX5Ab8PoBw9Wc+IHUVzJj7LIwDn/ToJaLVInG1GZip0yVy2vt0ZmbrILWGiOnqJM8V/F8lbtz9z1CYUZlFfB2vB5wTRfhq5xbQPCoG8Mc6gwBuJJ/0xo81y54OoNwYtSP0DAhKBxClQLZqlu1FrHdW6WsfBMwvc/Uy+3AgMPrWHc5FZJwVmRIk0Ns8o97ODshmwlBxiGM34uT0HGt2ot1QW4ohbZ65ZWXEHv3MfIJNs+x0F1yUJtJQeRHV77IvGarCSazQk+tgxIoZQ96iO6I47KNdeTSDC3v91dt7ukEm80aTnqVZH2P2wwVPGe6aobfRRQQkhp/jfoAk7sqkNAfemeHhL5gJy9GPlWaPcKaC1mu2UT7M3HnkWnEASQ2pp0SM/jgtGROgKmilad6JEx8etXGqS9pMgRSAizth54NDUUitT/ZBflrprwaof2/lK4ywT6XP2b/2/YpJazykMCkfPna22cxi5asiBxqb94/nECJHRLCtXkFlcuEbV+RBpgp8wPT6tG8LhnPnxXh7NQFACx+PsuTIQ6KcUgSnpg==
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

On 2026-11-30 16:38, Jon Turney wrote:
> On 23/10/2026 03:03, Brian Inglis wrote:
>> On 2026-10-22 10:22, Jon Turney wrote:
>>> On 18/10/2026 18:53, Brian Inglis wrote:
>>>> On 2026-10-18 04:56, Jon Turney wrote:
>>>>>
>>>>> I've made a (long overdue) revision to the "Contributing the the Cygwin 
>>>>> DLL" page [1], to state what we think "Signed-off-by:" in a patch means 
>>>>> (going forward), by reference to the DCO [2].
>>>>>
>>>>> Hopefully, this is uncontroversial and unproblematic, but please let me 
>>>>> know if you think otherwise...
>>>>>
>>>>> [1] https://cygwin.com/contrib/dll.html#before_starting_legal
>>>>> [2] https://developercertificate.org/
>>>>
>>>> Ignoring the DCO Copyright which does not imply it applies there, but it
>>>
>>> I don't understand what you are trying to say here.
>>
>> The copyright is (c) Linux Foundation, which was confusing for me, and 
>> required re-reading everything to be sure what it meant.
> 
> That (only) applies to the text on that page.
> 
>>>> would be worth while stating something like where the DCO is applied to the 
>>>> Cygwin project, authors, and contributors; also newlib licence is
>>>
>>> Sorry. Rather than being explicit, I assumed that it was clear from context 
>>> that I am only talking about changes to the winsup/ subdirectory of the 
>>> newlib-cygwin repository.
>>
>> I think you have to be clear and distinguish here for new contributors.
> 
> I am mindful of the point you make, but sometimes, context matters.
> 
> This discussion is taking place on a mailing list called "cygwin-patches", whose 
> express purposes is for "submitting patches to the Cygwin DLL".
> 
> Also see the title of the page [1].

You are assuming from that all contributors understand all the context and all 
the rules.
People submit patches because there are issues they feel need fixed.

Perhaps section "Before you get started (legal)" needs moved up below the first 
section.

>>> Yes, as previously discussed ([1]), we should do something about packages and 
>>> ancillary programs in cygwin-apps and everything else, but that is a task for 
>>> another day, and preferably for someone who is not me.
>>>
>>> [1] https://cygwin.com/pipermail/cygwin-apps/2024-November/043939.html
     [4]
>>>> BSD, but Cygwin is LGPL3+?
>>>
>>> And?
>>
>> We provide a BSD release which covers newlib, but should not really be 
>> necessary for just Cygwin winsup, should it, or is there some other reason?
> 
> The reason is Red Hat. This is touched upon in [1].
> 
> But I'd apparently forgotten about [3], which says that's no longer a concern. 
> So we can probably move to simply asking people to license their changes for the 
> Cygwin DLL under the LGPL.
> 
> But I'm not going to change that unilaterally, so this will have to wait until 
> Corinna is available.
> 
> [3] https://cygwin.com/pipermail/cygwin-patches/2025q3/014182.html
> 
>>>> What should we be doing about GnuPG2 signed -S commits?
>>>> I could easily add that, but unsure what the infra and tooling is like for 
>>>> repo writers?
>>> I don't think there is any reason not to use signed commits.
>>
>> So we should recommend -s -S and the other relevant headers?
> 
> This already mentions -s for 'Signed-off-by:'
> 
> The use of signed commits is, I think, a detail for the patch applier, not the 
> patch author.
> 
> (Yes, everyone who can push should be using signed commits, but that's a 
> different topic for another discussion...)

Under the first section, the newlib note:

"Note: The newlib library (used by Cygwin for some common "libc"-like functions) 
has different contribution rules. See their project page for more information."

needs changed to read something more like:

(used by Cygwin as libc for most functions not requiring to access the MS 
Windows API)

and that COPYING.NEWLIB licence file RH statement (1) suffers from extreme link 
and content bit rot, and needs updated to reference some actual licence under 
the OSI list.
"A copy of this license is available at http://www.opensource.org/licenses.", 
appears to be meaningless, as Red Hat matches nothing in the OSI list, the 
earliest archive.org links are dead redirects, and the actual documents have 
links to licence *templates* similar to current licences.
Those statements match nothing in the OSI or SPDX license lists which contains 
or is derived from BSD, with less than a 50% match for anything, as is says 
nothing about with/without fee, nor anything about retention of copyrights, 
notices, or conditions.
The SPDX License Diff tool recommends picking from Any-OSI! ;^>

-- 
Take care. Thanks, Brian Inglis              Calgary, Alberta, Canada

La perfection est atteinte                   Perfection is achieved
non pas lorsqu'il n'y a plus rien à ajouter  not when there is no more to add
mais lorsqu'il n'y a plus rien à retrancher  but when there is no more to cut
                                 -- Antoine de Saint-Exupéry
