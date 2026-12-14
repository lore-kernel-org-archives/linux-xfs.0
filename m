Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236598;
	b=O4YTOPh4VOGoKSJiEv7a+P02vrGJgC6v6dCUkIvGaiECIAEPL8Q+uvg3sxdX0EcSNfvL
	 /EHDQhbtNtyaaZ+QrmuZ0xH1TkZ/xWNvPkVZf4CdoOFc1VNcq9NMSApWz9Eds0sHDyWnT
	 vdsjeAFP842TyeJFj67ZMJQ9XVp09efPwYlP02D7CU63MRPsu3y0xF1E4Z/jmZnGmvfdf
	 zCED8FGbXORy44CAVtHMmVWt2HHbC73f38+YQrUaJg/Dm66oE69tNxK9pbXAfM2usfiBu
	 4FbhLQvF4r4rwUuGjBQ04C87d09Io6ArC/MrCffXn3soKAactM5sMab0dA6o4WKF7Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236598;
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
	bh=LIYGiwgavRZwzt7qxQE35OAI4SyhAbruCQf6yZwRI+4=;
	b=222qCCly7YE+qkm2sP80J9FVXP+3IlhBOr1whXtuuz1pQ0LM8fKc9rWw2ZQU9aeu/iBp
	 r5q2DAzUm7/p5pUzAkIpBhP2J019zQkho3gjEf0bFAeCvYlyyggaG2parbKDWnbx7IV4E
	 TRZxtSRz7WOo1uKu6mXkLQmrouPHJk3wkDOOKfFKASyqIRVP+xnCl2it49Mzm8T+wcrfN
	 Q0HiJqKr80JwsSJfjZMx9sU17I0TaSV0KuVfOZo9+zMewjOg7H/bdnm/pxddzGp8AFC/f
	 ioAYIGEBkk6VaQzPFkDhl2LzA6WA3UmHg+mehHK6rRzAwkVP267MagwV01sP7FAUEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bWDpQn1l;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=pUExj2ME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AA4606A331
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AA4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bWDpQn1l;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=pUExj2ME
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797236597; x=1828772597;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=iIS2E2KvnghBTDek+g18sIIR3sG3DVY7UP3jOtxUAFk=;
  b=bWDpQn1lGz4I2HXvJOG4X215Z9zdmtLmvsMQalsdh2ronQ5nKH6FATUl
   NA30JqY2nRf+wGQz84cJhBOS2+1uG55DgRk2pZyk+Mnce5JK3ed/U4yAt
   9RrW9qAxlNMliaG/3K/lDEZ5G9xkN1GfR2WQwD9oq+tEaIJvARLcfPtcL
   hGsnB/xdhcxR2NVrNK+39hcaQiUO0icH2jU/V5eyuyH1McpFT5wFjq5VT
   P5JqnbAJ5Ps18qqZTQiO9ioyD6uhTysDo7X+BLyX61eZFgMb/IXPZGzdA
   /TLsn048I+c3Wb+eDtraRKEB4kjHr1jdAHCwFZxyJMxS/oNNW1wcmdpm5
   A==;
X-CSE-ConnectionGUID: Ig3r+XRPSru/OvrHqoDh3w==
X-CSE-MsgGUID: JOw0pe4NS/KdWAUJFW8GgA==
X-IronPort-AV: E=Sophos;i="6.29,98,1794844800"; 
   d="scan'208";a="159024251"
