Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801362;
	b=j3DXqzfoQjcIg1R6NJmcGe3vLbLNdW3oZPaBYOlnjVTSBET+0FxfR4i6WXOtpWmBrCfs
	 tz9URllBUn2VCi1TZfnEpN/tw8hQCQlJLVsl21lZR/ixeX9H0xYSAj/8y+0JqY9SduwIj
	 XM0JzksMfVITz5Q1n2vJlYID778vEODkuyERQ20xsuz2PKCfV1xk18KPNXzoxMA2D6Rh/
	 d8xZVP7yhmdrBAMSH3ZUJOVujhJOJgWejhZfZk2Bac+DvWhN6/5u3NCl3GWnsLNCbqI/X
	 dUkX+gKDtvFfWauNQGh/BSpIKodUkthwervEWlFhQePbe0bKNrNkt7g99idsHwtc+XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kx4O6uWFKSMSIlEF/UdM904liV5cyZQAZwRhmkK+yyE=;
	b=aU4g/rDnzV4KCcol6NgpfaOZRnM8/MrHIggOTiCSZmY5nCtKOoddgoTK+JRvf3AQ09JY
	 12zPqhrUAtdsWzJPxiBgNJAqjxDpJt/UZDQ+e/9SElQ7HjfX6g9UY/k8WnrNaZ3QKQZAB
	 ifhXWenMr4CaH40jWtoWCXlzIqGyTE/6dCrunzdNNxs5mg8s5Ic+iKmG4UsRIT90/ZofI
	 /XVb9E0kElX4nRgEPGOZ1uARpOWML9geXKzk7IT+TBatT48qRCN6I0G1R1N5SY4KruSHm
	 YNsqKym+xdujvwp6N4vftNb9SkoeZtWO+08rOkQcEpyJLH0KDmECtmR5SDOQNRzecNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I56vn6lD;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Q1Ylsl9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF85606A32D;
	Wed,  9 Dec 2026 07:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I56vn6lD;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Q1Ylsl9J
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796801370; x=1828337370;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=QD2gOvfeEN3d3rTziwtV7urQpvKkIMQBUZId57XIzBg=;
  b=I56vn6lD2pQZhIOR2UafRvdH8+0MGLiRXv3J2zIYDUfv3xakdcAZ7K1F
   5KdCobtk/3sCDC6hixtFm1g4UbZon0AhQWZUMWKwTeQnQb5hUm5DgGzW+
   XSTENxFKnUgoNAX5t91ue1LECAbgCZisGHCSH6lXzb1abmHAe582roWwn
   axOIDOw9vyPR3t6AhuHTnCXsse5iLPyda9eqweAHzwejtk1EXs97uXod3
   HQpXHXFXyQVQ/w4oJXpkJfC/Bc5GM12oKNypZPknwD5BFaNw2cSsjHMOh
   Uz5ZLtVMCb3IKB0kAMSAAOWgOwiCcqV2pYM5wcAL0cEbkyCKMjLhalP5i
   Q==;
