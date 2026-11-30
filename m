Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031859;
	b=cZ90fpSH0jlcTZDlRn7cUpUJs2k7lyKqubof45a5gMBp0CCxr6O4ludm/hP3Rr6k+mv3
	 PaZeVRrMb5ID8JVD2/OXg1dWO7yDjeV8+yhp+4+A4Ppu7IpFWNAbgOnoj0HGG6ymRtwuw
	 guuzR8ikhgvGytEfG4rxU4MQrn2oLT66YohVbZvLpgyt1AVYdXFvn6Jmhh6MyHPS2cPFm
	 T51mQXaqTx/Kr5fBoME7y0ozOGVC7YFuqtBoNcwOGv/JdYVJLME4o7LeovJC6qwA+JkCF
	 4iL1LmwfmMWZCOe6CqNb8oxkUH1GPJk19KJIQ4GmcYButJUSlv1RTixz8azJt2Dg1uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aFf6qv0AkbsE9A63XUx6jQ3NPWV5NuS1hYcWf87FciM=;
	b=OhF9MQyrnI0PN8bw9JQen+ISBrPon5BkaciqtbIEdbWdBBOCYqO/tVxgquWQ+51kVPKW
	 vzdMFQbw36G2/QsQfrqUcSrymAQz0Ydie+GpEECxhZ+xqGwhJMgdyPJ7tRHxIyJehhac4
	 KYA5Nl41hiYDpKR8TUdiCnyVmAkkB9san65RWPv7s79BpNc23/15GSmyGw2RreiWWF1Qj
	 7OZNl5IKbfRnRmc5v7YVLbpmUbpnbH5TEaaRjpIKHQGX3lFsDol9UvP3xdyZGPG5JjRrG
	 yBRFZ7y4Jas2lQV+73pPxeaS6VqqloOmXAjImRoTR2hLvxGzmbFMuQvkQlcQkLdhAEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iczpXeil;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=fIKlwu2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B906606A31C;
	Mon, 30 Nov 2026 09:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B906606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iczpXeil;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=fIKlwu2W
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796031858; x=1827567858;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HjPf+b1YJ4uFvHo2XLKeF1exdvlndxAmBIZBSDoDG28=;
  b=iczpXeil4J9YGlEKGf9Pcg+SqTIHk+VvxO4RWFeMx70EiThP0PPpt+Lv
   ANnL75sZxAECr9m3MisCgIt0gSUAF6q1JPT8b31djQIRsNVPjtsXYeNd6
   RrYYp5Venr2ZzxeDbdIuc6v/YyMJUVrjzDLrbpq/LuWKkWL4fGIKAZG7i
   ctojiBTRC8CYBII8wblyN8FOqDSFH0Klu/Lo5KxwvjNhbKLGO6QTB8q50
   Yo1cI0MepqyArTCkIs2OiiuqsZ/UMsb8PYtPALGOdFaifLeI4oTUOqh+g
   SWt7cd8rpDAZ6DUmVfpSxJgz9To6hfAuy6KNxd6xFlxO03vhVRtMeRON6
   A==;