Received: from mail-eastusazon11011031.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.31])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 16:23:16 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M6eHh5lZTS9PDFxGAOz5E/Rn/Yj+1S3I0vc3S7fimJFCYhV6QMW+1d9bVZKuV8++XGNMY8LADzd0Mm69bbatmq0qmInumSVG0qk4PQohfKZ2Jh2XBmd1Go3GyjmC8tr8Ex5G8hAG3Y6J3nY18BMXf7G9g08sVH9SJgMiyugDAjxcGxbGRodAB9PZv3K3kBOovYRNMXc4/IObRxZ1nty5GHDl9qp1HyQFmrkQntp1XyqcYzcmWzJD0jVSElsfrfanjXXCnc0Nt1sT0hwkuSvrjxJ06kJ5EEy8ideUtKCC+sQIBCThNfARj9b5tY1PHgqlAXxJ+jTWhKMy6Qs3UADVVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LIYGiwgavRZwzt7qxQE35OAI4SyhAbruCQf6yZwRI+4=;
 b=aTFmm0rq4Yh0v3oyWlw3alpQift1dONgdoGtY+zxg9AKdz4OXYgSzk557CGJwBNEUFKvKLZE5kMmIfSUewdo06HlTL4/+A2CjcpR8jtHFSRkmtA/jTwvKHz3pPFoGP1ofIL7U9Lcf4GjgFq9OTzKidWzFQZBSkVXJNklX+Z9TTVVnfVCImdBoE94XBmGj43H2l0pFki+pEFf/hX3VNoYOzQD+FYBKpGBWu6pLlHLhRrZhCJdRhraUoT3i7Zw2UIG5QgEhCMNrcgUlUaMO3xi/K3JsOQzQNBLu2S9LfuSHeyHtdjmYU0UVb5sc8x4ajQyWhW/V5R+FCasdhULptse0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LIYGiwgavRZwzt7qxQE35OAI4SyhAbruCQf6yZwRI+4=;
 b=pUExj2MEmuahpZMWSvhcdOvvPmNkLHSFHQEFWLVE0R6FkCGR2FViua9cB9DYnpDzZtrtylUHPUmu/xwSRc0XMcvOK6KBtFb2RWJDwTzzohGybaIukZsIFhlGR3pjN42aqP3gocyO1jmXDsV+bQt5JRBULWWCT+kUiD+NV6eqMSc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by DS2PR04MB994505.namprd04.prod.outlook.com (2603:10b6:8:4ae::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:23:14 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:23:14 +0000
Message-ID: <2ea4a09b-4323-46a7-b084-96c544073177@wdc.com>
Date: Mon, 14 Dec 2026 17:23:07 +0900
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] xfs: constify xfs_refcount_extent_class record
 argument
To: cem@kernel.org
Cc: hch@lst.de, dlemoal@kernel.org, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-3-cem@kernel.org>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261211132703.430929-3-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GV2PEPF000480EB.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::425) To LV3PR04MB9259.namprd04.prod.outlook.com
 (2603:10b6:408:26d::9)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9269:EE_|DS2PR04MB994505:EE_
