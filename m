Return-Path: <SRS0=uA/L=JY=gmx.de=johannes.schindelin@sourceware.org>
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	by sourceware.org (Postfix) with ESMTPS id DCD134BA7982
	for <cygwin-patches@cygwin.com>; Sat,  5 Dec 2026 06:57:09 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org DCD134BA7982
Authentication-Results: sourceware.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmx.de
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org DCD134BA7982
Authentication-Results: sourceware.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; a=rsa-sha256; d=sourceware.org; s=key; t=1796453830; cv=none;
	b=RhYyoXl33lWB9UB84G3IiCoOA2l5xBSZOQ6TDUxQvZ6wpk2ezT6U53A+1HHDJImkrhSIbebkCy6MK618TE0hjUQ9XHkZciDgUgGx9klfODfF6aDRiu+12LUZrPxJ+Pub7mXabB2SxratAeZR5FFa/jyEzkBFpnoRyPPgPx8nnuY=
ARC-Message-Signature: i=1; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796453830; c=relaxed/simple;
	bh=JyKV/XYIvaOXTM7cetfeItZmnEyP6VJ/AoyuULQfLfU=;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version; b=LYQHLDFwla7IVd95FS7iSPTx8PYMn5K/KGi+I9NRLSBysRxyP/h4anbOqc6itx5bdrLmQlh57xRz+eWogpfheHEw5QRoR6MivpnXqIP4L0+4gDTVsE0sqAtjgHcgtoQ4mixTTSmk65z7W50Q6Au4sjrvkL7lwLiYep7kGwNteGU=
ARC-Authentication-Results: i=1; sourceware.org; dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uOBUpM36
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org DCD134BA7982
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, secure) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=uOBUpM36
DKIM2-Signature:  i=1; m=1; t=1796453828;
 mf=PGpvaGFubmVzLnNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGN5Z3dpbi1wYXRjaGVzQGN5Z3dpbi5jb20+;
 d=gmx.de;
 s=s31663417:rsa-sha256:fBCy/nX36oML+0qvNQxklD+OV/t3
   0Ulij/frBWX3ofxskweVI+xAf74DmKbuJ9AGDr15vQt83RU4svewEdNlou777bED5XRZGpICDZn
   vQjC7qD5Ms4IZaQ2PSUS4tqGeSIBz7q/cuLO5mUMwtBqOiVrLzfCZXRE1ZtFdo2j/12hZMD7KkS
   JR967n7DD6CeyMU9vDP/GLLTxaXZq/0P1njJQ4OQjKAYgsP+0hcOXTAH6z7Y2GaoQaUaGfGAxjA
   +WFnczwGmlZGvSCrAuD4UiSEb1zHSgcGqERClId/DGiOP4wIc0mwoZAGziiXfvEaokLnI97Blvw
   k0A/zPWa2hHgVg==;
Message-Instance:  m=1;
 h=sha256:
   acu3oW0uZ01MTy8Fh1WOYSVgP+Jon5mh64f6Moqv09Q=:
   JyKV/XYIvaOXTM7cetfeItZmnEyP6VJ/AoyuULQfLfU=,
  sha512:
   X3UpPaHOto+1JbCyzPHFWBuvjS0FuFB1kFOpo/68DrvyBEEQDJ0rQQwCQ6PKPMNzuwsMjrSs/6nMP79nATxvvQ==:
   XBHfXrhRo8D2M4D+RcSD8lawhGGBBxeNV5vYA23B+jhfKp6F3BRRVawBSB+s7Gr6oVHA22eXhVS02r9RXqKIpQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796453828; x=1797058628;
	i=johannes.schindelin@gmx.de;
	bh=6GwB1Wp9PC12d2PR2V+O1Dw1V7y+c6oDhhUlPf4zY7k=;
	h=X-UI-Sender-Class:Date:From:To:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=uOBUpM36hFylIwnQ92jLIdwD1F3/vbnakV9GVi19qZNExSGwyuf6gjYOlSEtHWhY
	 kaBEES+DIRkLf3lkvztWQLRcr7mNxteCQHQuCkwkKildCNFo5wlztlz0B1oeTa8iD
	 Q/NTs7EkyfnAP4NggBgCM0Asf7DOoJQgzEynTcBceCBAjkjplgWFYv3+dJgE19s+S
	 1D9phzMzQD+dooVT/Z+AR/YY5qmdbHlPT09qgfRd26KwPZJrokQP64jYj2sly9RaD
	 E9FtzEooEuWitbUYaX5kSxze0fj2unI2+R4aHQBaCQyBj1W3N7/i1i7mTTLvS5s4b
	 P7Ksr+5en5YtsOrcmw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MTRMi-1y3TNQ1Os0-00YARv; Sat, 05
 Dec 2026 07:57:08 +0100
