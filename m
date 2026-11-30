Return-Path: <SRS0=KZKO=JT=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [106.153.227.181])
	by sourceware.org (Postfix) with ESMTPS id 620134AADCD6
	for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 06:11:44 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 620134AADCD6
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 620134AADCD6
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=106.153.227.181
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796019106; cv=none;
	b=nC8GocrKpaby37T+n6qw+7dqlQAEMLCt41HuzAtoPqt1G9uPpvPwtk/UrXWBZrzRAT6uFwAuNnPqEi8ccH7GnCv73s5NPQfY/licgu4sBvJyL6HMwnCDh9voBONZOORJxEEc3ianQei0BEuFd3jKN1f8RpwC565QiinOHjnFAuo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796019106; c=relaxed/simple;
	bh=lLNHJghqZP+eSbHoyPLbn/Cq0CHDj2J3AElB6+/pHrs=;
	h=Date:From:To:Subject:Message-Id:Mime-Version:DKIM-Signature; b=OebpmAnxZRkTeMjYzqS0Mp4GtbdNM8m/0gkcWboxjOu1gN46Q5aqBD0HYcGweWh7vJnCAHIP+Nlxpw+XQiPZ8mPnqEYhnSvh7fstolvCgA9eotbq3Xf9vZTLLbgldmX4rlVXjurjr8Vd75kJOzr0vbldshFpdJ/sWj+tOTaEvis=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=jkr2yaST
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 620134AADCD6
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=jkr2yaST
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261130061141132.MTXZ.102121.HP-Z230@nifty.com>
          for <cygwin-patches@cygwin.com>; Mon, 30 Nov 2026 15:11:41 +0900
Date: Mon, 30 Nov 2026 15:11:39 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pthread: Fix key-list compilation on the 3.6
 branch
Message-Id: <20261130151139.8c6a6bc1bf6273fca157fb3a@nifty.ne.jp>
In-Reply-To: <pull.20.cygwin.1795881647082.gitgitgadget@gmail.com>
References: <pull.20.cygwin.1795881647082.gitgitgadget@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.30; i686-pc-mingw32)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796019101;
 bh=SdoS3pK5JFeUugWPtdZabXYfHjSGh7w7Nk0HEPqfvAI=;
 h=Date:From:To:Subject:In-Reply-To;
 b=jkr2yaSTuuB+sqTzfMinz5refx36SFtvD33+M/skutQM18lXzVAdLTkzOGsjgIK2YPFqWeh/
 +toLkkRiTiHTmxjIEsW1oqAd76CtfmsN9JkFVmuHzcYXZD2XrF1J0WC7pBoq7lVPwN9qMTQU3l
 ZutdTWVQ6FICUbP/O5oejV09dWVI61pSgMgq3ev56vUnUz3J/2NAaCDVYISQNaiEmebMzu7WQV
 BfSzyng+ADHtr55UI0pLv3q5l0EEAegg3p572eQrQ5EUVEhbet9KKGzF55U+XHR6jC8SSVDtGC
 vkSRzP9ECfC7ZO20Y3Zd8kJyfJUu9Qr+0qr06ybIns8K4lfA==
X-Spam-Status: No, score=-11.3 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,NICE_REPLY_A,RCVD_IN_DNSWL_NONE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Johannes,

On Sat, 28 Nov 2026 16:00:47 +0000
"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> wrote:

> From: Johannes Schindelin <johannes.schindelin@gmx.de>
> 
> The destructor-performance backport makes each List node carry a previous
> link as well as a next link. The 3.6 branch still uses this list to track
> thread-specific data keys, but pthread_key was left without the previous
> link. Instantiating the updated helpers therefore prevents thread.cc from
> compiling.
> 
> Give the maintenance key type the link required by its existing list.
> List_insert already initializes it before publishing a key, so no
> additional constructor changes are needed.
> 
> The failing maintenance builds are recorded at:
> https://github.com/cygwin/cygwin/actions/runs/45732358971
> 
> Fixes: 2dc93eb0a905 ("cygwin: pthread: Improve the performance of the
>   destructor")
> Assisted-by: GPT-6.1 Sol
> Signed-off-by: Johannes Schindelin <johannes.schindelin@gmx.de>
> ---
>     Cygwin: pthread: Fix key-list compilation on the 3.6 branch
>     
>     The destructor-performance backport makes each generic List node carry a
>     previous link as well as a next link. The Cygwin 3.6 branch still uses
>     this list for thread-specific data keys, but pthread_key lacks the
>     previous link. Both maintenance CI builds
>     [https://github.com/cygwin/cygwin/actions/runs/45732358971] therefore
>     fail compiling thread.o.
>     
>     Restore the missing node link on cygwin-3_6-branch. List_insert already
>     initializes it before publishing a key, so no constructor or other
>     source changes are needed.
> 
> Published-As: https://github.com/cygwingitgadget/cygwin/releases/tag/pr-20%2Fdscho%2Ffix-pthread-key-prev-3.6-v1
> Fetch-It-Via: git fetch https://github.com/cygwingitgadget/cygwin pr-20/dscho/fix-pthread-key-prev-3.6-v1
> Pull-Request: https://github.com/cygwingitgadget/cygwin/pull/20
> 
>  winsup/cygwin/local_includes/thread.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/winsup/cygwin/local_includes/thread.h b/winsup/cygwin/local_includes/thread.h
> index dd6c02a70..7f291d1e8 100644
> --- a/winsup/cygwin/local_includes/thread.h
> +++ b/winsup/cygwin/local_includes/thread.h
> @@ -269,6 +269,7 @@ public:
>  
>    /* List support calls */
>    class pthread_key *next;
> +  class pthread_key *prev;
>  private:
>    static List<pthread_key> keys;
>    void _fixup_before_fork ();
> 
> base-commit: 2dc93eb0a905d557067028e3d5113c9a8fa87be4
> -- 
> cygwingitgadget

Thanks for catching this!
I completely overlooked. Pushed.

-- 
Takashi Yano <takashi.yano@nifty.ne.jp>