X-MS-Office365-Filtering-Correlation-Id: 3496d0ce-9765-438a-293d-08df59bb7f95
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2G/Nur5mn6f/LihnugLkf0mvYwL/xz2HQQ5aVUEQuygjTTC6UDjjroRFJDftjrUjZ3rCmBWqD8IjkMu4HIY815GMxl3pjkG9DetL4mCksH7dMXkqX4Cw/9cBAqQyTp0QvGnQ6fD32e4rI/rGoXPRjTJy2syPQ9zhsRt34gkirj9uDwWoBSyUrwuOFtzhySoeKNIPDL8vFaLccgaeKOIfK7tve45HhdVl1VE0YI3cSkRhVjItezWFLNrOKhhHqnlZh6FaFBFG4k1mZrXNtN8aqWHK8Bl0IPMN3M72k8DSKh6lqA5GzF4mzXBGCMu+F3A9fxn37BNLFQbYVHWvL/ZLmhAOAvF3m/ugFzBntAjW4ypNdLYYdt+Yd/qAkPlCuJboe9sglq4N+X7TktDq05vMfkCPejDWw63h33tBJCTqmOEUatsXbbWVJD1fZKOAOalJFcmELFQkkQ8WpYgfdBvkj3Oee4951qEjFmjIDW3ntFNHlgt8HutVVi7i6RXMzlkxHYnaNwrpZz/+2aHESX/dGkw3naoBeJOFi+3oT31sMxymFc6wwZrHqeZaO70J4fSUxXWEHzoZeT2NmPmaL/SbdYh4LrPhf2RVhcvEJEdLiNPReTvFgSUvdXYBqza25YXk1KRMR12N0LdU1pqYsxQVonfPq5c506MfwYsR/4SBy8c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WnIxdktGL1MyWkZ4ZFZvOHJoTU5OdFVoOGYxNDVpQ0NsYzBOelg5VlFzUzFm?=
 =?utf-8?B?dkc0ZzNZVTIyOE5SVEVkd3o2dnpaN3hJelJQYktpZmw3L25RRk44MytlRU1Q?=
 =?utf-8?B?Q3Y0REhvWkVSWm9mNktzc0tnYWhxdU82ODhCQnY4V21XQVFUR2ZrMEdxNWtv?=
 =?utf-8?B?UTlRSEF6d2ZPcVF6YkIxdEpGVVA0TGRTTUt4eFludjF4bldsZ20ycWd3TmlT?=
 =?utf-8?B?VjUzN25WWW81d3dMRzRFSVFtYmFOL1RuZVVLTFZNdTJvdTZ0blNFR0lPY0hH?=
 =?utf-8?B?cTJDNWk4WHc2Y1M2SzRRUDZYTklSbmpKT3h3R1drbjVzOXpYUEI0dGZNTmdQ?=
 =?utf-8?B?bFRYbC8rZ3VRN28rM2xCK0dQN29QVVhYMmtSMW82azlxdUZCKytYTE1ZSGlM?=
 =?utf-8?B?OXJJNldKZTh6cWFHZTNtdWlvQUpOcHNBZUFiRVNCT21rSFk4dWZ3S0RLU3dL?=
 =?utf-8?B?SlZKbDlSbXorN3dFWm5JeG5tVDU0bWhadm4wUUdSTWxmcTd0blljQWFvaUpY?=
 =?utf-8?B?d3c1SUI1ZE9vV3BmbFV4VlZZazQxNGhwQlQxL25YRWVlNC9CdVhHaURhN0Fj?=
 =?utf-8?B?a0VWQTJrd01zNjZQbXg2czJoODNKeThqN3BtNThPM2M3bzhHNXJDNVphRksz?=
 =?utf-8?B?b0QveVV5cGd6L0NDcTVJV3owVE96dmpka1FIZU5LWmNCaXFLT3FtckN1RU9l?=
 =?utf-8?B?ejA4OWVhSlk0a2FLazh5elJTWnRNSGJ5Qm4ySnVPNndDeHBHNm1uMGgyWDV2?=
 =?utf-8?B?alRXMitZNlNmMTdubnJ4Uk5UbnZtK3lGZG9qS2V0Z0tzbGp2STRSMXJSOVI5?=
 =?utf-8?B?LzdUemhXY0lRVml1NVdoMyt2aG45OU96VVMyY2xSVFdxbEp1dnRqcEZleTd0?=
 =?utf-8?B?Q0tPN2FZelBoVGRKQnpiWjk5c3VSSUFyWTdmTW1yTzdYZnQyc281dUdxKzBH?=
 =?utf-8?B?UGxvbDIwNE9BYzVaWWtSMlJTOU92WVFWTENCOTVPdzZsaXZQN1NaQjRtc0Ur?=
 =?utf-8?B?cm5yTUJlS3NFTHp3cGZhWi9hbHR5a2s1M1pDSTNlZjlVZTRoSWR6Q3NIVjRI?=
 =?utf-8?B?bnZnR2hHV0VzaDZ6WTkva1FxNWVobXI5Nno4ZVZFNUQ1YzMzZ3k4TGNzNHJq?=
 =?utf-8?B?M1hPSklmVkxWNXdlT0xKUS9NTi9lZHZ4YzdncWVSSjQ5UGZhT1FsRXRYREdS?=
 =?utf-8?B?N0M5L29zeVhGK3Jvekk3dmprcUdZTU9peFZKM2lMVk9BRmc1b1BsVS9vZnlH?=
 =?utf-8?B?NExWTWFpdkhwN2NiVFdnT2RIL1g0TGlYVVlObzNGMzRwRkRDaER6dDFyeG8v?=
 =?utf-8?B?NlRwRlZJM05Sd3p2VXZqRndZdDUvRGFDd2dFdm9scStyOElPa1lmZ2NHUmdx?=
 =?utf-8?B?RlB2NkFVbnA4YXEyVm8yakZVZk1iRW91RUg5dFdpekRCZHBJMWdJcWI2YTIy?=
 =?utf-8?B?NU5sWTBRL1F6dmFKQVBaRWdIbTRkWm82Y05RNmcxZU8xYmczdTFXZEFHdWRG?=
 =?utf-8?B?QTlVVHY3TlNvMlFpN1FrQzVvbXRIcTE4bDZyaW9FWm9xTW4xVkIyc2Zqc0hN?=
 =?utf-8?B?RUs4S2UzRU5HSDFSVTRCbDBoRmpiMlR4a21nZGlzWjAyV281dXZ1dy8wNS90?=
 =?utf-8?B?b1JrVSswQXRvNWN0bUlmcTJtQ044TlloQjQzaEwxQmhtM0liWi9aOEdVOURW?=
 =?utf-8?B?UkU3OENrSTE1elVkeGV2eVZuY0dlVG15NjVPR01tbEdTUk9aUG1FYVJyb1Z1?=
 =?utf-8?B?QkxUTnFBVDRZRnJkQndUcmhXbjNSREJWZzhHSXphZWcweFEvQWMyQ2N3SEs0?=
 =?utf-8?B?eDdobmJCcUFRMU84NVE4S1BqdHpsRUl2MHZjQTE2U2h0angyYzYwNmVpNUls?=
 =?utf-8?B?cWxmNGU3b1JuMGFaeHoxOWpUdk1SeHpGOWMyTDhHTzNkYWpiUTdVbVBENVlD?=
 =?utf-8?B?UGVhOVk1WEd4cURYeVVsRGJlSzJwWFkyVHM4ckpreFFOMCtiRXZrQ1huUEtL?=
 =?utf-8?B?a0piUGZDcGMxYWt4THh0RXNIZTUyRzhNWVRiZkR4T3Zrdjd2Y29GTXRRWG9N?=
 =?utf-8?B?dGVEVU1UVnh6a0JMbTFZR0FzT0loK1FtL2pJRkVsbXhwU3prRUsrbVZWSDlF?=
 =?utf-8?B?NExoNmo1dm1nVVdUTk9XbDl0RXpWOUZGUGRuclVFMzh1bllyYmxZcnphWmRW?=
 =?utf-8?B?NWxoV1dXTXFIODBXbXBFUTl6VFN1ZkFRMlhPV1ZiRms4Qjg5Y3BpeGE5RVQy?=
 =?utf-8?B?d3V0THI5RGpHM2pLNVJIeHBYSDNTQUtOTXZCY3VEMHFUU2FtZ00rQlNlRDRJ?=
 =?utf-8?B?SVlQZUp4SFNJdStrZ3lJUmdLT1A4MGRXV01wc2gxYnBKTnNCeUxIZz09?=
