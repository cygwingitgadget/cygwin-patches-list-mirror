Return-Path: <SRS0=cEOy=JV=multicorewareinc.com=aswin.kalies@sourceware.org>
Received: from PNZPR01CU001.outbound.protection.outlook.com (mail-centralindiaazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c408::3])
	by sourceware.org (Postfix) with ESMTPS id D94224BA7998
	for <cygwin-patches@cygwin.com>; Wed,  2 Dec 2026 04:54:40 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org D94224BA7998
Authentication-Results: sourceware.org; dmarc=pass (p=none dis=none) header.from=multicorewareinc.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=multicorewareinc.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org D94224BA7998
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2a01:111:f403:c408::3
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1796187281; cv=pass;
	b=pfqMJJi4Z7hYz7E5sGRqA42dmOogRBcIFsE8tYliVa6fqt6zW9tp+2syBdA7JCgM9zLZjEfXwIx8R14M8F2r58uzLWHWO8Wzd4VmK5LmFuWjMxfEm9rrZxYvHDZ3FF0YdGnTf4RdIUOa6qzv9UY5dZykJq4joQEZub97nqyHP4Q=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796187281; c=relaxed/simple;
	bh=p9S5mj0Yp7LKx4wNBoaf5NyWrMCR2lVnL35ZXo0UbIA=;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version; b=sub0ovaADQp5Nt80kdvCqy1g5hS2h8cczuV11vIQBSJA1ZdQx1fqBTlW5SqrEVw0mnW3vPgWbyZuGOjSmZ5xr9AROX+z2hUJNXFzMk+9I03KK+KMXLTSUvBqdNE9ponvmLQ8K3v4r8IkOp0WvTgfoEe6eEOzqfhB1gEwBJTB1LA=
ARC-Authentication-Results: i=2; sourceware.org; dkim=pass (2048-bit key, unprotected) header.d=multicorewareinc.com header.i=@multicorewareinc.com header.a=rsa-sha256 header.s=selector1 header.b=X4n0Xp4K
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org D94224BA7998
Authentication-Results: sourceware.org;
	dkim=pass (2048-bit key, unprotected) header.d=multicorewareinc.com header.i=@multicorewareinc.com header.a=rsa-sha256 header.s=selector1 header.b=X4n0Xp4K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vdFmv1H6do+IBiZ6HkHwDEvV75tf+BPZdoQkMIUQlzDjohvPkXE8SHNkAO+5DO0disgPkVj9cr+cuB5pRKt2ncpGjkzvvwPkbgI6QYPSQJW1umLKm0UsDEL2j3JfVl6Ah5FXsUIgIz2bp9sSw4AjLxFCWFjCKUlD/gpN84qMANvcUPRM6fTHWgWMNs57QW3bRtpZ2NTMawRk3htC2vnV26a/9i1jyTQajAbPbJPCu/UjjkpH5SKJHOner9m3IBNFv8BT6TtKvNiSr1ndL3cDXSQmWo26LZYXrTy8/PGqa04vJ/BEHpZ2jKAu0tNEVDsWnRmLJB1XkglGScuUfIi8nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p9S5mj0Yp7LKx4wNBoaf5NyWrMCR2lVnL35ZXo0UbIA=;
 b=gQ0d1SMvjnjRnZkrnf67cNdNqSU6ZBLEKeGhVmwwWsIw3Sox3KOSS4tHwJmWH9GldDSs6FTzybT/mmK48Fra8s6Wfuk8rXmsYazQzI/6fkrDfvOytbSrwpLSc/S8zVqDx4LjTbFM3l/tgVPGHdcUk8jNPAL95aDJDR8+X2rKEwsMp8InLb5rtNKHrt92ZF/M9M4/nWHyjLkrtcah68RuOATFay41lHLiy082OAmMZv76dst83NnRk1KMP9L16psZN6TZvBNimVtFeYBWlBX5+D38tp9/I7ItjVZ/icKd8eNwu7b3cftH/NWi4Tw1hHpqr94BwzIzA/+aKoBCCaYUxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=multicorewareinc.com; dmarc=pass action=none
 header.from=multicorewareinc.com; dkim=pass header.d=multicorewareinc.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=multicorewareinc.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p9S5mj0Yp7LKx4wNBoaf5NyWrMCR2lVnL35ZXo0UbIA=;
 b=X4n0Xp4K0wxrj7GKtjs3mZzQzi14HMXFDczEiPX06f030S+zj3lOlWCLzgcV5bTQzzsTCon1Vea7SWG1y9l7Bxygbwz4dcPw45+CEag9VUMoOO8bK/q1u4lO7WJ/mkQb3SfU2JQSq4q8CZO5VCgp/7J0KJQGqy8WI4hLnAlSBmyMAFQHw6obO2Zgnz0ClP6H1jYnkpxIdU1VirNLgOtl+dCf4Dz1+emBo2fwT7KPTczCUb4dBYD5g/e3BMzwJDrfnBorX5lkWGK+6BU0ddtn3XeSqB3AUP/oAe+MGRRSuloQwVPLXOzMNNWZaXvKit21Z1/PO7yQd6J61HlDMk50iA==