X-CSE-ConnectionGUID: jwj/+q4MQ2WDm0GQzJx+0w==
X-CSE-MsgGUID: PE+7jeK3RGipH9DvI1eSiw==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="162827814"
Received: from mail-westus2azon11012029.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.29])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 15:29:23 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xkc/TiMJcnDmdUf/1N8BveCALlILQz9VSwAOMEAx/4DIloT/MKAVkbyYuDsacqKes2SXV9/TUh3fezBBYf1bU0Fmkmoab+GRIZpBl+BX0V1X0XH4yPnshYhCnCHRa0OTEj5fThcFSzk9X98VLtjvgi9d8HVh/VKOhlU2iOR3SLm638LO7tZRlv/5vORxUfqdd38WjRCX5qcpMT99nTxflyug2k1IDOyThVyPNZtTpinf0LtZ7fK1axaJBncd8hZYCznJWocP4CELpMNf5t1vLre+ymW6cTfTydCyP5DX2t8zvNOADh+thxAsqQNtwjdpMPHVC2mgSMw5Az3DYqjv4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kx4O6uWFKSMSIlEF/UdM904liV5cyZQAZwRhmkK+yyE=;
 b=CocK1kEbqLIy4n+xI2n/c8/dK+nJ+M0dOkqd8iKtvUkOI9hoqF/S9tag/xi638F8lnrvDw2Aajmr693bGi07v2C1Qd7VlT6/XoX2Dk4H+ZQ4lH7cFgxCpVvNqGwnJJbGF3DQkzCrbnly1Ql5dUDdrEVZMOuhdlz6pkhw2yqKEusvs7K1JCjTtS2TPBNQlFscjPPXHwmCanOQskfU/g7dCLhTxBtx0EL+nC6ffbYXNIntjleHs3uuqlSw80ztpTE6euW3H+SIQTA1T+n5x7ctdANXo6MYw2S5rq6uzaKkaFQfN6ccF57fLfrsFnjMFMAeb/IhChQyQXsLw8Z8f2JHLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kx4O6uWFKSMSIlEF/UdM904liV5cyZQAZwRhmkK+yyE=;
 b=Q1Ylsl9JEPS2jYpgK11TmwJ8MkhQ2sWfqe2KiJ8vdvpfZIP8z+6aruQzE6DuqgbU8azaZjk+KvMweYv1fwyxKmAn50clZDEigtY+86a1F9ZaMZ60FZCv+g5YC4SU3bsbhRqvznmxPY6QFq3l/V2aLtzW7aaSd1QXfqGgJB1tcRg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by SJ2PR04MB8459.namprd04.prod.outlook.com (2603:10b6:a03:4fa::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:29:12 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:29:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 16:28:58 +0900
Message-Id: <DNG0WZRXUVY8.1UOSXEN8JZ059@wdc.com>
Subject: Re: [PATCH 0/6] xfs: BPF data placement policy for zoned file
 systems
Cc: "Naohiro Aota" <naohiro.aota@wdc.com>, <viro@zeniv.linux.org.uk>,
 <brauner@kernel.org>, <cem@kernel.org>, <djwong@kernel.org>,
 <dgc@kernel.org>, <jack@suse.cz>, <linux-xfs@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dlemoal@kernel.org>, "Hans Holmberg"
 <hans.holmberg@wdc.com>, "Anuj Gupta" <anuj20.g@samsung.com>, "Kanchan
 Joshi" <joshi.k@samsung.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>, "Christoph Hellwig"
 <hch@lst.de>
X-Mailer: aerc 0.21.0
References: <20261201043452.3866039-1-naohiro.aota@wdc.com>
 <DN94O5A0VHG4.20DQ0YGD1VAAA@gmail.com> <20261201091528.GA27736@lst.de>
 <DNCJC6S59TD6.1BZ9YS02I339A@gmail.com>
In-Reply-To: <DNCJC6S59TD6.1BZ9YS02I339A@gmail.com>
X-ClientProxiedBy: TYCP286CA0324.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::12) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|SJ2PR04MB8459:EE_
X-MS-Office365-Filtering-Correlation-Id: 96c41716-7c63-4b5c-1693-08df55c61e4a
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|19092799006|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	crAAvWM17zKzfHqzqZEUZAC1iwfgGCPI5SfAO8htX0OdiGm8V83Mwm7C2D50Ck5LhmkeWihcNK4HKthrm84m2JteTgdbnHx/zbZt/xZBJhDDJ+COlTALr7vNMsjDlIn2s8KktX51LhnlgaPR7VNeBZIeRZikkUm0MPGXNL3ARTwFXfUNvDLFkpMxrgzZ4akrbbfn2GaicGxJ4NY4ktpym64lHCKE10lXqWncH8gw7Fq2YifpvKGTgH3PEVopR3Q3G27lM9DoMrYvMy3o9YdO0ZWajQ9MvW6BkjHVZ72gEtTv40MY9xYOH7YV2xVfGgEme3yXphNpUs8cNxRreuTlhQyQb7L0ywe26uq1kdd4OeWegEOQu7zTTQPg0I0YEG03LynqLV4r1zGU3U/RnPNV0E2bCG3F5cAPb8uwkWr3qIw/iOWpNEOlA8vfcBzLpoLwNvllK/lCDdFA5aINYVdAMmCYcjXALYgbBW+CsC/b0zNdntgfCwRMHCfT5RwRifmhetQPWK4tWB1F0rcwoHpNdASGHdoomW3p5yOWTqHcXpzvhnme2/K9PiPp54F2aTEUm7iqYPFuer2Gvxw8wgBXv6i1EMeSaGltn2HU86I7ftoezkGdKl+ScLr3kWPY8Xcd8jJ4kPjxyHiR5SaIkRKJI1HdvR0UBCeYlMinF8T67kE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NTZ0L2tPVzNxd2h2SnFMWnJDa3crQmwyaU9VS1drYzdBT09UcEIwNFcwRzVZ?=
 =?utf-8?B?c0NSaVcvaEg3TmxDNUJKMUd6K0U4MDR0Vm8zYStha1NnVkVObFJLQWNiN2VQ?=
 =?utf-8?B?aFR4QkJKOXdkOWhBZXROS3drV3E2UVlBSHZGbmt2Mm4reHBHa25YUnZITktZ?=
 =?utf-8?B?ZW9DblZaa3dsK2ovd21YOTlaWkVNbjMxWlpSdURqUTR4S3NyKys5RjJGZE9w?=
 =?utf-8?B?TjhRWjEzRUpTZlNyUmQwN3JFWmNSbllHdkJxYXdGNllhRWcyRUgyMFpreUxo?=
 =?utf-8?B?aVRSWWhMWnNFNDdJWjhJQU1ZK1NkVXJXQTM3ZGg1M1Q5c2tWVXN0eXp3Skd6?=
 =?utf-8?B?N1Yzd1dNQUh0ZFVWeXBML3ppRzNwRlpzRzJUbEdyaFc4OENtc0xIRjZsd2Zu?=
 =?utf-8?B?SDdMSkY3SXhzZTh2cmxUeExENTFrTlVLb0dCcElBKzlwamo0dXlWMk5FSWwv?=
 =?utf-8?B?RG53NU1BRklQYnBZUnAyajg0L045am5kdStTMGl2eUdBeis2S1YyKzhBVU9i?=
 =?utf-8?B?c0R3YUU5NFRDVHZpQzA3Si95bjQwdHFPUjRDalFEcTkyUGNrM1d3eEtJV0JU?=
 =?utf-8?B?T0N3M1pZTlkwQWg5WUpqRkJkd0lzZ0tXczdsOG9QMXQ1TzJFVlJBaGVqNVNI?=
 =?utf-8?B?Rkt2c2I4VWtoMHJpYlJ0OTlpUUpCRTBtc0UwTHErQldKenl2clpXMFJscXVG?=
 =?utf-8?B?eFFGY1I4Qzdtcks1Rkw3TnJvQTJNcnA1bjRBQWlGUThrNFZNRGZLYStTOEJP?=
 =?utf-8?B?OERYWnlUazVvaFdZTnlxVXlkYXJlbjhPK1UyS2crWHNvMkEwaGNQZ3ZZdlRO?=
 =?utf-8?B?VGErTFlmdHVLeVRCUEtaa2x5aUt0K0hWQ3pNaERaaHY4WkxRaHljMWRWZVBE?=
 =?utf-8?B?QkFIS0c1aXhBZDNTZU91VTdLdHg4K3gyTWFkN0tQQkl2end5SVI3SUVTMmRs?=
 =?utf-8?B?QWtzMWRXZmMzYUJTU0lsWGpmcTVBNmtSREVlZ0x1TVRybGU2VFhWcXJNVlBP?=
 =?utf-8?B?aVFTUHBMVm1QSGFSd1drdnBJODgzYk9DSmlta0lSQmdKUzVLM2U0Qjc4dDhp?=
 =?utf-8?B?M2kyeXp4QUVRYm5FRmdVR0JDS2NzbFBQRjRBcU9laWY5NEU4TElXeVJycDBz?=
 =?utf-8?B?cGxXS2lGYTBQYjhoWm56OE9vNndaUjRGQ3RMLzRXUHhTQnowbERxTE9BZk1o?=
 =?utf-8?B?SG83OTdUSDgraU5pTXpwUUZ3VkRtOXFJNzZxS1pLVzRWYUxWNEFUUU9wZ1I3?=
 =?utf-8?B?M2lEZnBwbTQ3TWhjbGFyWUxYbDFOTmRWK1BENDIybzVUR2R4TGJDNzhPSHV6?=
 =?utf-8?B?TGMrWklQcnBrOGsyOFJtVjgrK3JEZXEyL054NE02QlUwQnFLb3FDNEpWTWtz?=
 =?utf-8?B?ZmdkSlNDNnB5UU04N2didTRFVnNNbnNVWHhEUTBSdG5oTjVJSUs0bEtXbGdr?=
 =?utf-8?B?L29ZMGt0OEhHKzlwNU8vellWT1JVd3NSTWVlM0VtbTA4OVNqTFQzNmxpLzRJ?=
 =?utf-8?B?R1JqdndvdjdTSFMvSUl2M2ZRRzZNdjB3WUZOdGxKM01lTTBFNVkxM2NsWUEx?=
 =?utf-8?B?M0w4V0dCNjI2dUI1T2pSbDFBWHFWQmRONGVHUmZxcGxJcHJTZHBYWW9HbE41?=
 =?utf-8?B?TW1zVjRCS05mQmpTVWloTDZicFZVZThoZVNjQm9qT1hrREh2U09keGRjRkhR?=
 =?utf-8?B?MDd5VXBpTys0TFM2dEJaNkZkc0swOWpFVTJRL2tieitzVE9ia08vU2tkb2JP?=
 =?utf-8?B?OExZaXdmMkZZSHVPZ2Y3UkNXaG9nODdDc2RhVi9iVGg4NDRuK2FkNmRnWVls?=
 =?utf-8?B?dUlHVDN4MkV4QUZJNW80eVdEbG1BcGdndUs3WTNHUzlvQ1hrSnlSZFhOWFg2?=
 =?utf-8?B?SjU5bnp4MnlPRmwzeit5dTkrUkJUNTBPajJHbWlDR3NzNEdtVGFvVytDVGNj?=
 =?utf-8?B?SjIwc3I5K01DRUtVbXRIWi9JUG51SVl2WGJHWG4wcllVZGxkSzI3TTNEQmJW?=
 =?utf-8?B?dy9IOFlkUms0KzJKcTRxRXhObXVnNkNFeXVRRDFWRlZqU1l1L0xmOCtya1Fs?=
 =?utf-8?B?ZEtKdzR2Q016RW5lMEhETVo1TFJGenl2S2pWL0NjNFdFcnM0cnNvcVlmVlR0?=
 =?utf-8?B?aTArcHhrU05EOHBMdzE2bElPZ0toeDg4NUIwNHlXM3kyUmlabS9CUmtQOVg4?=
 =?utf-8?B?d1hBbU16Zi9MY29rSk5Tanl3T1lrQmRxTWt3OFJNZkNqVHAyUmwrQmo0NDZy?=
 =?utf-8?B?dzJnc1BDSG0rdXQ0ZEdaMW1UVmhOTEEybTVibTVhd256bjI5dHIrT3QwWmVt?=
 =?utf-8?B?WHhqalo3WVJ2T0FPWXBXUlpVeUxSOXNSOXJPb2pGYWdGeG15TEpud0VPQnE1?=
 =?utf-8?Q?injlgFyyvW9SDOmWOf2bPf4KYXIEnE/WGId8uQOnlxR0B?=