X-CSE-ConnectionGUID: lHpAi1vBQu+BIBEmwpTjHQ==
X-CSE-MsgGUID: jV66nCZkRE6w0ZfCguu3Dw==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="162018439"
Received: from mail-westus3azon11012060.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.60])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 17:44:11 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3qdmI9BT9iUmRt5Gqx0pi3s5CsuRlGHPDpvY/XjTvvQg3IOgkuLQGNdNaNX2jVUzxA5yEKmlKoI82Ly366q89jPwfpd16E5RjEmUzXzpXiGga7+6Sg3AVHGiCtx22yDdlP6muYgFavi2GJTL1SgwFqRLz05JD9OVTN/GAeAixH3Uub2j4xP6I82oMD2g2UI8rguykJfR4KQVYoDSW/BQLAvz1YLDjRyXJRFdMAEqZwi2L4dwlf+VvmIbEObfGF0daXeb7wue7gCpaDhYFR2hPxkw3W6uPY2lowBy9sbg0a9df39/irgeQFlvM+mYsvvroSx/6k9WfcX3HCLWjF6Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aFf6qv0AkbsE9A63XUx6jQ3NPWV5NuS1hYcWf87FciM=;
 b=aJkK6516cRI6gd2GpjKTDPZfA/VmBFhaNb9dovmgFcEYVCqCWUw0NCQ7ocrd+UbKyge3KEvFR2Iod6xF2GEp4x6YDzY00tHo6UIg0xvRvFSvIGey+My1hzYT4mNhgDgdmuCXev15UXo73u+e+MwPQcM7/xrxlxYm2R6xeqajtAl4gF75AoV/VXmvZNuDPsYH3WBXn8nRZiGshPmAYdwZNfJ2ZiNOo1tFmzCUjZneiiqpgMpZpsG2pvb6c8gtwAxi4CS1puEnyfkAq4aFqR2GqBS3h/ayuYSC9KQ6Yjmdb/J2oJAn9ILWbNcRn8LXsJbJVd81zAIsyVYSQd4I3/gWvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aFf6qv0AkbsE9A63XUx6jQ3NPWV5NuS1hYcWf87FciM=;
 b=fIKlwu2W/SMeKQLqxniHkeQnZWm9Nq3ROHEk1j1YSBZDiKjYFoXzcMmhykLiE/5u7fzeVhGgDQ36LKVyrHO0T6Hnfc3az1ib5t0d6VHYbBJg9+i5TgZkSGi+cIlPtd5EOLJvIFzBgP7soTAjr32xWalAQTC6Hu/lEYMetWU0a00=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by CH2PR04MB6630.namprd04.prod.outlook.com (2603:10b6:610:94::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Mon, 30 Nov
 2026 09:44:10 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:44:10 +0000
Message-ID: <cdfb6558-6b4f-4add-927d-814ce24696cb@wdc.com>
Date: Mon, 30 Nov 2026 10:44:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 3/9] fs: add i_write_stream, exclusive with the write
 life time hint
