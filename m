Return-Path: <SRS0=daNV=KJ=gmx.de=Johannes.Schindelin@sourceware.org>
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	by sourceware.org (Postfix) with ESMTPS id D2EDA4BA2E04
	for <cygwin-patches@cygwin.com>; Tue, 22 Dec 2026 19:27:24 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org D2EDA4BA2E04
Authentication-Results: sourceware.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmx.de
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org D2EDA4BA2E04
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1797967645; cv=none;
	b=kCS7hgOjGegen8Q+dhsMFoHyF0yldGolLQxEpHeeafPRscfw24aq/W2PE1YoocI2nhDKwrNZQxToiNSQuQH61/tHDDNaX4dBmi1ozg9W16utBMBKNTBxylBfpoPUZtqyHz2fx/j6AkkODi/FOlIhi6fjDXHoibXoIGBspef7TAw=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1797967645; c=relaxed/simple;
	bh=boE9CVY2Fv8WpfilvaiT16aa9k5I+QjzXzSVqCxCmD0=;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version; b=Xit8mxuSsHWXqToJhaMUg1Dt+OelcYbnvtDzanV3wwFuSdc3FZVKdyE1I1LjItWBgp5T78prf0pYauTaSbeETGoIvRg5C7SgoLJgLxRVY8vLE4fz3etrpDmynCtVBKwexj1Cl7NxMUc77YhEOUAicYj4Wsyc2BwUzmdYatLf7Y8=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FAKDL3Sh
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org D2EDA4BA2E04
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FAKDL3Sh
DKIM2-Signature:  i=1; m=1; t=1797967643;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGN5Z3dpbi1wYXRjaGVzQGN5Z3dpbi5jb20+;
 d=gmx.de;
 s=s31663417:rsa-sha256:WD2kBEIoORS8pUBL9Djbxq/BYOZe
   AQn0NuKFmJno6CvZR/SbDnHqikrpk5pFLhrBfcmOzrrLWAEzaJvFDlMhM2xjP8aldTb4cnaO+4u
   QwzXBzjKWu4gyfn6k0EUkCCpqBiIf8zwZ6Lq1TEu1MUTE+gkRB6e13GqiJ2WM9mMjAx8LJTtTmX
   Q1fNkyUltPGWyFp0wdt/aVb/XbAqdq6Jyj9V+y0l40cdVDYV1YAk8MjmfqIiyjDp2gDrVLYhirQ
   ysML5JzQUzxnv07jnRSdMzTRlfeeHr8BAdwK3iYixG7GWR0f5S6tHOwu6k3hn8fPWwlqLRi33Th
   JdWuKyODF9iKKw==;
Message-Instance:  m=1;
 h=sha256:
   jAP7C7xCNNVAXcGDbpF4Tz/1FUSt0EZl3NPKIZMvPZ0=:
   boE9CVY2Fv8WpfilvaiT16aa9k5I+QjzXzSVqCxCmD0=,
  sha512:
   Tz0ePmONXkGQhlMR4Ab3VvxwyUPu7OoJWhgKe1NMctaXS1ntZJLqHL11fU3i+N/ed+AXCpr1gte0Jyr8wFlMBQ==:
   KL4QMKrBSiiDzvVcQcj4+5NPFI2pwCeaubqLDlG8a1ga7Qx9t89JAnRXEUU8XaGeG2CeKnI7xdez7Ccm1aBEjA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797967643; x=1798572443;
	i=johannes.schindelin@gmx.de;
	bh=boE9CVY2Fv8WpfilvaiT16aa9k5I+QjzXzSVqCxCmD0=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=FAKDL3Shg66d/PcpUy/FVg+7JKwpeS37ahV52Y7ci39f8o8+lHP9uQzITP9JTxKN
	 lH+9b09bEboLWgkaJ61DWn5AGG0/5wkJKFs3OB1zdUI64F6WQ342D1MES9XnIjkJL
	 Tn0wyZGpxyu6r6b7psuVDgG+BBJ5Bf6AiVNqHg+iMA3sRiVVJHmIB4QJj+d1fk/4E
	 VVb1+9/T7W7IgBTVtIrJQ8go0Alnwxi3OmU1eNapDIUwt3hOP+PmjeZchBGYll2hU
	 SO8Pn2S8KxFFv6U/mA8RZkxegURWgnJ1VhZWR7XqATccYpXN/uzNzz08QRNf+nwCs
	 WdeLL5hOqKqw4fimIA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXp5a-1xs9p91tuO-00QBxt; Tue, 22
 Dec 2026 20:27:23 +0100
Date: Tue, 22 Dec 2026 20:27:21 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Federico Elia <federico.elia.majo@gmail.com>
cc: takashi.yano@nifty.ne.jp, cygwin-patches@cygwin.com
Subject: Re: [PATCH 1/2] Cygwin: signal: Deliver non-incyg signals from a
 permanent VEH on x86_64
In-Reply-To: <nh-112f4c51-013c-43df-9587-395a3bf87703@google.com>
Message-ID: <9e7a0bc0-b62c-eaea-965a-d6d83e330775@gmx.de>
References: <nh-112f4c51-013c-43df-9587-395a3bf87703@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:J3h/2YpBBrOoqmj/p1DsUqWIHAGVg3tO4nQTkpkJtl+SLrT+qa1
 VK4bcFL3n4Vc+R5Iprujh/Y4IpGsJvPSstIAaJWv86nBxdMTBYQUOnKSBnwv+GMNpQyq257
 MaIv04BYs4MkH6YqZwHsIV0cY+iptIUM9I6QUFi5gKf61bbHJE1mhh/3lAtCcsiJWKoe0HX
 /2Sv18GoLgbQvUgg665hg==
