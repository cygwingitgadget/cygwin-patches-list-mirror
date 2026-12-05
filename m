Return-Path: <SRS0=xTQv=JY=schoolcontactslist.com=Mia.Rodriguez@sourceware.org>
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazlp170110002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c409::2])
	by sourceware.org (Postfix) with ESMTPS id 043E74BA23D0;
	Sat,  5 Dec 2026 01:55:20 +0000 (GMT)
DMARC-Filter: OpenDMARC Filter v1.4.2 sourceware.org 043E74BA23D0
Authentication-Results: sourceware.org; dmarc=pass (p=quarantine dis=none) header.from=schoolcontactslist.com
Authentication-Results: sourceware.org; spf=pass smtp.mailfrom=schoolcontactslist.com
ARC-Filter: OpenARC Filter v1.0.0 sourceware.org 043E74BA23D0
Authentication-Results: sourceware.org; arc=pass smtp.remote-ip=2a01:111:f403:c409::2
ARC-Seal: i=2; a=rsa-sha256; d=sourceware.org; s=key; t=1796435720; cv=pass;
	b=v8jpH6tMV+3V9NSGFlXTnIV6ESCKTAR0YLeYtAOYY/AS/Zg/uIwg3Mj0unV+FybUqyHj/onYKB0pwnEo5xlc3df+QJMuGKhNugDQFZLt0Od3nNQybkuYhxUG6NPUOhtv3i/not6JWLoFdFknc28WiB+7mJk3RWilKLDNVkktA5M=
ARC-Message-Signature: i=2; a=rsa-sha256; d=sourceware.org; s=key;
	t=1796435720; c=relaxed/simple;
	bh=HSmazUYs7WBOaS4eoORUMKquO61KxRJ8Y16/SBiwNNY=;
	h=From:Subject:Date:Message-ID:MIME-Version; b=mjsw1QFetQQfY3verpgLVIxi5mIXV/EFM+O9DAmgA2/gaAuHfX9Fmvw0aKGTLGAN81s0mcs3JK8FGU9dsjHehbbvhxXIfCKH9msriOPIGVZPDsSQx0qR2pqr1UbJcTqIqEP4hV1rCWhs1Hi6IziwuNeuH5tNNtTLtySbEcmnbfU=
ARC-Authentication-Results: i=2; sourceware.org
DKIM-Filter: OpenDKIM Filter v2.11.0 sourceware.org 043E74BA23D0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mFM6BhyLErJ+lzM8MHwd4ffH85FQYr5/a92MQ7kcXfLAXIa0MhNkcI5vKlE+wrNUjQhOAuu/g8WPt2tf2KEBlMeM6mpv1We02REb/+/PdDSswJa3nL6BXd1HVtLjJH1R+E3uBIC76f86UH4Ukp1VQYn/dSd47lOMNjOz5x4nTenkTvq0ivl23/ISz87Ntc94Y5uvyqUm5Rl06dtVeJraAlU1oYS1oNWg/raHPT3FS7jcwhof+113uy8UIcN7VDaL1C6fvbSawlohnX7aa95wY6busWdRUaIGRRBGAPC3D5kWuAbb9RjsxTevEY4qZSGftWGIFAbvIG9maWGZ0MwKwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HSmazUYs7WBOaS4eoORUMKquO61KxRJ8Y16/SBiwNNY=;
 b=woiVd9ceynoBbJDWz02TwqS9RcxWP3dfxt/xq/U+u5wIOnQumnVbDx86Vd+2KKj9N+ljy7WzzG/Dr5ikhgo3HOtxD9+jTbsXVPewLKbnBMix/1O6MIVcSBTO5Afz0b8zHGt0pjnvswaDKsWGpMnQzd1wqPWxpzuqK96UVnu7iGSqe2hKjtF5SHm1fIbrA2gxXhuldKj6teYKBet2c32WRbteDL4Qqykx2g4Rw2/5oGxM324pI+rBV730aQG8KzSMSWIyMiPj9MBmYbMlYsh1oucz3ugxEhrp02Uavas0UC0GdcxVGqYMSRsNKNtJ6Msh5bgyTZkDPbvdySHwWXVcKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=schoolcontactslist.com; dmarc=pass action=none
 header.from=schoolcontactslist.com; dkim=pass
 header.d=schoolcontactslist.com; arc=none
Received: from MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:5e::9)
 by MA5PR01MB10985.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:168::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:55:13 +0000
Received: from MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::a6bd:d561:85d7:264f]) by MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::a6bd:d561:85d7:264f%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 01:55:12 +0000
From: Mia Rodriguez <Mia.Rodriguez@schoolcontactslist.com>
Subject: District Contacts
Thread-Topic: District Contacts
Thread-Index: Ad2EW5aZxAQSeUlcTSa53Drmh4tDmA==
Date: Sat, 5 Dec 2026 01:55:12 +0000
Message-ID:
 <MA0PR01MB68436E2C82AA42C649F362B694492@MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=schoolcontactslist.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB6843:EE_|MA5PR01MB10985:EE_