X-MS-Exchange-AntiSpam-MessageData-1: vHGctIiC8HXxAg==
X-Exchange-RoutingPolicyChecked:
	PXh+EKtwxQfEQc07irdmjKX+PExwoRFKYiz1P8bg5K6U43CDSC4luxzjJ8UoBBW7x0tEC4tadAbjwpoDdKnqavM1WlWekj2AVJmndRvRuFd9M7xIpqNY2bOoUUTBC3Ytyc77KRmNLedeWOFRCgXCW+cKt0fZVNdWFU9EOtXL1dKcJCt0IOMZlNVn/K9kpI6oTb1tjQnmaESi7Pbt8wFiqXIDY8/WE7d3gdScXl/Jydbl0zhpqlD0CE6+TfB47mC0XpnkarAAeQR0D+LHx3FBrNH7QrC9G6lKTTIibnCm+VyQMAnpfjImMhS/7z/c6AjPccj8HBozLKeDecAexYtjvA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	qoqDRuDGAh/vbYgeIt7NRmFt1v874BO3EeuqH8vQHAJcIKCdxIjGl1ZuJiWhyFCukFpaMC5/4GtnDuj9zpV9Ojuvtrq3JmsWSjw2Oy1qdzGEy+brFV78+0ASap74T0zdt6IOpiHPY2yZ0SsXAGqUCmUZ0QXGBS4942oRzuJ0HpVQlO42uFZ4f22BPD3zhLszDh/Hf9lnv1euJHvUXJQE4v1SjuGZKJ9VobKqvU0IUJ0BCWwDKagp+v13u6CFkDCGmipmeKQPuP0fymP8ykEcJmnv1u42m4/el5oC1tIVQsQNe04rwHs3XDJUpQOlVce51qzum266FtPwtRJxn+hjtOqRWOP4MLjtE9iLgVv8wWkMHINiVrX1DIGtCFMR7eqSLHdIUVoqbR1OsHrb0ipWyvZgaZ/vCMf3Ad2L9Ikl1I3mAxiak9UaDyk+gQS0uJWXkzo/mnJechUJ674mCBnK9lBMCBMG6kLkhDZ/iRrBo4DlvmN9VK25bfK2kaOCXE2SZHg01BOmCV5bUPlx/1mRnQD1wigBf/Pb5PSTN5KX+OzWEe4vywnEpeQBdvBk0hGNEvIIfgpk28TZLIzEwGsxLwWvfzdNE5WkP7HkAxZxUW4OzRv7naiXlrHGICZVoPJW
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96c41716-7c63-4b5c-1693-08df55c61e4a
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:29:11.3683
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xLypMyv9cAI+iYHD7Rc13ugsNkHPXYJNaA77tPUJmMyQvinBjbAk5RvSWj0ByQMm4ae41nHyXdRjQnpQLF187Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR04MB8459

