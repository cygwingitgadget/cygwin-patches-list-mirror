Return-Path: <SRS0=Jq4B=J2=gmail.com=vipul871v@sourceware.org>
Received: from mail-yw1-x112b.google.com (mail-yw1-x112b.google.com [IPv6:2607:f8b0:4864:20::112b])
	by sourceware.org (Postfix) with ESMTPS id 38EB54467A95
	for <cygwin-patches@cygwin.com>; Mon,  7 Dec 2026 10:14:18 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 38EB54467A95
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=gmail.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 38EB54467A95
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2607:f8b0:4864:20::112b
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1796638458; cv=pass;
	b=pOn5XDfOt9JcYdCxF2qU2VHkSIPahai+/257inYhhmnPLsB8C1NQdNoJun99FMJ4mar083DIoXHTD4+YPQlDHnTP2qv6HwWPncVZBHiSN8uB7aa+akqvtUEo56iBcWDQu9qa6EiFiQ20zDulI2fJLxAV9BlbBzF5qQgzPjEmSrQ=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796638458; c=relaxed/simple;
	bh=ZSmS0I3QTmNHn42aDPywg0so9FCu0eMPJaZkbrVviFY=;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To; b=u4qtq5JLyJOJ2xCMKyA6ASoRGELqAq41kEavmpuw8yvmkjf5+Q7sTYb0na+Umzbf89Lm1DFRD/AoKX4dj0r0e8eb/oPYFnZoBEbdnyZXaGaRP1QexblrqzYi+22U5SIoc7pLBloEzv5cNv16ewBHBp/m45jupXN/xrpCn/cwPVs=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e03HyNck
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 38EB54467A95
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e03HyNck
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b4d86f5328so20821517b3.0
        for <cygwin-patches@cygwin.com>; Mon, 07 Dec 2026 02:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638457; cv=none;
        d=google.com; s=arc-20260327;
        b=n4kovrOyY50kdmhneQd2tB3Y7jyMafOfrMu5pl/5ydLV64uOHRZQL2RcLayW419YUg
         2hy3WHKujgoF7DG5vOoh2qEI3dA1QlaHKamR/OTQ37tla0L1M7YFn7vX6/LOjih5X8gX
         GOCJoDaMDgHGzSG2TIOVuKQO1Rj/oWLILAsGQcjmBGOWVV/t3blBxA7F42s4tKpZSZsY
         OPOuoYT2/5Xugh5fBNMM/6Kta16dI+byTdA4tzO6Vo8Nir2Zjow+zYYbXTiEDsIPWCpw
         VNDu7WbHWiCYzVBYgGYHRuavz7EvInUncxEvNpiaXT47XVALC1cmJye5ZRGksBmOSevX
         7ytw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=sg4R4D/OM8sYxTx6r1OZWeQtOWWlq865TrvOCdq9Cfk=;
        fh=YLobnwiB6mlxg8mZw4jwzI5+9rNrzFWI954radGPi+I=;
        b=dqxbCnKHSgR08+nApWsFlSpBiZiyJBcE6bejeV+TFz+V0HKhr6vi5cSigcpsmf8U8i
         CoHDnsfGHIUGEY1vRdYtHymT4mr6ip8+H+QrTqvt8SeQRtvNwBXtOEjmBJuBP0vAtCfg
         ZOtLNcfGVdl+uLEQlm3APIRIYANfAR4BcZQMnILcXQsFjg44DHVVlp64yc8ka1lHnnis
         ipMqFX4P0gGewR9y61nIm9cZtgr4CGG24SgWg5GxH6DKFFwPoEsl2KLNreLMDnaEXtVj
         39ccPMVLgQ88A0ndt9EIOsRsf+7PHS0/p9jcyOQuHiZd2C29W0GgqQwaLdwy6dNHGwmD
         7OMg==;
        darn=cygwin.com
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638457; x=1797243257; darn=cygwin.com;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sg4R4D/OM8sYxTx6r1OZWeQtOWWlq865TrvOCdq9Cfk=;
        b=e03HyNcke4EJO5cxT9U1em+wRYMDAHS0L+J+xWZd2ZHk2pSdJhDekJR0KFG1NeA9td
         sw+n+IC4lkYYg2Dq+N7aJHYFrHeXm16dQHvnWX3p2AdqasIfgvTBaUVStwQV85UtvVPs
         9te5Iz8E4nQRrhRqMDGeZaGRpv1e2ZaYTL9eOEopt3cwHLTxkOFyemKzSDb1IX4hEhKw
         hczsr1bIPFab7FO4j9Z1iVqIRok0Hsi95UO5K4/m/4AGev+rt6HK4sbL91liqRhF/7NG
         Hs34qZkaHcJh61FDta8kC0PnQ4QmK3Fo2NXjWgn3mkzvklm6LO8PlMI/E0vHBVpImszQ
         6hhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638457; x=1797243257;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sg4R4D/OM8sYxTx6r1OZWeQtOWWlq865TrvOCdq9Cfk=;
        b=k76cwnGQ52FokJV0ofiZR/hWD0L4jsYe8SJ8TJ9mCvtpYYdE3KvIyFSP0Etxqie/Y+
         crS59HUKp49aajp6C0139kV1pP1LrsPVDNH0DKFcK+6qi4aPnLho48j5WqS4RVsFCe0f
         N81kvyxhH8Lg3HPKUpudlnYOCT2zIcf9NgCLDZ1M61U9XTM+BnME527E7ZlcGR2ClRmj
         RzQwWBt/o8rbjDkeSziQ9UtL/HbK0leUpPbIb27gI/lh265BwKvf9V1nLpcfQODdlYXU
         FlejY6xD9pnlg9KeBouEOHl+b6eMZvywLZ4dqYqk9XuIx+ftDenyT04IGviPs3dYGXjG
         pKZQ==
