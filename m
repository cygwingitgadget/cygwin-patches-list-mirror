Return-Path: <SRS0=wSEj=JW=maxrnd.com=mark@sourceware.org>
Received: from m0.truegem.net (m0.truegem.net [69.55.228.47])
	by sourceware.org (Postfix) with ESMTPS id 22FC74BA23F8
	for <cygwin-patches@cygwin.com>; Thu,  3 Dec 2026 08:26:02 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 22FC74BA23F8
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=maxrnd.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=maxrnd.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 22FC74BA23F8
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=69.55.228.47
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796286362; cv=none;
	b=COCZEAn5XUETt3n9Wmh9QgK1Eq/JepjcdaG1YP4lbzA4Mg3eE8ixtsZReGZLoha82YQOlxqWWrf5VriN7X+ZCXHeH8hRww9cqsgLQiytWh95USTECbg3SJO7E0IaSmDkcURv0QzRUSQGIciwO5oJTk78djn1SG/UXoEykaKkBes=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796286362; c=relaxed/simple;
	bh=tkyRVqWRC2dKr6Fcaml7fXpxts+gkf275kDRgRKMPEg=;
	h=Message-ID:Date:MIME-Version:Subject:To:From; b=tI0cJvG/rMFkmsDaEc3cZcPAeZQpjhw3a0fitLH2n9KLXbl5wjy9pMwma9j8Q1AINp/YdShW2VPyLj01t0Y537wlDqbAU+IWZR6Gmo1FGp+Xd8sPFim194pyZFk0c6K0qEeFSGkbGe5baZYCtEJMg1vnUw5n7qIqxIjelK7cT9w=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 22FC74BA23F8
Received: (from daemon@localhost)
	by m0.truegem.net (8.12.11/8.12.11) id 6B38cqxf062824
	for <cygwin-patches@cygwin.com>; Thu, 3 Dec 2026 00:38:52 -0800 (PST)
	(envelope-from mark@maxrnd.com)
Received: from 50-1-253-193.fiber.dynamic.sonic.net(50.1.253.193), claiming to be "[192.168.4.101]"
 via SMTP by m0.truegem.net, id smtpdjpgf14; Thu Dec  3 00:38:47 2026
Message-ID: <a5772a0f-2eea-43f0-813d-ba7cdeed5246@maxrnd.com>
Date: Thu, 3 Dec 2026 00:25:59 -0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Cygwin: /proc/registry: close root key handle in open_key
To: cygwin-patches@cygwin.com
References: <20261202083527.1876-1-elennaro@gmail.com>
Content-Language: en-US
From: Mark Geisert <mark@maxrnd.com>
In-Reply-To: <20261202083527.1876-1-elennaro@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.3 required=5.0 tests=BAYES_00,GIT_PATCH_0,KAM_DMARC_STATUS,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hello Elennaro,

On 12/2/2026 12:35 AM, Elennaro wrote:
> open_key() fetches the root key via fetch_hkey().  Since commit
> b2ec6677eda5, fetch_hkey() returns a real handle for HKEY_CLASSES_ROOT,
> HKEY_CURRENT_USER and HKEY_CURRENT_CONFIG, opened with
> RegOpenUserClassesRoot(), RegOpenCurrentUser() and RegOpenKeyExW().
> open_key() closes the parent key only if parentOpened is set, and that
> flag is only set for subkeys, so the root handle leaks as soon as the
> path has a second component.
> 
> Every stat(), open() and opendir() below these roots leaks a handle.
> A tree walk below /proc/registry/HKEY_CURRENT_USER piles up about
> 10,000 key handles per second, and the kernel paged pool grows with
> them (pool tags "Key " and "VReg") until the process exits.
> HKEY_LOCAL_MACHINE and HKEY_USERS are not affected, because
> fetch_hkey() returns the predefined handle for them.
> 
> Set parentOpened for the root key when it is a real handle, using the
> same "handle < HKEY_CLASSES_ROOT" test as fhandler_registry::close().
> Predefined handles are still never closed.
> 
> Addresses: https://cygwin.com/pipermail/cygwin/2026-October/260140.html
> Fixes: b2ec6677eda5 ("Fix memory and handle leaks due to fdopendir:")
> Signed-off-by: Elennaro <elennaro@gmail.com>
> ---
> I provide this patch to the Cygwin sources under the 2-clause BSD
> license.
> 
> Measured on msys2-runtime 3.6.9 (Git for Windows, Cygwin 3.6 based),
> unpatched: a 20 second tree walk below
> /proc/registry/HKEY_CURRENT_USER raised the process's handles on that
> key from 0 to about 210,000, pool tag "Key " from 4 to 59 MB and
> "VReg" from 1 to 43 MB.  All of it returns to baseline when the
> process exits.  The same walk below /proc/registry/HKEY_USERS stays
> flat at about 170 handles.  The original reporter says the
> 3.7.0-0.618 test release leaks as well.
> 
> I have not built a patched DLL; the change follows the code path
> above and mirrors the existing close() logic.  Downstream report:
> https://github.com/msys2/msys2-runtime/issues/369
> 
>   winsup/cygwin/fhandler/registry.cc | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/winsup/cygwin/fhandler/registry.cc b/winsup/cygwin/fhandler/registry.cc
> index 26ee05f..06f9e37 100644
> --- a/winsup/cygwin/fhandler/registry.cc
> +++ b/winsup/cygwin/fhandler/registry.cc
> @@ -1091,6 +1091,9 @@ open_key (const char *name, REGSAM access, DWORD wow64, bool isValue)
>   	  if (hKey == (HKEY) INVALID_HANDLE_VALUE)
>   	    return hKey;
>   	  hParentKey = hKey;
> +	  /* HKCR, HKCU and HKCC are real handles opened by fetch_hkey (),
> +	     predefined handles must not be closed. */
> +	  parentOpened = (hKey < HKEY_CLASSES_ROOT);
>   	}
>       }
>     return hKey;

Thank you for the patch and supporting documentation.  The patch looks 
good to me.  After local testing, I will apply it to the Cygwin 3.7.0 
and 3.6.x source trees.
With appreciation,

..mark
