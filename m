Return-Path: <SRS0=T/bl=J4=dronecode.org.uk=jon.turney@sourceware.org>
Received: from btprdrgo008.btinternet.com (btprdrgo008.btinternet.com [65.20.50.197])
	by sourceware.org (Postfix) with ESMTP id AF59048590FF
	for <cygwin-patches@cygwin.com>; Wed,  9 Dec 2026 14:22:06 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org AF59048590FF
Authentication-Results: sourceware.org; dmarc=none (p=none dis=none) header.from=dronecode.org.uk
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=dronecode.org.uk
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org AF59048590FF
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=65.20.50.197
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796826126; cv=none;
	b=g6VJRP//2ArhO1AzpWgOdGDHW8ARFM4OoAdIBp/JuFTBcw87oIQc6uUwW5Owb7bTPd8kaZHEv/e7NWoJIvsASZQMYkqub+MXpOk935yBE3iAtTHziFlL2a4O77UjES3wWQ7/seJpa6yPOtxj7qQWq8B2Ac/9MOFuPQPNrfCaNRM=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796826126; c=relaxed/simple;
	bh=0/KEyYvKDW2cFKEcGS9jTKpa6F9HhNin88ZXu+tlELE=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=JBVySRtbhLoq4gaQF8Kpd0Qr/3DI4uWjmml/WCnFxcTRLgfJvIxk4DTp3NuMrA83t/OKZgiir1rX7S7B/PmYHtwr9Qj7pajIKONWwJ1tEJFxLzYE8xQX04ejvnOtVwy8Fyo6PwMb0ZqjGNQD/ai2b6Kz1Hjf/xmr5BaAplaz5ek=
ARC-Authentication-Results: i=1; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org AF59048590FF
Authentication-Results: btinternet.com;
    auth=pass (LOGIN) smtp.auth=jonturney@btinternet.com
X-Originating-IP: [62.49.58.142]
X-OWM-Source-IP: 62.49.58.142
X-OWM-Env-Sender: jon.turney@dronecode.org.uk
X-SNCR-Rigid: 6B16532600682EE2
X-VadeSecure-score: verdict=clean score=0/300, class=clean
X-RazorGate-Vade: dmFkZTFVUNO2vIFUFUU4wQqx0me4EYZTj5B/aww+mLFa5efSyOSn7zVx9UMKL6SwbpjnS9lFLR7bNGhEWUgUdmc5kwxsfWx/a8jLeusyIww2PclHhLESW/J6uq6yNh2AeSenRDNdBjbYpq1oBTrv2rHFCeMVI4v5xQBgsG3pJPTSHpBUlJihRzzovJC6VSVlGborGlaVLY12hrZZT3heT31hMQLY14ZuCtx5rlMZBy1ONzh+hGuGLVpuqrEzdrFx9//GB9AiQldBZHGnu9d2oAf/Q40iHdU5c2fyMHSEZGdnVtfkEIdNsc6PawKR4lnhT2ucyHQvKZ1EO3U3QTEzrPNf7gxYIBEGqCf2Lr6/vQWKcKphIBmd4Y+chFNFMHMvW7yjzS1sDH4DxvWgQOR4K8icNJ6GY6d9tUy8LXEVpBZGkaJnzrheAZ50WGgZ35jaqHl/8Ch0KwP29WgqtsCy7+EK1WOLoFaN6JmTPFqmQIyG64AvDA8XeY8hGUrzavm9sILfPS1xLvMa4AJ0S2gUycbiOa901CAUBK2QQxmbkBKRGqfea9tTxhjHF/MBk8ziFbA0Od+IDAsP8hdrG2N3pTbVXl0YLawamNUSbJwoHG90OV4EvXsc/P1ICrjK6Bpbt9g34OqWZp27/dc3mSlXSqYno3aakGx+MyyblBsBycbujCGPYw
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from tambora (62.49.58.142) by btprdrgo008.btinternet.com (authenticated as jonturney@btinternet.com)
        id 6B16532600682EE2; Wed, 9 Dec 2026 14:22:05 +0000
From: Jon Turney <jon.turney@dronecode.org.uk>
To: cygwin-patches@cygwin.com
Cc: Jon Turney <jon.turney@dronecode.org.uk>
Subject: [PATCH] Cygwin: autoload: adapt for gcc 17 changes in 128-bit rv ABI
Date: Wed,  9 Dec 2026 14:21:14 +0000
Message-ID: <20261209142115.29209-1-jon.turney@dronecode.org.uk>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.1 required=5.0 tests=BAYES_00,GIT_PATCH_0,JMQ_SPF_NEUTRAL,KAM_DMARC_STATUS,RCVD_IN_DNSWL_NONE,RCVD_IN_MSPIKE_H4,RCVD_IN_MSPIKE_WL,RCVD_IN_PBL,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

In gcc 17, the ABI for returning a 128-bit value has changed: rather
than returning the value in %xmm0, the value is returned via a slot
pointed to by %rcx.

The change is actually quite small, but writing this in a form which
uses conditional compilation inside inline assembly inside a macro
definition is hard, so the diff isn't obvious:

> -       movq    0x28(%rsp),%rcx         # return address as parameter   \n\
> +       leaq    0x10(%rsp),%rcx         # slot for 128 bit return value \n\
> +       movq    0x28(%rsp),%rdx         # return address as parameter   \n\
>         call    " #func "                                               \n\
> -       movdqa  %xmm0,0x10(%rsp)        # 128 bit return value in xmm0  \n\
---
 winsup/cygwin/autoload.cc | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/winsup/cygwin/autoload.cc b/winsup/cygwin/autoload.cc
index 37c4a3438..5627ba3f2 100644
--- a/winsup/cygwin/autoload.cc
+++ b/winsup/cygwin/autoload.cc
@@ -373,6 +373,37 @@ dll_load (HANDLE& handle, PWCHAR name)
    in the wrapper, after return from the function, when we exactly know
    where the original return address is stored on the stack. */
 
+/*
+   gcc >= 17 has a different ABI for returning 128-bit values
+*/
+
+#if __GNUC__ >= 17
+#define INIT_WRAPPER(func) \
+__asm__ ("								\n\
+	.text								\n\
+	.p2align 4,,15							\n\
+	.seh_proc _" #func "						\n\
+_" #func ":								\n\
+	pushq	%rbp							\n\
+	.seh_pushreg %rbp						\n\
+	movq	%rsp,%rbp						\n\
+	.seh_setframe %rbp,0						\n\
+	subq	$0x20,%rsp						\n\
+	.seh_stackalloc 32						\n\
+	.seh_endprologue						\n\
+	leaq	0x10(%rsp),%rcx		# slot for 128 bit return value	\n\
+	movq	0x28(%rsp),%rdx		# return address as parameter	\n\
+	call	" #func "						\n\
+	movq	0x10(%rsp),%rax		# copy over to %rax and %rdx	\n\
+	movq	0x18(%rsp),%rdx						\n\
+	leaq	dll_chain(%rip),%rcx	# load address of dll_chain	\n\
+	movq	%rcx,0x28(%rsp)		# and overwrite return address	\n\
+	addq	$0x20,%rsp						\n\
+	popq	%rbp							\n\
+	ret								\n\
+	.seh_endproc							\n\
+");
+#else
 #define INIT_WRAPPER(func) \
 __asm__ ("								\n\
 	.text								\n\
@@ -398,6 +429,7 @@ _" #func ":								\n\
 	ret								\n\
 	.seh_endproc							\n\
 ");
+#endif
 
 INIT_WRAPPER (std_dll_init)
 
-- 
2.51.0