UI-OutboundReport: notjunk:1;M01:P0:nD+KOWk0ycc=;DCAfattpS5LouKd9P4cRP5j5x7t
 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
 UUARqnUvUkKHZav
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,KAM_GOOGLE_REDIR,MALFORMED_FREEMAIL,RCVD_IN_MSPIKE_H5,RCVD_IN_MSPIKE_WL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi,

I do not see this email at
https://inbox.sourceware.org/cygwin-patches/20261217134902.147-2-takashi.y=
ano@nifty.ne.jp/#r,
therefore I reply with the fully-quoted response by Federico.

Ciao,
Johannes

On Mon, 21 Dec 2026, Federico Elia wrote:

> Hi Takashi,
>=20
> Thank you for the review and for the new series. I like your design
> better than mine: without the wait in interrupt_now() there is no
> timeout left to handle.
>=20
> I tested the two patches of the series together with your separate patch
> for incyg ("Keep incyg set while restoring the signal mask"). 3.6.x
> below is the MSYS2 runtime, which has the same signal code.
>=20
> - Reproducer from git-for-windows/git#6595 on Windows Server 2025, 200
> runs of bash each: 3.6.12 crashed 11 times and hung once, with your
> patches there was no failure.
> - Cygwin main (81b36b7f0) with the GitHub workflow of the repository:
> 293 tests pass, 4 are expected failures, none fails. The stress tests
> kill and sigsuspend now pass, on ARM64 also sigq. Without your
> patches they hang or leave processes behind on the same commit.
> https://www.google.com/url?q=3Dhttps://github.com/feder-cr/msys2-runtime=
/actions/runs/50939064586&source=3Dgmail&ust=3D1797991236882000&sa=3DE
> - Windows 11 on ARM64 (x64 emulation), 6000 signals to a thread that
> runs a loop: 3.6.12 dies after 10 to 2876 signals with exit code
> 0xc000026f, 5 times out of 5. With your patches all signals arrive.
> - One failure that I could not reproduce: in the workflow run above, the
> stress test sigrt stopped on ARM64 with "Signal stack corrupted
> (-135108001267708886)?". It did not come back in 202 more runs of
> sigrt with your patches, 122 of them on ARM64. Without them, sigrt
> hung in 3 of 202 runs.
>=20
> Testing also showed a problem in my own patch which yours does not have.
> If Windows is already dispatching a fault of the thread when
> interrupt_now() sets TF, the step never comes. Yours completes the
> delivery with that fault. Mine can wait for the step forever, and the
> thread gets no more signals. So please go on with your series.
>=20
> I found two cases that still fail. I have a patch and a test for each
> of them, on top of your series on main:
> https://www.google.com/url?q=3Dhttps://github.com/feder-cr/msys2-runtime=
/commits/ty-cyg-final&source=3Dgmail&ust=3D1797991236882000&sa=3DE
>=20
> 1) A handler ahead of ours raises an exception of its own.
>=20
> While our step is being dispatched, a vectored handler registered ahead
> of ours can raise another exception, for example by calling
> OutputDebugString(). sigdelegate_deliver() takes it for the step. Then
> the real step arrives, nobody consumes it, and the process exits with
> 0x80000004. If SEH handles the nested exception, 3.6.12 fails in the
> same way. If the other handler continues it itself, 3.6.12 survives and
> your series does not.
>=20
> The patch saves the stack pointer when it arms the delivery and ignores
> an exception that was raised below the CONTEXT of the step. Checking TF
> in the context does not work, because of the fault case above. I tried
> that first.
>=20
> 2) The signal handler calls fork().
>=20
> If the signal interrupted user code, the child crashes when it returns
> from the handler (exit code 0xc0000409). It returns into the exception
> dispatch of its parent. This is not new. 3.6.2 works, 3.6.4 and
> 3.6.12 fail, because since f305ca916ad2 the handler runs inside an
> exception dispatch.
>=20
> The patch sets ContextRecord->Rip to sigdelayed after the step, so the
> dispatch is over before the signal handler starts. If the stepped
> instruction faults and the exception has to go on to SEH, it calls the
> handler as you do, so fork() still fails in that case.
>=20
> With both patches the whole workflow is green on main: 296 tests pass, 4
> are expected failures, and all 63 stress tests pass on x86_64 and on
> ARM64. The reproducer has no failure in 200 runs. The two new tests
> for these cases fail with your series alone.
> https://www.google.com/url?q=3Dhttps://github.com/feder-cr/msys2-runtime=
/actions/runs/50941382343&source=3Dgmail&ust=3D1797991236882000&sa=3DE
>=20
> Feel free to take them into your series. I can also send them to the
> list on top of it, whatever you prefer. Like my earlier patches, I
> offer them under the 2-clause BSD license.
>=20
> For the series and the incyg patch:
> Tested-by: Federico Elia <federico.elia.majo@gmail.com>
>=20
> One more thing: singlestep-unload.cc has to wait alertably because the
> signal thread is created by an APC. I have a fix for that and will send
> it separately.
>=20
> Regards,
> Federico
>=20
