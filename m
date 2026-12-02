Return-Path: <SRS0=YSog=JV=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo009.btinternet.com (btprdrgo009.btinternet.com [65.20.50.104])
	by sourceware.org (Postfix) with ESMTP id 5F6C84BA7994
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 13:02:49 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 5F6C84BA7994
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 5F6C84BA7994
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.104
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796216569; cv=none;
	b=FnqAv2xJXF3iRTKvuw1mh7zs3U5v7lfM4s1BOAmtuwUJOGS8FjKwInwjsaRKPf06e5hfMikBWmYFeflwmIgfj7isIPUjCVYL5gq6WRH4tqqkzo78WC9kuA1zdzxdWORI+w9OQHBuL+8oFJ3sbbLDDZ9RXwkoPL4FpYFtaSqEvxo=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796216569; c=relaxed/simple;
	bh=xMK2GdCP0qdYChOcAwvanbOGuvJO7cjdMaoMc1rP/ms=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=AHcDd12ligcpi0/TNeHEWOXr0Boz+VPFMg/KjAt+oHf29WNi8LuG+xTGq/cFqFbLE0HUyRgWMEimwUdMO6fEfXTxudPGas6hvPsyWPIKH7k52SJYgO1tfGwPDUvGA0JE+QOLFWMM6k5R4mjMQ31BZ5SL4jcBgDd2MDk6gx6vaHY=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 5F6C84BA7994
Authentication-Results: btinternet.com;
    auth=pass (LOGIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6A715FF319571124
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTF2AZrDTQU7A79NnhR8lRw0uuEwwY6MOpMUjz50MxhhZ1lSTbM90CHO1IY/mags0lQbEG3AEqdNUDa8v1OuTG8Z8VArCkvx+1glSvS8lLlQmLo1Dna7KVQ/HZC2P9esgBbSTpph/wa7n/fwUJUgyyGgroqVDigYnuKweQJszojBH4mTXnExWFdKDQdGX3d2QyvSA4ruo8nrq7SK9nrO3oN0xkyCQx96p03xxijlhe8hW3k+riYVD2rgRGwxQ1omOv7XwPRrPF2zByu+30kQ3vyyIDdEJXAydpSpFE6XvpyTqMTR1Q0moBoqYV7a+V4evBXrnH0J4t/57WaSTjQK7gz9t/CRzsoFK8onZRsQnj/h76zRwIm9jaZNIiV3hV2MyjyH7GMUw/gimhVohcbfbeKltSyvPNXq8nKCj7UwYKFPdWcagPkzOMjf24LKgYgflkY6ZXosBkblwZpjC38+wKADjL0NrzZG46XvXOkYDqcTusS7Q8LlMQepYkYhZw40U6HgobEq3r2vNLqg62RX/GB2pd/LHkGMqowYj91AASynv9Km2Yj7uU3sdp1M+pm5p2CUYkcpoxSM3A17/2tNn5VSxgkrqj5E1NH4VVmPzQTeiRmSCoMymRshLlWuCMroDGX9v/g7AsOyohPKDU79owLG320xTH1ntxz0iAMCwvIrcw
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from tambora (62.49.58.142) by btprdrgo009.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6A715FF319571124; Wed, 2 Dec 2026 13:02:47 +0000
From: Jon Turney <jon.turney@dronecode.org.uk>
To: cygwin-patches@cygwin.com
Cc: Jon Turney <jon.turney@dronecode.org.uk>
Subject: [PATCH 0/2] Fix volatile deprecation warnings with -std=c++20
Date: Wed,  2 Dec 2026 13:02:40 +0000
Message-ID: <20261202130243.25670-1-jon.turney@dronecode.org.uk>
X-Mailer: git-send-email 2.56.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-1.7 required=5.0 tests=BAYES_00,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Fix volatile deprecation warnings with -std=c++20 (the default in gcc>=16).

Jon Turney (2):
  Cygwin: Remove uses of deprecated volatile qualifier in fork.cc
  Cygwin: Avoid warnings about deprecated volatile incyg
    increment/decrement

 winsup/cygwin/dcrt0.cc      |  6 +++---
 winsup/cygwin/exceptions.cc |  4 ++--
 winsup/cygwin/fork.cc       | 10 +++++-----
 winsup/cygwin/signal.cc     |  2 +-
 4 files changed, 11 insertions(+), 11 deletions(-)

-- 
2.56.0