X-Gm-Message-State: AB4q+uEgm4nQEbYZbe57+nc98jeOBUkcjIad1Jtrog2JNS/hvETzk+gm
	Wbp62sxZXkLVKELuMrfETXRhrpqtPSK6sPsQKZldWPu6z8ZuqjbszmRcc7Em2IwWxGb8IIZkNQ5
	aH9r+YpzvOX4E4jac8k5e53mn8B3e5tFouQ==
X-Gm-Gg: AZFdTZcrbfjgwPq7bLtpP4RSDUhdqoOZKXhkwJ/XGu+okDQrRKjJkr2dBgUqk+1zIwH
	8lLGCfk+RXQz1KeB//Sc+qhzvzIk3yXLM2CPro6MnejU5NFbpt4yRwmV1pNpxJFZ3eUb6uGejcu
	53QxHGjn/f8IGmdeYj9AG/JBEUcu5H7pqSZQTHtcJoc0DlrY88daSkkQLwIngX6JRoiLdkESd2Q
	imcJvxbH8rzAnrCit+WYtODEynLOI0iMrVp9bKFnpPv3JiXc3kgIht+pbwGQXEVDKJgR2E7hSly
	D3zMYMLuyAVLf9uRo3slSXIduNbyCJompaFwe3Zh5NfFCiU5Yh4oJWRp1X/9vr5Dh7Z323d/96o
	GbVIaNbyQ0jtz1BCIrs4cLRQ2hZDBxByXwFT7a3j69XBLBh1OBwU99LJ+BCHysp4i7bX3TQc=
X-Received: by 2002:a05:690c:78c:b0:8b4:dc54:1d1a with SMTP id
 00721157ae682-8b660d63f01mr46264257b3.31.1796638457530; Mon, 07 Dec 2026
 02:14:17 -0800 (PST)
MIME-Version: 1.0
From: Vipul V <vipul871v@gmail.com>
Date: Mon, 7 Dec 2026 15:44:05 +0530
X-Gm-Features: Aa3M54oZFO3-tirvUYS7MOW9tJAsJ1-l2PajI6M5J3eOARc2mZMOpJyR04wuh_A
Message-ID: <CAFVtr7LhTR=e296rXE0R-WaNEPka8eS6CVHMHQixkGu5qj6hAA@mail.gmail.com>
Subject: [PATCH] Cygwin: select: avoid helper thread for small socket-only sets
To: cygwin-patches@cygwin.com
Content-Type: multipart/mixed; boundary="0000000000000dd2c90662087d5a"
X-Spam-Status: No, score=-10.1 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FROM,GIT_PATCH_0,HTML_MESSAGE,RCVD_IN_DNSWL_NONE,SPF_HELO_NONE,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--0000000000000dd2c90662087d5a
Content-Type: multipart/alternative; boundary="0000000000000dd2c80662087d58"