Received: from PNZP287MB4431.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:283::19)
 by MA0P287MB1644.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:fe::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:54:34 +0000
Received: from PNZP287MB4431.INDP287.PROD.OUTLOOK.COM
 ([fe80::6de9:49ca:27bd:aa25]) by PNZP287MB4431.INDP287.PROD.OUTLOOK.COM
 ([fe80::6de9:49ca:27bd:aa25%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:54:34 +0000
From: Aswin Kalies Ramkumar Mangayarkarasi <aswin.kalies@multicorewareinc.com>
To: Jon Turney <jon.turney@dronecode.org.uk>
CC: "cygwin-patches@cygwin.com" <cygwin-patches@cygwin.com>
Subject: [PATCH v2] Cygwin: gendef: restore incyg in AArch64 longjmp
Thread-Topic: [PATCH v2] Cygwin: gendef: restore incyg in AArch64 longjmp
Thread-Index: AQHdcqHDDheUk7Bnk0SMu4ILQ6tsVLdJTNNr
Date: Wed, 2 Dec 2026 04:54:34 +0000
Message-ID:
 <PNZP287MB443159254865C7E95B74A52FF74C2@PNZP287MB4431.INDP287.PROD.OUTLOOK.COM>
References:
 <PN3P287MB1320FF86B79E02E9DF36286FF79E2@PN3P287MB1320.INDP287.PROD.OUTLOOK.COM>
 <0d5a6703-fb83-45ac-93c8-1e114816942e@dronecode.org.uk>
 <PN0P287MB3307038791382893DD232E55F7702@PN0P287MB3307.INDP287.PROD.OUTLOOK.COM>
In-Reply-To:
 <PN0P287MB3307038791382893DD232E55F7702@PN0P287MB3307.INDP287.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-GB, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=multicorewareinc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PNZP287MB4431:EE_|MA0P287MB1644:EE_
x-ms-office365-filtering-correlation-id: 926fe01f-aca9-48ab-183e-08df50305c40
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|39142699007|31052699007|38070700021|56012099006|261022075727099003|10067099003|55112099003|18002099003|22082099003|4143699003|8096899003;
x-microsoft-antispam-message-info:
 3irdMjc+26F410xVKuNwMFzpVxx0zS7qTWoBjl/pdjx0zLcVVdfQxH4hfFfK0VAEC+ZhwsBDSKNbqz8qOSr7yo7TBVx/AeW9ptPVDnbQXirStirUptjn9eE406eOV6DkFk7/y26Rp7MF1ph3Ht9ZyJsWmC/dm/gTvY0sENCSWwe3DwrxBWOb5AD5gDbCxWSySecAy2ZaoxYE3drJjjfpJZ3STJSKWJ6MwOYmSvVIr3Wwx0lm8/3uE0FaX8geXlui1Yrft55XA59Giia9mZJJmbf4sL8Wn5iqFH5XXbspwWXzVu+MQZDpwoy9mHT3EWF4Abg/NUHxKabI/ztPoICt2X5/PuC5fF/b01dEZ7VzJep8AMRuWQBB7rrFqt/Hkfa6/IniK9nVJh4jXmE7QR4GhyqiVNZz0vEYSc9qACakACac8+m3HP8QKVB0aGisPOeZVXax7Md9vzfjhoo3czOBvU+BgFdPtB0YP/BbJS1CbI32FSRwhjJGWu8M9Hz8+X0pOm0H/dPaTIveLoL/BYJ1Si7edBdxqoPJjSKHdjKhNqMXL+GnyvzxsWpgJ5ZdplFSF50AAhBYGJtV/oFciaEUYQeFwcwyFls0u1m+QC9lnNNfltqvZGIXQfkirBuyHpd39d2FlbJu/85ULT8kRIq2xUYBZ6qzdIYaI/gn8cPTOtSXFIt070odJiJX+8/ByJGJu5j14lp/dPDCLNJVUvzhzQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PNZP287MB4431.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(39142699007)(31052699007)(38070700021)(56012099006)(261022075727099003)(10067099003)(55112099003)(18002099003)(22082099003)(4143699003)(8096899003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?imwdKEg4ASI2jMmSE7RYksgpQXZAgMPOpcCH0qa43pOp4a9dwiqNWVZv3g?=
 =?iso-8859-1?Q?lzh4CC8TNDtJxQB0eIzDeRjJ5zG8FgOiQGOxrTF0eyI2M5CWTAnlcH+kvE?=
 =?iso-8859-1?Q?aHh7SaABKlj1fExjjabxLKaXPg9zxVd/w58tg4xfM4VT9HvkB/WXaVi2iQ?=
 =?iso-8859-1?Q?7UrTioUTwAs/TaBhy3CToxTSRFa8bjKWNEslGvf0bYmZf9HUOdpjInD5dM?=
 =?iso-8859-1?Q?2hLrdCjutlQhv3lCvcXfWYWFkd9imxIHznSW+8LSr4WiweEF9Kto4pxbs0?=
 =?iso-8859-1?Q?qqZeL7/LfILqJz5VlXCwMYQ+k1JvQo+rg351hOCu3CvuETf9mdN+ZM8cTv?=
 =?iso-8859-1?Q?ENtgo0CwoW8xEoAomlWjPGMsoIoyqagLUrlaI5rCda1hz4yLwtEN11RHOL?=
 =?iso-8859-1?Q?43lI7OKEx7Udo7OVOoIwJPsGrwiDHknxDV5LYCqZ/gFzjAyv0Nye53aipU?=
 =?iso-8859-1?Q?UDqIip2cbMzxRTIP+0lF3Prf5w6xHBiliRlmy8TM/puXjPiB6MwvovOkpQ?=
 =?iso-8859-1?Q?jYRY/YmAHHaXcBTDA8Tx13pk9mUH8+iCzUFBPQje5LXzfyyhoUevE0iONS?=
 =?iso-8859-1?Q?YMWOn+GlQ9c+73pKWR3VmZG0qbsLBRkBPWj+w0kXQvzfdHL7KYnC7NCqcJ?=
 =?iso-8859-1?Q?3DpaFHb+XsCDvmvQDVjEN37NKWvIdbb2vB4Z+48AOqNzzT13jcYPZEaORG?=
 =?iso-8859-1?Q?dkPQSsKpf1xqBeps3Pn+RzxVrxv96zj1tgauvecR440TIlaPZQ2h305RgT?=
 =?iso-8859-1?Q?PmcYHHLeQc8XAmMQ21p/HdTt7U9oX58atXNM7c7csLrKOSUDBgkVz22jiR?=
 =?iso-8859-1?Q?eGq+h95UYBA4Kn+NcAMEVsj0yS62GofYMG3Psleib2afQAM/fe3RRxyhVV?=
 =?iso-8859-1?Q?iXdJ30XwjBA7EAQ2ASS/B3+lO1v9YETlNrUj27xAkqiL3xBKd5nNnuIUy5?=
 =?iso-8859-1?Q?eJXVQ62yGVF/vaYa+jKtY3W+m1l79RTMsApqbKynOre57WUNJoNYcJAL9b?=
 =?iso-8859-1?Q?45ExnS1KxcjpkavgbCpX+xRrMIsYqgNrAb4CGdF6IjIugIgFagL4KSNpeP?=
 =?iso-8859-1?Q?wnVWyR5KMiIi0vDHVauYcHUtb1hykszOtda8ZHxp+QZMZqq5/nSoEpSnyO?=
 =?iso-8859-1?Q?+MiaKsUjOfdCKDFrIO9YF1ew0C0U14fYYiYOm5lC7vE23t5U5ryKO7TBtH?=
 =?iso-8859-1?Q?MmC1r3DoKmngGQUP1LDgVYLrT6dt4CyjIYh8r0hsig2OUTowVDMRvpDrUr?=
 =?iso-8859-1?Q?ZQnD1BFp261ylEhqOjXpP/Na3TsK6XbsVFcKF8vUFpESOZeNhB8ufXPTxK?=
 =?iso-8859-1?Q?rpxxZSd2zAWPq6tl+FjkY+vzaW0tIXr9bwIyp9nIN6crqvQs3117ilLa2F?=
 =?iso-8859-1?Q?KNL3R0vtwYZ/UIcDubzdJtYRkhn91lR7/WWgrHLo869M4ZlezdjDtLUM2E?=
 =?iso-8859-1?Q?tYD4f9hgrWPblDYcx1HvVgjKOrjexfiAK6NbEPx5yhothXnIt9eZHFVjwj?=
 =?iso-8859-1?Q?VSIZ4K0pBtdZUchpTAnssOZBCknWxUqOTivhPi1cOgAKvfgjS24nLj/cGi?=
 =?iso-8859-1?Q?dg+2np+F6D5khhVNQKYwxo6/MziZy5ViqB/DeqAiegB1rMNeo0dnmPlUqr?=
 =?iso-8859-1?Q?0NbYxyXW40FJOHdS8JogEyX71/+48zNN/ZyL99wHCmM7b0l3u2l3YBAYmN?=
 =?iso-8859-1?Q?gzdKufKtqpEE+mPAIqSxdAzy2UzlAZFZuZZKitsT31VuJdL3OmckH2DPUq?=
 =?iso-8859-1?Q?ZpWS6gE7xhwYbv9KK6/lwK+iEGpCXyXD9cpUZ7BCKtNcpV7mNP7LWpq+bv?=
 =?iso-8859-1?Q?EdJSSf6GAX9B/yUyJt5t4AkQJvcE++1/RHVlr1FRlrE6PzaGJhrw?=
Content-Type: multipart/alternative;
	boundary="_000_PNZP287MB443159254865C7E95B74A52FF74C2PNZP287MB4431INDP_"
MIME-Version: 1.0
X-OriginatorOrg: multicorewareinc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PNZP287MB4431.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 926fe01f-aca9-48ab-183e-08df50305c40
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:54:34.5674
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ffc5e88b-3fa2-4d69-a468-344b6b766e7d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: REYV2aRgUcHLgp3AJV/zU5ZQpwlMoRsb/WnONJmDy3kjxl5Xgm44yrNY3j71RdsUEESQQxlDHKJSX1sI8TX2aEBV2CnRGvOnP6Gh/5TE6vlztvV0VUh9skcCBRboNK2Q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0P287MB1644
X-Spam-Status: No, score=-4.9 required=5.0 tests=BAYES_00,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,GB_MSAUTHSOURCE_INDIA,HTML_MESSAGE,SPF_HELO_PASS,SPF_PASS,TXREP shortcircuit=no autolearn=ham autolearn_force=no version=3.4.6
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--_000_PNZP287MB443159254865C7E95B74A52FF74C2PNZP287MB4431INDP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Jon,
A gentle ping on this one. v2 adds the once3 reproducer to the testsuite an=
d covers the interaction with 7fd5f9c93 that you asked about. I'm happy to =
rebase or change anything if needed.
Thanks, Aswin

--_000_PNZP287MB443159254865C7E95B74A52FF74C2PNZP287MB4431INDP_--
