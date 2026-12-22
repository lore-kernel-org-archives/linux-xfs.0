Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797900929;
	b=aXCk/EHk+g3H3kCavfepk59MX0MJKAWDRLiCNYBKnv2+KwuMim8NL6XJjOyyxv4OlYGP
	 XzSJ6zEnGd6+IPHJN1ftEQytigtvOgxilHxjrVGvg6ZAYbQuM2qUCzt7WpQR4I3Q77cwr
	 aKQ986AlU3zn1ck8IGE/ayxOXrws/f+sSpBrO4233LyTLmIL0MD1XrflihUm7XeR363ox
	 vErf+7JX+lioK365UYo40PhT4VkRo9yn/XB/18Rhr8e7Wl9wmm/giwO3NdnPDPE/+6P2s
	 IWGVTRpNdKo1cRnwdGGP3QdkNPN80c3pCcJ3ZRk4cZ28GyukpRvM9+Jiy683Qym8RAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900929;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZPikoFRphHNZ3RvOzn/Jz21dqPD4GTarJ0eclCsm7h4=;
	b=l+jdvFimkyi6aHpfK3RgEeJQFXHSlFQ0Jhy4yufLy7qyJPFMokc3SZQpvgTjWxpV1Nek
	 K1SuKRp59Pi7+k+tzbsisam6j98M4m59BGN8FPqBWWirysh4eZefxLtAQcWIRHMdji/jo
	 /RjgcvqpO4NiWE/qO1uCc+M7xSECZN/1q/Gt9yIBm1wZtCYOvAieS98EXyGWzSK9I4zhM
	 er7elBcMVyUA0VCWN5RnZu6RAxJVvAjmnpkUG5wwfzhmPjFCYFOdZMPfha7mQ8UnnOeh7
	 SjTPCzyK3IQweGmMvS72sTLDQEK2L/3MCYqeu8lWZEmz/U/WDLYKW7IkIbPNWGmJ2UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I8b861TZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46B606A31A;
	Tue, 22 Dec 2026 00:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D46B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I8b861TZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tor7bvQpL/WMRlriTo00+tJHVbrxGYE1zdTnLsieSGqj5AhQekYv6MAjmniDLrlIPEiZe5tif4vykf5C5YIj6b2b7VGGKTtu4JcCmPl/zij+0A/WauvC0vHvrxNWZppap4QgnKaXLaSqagHQT5tVml1eoPETV5u+V+vYoWg3tQVc0TeydtMh3NEWV2S4+PjOYV+n7THrIW7EVT5HpJXCBFUX9FZOaEe3Wy1bZwb3bI5cs2p/PJPCtLonKYGxiok4c8Xnb2JbsdN3A0ChsbBkx3FGYy8BZ5AsXVclasNeXeK3JckshmknZcF6wW5ykXvBB7C1BU86CnZdHZc8EbdtMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZPikoFRphHNZ3RvOzn/Jz21dqPD4GTarJ0eclCsm7h4=;
 b=mQvdZQ2YqXZjRa8tFcHf/cW1lLcirQtsxV3EHI5dNbbtqeAJZLdaLjRveM/0xy6fMVOZsY/iv3YGPpfMNAQYYOHTuIqALGYVdUL/ABbAJJBe5B2B444X52kdyqxBKnULPbp0pkngzQwrCejT6C+3SII+aBaBy/+PtILyXjJy2GAIDaKfj+H3ZDDDCIQPF9OtI00wEYjepFlpPLPe1HZMDSuQHmOzbYLj0PALeff0q7ddI/mnoZZMt4ils6UFkdbv1vMwgGYqG/CHq5nItsF4ElPx69bP7czyoG2EqsbGKzfP25WLyYE445Iprs+SjvqwR2N8FCKZ7BZNQtFRd7vFPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZPikoFRphHNZ3RvOzn/Jz21dqPD4GTarJ0eclCsm7h4=;
 b=I8b861TZJSJOW9RL+fSh+RuVPrZO5v1cExNPBoAiyJgFnRmn4AOZmaLPJw8BNSJNZFWd7sL/P3hN5mQ5NikuIEvs93TY8f3bDjGNXA37oW5CgVTj1qzKxV8gWURlqbEMTknyxhNPbhU4vmeSWoT07r07smVCNw3y98YtOycJpHHGgcpKP05ldyUyrH4XLE5HJfw+laQl3fLSvt/jWZUGeL3olTSa7KEK9vL//MIH3K6eRdrYi0lmBxnumJiateNXU081ydP871XyRFCqiWP95mII2vkeQRanf8UvcGjten6UvmxXH1HfPDbr7CFpdjpiKss31cATMH6CC1PQdIg24w==