Date: Sat, 05 Dec 2026 07:57:02 +0100
From: Johannes Schindelin <johannes.schindelin@gmx.de>
To: cygwin-patches@cygwin.com, Takashi Yano <takashi.yano@nifty.ne.jp>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_Cygwin=3A_pipes=3A_nt=5Fcreate?=
 =?US-ASCII?Q?=3A_stop_retrying_after_unexpected_errors?=
User-Agent: K-9 Mail for Android
In-Reply-To: <20261205082555.418532c79421610dafa1d4f3@nifty.ne.jp>
References: <pull.21.cygwin.1796372946547.gitgitgadget@gmail.com> <pull.21.v2.cygwin.1796399326763.gitgitgadget@gmail.com> <20261205082555.418532c79421610dafa1d4f3@nifty.ne.jp>
Message-ID: <D930AA4D-D13A-4F99-8C6B-6F26552F8756@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JPYq8WLkCqP6toI8KtFix+U739IwQMDnYU6IdUjL50VsthJPAWJ
 b1nQBqZDxLzLIUYPrJ20jmGaLmvXsCAfyHwhU4FnjQqZRJ/siqc+95uoJFz//yGw25R4yjs
 uIHCxtt1ONetfDX4XDYJH6Ifmygqfc/2E4rnZSO6B1b8HmzvDZA4DUc/fApGqMXKSbehUzs
 sjBAM0MAKyolld2LXQKVQ==
UI-OutboundReport: notjunk:1;M01:P0:Pi8zG40rJRk=;RdClelUJqxojyYpZFJ7IogACHyq
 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
 TsDnQ3JhURQtBxiopsxPETVV1yDA==
X-Spam-Status: No, score=-10.6 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,RCVD_IN_MSPIKE_H3,RCVD_IN_MSPIKE_WL,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

Hi Takashi,