On Sat Dec 5, 2026 at 2:04 PM JST, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 01:15 AM Christoph Hellwig <hch@lst.de> wrote:
>> On Tue, Dec 01, 2026 at 04:56:50AM +0000, Alexei Starovoitov wrote:
>>> Sorry, but the whole thing is an overkill if 'hint' is the only goal.
>>> Here is a much simpler alternative:
>>
>> I have no idea how you think this helps?
>
> The problem that you're trying to solve is the case
> where app doesn't call fcntl(F_SET_RW_HINT).
> and it happens at open() time where bpf hook is there already.
> The only thing that is missing is lsm prog cannot write i_write_hint,
> and trivial kfunc solves that.
>
>>>   SEC("lsm/file_open")
>>
>> Requiring LSM privileges for hints is not helpful.
>
> What are you talking about?
> In this series one needs CAP_BPF + CAP_PERFMON to load
> and then CAP_SYS_ADMIN to attach,
> while bpf lsm only needs CAP_BPF + CAP_PERFMON for both.
>
>>>                   .dir =3D dentry->d_parent->d_inode->i_ino,
>>
>> FYI, ->d_parent dereferences aren't stable.
>
> Yes, but bpf infra makes them safe to read as BPF_PROBE_MEM loads.
> Sure, it can race and read garbage, but this is a hint anyway.
> And 99.9% it will be accurate.
>
>> This assumes you want to set hints on specific and not relative
>> path, and encodes a really bad and mostly broken ABI in a userspace
>> ABI due to the shared maps.  But even with that you can't easily
>> match for cgroup ID and other bits in here.  And for anything we'd
>> want to deploy the concept of a shared map with an implicit ABI
>> is just a nightmare.
>
> map was just an example.
> It can be anything.
> There is bpf_get_current_cgroup_id() to tie it to a cgroup.
>
> security_file_open() runs in the context of the task,
> so uid, pid, comm are also available for bpf prog to use as a key.