Received: from MN2PR12MB4159.namprd12.prod.outlook.com (2603:10b6:208:1da::17)
 by DS8PR12MB712524.namprd12.prod.outlook.com (2603:10b6:8:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:53:22 +0000
Received: from MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee]) by MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:53:22 +0000
From: Chaitanya Kulkarni <chaitanyak@nvidia.com>
To: Josef Bacik <josef@bacik.io>, Carlos Maiolino <cem@kernel.org>
CC: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dgc@kernel.org>, "linux-xfs@vger.kernel.org"
	<linux-xfs@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] xfs: flush device caches in syncfs to avoid data
 loss
Thread-Topic: [PATCH v2 2/2] xfs: flush device caches in syncfs to avoid data
 loss
Thread-Index: AQHdi91TnRp3+ci9vEiYuy9jJvlbhrdoRfQA
Date: Tue, 22 Dec 2026 00:53:22 +0000
Message-ID: <5fc488ca-d954-40e1-a078-17c06a11d897@nvidia.com>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
 <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR12MB4159:EE_|DS8PR12MB712524:EE_
x-ms-office365-filtering-correlation-id: 6633532b-b386-46a5-f61c-08df5fc5fa7c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|376014|23010399003|366016|38070700021|11063799006|4143699003|5023799004|56012099006|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
x-microsoft-antispam-message-info:
 NFCi4uaj/fSRkxVjUgS6kYIvdPQ4Z+qScJiW2Tguw7g7ke6loAgP7ar7xb1iNu7FFnjg+ShKqp4IM0aR067EOzfk+EqOe/dkGIn8ff5cpAceH36VoczYbZaKGAXk/tSpPDEOq/V+SlgZhuElNMTunxAUGzbt9q4ZV8v+oMobrJNZ8yJWKeBldccjedXcWfL11cijEJ4KrYugPUQgEBwt639yIIxyD2exLSJAFJ7Rr1UUNQjVc4N1ED/3H/u5PQVDvOesKpLwZ2xQuTJPZ1fjRbxFgNC6Uq7shnNFmHsPPkvPrvDLjEpSqkAWgGO/q8QTflztVNx33Nin07mG/06dshO9mdHI078ygxYPreoRYDomboWBJtgxCJaS+iySJENqAo2RnpG/Gn9OZhv/aJo6+Ltr4Ti0phtVKZwSbXlOuAypB2bT95w1Y6bZFkvP1PWfP/9YoZgN4vQX5e4E+uwWPxPP7et+o1C0uUbXy1P7035gvZFSszo88hxg19abK2NEbEcQVkfD7iLcrFRf8O02Btas2PaeNEIxwcJOaaFCO8B0uCl9qjYmqDY0fI5LVZKDLzu0U7MpSAt0DkpvxGCpdwi8RgghvBUd09KHiaZdtvDRW0c4kVd58IdvByNRf1rgKRQkIYDgUq5xcictOEAJx2ZYTtNWmydIRcPcLV+ozdVT04oCAX0AxREYnMAVeV5EbwRd//72WX4De5KUJEcdKRtX0Qio70Gez27Exf+6iT0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB4159.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(23010399003)(366016)(38070700021)(11063799006)(4143699003)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YkR3RytNR3pwK1laV05JUTNrU2J2Y2NEVzg4eGtOeExpTldmbDJqb3E1SmRj?=
 =?utf-8?B?YzB5UWN5SEpNdDQxS3JwSVZtcFljM1FEdmYyZjVhUVBuMWI0bEFITXZRbUZR?=
 =?utf-8?B?SEV0RkpCL2pBZWtFaGgvUWVyaDkySkJCQU95b3VvY082c0NPS1pMSkRqMTc2?=
 =?utf-8?B?Lzc1M1JBbElGMURYSlNkL3lpL3lDZHBQMVhLNjhHR0dWK1BCWjFRbmY3TVBN?=
 =?utf-8?B?bkdtZ2d3N01OcXFyUFh1SnJOdWJQc2ZVSURLREEzZXRIaGFIbEVSOUtrcVVR?=
 =?utf-8?B?UW5xZ1RxdGlyS1ZBczFzSmV1UDlVVGFDMmNwd1VjTGJya0F5YUovR2NienNK?=
 =?utf-8?B?ODRWMENnbzJ6ZU1IRytkRzNkU3U0T05oV1BwR1hRYzFvK09FOGR5dG5jUFll?=
 =?utf-8?B?M3Z1YnJZUm5GVGZpMkpyZmp1TVREVWFDcmJnK3ByaUVqVXBsOTlmRVR6ek5C?=
 =?utf-8?B?aXMwTWpNVStuSU8xS1ZhSkNvZjBKdVRmbGNBSFRSbjJQU25JdUo2cm5yL09M?=
 =?utf-8?B?aFdrUkR2ZTYydmxLS3k3Z0pPWWZNcEs2bVRVRGJ0dWNYOWtLdWtTK2ZRelBx?=
 =?utf-8?B?cWR5S2p4Ylp4MnBPK2VCcjRubDgvbDNXMFhqZlY0ZlZZYmYxR1pNZTJGemVT?=
 =?utf-8?B?Q1NEUHdPaWJhWG9GSllPY25iNlVKUW1MT2V3aGNLUWx2ZUppWnZGNGg4N1RP?=
 =?utf-8?B?MXRza3lvTEtrRlhOWXl5VDhaMG9NdzlFMjFWM0ZPckpCUHJJaUFaYlJOL1Zn?=
 =?utf-8?B?UTBhdThwc2p2NUQzcHlvU0RrQTVrOWdPaWUxZXY4MDh1YWZ0c3B1akpZUGdm?=
 =?utf-8?B?aVEvMUJoZm4xNGxqaTZQMmpiM1JzM0I5SXMrYXBmNUJ4Y1JYZ2NJSGNYRytG?=
 =?utf-8?B?OWFRVFZJejc3WkxGeHloYXFta1JUdTRnY1Y1OC9WT2dsdUZtVWlnTExOaFBS?=
 =?utf-8?B?bnFBamlLYUNzSXZrTU5VU1gzaC9TbUF2RGkxc0h0SWl0RFRxMThFdVlseXpn?=
 =?utf-8?B?R0xlNW1RYitLMXpJbkwrbk5nWk5QUncxNWt4b3ZLcHJtNTV5UFpxbjlkcG1I?=
 =?utf-8?B?ak14RVRIRWJYWHYxVXlqRzNSbVhPUTVRQ0IrRTU3bnZaYUNQQldpMlgxaWEr?=
 =?utf-8?B?d3RFMlV4MmpmZE84ZG9YRUhwa2Q1OXFFSDZadmFLU3Z4RmhJMFBUdnpMQmRH?=
 =?utf-8?B?dUc4alVwK3Q0U2hiay9ieGRGelExME9HUFU0VlU4Y2N0VGVZV1pLdjdPNlY3?=
 =?utf-8?B?OFI5Y2dHWnhpZFVoVG4xdkFlOHpZU0pUYkVFZVl1c2c5R29pWGRKcTBWNnJ4?=
 =?utf-8?B?Y283VnpwcXFJSk03TjgwUFlaQnJoaWd4N1lRdlcrZ3VFbGRLV2dHRitub0tn?=
 =?utf-8?B?UnNhR0dyN3VkYkpXeHFLNWQxeCsxa2ExQ1V6NlhINUdQb01SOTVZbXQ2cGh6?=
 =?utf-8?B?V0pIcURXbmpLWHlnWWh5OUNjUktJWjNZOWtyWlRvNmpudDNaZVAyelQzN3Rk?=
 =?utf-8?B?d0sxcmdCWE5rblV3Tmk0YjJQdGc4UjMxMHpJQjYwWjNlT1NkdDBUUXQxVkNP?=
 =?utf-8?B?OE1laGNHMklwK0gwaE9GTjNiL3hQY3Q5YldlV0tEOHBhWWxtVzZrSXlFcDkv?=
 =?utf-8?B?dCs0M2JhaTlVa3dPRFNiYTR1a1JMMzQwa2ppaS9rZDJPYXJKSlVUQnZrWlBy?=
 =?utf-8?B?WDJvTmpVZEU3RVF5dEpuTkxRNlZWNzBJdFJBUVBzZEUyK1AwSDhsVGdGRW9J?=
 =?utf-8?B?M0grSkFJUGlWSXJBVDBJL0xuN1YxaXR1Q3ZrZjNyNVFFeng5QU0wU2R6UTJr?=
 =?utf-8?B?a3hFaHdQZTZwVVNGcEw5SXFNZm9MQ0NqR2VlVDZYaGN0L25OTEp6aFRmL0Fx?=
 =?utf-8?B?T2c1V3FQNTZjRlBremRZaFoyT1djWHBpTEl3R2hSYU53TEJvdktJb3VUa2c4?=
 =?utf-8?B?TlNva0ZFZlRjSnRrNFRrUGhqYk05Ylhya1pTWldpNHlGV2VXZlY5RGRkaG9Z?=
 =?utf-8?B?cXJTUW13enNxNGVWSE5udGdPUVRXaWhuOWFtaXZUby9BVGNZeXlZRVY0ZnBH?=
 =?utf-8?B?T25JTytPVEFCcDhIUlBaWUZidjU3N0VTMnF2RlBYOGJNZmJzamhEQUFxMlhO?=
 =?utf-8?B?dzRVNUFoS2hGN1BldW15cDNpbk55Q1RETVREdEdlWU4xTHRUM1hLQ1FrVjcz?=
 =?utf-8?B?YVRLa2xSTEFLeWl0WGlpUm9kRHpBUE0zOWgwSE1US2c4ZnhUTmpaanNEbkZ2?=
 =?utf-8?B?NVR4WW5ZQzVZTjh5cEx5c0hmdmVsUkFac0VJaFRRT2tUN2tiRkEyMGFtRTlK?=
 =?utf-8?B?SnBDOG5iZnZtaFZmYTlmZVcvbzNaM2VaQ0VBMHhuT2p1R3RuZ3piYUgzbW5R?=
 =?utf-8?Q?rwhDIxs0GuepoYBc3iDAyPH97Z2vA5xrO5oDH?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E39155B1CE55B64A99AA0D458FFC1F7B@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB4159.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6633532b-b386-46a5-f61c-08df5fc5fa7c
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 00:53:22.5199
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yk8rZJZPZk+krUbejLX1uNqJ99Ety8l9rrQLOvpGyHs5jqMzg/8C9GRVfHJfNLGzBtRBhrgdwe3JBRpdg/enKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB712524