X-Exchange-RoutingPolicyChecked:
	WnwYinkKD5QzxzH0roQayj43hJE/JN6hj//XP0zbHX5tqOUKyvUdEwzlu79qBQbrI80AL+SA9zJdzf209vKCMhRUjdT99rsE/iNuqHzyyK1tIks49EP3l+YH6bwkU+3YQ7nD/bbbk1cpC/KUKpaK7wAdBscDUmL4nuGyaVb/dlG7MF2QyBujUjghA5TdiKTMCNzLnGBZXPwWLltsXsStwPPn/gK8COTOcEh983BA8bRLXMQAdQaqNt95quSy2a5kun24R4yYa9uAh2hzB8nIBM+Dq33q7sePSO4RlqS0bnkwndA/U/cRrhPLm1rq5542qYb1iBxpGMcJQ32gjKm7gg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	FJW4P7zkJxMPnlA16XILL2FvJU7ukuXY0gxHYOnDg9SgHa1/i5MXXI5EX600BxdFLEzz8jNnfry+cxlJTFEwqYmbPJ5IargUO4wXip1EnPPH+wX6Uc+QyZ7wXj5ZIIUkQymzQNhywrvWEQ/K6oIrhr93P2pk3QtRv1y/CEX6Say6klNVd5isCts9i/+MjdsXVVZXgZYrKJY+YCAcH0CcswA6MGniUquoZDM4/k+PLqjJ1KLAp7DA2yXtQW0VJfSmCT6MUcsE0QxdHJYKZ2dgu5nvkc2vKDHkr8xni2h328wVitUFIQrX/dzKHRq+qmjoxQmvY8zl9o/o7EC0EMlFBoHbqKP55jaRxe+oFy8LgUMSjYWA2n1TVN5a3na1VNkiptvfQhJzYFU0fk4bEICDdpOnqnfLBZOqoXvtrTfyfNTiq2/UFsOrrjwKrtkRdbwpKwWWKzAFK6xno0HnBvkXTHtl1hwbN+Ife+a92KcAD3GKy4odjTVqHSNuPvTLPRgx6Efc72NnNWwmjD9uPa4vNGeO9GYONrct2E9wpNX5Xq9EXGmHK1Kt8stmw4NDsbs4BHsDJerFghYedEth6PWJz2S23iEuYeUXWnkjcGY5BtRMUB+Ynk7dvL1N1zDyA3/s
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3496d0ce-9765-438a-293d-08df59bb7f95
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9259.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:23:14.8316
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sWQHsPU1835dvSKK14UEb7Eo8MWqLuYGOmWLL5uxrPGdBKIQSrEZOHHpzmcPgVq4I4EJEU7GX01KPf2u+/Gz1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR04MB994505