--0000000000000dd2c80662087d58
Content-Type: text/plain; charset="UTF-8"

I provide this patch to the Cygwin sources under the 2-clause BSD license.

--0000000000000dd2c80662087d58--

--0000000000000dd2c90662087d5a
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-Cygwin-select-avoid-helper-thread-for-small-socket-o.patch"
Content-Disposition: attachment; 
	filename="0001-Cygwin-select-avoid-helper-thread-for-small-socket-o.patch"
Content-Transfer-Encoding: base64
Content-ID: <1a24ffef7174038cab01>
X-Attachment-Id: 1a24ffef7174038cab01

RnJvbSBjNmIyNzIwZTZjODEyNGU1N2Y5N2M5Y2QzM2JlYjkzZDU0M2UyYzhiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWaXB1bCBWIDx2aXB1bDg3MXZAZ21haWwuY29tPgpEYXRlOiBN
b24sIDcgRGVjIDIwMjYgMTA6MDg6MDcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBDeWd3aW46IHNl
bGVjdDogYXZvaWQgaGVscGVyIHRocmVhZCBmb3Igc21hbGwgc29ja2V0LW9ubHkKIHNldHMKCklm
IGFsbCBkZXNjcmlwdG9ycyBwYXNzZWQgdG8gc2VsZWN0IGFyZSBzb2NrZXRzIGFuZCBmaXQgaW50
byBhIHNpbmdsZQpXYWl0Rm9yTXVsdGlwbGVPYmplY3RzIGNhbGwgdG9nZXRoZXIgd2l0aCB0aGUg
c2lnbmFsLCBjYW5jZWwgYW5kIHRpbWVyCmhhbmRsZXMsIHdhaXQgb24gdGhlIHNvY2tldHMnIHdz
b2NrIGV2ZW50cyBkaXJlY3RseSBpbnN0ZWFkIG9mIHN0YXJ0aW5nCmEgInNvY2tzZWwiIHRocmVh
ZCBvbiBldmVyeSBzZWxlY3QgY2FsbC4gIFRoaXMgYXZvaWRzIGhhbmRpbmcgd29yayB0byBhCnBv
b2xlZCBjeWd0aHJlYWQgYW5kIHdhaXRpbmcgZm9yIGl0IHRvIGZpbmlzaCBvbiBlYWNoIGNhbGwu
CgpTZXRzIHdoaWNoIGRvbid0IHF1YWxpZnkgKG90aGVyIGRlc2NyaXB0b3IgdHlwZXMsIHRvbyBt
YW55IHNvY2tldHMsIG9yCmEgc29ja2V0IHdpdGhvdXQgYW4gZXZlbnQgaGFuZGxlKSB1c2UgdGhl
IHRocmVhZCBhcyBiZWZvcmUuCgpTaWduZWQtb2ZmLWJ5OiBWaXB1bCBWIDx2aXB1bDg3MXZAZ21h
aWwuY29tPgotLS0KIHdpbnN1cC9jeWd3aW4vc2VsZWN0LmNjIHwgNTYgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA1NSBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvd2luc3VwL2N5Z3dpbi9zZWxlY3QuY2Mg
Yi93aW5zdXAvY3lnd2luL3NlbGVjdC5jYwppbmRleCA3YzE0ODAwZmQuLmE5ZTI3Yjk1OSAxMDA2
NDQKLS0tIGEvd2luc3VwL2N5Z3dpbi9zZWxlY3QuY2MKKysrIGIvd2luc3VwL2N5Z3dpbi9zZWxl
Y3QuY2MKQEAgLTE4OTIsNiArMTg5Miw0NCBAQCBpbml0X3Rsc19zZWxlY3RfaW5mbyAoKQogICBy
ZXR1cm4gdHJ1ZTsKIH0KIAorLyogTWFya2VyIGZvciBzdHVmZi0+ZGV2aWNlX3NwZWNpZmljX3Nv
Y2tldDogc2VsZWN0IGlzIHdhaXRpbmcgb24gdGhlCisgICBzb2NrZXRzJyB3c29jayBldmVudHMg
ZGlyZWN0bHksIHdpdGhvdXQgYSAic29ja3NlbCIgdGhyZWFkLiAgKi8KK3N0YXRpYyBzZWxlY3Rf
c29ja2V0X2luZm8gZGlyZWN0X3NvY2tldF93YWl0OworCisvKiBJZiBhbGwgZGVzY3JpcHRvcnMg
aW4gdGhlIHNlbGVjdCBzZXQgYXJlIFdpbnNvY2sgc29ja2V0cyB3aXRoIGFuIGV2ZW50CisgICBo
YW5kbGUsIGFuZCB0aGUgc2V0IGZpdHMgaW50byBhIHNpbmdsZSBXYWl0Rm9yTXVsdGlwbGVPYmpl
Y3RzIGNhbGwsIHdhaXQKKyAgIG9uIHRoZSBzb2NrZXQgZXZlbnRzIGZyb20gc2VsZWN0X3N0dWZm
Ojp3YWl0IGl0c2VsZiByYXRoZXIgdGhhbiBzdGFydGluZworICAgYSAic29ja3NlbCIgdGhyZWFk
LiAgUmV0dXJuIGZhbHNlIHRvIGZhbGwgYmFjayB0byB0aGUgdGhyZWFkLiAgKi8KK3N0YXRpYyBi
b29sCit0cnlfZGlyZWN0X3NvY2tldF93YWl0IChzZWxlY3RfcmVjb3JkICptZSwgc2VsZWN0X3N0
dWZmICpzdHVmZikKK3sKKyAgc2VsZWN0X3JlY29yZCAqcyA9ICZzdHVmZi0+c3RhcnQ7CisgIGlu
dCBjb3VudCA9IDA7CisKKyAgLyogTGVhdmUgcm9vbSBmb3IgdGhlIHNpZ25hbCwgY2FuY2VsIGFu
ZCB0aW1lciBoYW5kbGVzIHdoaWNoCisgICAgIHNlbGVjdF9zdHVmZjo6d2FpdCBhZGRzLiAgKi8K
KyAgd2hpbGUgKChzID0gcy0+bmV4dCkpCisgICAgaWYgKHMtPnN0YXJ0dXAgIT0gc3RhcnRfdGhy
ZWFkX3NvY2tldAorCXx8ICsrY291bnQgPiBNQVhJTVVNX1dBSVRfT0JKRUNUUyAtIDMKKwl8fCAh
KChmaGFuZGxlcl9zb2NrZXRfd3NvY2sgKikgcy0+ZmgpLT53c29ja19ldmVudCAoKSkKKyAgICAg
IHJldHVybiBmYWxzZTsKKyAgaWYgKCFpbml0X3Rsc19zZWxlY3RfaW5mbyAoKSkKKyAgICByZXR1
cm4gZmFsc2U7CisKKyAgLyogU2FtZSBhcyB0aGUgdGhyZWFkIHdvdWxkIGRvIGZpcnN0OiBwaWNr
IHVwIGV2ZW50cyB3aGljaCBhcmUgYWxyZWFkeQorICAgICBwZW5kaW5nIGFuZCBtYWtlIHRoZSB3
YWl0IHJldHVybiByaWdodCBhd2F5IGlmIHRoZXJlIGFyZSBhbnkuICAqLworICBib29sIHJlYWR5
ID0gZmFsc2U7CisgIGZvciAocyA9ICZzdHVmZi0+c3RhcnQ7IChzID0gcy0+bmV4dCk7ICkKKyAg
ICBpZiAocGVla19zb2NrZXQgKHMsIGZhbHNlKSkKKyAgICAgIHJlYWR5ID0gdHJ1ZTsKKyAgaWYg
KHJlYWR5KQorICAgIFNldEV2ZW50IChfbXlfdGxzLmxvY2Fscy5zZWxlY3Quc29ja2V2dCk7Cisg
IHN0dWZmLT5kZXZpY2Vfc3BlY2lmaWNfc29ja2V0ID0gJmRpcmVjdF9zb2NrZXRfd2FpdDsKKyAg
bWUtPmggPSByZWFkeSA/IF9teV90bHMubG9jYWxzLnNlbGVjdC5zb2NrZXZ0CisJCTogKChmaGFu
ZGxlcl9zb2NrZXRfd3NvY2sgKikgbWUtPmZoKS0+d3NvY2tfZXZlbnQgKCk7CisgIHJldHVybiB0
cnVlOworfQorCiBzdGF0aWMgaW50CiBzdGFydF90aHJlYWRfc29ja2V0IChzZWxlY3RfcmVjb3Jk
ICptZSwgc2VsZWN0X3N0dWZmICpzdHVmZikKIHsKQEAgLTE4OTksMTAgKzE5MzcsMjAgQEAgc3Rh
cnRfdGhyZWFkX3NvY2tldCAoc2VsZWN0X3JlY29yZCAqbWUsIHNlbGVjdF9zdHVmZiAqc3R1ZmYp
CiAKICAgaWYgKChzaSA9IChzZWxlY3Rfc29ja2V0X2luZm8gKikgc3R1ZmYtPmRldmljZV9zcGVj
aWZpY19zb2NrZXQpKQogICAgIHsKLSAgICAgIG1lLT5oID0gKnNpLT50aHJlYWQ7CisgICAgICBp
ZiAoc2kgPT0gJmRpcmVjdF9zb2NrZXRfd2FpdCkKKwl7CisJICBIQU5ETEUgZXZ0ID0gX215X3Rs
cy5sb2NhbHMuc2VsZWN0LnNvY2tldnQ7CisJICBtZS0+aCA9IChXYWl0Rm9yU2luZ2xlT2JqZWN0
IChldnQsIDApID09IFdBSVRfT0JKRUNUXzApCisJCSAgPyBldnQgOiAoKGZoYW5kbGVyX3NvY2tl
dF93c29jayAqKSBtZS0+ZmgpLT53c29ja19ldmVudCAoKTsKKwl9CisgICAgICBlbHNlCisJbWUt
PmggPSAqc2ktPnRocmVhZDsKICAgICAgIHJldHVybiAxOwogICAgIH0KIAorICBpZiAodHJ5X2Rp
cmVjdF9zb2NrZXRfd2FpdCAobWUsIHN0dWZmKSkKKyAgICByZXR1cm4gMTsKKwogICBzaSA9IG5l
dyBzZWxlY3Rfc29ja2V0X2luZm87CiAKICAgaWYgKCFpbml0X3Rsc19zZWxlY3RfaW5mbyAoKSkK
QEAgLTE5NzIsNiArMjAyMCwxMiBAQCBzb2NrZXRfY2xlYW51cCAoc2VsZWN0X3JlY29yZCAqLCBz
ZWxlY3Rfc3R1ZmYgKnN0dWZmKQogICBzZWxlY3RfcHJpbnRmICgic2kgJXAgc2ktPnRocmVhZCAl
cCIsIHNpLCBzaSA/IHNpLT50aHJlYWQgOiBOVUxMKTsKICAgaWYgKCFzaSkKICAgICByZXR1cm47
CisgIGlmIChzaSA9PSAmZGlyZWN0X3NvY2tldF93YWl0KQorICAgIHsKKyAgICAgIFJlc2V0RXZl
bnQgKF9teV90bHMubG9jYWxzLnNlbGVjdC5zb2NrZXZ0KTsKKyAgICAgIHN0dWZmLT5kZXZpY2Vf
c3BlY2lmaWNfc29ja2V0ID0gTlVMTDsKKyAgICAgIHJldHVybjsKKyAgICB9CiAgIGlmIChzaS0+
dGhyZWFkKQogICAgIHsKICAgICAgIFNldEV2ZW50IChzaS0+dzRbMF0pOwotLSAKMi41Ni4wCgo=

--0000000000000dd2c90662087d5a--
