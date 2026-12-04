Return-Path: <SRS0=JEuX=JX=gmx.de=Johannes.Schindelin@sourceware.org>
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	by sourceware.org (Postfix) with ESMTPS id C466A4BA7995
	for <cygwin-patches@cygwin.com>; Fri,  4 Dec 2026 15:48:17 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org C466A4BA7995
Authentication-Results: sourceware.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmx.de
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org C466A4BA7995
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796399298; cv=none;
	b=YUijplkeWCw7eSlHMpzO43MH5OZv98qM2x7YPbtkHh+hzU4m+caRmj5ncuB7dIhC9J+bIAC4WpuGUS8u1sMCBUHFhel8o3KZwgJxffX4QIf5HreAvEsjlTIKZ/PZjJcCLTgeMTZy0dGNjuMtp72tmbMLd+K7N/3jV8gHDPAiCMY=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796399298; c=relaxed/simple;
	bh=QGIx/GXcxxmMras09flkZK31FqoBuqFofGJi6g6/e7Y=;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version; b=AYaWIpqxxAmysM8fTxcdYBL1e2tT4M7K95T5YEQoL5MhWox1clPU4FMOHB3wiNwpW2MU2W0ESqOXkvQcEpk+Ull7iK6RjHTF//rUA6LBhUOcDsAzV8n70jpV3ghZuEliT7NJwBet6W98EAKyaT+VYUuy1YO1sav0E1/smpdOkSg=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W8C40YgP
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org C466A4BA7995
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W8C40YgP
DKIM2-Signature:  i=1; m=1; t=1796399296;
 mf=PEpvaGFubmVzLlNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGN5Z3dpbi1wYXRjaGVzQGN5Z3dpbi5jb20+;
 d=gmx.de;
 s=s31663417:rsa-sha256:rv6OeD81L1NPcS+tmJXwYIrd7h2t
   WIFsSrji6or29bAc/FhSUN4qI3qg+dE67bIIYGgoYYSj9XPXx//OvXs7W7CnkSp9+0gLTyS6gJX
   gGHhqr/esgf8qmTGLVOh5I2EkuXzIPO8vblbfSHG5cUc0CrsVRNiDE2aPlCMG1/O/sHLhovz1Sr
   uivm2XVivWr2rjdKtlxB13KMRzIgjScK6b9YtOJ2JE/C2VK1fqkhAvDd8LUQclclFaIbU9ba83t
   X75E31iQDWVrb+JYGxn/1ciQ9+SGm9ICJlzbwFo4d9yiQrFJ3hihRq8uHGsUc6amr6QGEdQ9faV
   Gy2gDUcP8g5DOw==;
Message-Instance:  m=1;
 h=sha256:
   AyEJMKVNeahJs7PCcy0w0MAWMA8Mf2QgALLQUx6AW2w=:
   QGIx/GXcxxmMras09flkZK31FqoBuqFofGJi6g6/e7Y=,
  sha512:
   icgfIRuHaCIkTCj6UiAvsF472ekXOpwPD4FirqUsr8OQcZwbcppLBey5Hh9pUkOsn/p4YLy7CeYvDErMzLSTKg==:
   WO2VzaHekU0xEShtfdnMJ0OLzOpeIs2V++JjTuKVhz0h4L0ZM9v7JeZ6GxNXlBXBcd0SJG/V4gpR1f/AJNXsTw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796399290; x=1797004090;
	i=johannes.schindelin@gmx.de;
	bh=sw3Y5BgvOJjuflP/bC2sXRWhWSmg1goqzjzSo/P5pPI=;
	h=X-UI-Sender-Class:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=W8C40YgPkysjzaZe5eCOPYSeqk0IYCOQIvGu+rfmT/unubgliPp0paVye39f/skq
	 D4xgRVKi2MLE0lVvexP/DiZa3BbryruTODKXDh/VO30jtwK5fJxNKS1Fz3dlXN6tK
	 HUbtmcqR4pUQbBebMM5Di/tT0xviqUwwd1RaZEhEChgYSvzAZaaQftL11o3gPJvFf
	 6wy0UpUNyo7+Jdxqeq/2Td+tj+Rul9Nvq7KLXmZUOjMoa1rz34HhJB2DngYPgIII8
	 Qvj92yRSpiGet4rB6fNTjM9q93Q7foOjscSWnOkAQhrxzexR6QOeA5X4H+cMcxemp
	 QsyczjoQl32v0JFTzw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M7b6l-1xYiIR2zXx-00DWQl; Fri, 04
 Dec 2026 16:48:10 +0100