To: Kanchan Joshi <joshi.k@samsung.com>, brauner@kernel.org, hch@lst.de,
 djwong@kernel.org, dgc@kernel.org, cem@kernel.org, jack@suse.cz
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 anuj20.g@samsung.com, gost.dev@samsung.com
References: <20261125083313.106334-1-joshi.k@samsung.com>
 <CGME20261125083538epcas5p391a580450c739f3e7b2f0fcd3d537de5@epcas5p3.samsung.com>
 <20261125083313.106334-4-joshi.k@samsung.com>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261125083313.106334-4-joshi.k@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CPAP307CA0010.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::9)
 To SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9269:EE_|CH2PR04MB6630:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c77b870-9c7b-4fc3-c5f6-08df4ec67bf0
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|19092799006|11063799006|10067099003|4143699003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	k38Y+gV6vUXSWjrLL91TxSz+Mt3uUTQu78GYjbszDD53NrDM/YjqdA5DKBxpLqIEVk2Lv+ensfCSXbJjUJvsr1xsgpHgAKKfHIVcnG+of4Mk3cQu6t+dM4GEsogksLhhWJIB+BVCF1kBHXdOgEjWZEw70Qu8PYK0XvJNDjL/Hiaq8y6uW/OoEagmW5O+CTH2UFvV7Vs3w8waliJvIUMkIp1zQaIfPN607I/pCGyPA9gcRk8qXcIu4hWTDyK91bUuus9W/8OSydXb3dk5xuazYyOl/KytiJJbWuFI5XPcuXC+k0b/gQi8cKf7JKVv2SLWsxYEsnLt8HMBqTxvzPPowIjU7kHE/4ei1eYxXivw2UQBzYdrE5RJK4WQ8sp5q57JwQmh7SHtwTUF4dIMZwlRAAC64KvxmNn6Ei/8F0Xhw2dq3PcWszz+NKP6v9XedMaOQ3xDJuxyalgophrmZb3PC5RyWx28BTXbavMyAZyy87sp2u1WxJ2vYeSGuhHS1V9Nmc7eA5BjafgMw9lV9TAeuxhI4wj5NH+oJRjFUdZvWJKhscrQ9ENQSFoBct4fYgbWLoKL1PjJ8D9BR/E/gCJyKBDoGOjshU47DIfGUbuefTesmQDQB6ARGwhDpgXodUgyfy5Fk/1UgpspGxgcIsZwHTxp769CU8VRKiSjaJ3lP0M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(19092799006)(11063799006)(10067099003)(4143699003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1o2RDg2M1lsN216b25vNng1VGx0N1M0L3VXcnE1UHNiR1libHI3ajk5SXBO?=
 =?utf-8?B?QkFFRVYzU3YvekZjWlZEcTljRXhWUUExQ1FyTlFRYjFpSmVBLytEOWNUd3V3?=
 =?utf-8?B?OVoxY21BaDVEN2Fra2RwamNnbGg2aGZJKzRsWkJTb0FIL1pWTE9id2RiYXVQ?=
 =?utf-8?B?WVIwaDRFMHYwOVZrQUR0cUg1c0lGcmtPYUNRRllZTmY5bUY1WFl3d1ZoamE3?=
 =?utf-8?B?dTdUdVlHcnJLbkpYemF0MzdkWDVnYnUyMWFhcGdIS2RneW9STlZTWitTcVNq?=
 =?utf-8?B?UVFydGRZSjZHL2VlY0pqa0xqMFJHNHBiQ3RRM1JsU01SeDdkWUt2b0RxOVBp?=
 =?utf-8?B?VkE4NmJUZDdZQjhTamNlZ3p3M2JUUUVJeWZPanBqZFdiYnBPaEFNYXR3bWJn?=
 =?utf-8?B?UUhuc2tPRzdDbStDeTJXVzFuTmg1Y0FlWEtpVjg4ZHMwSmwvWlJrV0hTc0xI?=
 =?utf-8?B?MVFOL1BVOTIrNGYwZUlBdXZQQTQ3bng5dXMzeHRMZVMyODhkWHBxMlBqUTdB?=
 =?utf-8?B?eGNpTmlZZVV4OHhhSXZYdjlRdWZXWExzSnJxTFBCVWt2Zml5MXdqaGFTZTBq?=
 =?utf-8?B?K1VjdGdvMVN5NWNLTVViTnVLRXNiWDRUTHBMSDV5dzFOT2RybVpIUjMvdDJC?=
 =?utf-8?B?OEsrZEpKdnE4UkE5Q3R4ejdiOFRQbkg5NmZVaDBJMTR5NzdBRi9FWDJwY1NP?=
 =?utf-8?B?OEM1NnFxUTk1QzVhZ015NmNVZHpBUjNDVVp2TTdQS3pXcXJicFk2RHRrcUcx?=
 =?utf-8?B?SVkwd2xKYTgyT1E1ZVJLU3BiVFFESWwrYnRDdnVFejJ5allTNFNBR2d6SVZu?=
 =?utf-8?B?QVVhR3lVZUlLQ05OUndMQnpqZXoyTlhLQklGN3NWakJRNzdrV0J0SWl5ZWg0?=
 =?utf-8?B?VEZxM0JYVWJlUWIxY2NkRWNRUVFJamVqV2NObmh0RERndWRBVjRMTy92RVdV?=
 =?utf-8?B?ekh6R2N4a25aOTYvRzNzRWxOMW4yVGZ4cVBmZzFyTFJVUlJIWEUvblplaDZF?=
 =?utf-8?B?RWtQZWtESXc5VWdHS2MrczdmbVdZLzF2QzliSTNJZzVQUStwMXdpSFZCaEFo?=
 =?utf-8?B?OGNmNkk0TUF0QldLR3JYY1A1aWFOVGVjZmhHR2RGNGV2bmZOdmVYV0o1ZU12?=
 =?utf-8?B?dkNrZzBJN0UwZm1rcW1FemNkVEVpZkdYeENlci9ZNkwzb1BzbE1RNlRCcEF2?=
 =?utf-8?B?ZUNnbFExSFNkT1pmK2JpYXBJa3VJUE8ya3R5YXVFVlNJVy83YTNVMXRiTlc5?=
 =?utf-8?B?UUNHTmdIeExnYkZ2dmRza3E4N3hzb3pxcGtNQkRsamxmOVp2MVV4KzB0ZTJI?=
 =?utf-8?B?ZjlqU05WWmVPTUM0TVpmN2xjaVUvUHRCajdXMHZwb0R3dFNWNlVHTUxoVXh3?=
 =?utf-8?B?ZzMva3RLeDVvWXcxY0RaRDUwZmJqcWxZNGluRkhqTUh2T2FCN3B5VzRORWZr?=
 =?utf-8?B?R0RVbExQQWwxVHpjdnRMZVhmVU1kc3FqeXVDdEp1clNMY1c2emQrbk1kbDZu?=
 =?utf-8?B?MHFFQTVscWNIUnVabVliWG5qYmFTNXY0M3phbmh2RG1UNXJ6b1VtVUlnbzFo?=
 =?utf-8?B?aXZoWG9yd1VYdWN6TFZHeXN2TlRZMUNtaUd4N2VXSzM4NEV1aTkzMHZ2d0VC?=
 =?utf-8?B?b2dnSkdXQnBCZE1EVUgya0pqVW9QME5UWXM2NkQwOG1CTWVWcjBrRUkwS0JI?=
 =?utf-8?B?d1FCYlZZSkVWN2UyanNhUGVaeUFJdHBVMnlTODVkMWVWSFJpRFM0dzVKbFM3?=
 =?utf-8?B?YVA0NlVlVU5rRmR3U2RpWUNXOHZQUi9wS1FKQWJwL1NIUGxEOWtSa1B6cGtV?=
 =?utf-8?B?SC9ucEw2dDBPRlRnczRzbU0wK1luRGR4bW94TjdOWDJoaEJzNU1Qemg4Slox?=
 =?utf-8?B?d2JNcWZ4QS9wT3hRQWxBZWlUYzJCcjhGUUlHbmRqK0pEOGNIdWxkeCt6eEFN?=
 =?utf-8?B?Z0ZRSlJFZ2RqZVlpRmptd2ZnanhVY294QjhFL25WME9VYnhack5BaFkxNUpI?=
 =?utf-8?B?UzYvOUdKS2VhRTBwMVpiZ3NwaXpLeXZUaTlXN2h4US9tSjA3b3RjTyt1S1Nr?=
 =?utf-8?B?bUw5OWtTSjc5MVErK0J5eGJhSlRaekxaUVlMZTVMazE0UTcwb1kvT2RkcGow?=
 =?utf-8?B?R1BSVnp5Rk90MDdNbzZJWUd6Q2djby82MVh2eFZTVndLUlRtQm9xYXlGYzAz?=
 =?utf-8?B?SktubnFKTmhpb3lYRExBYVdSUTZUUzM3TmllbDM2bzJCMWEyNVhxRXMyeGds?=
 =?utf-8?B?dEVKVG92R1U5RVR6cUl4MFVEaHNJQVpLbFlNSGtHYVBzSGtOT1JFbTd6L3lC?=
 =?utf-8?B?UG9oMVZNRHhGb29iZHlDWUV3N0dMN3RyeDJvMndpK2xVSW9mRDc2UT09?=
X-Exchange-RoutingPolicyChecked:
	diuF4cCNn5Y2oZm05i863mHAlNKrjG9Ftxm+kWPN3bIxk3r07tkIb6b8oWmd1MS37lxFSDwq+KFFZXzJXfF1um1MpOIFr4kRgbRm61TSbeSQd7A1IOrs+VOYXz9Fcno0tNADeQP5udKtCVCqVrhrwVkyTYsflXNoWk/jIbEW0+0HB46/tM5QCIxjmH9zbhuxmSBcAPvp9hyry0PrTjQmlrqN0qfFO/LwPhOLHhdEnlg9f8G3hdgu/Sgm9xg77ADZZGQ9fW49uA1c1CYaDJqgcccH5Nrye5KtBD7tkx6HokaRPJKHSO1mPhONZN6mLiFcC3aRvTYiVPJ7wXsz9PJpYQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	2eYgcYCPKjfJl/2Q7bYlZPO5RCX2SS/fMSxkHWmtrqpCasKLiLanG340vpJZEDkgCn+5bOTr256eZEwvMHziGJ4x5TG5azxv4QFNIO0Az20NZaiarSadX3D9ocU4BiSgdOsrbf6sISwmCxyJtSUDQuxukBVst3z7oAMM84dBEgbgZUfu2IGXpQa7YGuRw3ORceAXHfXldhWiFm7moKXvzgH8fw5VDKVZut+qda42+AaCXrWjbvXUfg/lTqbQE7yUA4Y6Hiw99JMh0orhIRA7DasmE4eyfZQ0g+56SKHEPHdJkf3CMt3+JSoKhcCW05RNYRYAti7GdBfiuf+DSPwEo+TYIxyatD7pPjAxDglfbXLPOQyHSNczDzgi96bfThZvxsYu+oFbklvkKGg3GQh7uSzDz5zQ4I+tt6s38ZoG2a67iyk/FWfZMATNzJeMHFWpRVmWsD1cCdUR36LoLXUOcJtHwsNfvAFtZjzUTA314XEIl/oGZvcLeF/p0GLLYq/fK0/Om0YmdMe51XCr73X+ZBCp5VPvfmYIKYcP1FsfmWn6jR//gZBQ0EzlZ5JtzxxXSYeCmOy+xUIxjq1l+3wJfjij387ONo7mEix/EN6ptsKGVwzszgs9Z9lZ17eG0iXO
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c77b870-9c7b-4fc3-c5f6-08df4ec67bf0
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9269.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:44:10.1472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NvMzpiWZRzp/M/ry+eLkZlKsS8LZwPRpjffAu43RwOQD4GxdibeIuW23HfHzrUJ77KLWErKa3mZhZ5ZIjEBVnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR04MB6630

On 25/11/2026 09:33, Kanchan Joshi wrote:
> Keep the attached stream id in the VFS inode rather than the
> filesystem's own, so that fcntl_set_rw_hint() can see it. It is a u16 in
> the 32-bit hole after i_state, so struct inode does not grow on 64-bit.
> 
> Add inode_set_write_stream() to set or clear it. It refuses a stream
> while a write life time hint is set, under i_lock as fcntl_set_rw_hint()
> does, so both sides of the exclusion are enforced in the VFS.
> 
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Suggested-by: Darrick J. Wong <djwong@kernel.org>
> Signed-off-by: Kanchan Joshi <joshi.k@samsung.com>
> Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
> ---
>  fs/fcntl.c                    |  7 +++++++
>  fs/inode.c                    |  2 ++
>  fs/internal.h                 |  1 +
>  fs/write_streams.c            | 22 ++++++++++++++++++++++
>  include/linux/fs.h            |  2 +-
>  include/linux/write_streams.h |  3 +++
>  6 files changed, 36 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 9b71bc9d71d1..271ff8f61354 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -383,7 +383,14 @@ static long fcntl_set_rw_hint(struct file *file, unsigned long arg)
>  	if (!rw_hint_valid(hint))
>  		return -EINVAL;
>  
> +	/* keep write stream and write life time hint mutually exclusive */
> +	spin_lock(&inode->i_lock);
> +	if (hint != WRITE_LIFE_NOT_SET && READ_ONCE(inode->i_write_stream)) {
> +		spin_unlock(&inode->i_lock);
> +		return -EBUSY;
> +	}
>  	WRITE_ONCE(inode->i_write_hint, hint);
> +	spin_unlock(&inode->i_lock);
>  
>  	/*
>  	 * file->f_mapping->host may differ from inode. As an example,
> diff --git a/fs/inode.c b/fs/inode.c
> index a3bd0cfff1dc..cffea14344fe 100644
> --- a/fs/inode.c
> +++ b/fs/inode.c
> @@ -21,6 +21,7 @@
>  #include <linux/list_lru.h>
>  #include <linux/iversion.h>
>  #include <linux/rw_hint.h>
> +#include <linux/write_streams.h>
>  #include <linux/seq_file.h>
>  #include <linux/debugfs.h>
>  #include <trace/events/writeback.h>
> @@ -246,6 +247,7 @@ int inode_init_always_gfp(struct super_block *sb, struct inode *inode, gfp_t gfp
>  	atomic_set(&inode->i_writecount, 0);
>  	inode->i_size = 0;
>  	inode->i_write_hint = WRITE_LIFE_NOT_SET;
> +	inode->i_write_stream = WRITE_STREAM_NOT_SET;
>  	inode->i_blocks = 0;
>  	inode->i_bytes = 0;
>  	inode->i_generation = 0;
> diff --git a/fs/internal.h b/fs/internal.h
> index 81c5a65a08e0..2a5b961bd9d1 100644
> --- a/fs/internal.h
> +++ b/fs/internal.h
> @@ -376,3 +376,4 @@ struct write_stream_pool;
>  int write_stream_alloc_fd(struct write_stream_pool *pool, struct file *file);
>  int write_stream_get_id(struct file *file,
>  			const struct write_stream_pool *pool);
> +int inode_set_write_stream(struct inode *inode, u16 id);
> diff --git a/fs/write_streams.c b/fs/write_streams.c
> index d277e12dc890..50b0b0769c38 100644
> --- a/fs/write_streams.c
> +++ b/fs/write_streams.c
> @@ -140,3 +140,25 @@ int write_stream_get_id(struct file *file, const struct write_stream_pool *pool)
>  		return -EINVAL;
>  	return ws->id;
>  }
> +
> +/**
> + * inode_set_write_stream - attach or clear the write stream of an inode
> + * @inode: inode to update
> + * @id: stream id, or WRITE_STREAM_NOT_SET to clear
> + *
> + * A write stream and a write life time hint are mutually exclusive.
> + *
> + * Return: 0, or -EBUSY if @inode has a write life time hint.
> + */
> +int inode_set_write_stream(struct inode *inode, u16 id)

This will only be used internally in this file later on, so make static
and introduce along with the user?

> +{
> +	spin_lock(&inode->i_lock);
> +	if (id != WRITE_STREAM_NOT_SET &&
> +	    inode->i_write_hint != WRITE_LIFE_NOT_SET) {
> +		spin_unlock(&inode->i_lock);
> +		return -EBUSY;
> +	}
> +	WRITE_ONCE(inode->i_write_stream, id);
> +	spin_unlock(&inode->i_lock);
> +	return 0;
> +}
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 99caef43ff3c..3ed20abf4a46 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -812,7 +812,7 @@ struct inode {
>  
>  	/* Misc */
>  	struct inode_state_flags i_state;
> -	/* 32-bit hole */
> +	u16			i_write_stream;
>  	struct rw_semaphore	i_rwsem;
>  
>  	/* Timestamp for writeback list ordering and age checks (jiffies). */
> diff --git a/include/linux/write_streams.h b/include/linux/write_streams.h
> index b7f097164f2f..de561540548a 100644
> --- a/include/linux/write_streams.h
> +++ b/include/linux/write_streams.h
> @@ -7,6 +7,9 @@
>  
>  struct file;
>  
> +/* i_write_stream value of an inode that has no write stream */
> +#define WRITE_STREAM_NOT_SET	0
> +
>  /*
>   * Write stream slot pool, embedded in whatever filesystem object scopes
>   * an id space.