Hi Alexei,

Sorry for the late reply.

Thanks for the patch. Setting the hint with a kfunc is simpler than
returning a placement struct from an op, and more in line with how BPF
does things. It also needs no new struct_ops and no filesystem-specific
code. That looks like the better way to set the result.

>
> So is there anything more than the hint?

The output is just the hint (and later a write stream). What your
version does not cover is how multiple policies get installed.

It works fine for a single policy, but it is monolithic. A system is
often shared, e.g. a database on one project and HDFS on another, and
each comes with its own policy, written and loaded independently. Or
users run applications on separate filesystems, and each user installs
and removes a policy for their application as it starts and stops. With
a single lsm/file_open program, something has to merge them into one big
program.

Tail calls can do the dispatch, with each policy in a slot of a prog
array. That works, but someone has to own the dispatcher and its rule
maps. Other parties can add their programs later by updating the pinned
prog array, but they have to get a slot from the owner, and nothing
keeps one party from replacing another's entry. Also, someone has to
clean up after a party that goes away, since its entries stay in the
maps until someone removes them.

The matching itself is trivial: which filesystem, which directory, or
which project ID. Rather than leaving it to a userland daemon, I think
it belongs in the kernel, with each party attaching its own program
directly:

 - A policy is attached to a directory through a bpf_link, like
   struct_ops can now be attached to a cgroup, and applies to the
   sub-tree below it; attaching to the root covers the whole filesystem.
   A project ID could be a target as well.

 - At open, the program attached to the file's project ID or to the
   nearest directory above it runs.

Does that sound like a reasonable direction? And any thoughts from the
VFS side on attaching to a directory or a filesystem like this?

Thanks,
Naohiro