x-ms-office365-filtering-correlation-id: 6778a4d2-70b8-4ffb-c410-08df5272cced
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|366016|376014|23010399003|38070700021|10067099003|56012099006|7055299009|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|8096899003;
x-microsoft-antispam-message-info:
 SEk/Ytsmj9MECwoPO0Ou4VWT8x9dte8YDENTMvBl6R3z8BvYn1N3RV3xPMayIGEOz/Hx//1LbXBWceV2K0RVZ+AjW3W4NDaGh5G3dJx19jzBYA5E4k7GMHPaAR9QMdvy4UDTpOLxi0h/iM387CvpfcC2QylioHkXGv6oiBMHapZElBtOq1wu1o8cJNthu1I7Vn9iEeWBcTY8gGZWqhtwf/AqjIS3hxi4ObyqD8VYKBjC0YEfXG1AhZAEjlrOPhwG0E5aqC8VYslM4PBmMJgwI6ZB99XAQHFbacCW9VzYWuP79q3PJvdwpSDmgG4c5c/9fU5Q3ixUQYe0YHrchVKg+1iyCOfBJdwD3M57Urgkve6nrP65FaHoWskd6pzq+5Rs9GoqILMdNoaMUf2XxsUDKroVg3R16+wzTLkrIuAyP/a0kCnqGWbXjUkY1oC5DQZqwNjbB0+yfvDh9D0id3qHxLPfa18gGiCkwxOLt7el0D92XGIX29hPu0r/+s3M0GDGvhlQrokM+hquwwN83nATIAsxSAoVg/Yn1ZkWlxlTRuduQj0CNevUtoLjvFp3pya0F/Oz7Q9bfSGdtjJKoEzzV863EZzvW8frbeesbhsq8Jh/1ADWlM0zV4cZQ9F9dKeZF8mZyWTrG2dMSeDjVIWoBxgaWIi0mqi3hD3qY0H3REirqHb1sn0xN1aS1i3efLt+ZvkuiZrJ8+/hwiIBGRSXdyAiwqP/pK2IstYjdOHbZ1afS48TN37hr14s6vGJBb8/
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(7055299009)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(8096899003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?BdaIk9CVOhgfy5MEhyaVFMnfj4oPJKeyaIynkF+3qtEp9YYPbPgqU6etMgi8?=
 =?us-ascii?Q?LAQz7OQnZUVcN7rafqotwJoFENYVdbosZiFJ6njqaXKXE4RO3u9xWqxmCyaU?=
 =?us-ascii?Q?OborKTGYHvHhZdzXVElbB4jOVVIG/Rn4X1n2KWnnCDLB+SfF4nOLv0+8XZ8R?=
 =?us-ascii?Q?Cr7vDwRiHM8KI/qbOq2f+JXGnIfRtw2ky85/SNGblk3l9jUZuTtxWq67QV4k?=
 =?us-ascii?Q?dAEAMlH/lfwRmbHsCzqh/JZVtAWxqsWLxDziURE2r8EVoKuKGiSeiFKXjFB8?=
 =?us-ascii?Q?49nsQ1a0zxRw6qE4G82Zg5exABqC8nD5PENgnRleTF9mLW6+KdUr52Iez+rI?=
 =?us-ascii?Q?h9Iy3FCc+FPZmPHSpsxad3gJyEDZHSWAh+nG1gNsFU48y1hj2rHalxJFwW6p?=
 =?us-ascii?Q?IGBS9hMR8bkSvlUu6VM4x/FVDiCtFEPW+wwonKFdVa/N1PG+gGbRySV89n+y?=
 =?us-ascii?Q?75IXUAtdUZkxmuOWF0AydjTI4sYT2UhqRNvIfnmaAFepUAzMF0bfQ5hoVTri?=
 =?us-ascii?Q?dqQB0LF/oH7JsTr2iFbJuKXW+aekuJ6X5taDUVyJpE5fYL3CDla01RcSQ2Ns?=
 =?us-ascii?Q?2xNqbYuwhqYPtklpwQUDyVC+7P9YqH1zWWVWN6BGEy8k3ziZwkMOljHBbGQS?=
 =?us-ascii?Q?Ysk4O7UNy9SbxEg7bmfQVTDie90cmBcsHaqDrObqAlSp3nKlG3Ri4Ddn3Om/?=
 =?us-ascii?Q?ISfYp/kntHsJ9KL4+T8zbq87GlF/nmNsaD3eSLP3rWyJ3jTzZf1r+aG1+12i?=
 =?us-ascii?Q?tTwtisEcBBlEmoDSQutrSCgq/L+rDcH5LqcBaSYNRH0XobqX4/HqOxe2t4OQ?=
 =?us-ascii?Q?kR9Uo+bF0cEztlf7WN6JVD3CkWaCdmkG5gOV+RAWrDSVoy4ZQ9NGz/v+5/fn?=
 =?us-ascii?Q?S9tO/Df0WGz4sStx6Em+c7hZIxSrEpui178subkE50ysDPbLv+MnOQ052oYp?=
 =?us-ascii?Q?xW0a/DoD7qWjc0+9/XSMOfKCF6trBXX3Sr5PQe6hoNPiYic/Yg+kv3m+rxtd?=
 =?us-ascii?Q?U5+ZZb2saM4MegPmDYaGpv4XzI7VkCqvBzObW3inhDFFYXXOp5KkwzFyYD+G?=
 =?us-ascii?Q?fmnbXjsVVNPzOpZSPorImna5I+k6KwF+KiU4HKUZ+kxunVnLxajpArQvyM7W?=
 =?us-ascii?Q?5sVCso5O89NK7ijwwO5FG5h0nKENZKiHCj0O6U6FqQxQ867C8AwWWtDrujyo?=
 =?us-ascii?Q?UH1jzn3YBegxv/mQVz0eGpmzs/Dkd/fvC/tA7JUD2JksV/iFT1hbXywAHIeZ?=
 =?us-ascii?Q?C8VZQqygTdFfPdEkAD2njJlruNqgnnuRzXMEOy698UqArAw6SCWV4Y+UHV58?=
 =?us-ascii?Q?8xaB1utS657wbsOgHfiuHet7NdP0jzgjN/9H7S+ic8HiujAVA3RnJHVZ6BJA?=
 =?us-ascii?Q?VJeFxrN3jA50omtIVmfi8gKIFfyvUTd0HANPEyXCrXXxB1Tyljl1ieYHAdnG?=
 =?us-ascii?Q?qKZk8++7pDtez4uqUQ+V5S4T6URdkqBhJf9/b38eyEYP0oIEhF10HCvtWIFP?=
 =?us-ascii?Q?uym87QFYVb+7j8TR4uTzWHfcB3p4k1+/U5x2/iaKUM1RVMq1gSDDyFaTpA8P?=
 =?us-ascii?Q?KzsYRqCqcA3tSJZP1j9p6aVkgVHC2igzdxrNzVSBwbkTuOUM2Pa0xboHjaZv?=
 =?us-ascii?Q?k6QtPk12/3L7oD9EYr2QlI7pnlRKoIIkzMgm2aoFN7ex9kwPIfW132HijPss?=
 =?us-ascii?Q?uVu+QLhJfbyWQLjpoc4XEFWPxHICgkS/agHhUiMc9tJYvD7W1k4YYXgpovkV?=
 =?us-ascii?Q?zY6LGooD/237y+MurkXxuWV3tflvSw4=3D?=
Content-Type: multipart/alternative;
	boundary="_000_MA0PR01MB68436E2C82AA42C649F362B694492MA0PR01MB6843INDP_"
MIME-Version: 1.0
X-OriginatorOrg: schoolcontactslist.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB6843.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6778a4d2-70b8-4ffb-c410-08df5272cced
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:55:12.7249
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fd546dcf-d383-4c65-8e73-67d53e559ef7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JyoiyrSTKGMNyQgqitgHETQST4nqZYaMqoHGm94p1WZAOXR8bB7csJYSbSmhp865XPeLtmS606z12dM6tOQGYqAqYUYoujDUlj2M48vYPS+xWb0LMZDDWG6yn90bFXmD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB10985
X-Spam-Status: No, score=1.8 required=5.0 tests=BAYES_50,GB_MSAUTHSOURCE_INDIA,HTML_MESSAGE,KAM_DMARC_STATUS,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS shortcircuit=no autolearn=no autolearn_force=no version=3.4.6
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 3.4.6 (2021-04-09) on sourceware.org
List-Id: <cygwin-patches.cygwin.com>

--_000_MA0PR01MB68436E2C82AA42C649F362B694492MA0PR01MB6843INDP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

If you sell to schools, we can help you reach the right person, not a gener=
al inbox.

Available roles: Superintendents, Principals, IT Directors, Business Manage=
rs, Special Ed and Curriculum Heads.

Which roles do you need? I'll share counts and pricing.

Best regards
Mia Rodriguez

To remove from this mailing, reply with the subject line "LEAVE US"

--_000_MA0PR01MB68436E2C82AA42C649F362B694492MA0PR01MB6843INDP_--