Date: Fri, 4 Dec 2026 16:48:09 +0100 (CET)
From: Johannes Schindelin <Johannes.Schindelin@gmx.de>
To: Takashi Yano <takashi.yano@nifty.ne.jp>
cc: cygwin-patches@cygwin.com
Subject: Re: [PATCH] Cygwin: pipes: nt_create: stop retrying after unexpected
 errors
In-Reply-To: <20261204210839.3454340d395d7dd22c00ad27@nifty.ne.jp>
Message-ID: <12688355-c5ea-59b3-dfc1-4f58e4a39264@gmx.de>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com> <20261204202609.cbdfbef4b6e8f849ade8b199@nifty.ne.jp> <20261204210839.3454340d395d7dd22c00ad27@nifty.ne.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Provags-ID: V03:K1:z4+8CqPX+DwS+C19n/3bWgEf3KmwH8qwkvrcAnNnXzSqvQGB8ko
 37e1Jmy9lVUYGnj/6RsAU11xuVHTESdd/to2TYAppMIr3R/fCQ3+PeQTEwj1XUv11dSrUw5
 Lb3M+vwgAlXVJhz1KJvsr2xxX540lGtZ37f5fBvAADO7+N2UlYBQ/tqof9KmDZI1dkaKVR5
 XfwdO8fjJBLgpEJ77cfHw==
UI-OutboundReport: notjunk:1;M01:P0:pKx5NXjcOPA=;nwhTifFlCHkdrS3BHLAIhdfNEWD
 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
 X8Lfh/BjoN1j0UueGvIMbQNVskOOHjMtgYszg==
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-9.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,MALFORMED_FREEMAIL,RCVD_IN_MSPIKE_H5,RCVD_IN_MSPIKE_WL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

On Fri, 4 Dec 2026, Takashi Yano wrote:

> On Fri, 4 Dec 2026 20:26:09 +0900
> Takashi Yano <takashi.yano@nifty.ne.jp> wrote:
>=20
> > On Fri, 04 Dec 2026 08:29:06 +0000
> > "Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail.com> wrote:
> >=20
> > > diff --git a/winsup/cygwin/fhandler/pipe.cc b/winsup/cygwin/fhandler=
/pipe.cc
> > > index 2ff5dfa2f..cbeaecb08 100644
> > > --- a/winsup/cygwin/fhandler/pipe.cc
> > > +++ b/winsup/cygwin/fhandler/pipe.cc
> > > @@ -1073,7 +1073,7 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDL=
E &r, HANDLE &w, DWORD psize,
> > >       Retrying will probably never be necessary, but we want
> > >       to be as robust as possible.  */
> > >    NTSTATUS err =3D STATUS_SUCCESS;
> > > -  while (!r)
> > > +  while (!r && !err)
> > >      {
> > >        static volatile ULONG pipe_unique_id;
> > >        LONG id =3D InterlockedIncrement ((LONG *) &pipe_unique_id);
> >=20
> > The patch looks OK to me. However, I feel it makes the code a bit
> > harder to read.
> >=20
> > What about moving
> >   if (err)
> >     {
> >       r =3D NULL;
> >       return err;
> >     }
> > inside thee `while (!r)` loop? IIUC, that should work as well.
>=20
> I also wonder whether `if (err)` should be `if (!NT_SUCCESS (err))`.

Great idea! v2 incoming.

Thanks,
Johannes
