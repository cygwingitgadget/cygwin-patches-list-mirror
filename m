Return-Path: <SRS0=vbKq=J3=nifty.ne.jp=takashi.yano@sourceware.org>
Received: from mta-snd-e05.mail.nifty.com (mta-snd-e05.mail.nifty.com [IPv6:2001:268:fa04:731:6a:99:e2:25])
	by sourceware.org (Postfix) with ESMTPS id ACCD9446DF47
	for <cygwin-patches@cygwin.com>; Tue,  8 Dec 2026 02:20:42 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org ACCD9446DF47
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=nifty.ne.jp
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=nifty.ne.jp
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org ACCD9446DF47
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=2001:268:fa04:731:6a:99:e2:25
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796696443; cv=none;
	b=x8R9wF76m8ESNr4+md5E+6NN7Pa3iJGMGfWNBT+vft81LLzhEovRtFUZEIiIB2DOFKSzVgSVd+JMuMKjmLVN1VD8g+1GM9ohm5AtR82j7cANbNMdKcUeu1Hl0O/LufeuDvzw3tOx0m/RcBADXTqvz/gEfXp19QOW58rvRGHMDig=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796696443; c=relaxed/simple;
	bh=ubdvRv+Tc21Ap4ZMLMXET5QTX82BvtgdrxFV2LbJFp4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature; b=NgSvDZfPuh7qzfIz5nAI8lVRRm9lHztnAgSfSyjpJg83BhHuQar3EL4m1zlWzw/smLbRwOfIqTy5XaXLlS+c+o0hkxtpMKPYx/is3KP2SykczrpYbFVgANpiLPu40s4ChfTGbbLUpGRDXv936Knc02S9vXiJ4t7M0pUVurvUQdY=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=GzZ7OwV7
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org ACCD9446DF47
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=nifty.ne.jp header.i=@nifty.ne.jp header.a=rsa-sha256 header.s=default-1th84yt82rvi header.b=GzZ7OwV7
Received: from HP-Z230 by mta-snd-e05.mail.nifty.com with ESMTP
          id <20261208022039213.ZNXH.102121.HP-Z230@nifty.com>;
          Tue, 8 Dec 2026 11:20:39 +0900
From: Takashi Yano <takashi.yano@nifty.ne.jp>
To: cygwin-patches@cygwin.com
Cc: Takashi Yano <takashi.yano@nifty.ne.jp>,
	Tom de Vries <tdevries@suse.de>
Subject: [PATCH] Cygwin: signal: Clear deltamask for masked signal as well
Date: Tue,  8 Dec 2026 11:20:22 +0900
Message-ID: <20261208022032.1575-1-takashi.yano@nifty.ne.jp>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nifty.ne.jp; s=default-1th84yt82rvi; t=1796696439;
 bh=S74E3AfkOOjFCdo8y3Q7LF9U+LB04EsusrwHzAE39xw=;
 h=From:To:Cc:Subject:Date;
 b=GzZ7OwV73QAYDrTU7ztOFleiDaJNGe+dYcvuOv2sgG5Mmj8o91FfZpq+8JTsYXYdnL861YD7
 m/xIOzMk40R+OfIutJ6sdb0tHFZByD2pjFmzoMp25VTI4aVIQXrI/d1Fg8zfFkiaiimhDP9O5B
 13SmG1B7/buNBFyIGe6SxAv7oVmj2oRLRWu/POUdxRtFCcjlJexVDwOTAEFvW0DkVll7/hHrjn
 mqdGYGNnqc8X6m+YN0tA/4odDHiEo6FWFQRHGyipuYe06L544EQx9FMReKOctDg1sHeMHr+jgn
 pfc54XFSyrrQ2gPN16gMHoFAqbKderiuEoRtZiSObjuTc7AQ==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GIT_PATCH_0,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

The commit 364226a4caaa ("Cygwin: signal: Enable the signal mask
earlier") introduced a deltamask check in find_tls(). It clears
deltamask after use, but misses the case where the signal is masked.
As a result, deltamask is left uncleared in that path. This patch
clears deltamask for masked signals as well.

Addresses: https://cygwin.com/pipermail/cygwin/2026-December/260291.html
Fixes: 364226a4caaa ("Cygwin: signal: Enable the signal mask earlier")
Reported-by: Tom de Vries <tdevries@suse.de>
Signed-off-by: Takashi Yano <takashi.yano@nifty.ne.jp>
Reviewed-by:
---
 winsup/cygwin/signal.cc | 1 +
 1 file changed, 1 insertion(+)

diff --git a/winsup/cygwin/signal.cc b/winsup/cygwin/signal.cc
index 544f9489e..d13a9cee7 100644
--- a/winsup/cygwin/signal.cc
+++ b/winsup/cygwin/signal.cc
@@ -643,6 +643,7 @@ do_wait:
 		*info = _my_tls.infodata;
 	      res = _my_tls.infodata.si_signo;
 	      _my_tls.current_sig = 0;
+	      _my_tls.deltamask = 0;
 	      if (_my_tls.retaddr () == (__tlsstack_t) sigdelayed)
 		_my_tls.pop ();
 	      _my_tls.unlock ();
-- 
2.51.0