[Sorry for top-posting, I'm not on my computer]

Yes! This is a great simplification! Could you make that change and push, =
or do you need me to send a v3? I could do that on Monday=2E

Thanks,
Johannes



-------- Original Message --------
From: Takashi Yano <takashi=2Eyano@nifty=2Ene=2Ejp>
Sent: December 5, 2026 12:25:55 AM GMT+01:00
To: cygwin-patches@cygwin=2Ecom
Subject: Re: [PATCH v2] Cygwin: pipes: nt_create: stop retrying after unex=
pected errors

Hi Johannes,

Thanks for the v2 patch!

On Fri, 04 Dec 2026 15:48:46 +0000
"Johannes Schindelin via GitGitGadget" <gitgitgadget@gmail=2Ecom> wrote:

> From: Johannes Schindelin <johannes=2Eschindelin@gmx=2Ede>
>=20
> The `nt_create()` function keeps calling `NtCreateNamedPipeFile()` with
> a fresh pipe name as long as the read handle is NULL, so a name
> collision does not make `pipe(2)` fail=2E Any other unexpected status is
> supposed to end the attempt: the status is recorded and the read handle
> is reset=2E
>=20
> Before 82643bd18e (Cygwin: pipes: nt_create: set read handle to NULL in
> error case, 2021-09-03), after that reset, the read handle was
> `INVALID_HANDLE_VALUE`, which ended the loop=2E That commit changed it t=
o
> `NULL` so that callers would not get `INVALID_HANDLE_VALUE` back=2E But
> `NULL` is exactly the loop's retry condition=2E As a result, `pipe(2)`
> never fails with an `errno` on such errors=2E It spins forever trying ne=
w
> pipe names instead=2E
>=20
> Stop looping once an error has been recorded=2E That way, the error is
> returned as intended and the read handle stays NULL=2E
>=20
> Fixes: 82643bd18e20 ("Cygwin: pipes: nt_create: set read handle to NULL =
in error case")
> Assisted-by: Claude Opus 5=2E5
> Signed-off-by: Johannes Schindelin <johannes=2Eschindelin@gmx=2Ede>
> ---
>     Cygwin: pipes: nt_create: stop retrying after unexpected errors
>    =20
>     While working with Safet on supporting running inside MXC containers
>     [https://learn=2Emicrosoft=2Ecom/en-us/windows/apps/develop/mxc/] (y=
es, I
>     know, the "C" in MXC already stands for "containers", but=2E=2E=2E I=
 want to
>     be clear which MXC [https://en=2Ewikipedia=2Eorg/wiki/MXC] I am talk=
ing
>     about), I noticed this bug=2E It is a straight-up fix for a bug intr=
oduced
>     in 2021, unrelated to AppContainers and MXC, so here it is as a sepa=
rate
>     contribution=2E
>    =20
>     Just to be clear, this patch is based off of cygwin-3_6-branch, but =
it
>     also applies cleanly to main=2E
>    =20
>     Changes since v1:
>    =20
>      * Made it more readable, as suggested by Takashi, by moving the
>        condition and early exit into the loop=2E
>=20
> Published-As: https://github=2Ecom/cygwingitgadget/cygwin/releases/tag/p=
r-21%2Fdscho%2Flet-nt_create-not-hang-v2
> Fetch-It-Via: git fetch https://github=2Ecom/cygwingitgadget/cygwin pr-2=
1/dscho/let-nt_create-not-hang-v2
> Pull-Request: https://github=2Ecom/cygwingitgadget/cygwin/pull/21
>=20
> Range-diff vs v1:
>=20
>  1:  91ed4d9f4 ! 1:  b8e736c35 Cygwin: pipes: nt_create: stop retrying a=
fter unexpected errors
>      @@ Commit message
>      =20
>        ## winsup/cygwin/fhandler/pipe=2Ecc ##
>       @@ winsup/cygwin/fhandler/pipe=2Ecc: nt_create (LPSECURITY_ATTRIBU=
TES sa_ptr, HANDLE &r, HANDLE &w, DWORD psize,
>      -      Retrying will probably never be necessary, but we want
>      -      to be as robust as possible=2E  */
>          NTSTATUS err =3D STATUS_SUCCESS;
>      --  while (!r)
>      -+  while (!r && !err)
>      +   while (!r)
>            {
>      ++      if (!NT_SUCCESS (err)) {
>      ++        {
>      ++	  r =3D NULL;
>      ++	  return err;
>      ++	}
>      ++
>              static volatile ULONG pipe_unique_id;
>              LONG id =3D InterlockedIncrement ((LONG *) &pipe_unique_id)=
;
>      +       __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);
>=20
>=20
>  winsup/cygwin/fhandler/pipe=2Ecc | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/winsup/cygwin/fhandler/pipe=2Ecc b/winsup/cygwin/fhandler/p=
ipe=2Ecc
> index 2ff5dfa2f=2E=2E96928c109 100644
> --- a/winsup/cygwin/fhandler/pipe=2Ecc
> +++ b/winsup/cygwin/fhandler/pipe=2Ecc
> @@ -1075,6 +1075,12 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &=
r, HANDLE &w, DWORD psize,
>    NTSTATUS err =3D STATUS_SUCCESS;
>    while (!r)
>      {
> +      if (!NT_SUCCESS (err)) {
> +        {
> +	  r =3D NULL;
> +	  return err;
> +	}
> +
>        static volatile ULONG pipe_unique_id;
>        LONG id =3D InterlockedIncrement ((LONG *) &pipe_unique_id);
>        __small_swprintf (pipename_buf + len, L"pipe-nt-%p", id);
>=20
> base-commit: c0a841d048bc8205b54c8a00358b17e6d7e61634
> --=20
> cygwingitgadget

Looks better to me=2E
On second thought, though, I think the following code makes
the intent clearer=2E

diff --git a/winsup/cygwin/fhandler/pipe=2Ecc b/winsup/cygwin/fhandler/pip=
e=2Ecc
index 2312688e1=2E=2Eb47895d32 100644
--- a/winsup/cygwin/fhandler/pipe=2Ecc
+++ b/winsup/cygwin/fhandler/pipe=2Ecc
@@ -1066,7 +1066,6 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, =
HANDLE &w, DWORD psize,
   /* Retry NtCreateNamedPipeFile as long as the pipe name is in use=2E
      Retrying will probably never be necessary, but we want
      to be as robust as possible=2E  */
-  NTSTATUS err =3D STATUS_SUCCESS;
   while (!r)
     {
       static volatile ULONG pipe_unique_id;
@@ -1098,7 +1097,6 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r, =
HANDLE &w, DWORD psize,
       if (NT_SUCCESS (status))
 	{
 	  debug_printf ("pipe read handle %p", r);
-	  err =3D STATUS_SUCCESS;
 	  break;
 	}
=20
@@ -1120,19 +1118,13 @@ nt_create (LPSECURITY_ATTRIBUTES sa_ptr, HANDLE &r=
, HANDLE &w, DWORD psize,
 	  break;
 	default:
 	  {
-	    err =3D status;
-	    debug_printf ("NtCreateNamedPipeFile failed: %y", err);
+	    debug_printf ("NtCreateNamedPipeFile failed: %y", status);
 	    r =3D NULL;
+	    return status;
 	  }
 	}
     }
=20
-  if (err)
-    {
-      r =3D NULL;
-      return err;
-    }
-
   debug_printf ("NtOpenFile: name %S", &pipename);
=20
   access =3D GENERIC_WRITE | FILE_READ_ATTRIBUTES | SYNCHRONIZE;

What do you think? Does this make sense?