T24gMTIvMTQvMjYgMDc6MDYsIEpvc2VmIEJhY2lrIHdyb3RlOg0KPiB4ZnNfZnNfc3luY19mcygp
IG9ubHkgZm9yY2VzIHRoZSBsb2csIHdoaWNoIGZsdXNoZXMgbm90aGluZyBpZiB0aGVyZSdzDQo+
IG5vdGhpbmcgdG8gd3JpdGUgdG8gaXQuICBUaGF0J3MgdGhlIGNhc2UgZm9yIGFuIGluLXBsYWNl
IG92ZXJ3cml0ZSB3aG9zZQ0KPiB0aW1lc3RhbXAgdXBkYXRlIGhhcyBhbHJlYWR5IGJlZW4gY29t
bWl0dGVkLCBieSBhbiBmc3luYygpIG9mIGFub3RoZXIgZmlsZQ0KPiBmb3IgZXhhbXBsZS4gIHN5
bmNmcygpIHRoZW4gd3JpdGVzIHRoZSBkYXRhLCBidXQgbGVhdmVzIGl0IGluIHRoZSBkaXNrDQo+
IGNhY2hlLCBzbyBhIHBvd2VyIGZhaWx1cmUgY2FuIGxvc2UgaXQuDQo+DQo+IEZpeCBieSBmbHVz
aGluZyB0aGUgZGF0YSBhbmQgUlQgZGV2aWNlcyBpZiB0aGUgbG9nIGZvcmNlIGRpZG4ndC4gIERv
bid0IGRvDQo+IHRoYXQgb24gYSBmcm96ZW4gZmlsZSBzeXN0ZW0uICBUaGUgZnJlZXplIGhhcyBh
bHJlYWR5IGRvbmUgaXQsIGFuZCBpZg0KPiBkZXZpY2UtbWFwcGVyIGhhcyBzdXNwZW5kZWQgdGhl
IGRldmljZSwgc3luYygpIHdvdWxkIGJsb2NrLg0KPg0KPiBTaWduZWQtb2ZmLWJ5OiBKb3NlZiBC
YWNpazxqb3NlZkBiYWNpay5pbz4NCg0KTG9va3MgZ29vZC4NCg0KUmV2aWV3ZWQtYnk6IENoYWl0
YW55YSBLdWxrYXJuaSA8a2NoQG52aWRpYS5jb20+DQoNCi1DaGFpdGFueWENCg0KDQo=