On 11/12/2026 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> The tracepoint won't change it and in places where we also have a const
> record pointer we'd need to cast it down to a writable pointer which
> gets ugly.
> Change the pointer to a const so we don't need to cast the parameter
> being passed to the tracepoint.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> ---
>  fs/xfs/xfs_trace.h | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
> index 33c0c9452a09..b937dbbcea8c 100644
> --- a/fs/xfs/xfs_trace.h
> +++ b/fs/xfs/xfs_trace.h
> @@ -3638,7 +3638,8 @@ TRACE_EVENT(xfs_refcount_lookup,
>  
>  /* single-rcext tracepoint class */
>  DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
> -	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec),
> +	TP_PROTO(struct xfs_btree_cur *cur,
> +		 const struct xfs_refcount_irec *irec),
>  	TP_ARGS(cur, irec),
>  	TP_STRUCT__entry(
>  		__field(dev_t, dev)
> @@ -3670,7 +3671,8 @@ DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
>  
>  #define DEFINE_REFCOUNT_EXTENT_EVENT(name) \
>  DEFINE_EVENT(xfs_refcount_extent_class, name, \
> -	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec), \
> +	TP_PROTO(struct xfs_btree_cur *cur, \
> +		 const struct xfs_refcount_irec *irec), \
>  	TP_ARGS(cur, irec))
>  
>  /* single-rcext and an agbno tracepoint class */

Reviewed-by: Hans Holmberg <hans.holmberg@wdc.com>
