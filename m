Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031250;
	b=rjNCKJnb2fRsfhnTuhrGu2O4Gy61uilzymEcpVWyMVUrpf6yZd11YfyTJF+KX0ksZpA9
	 b8Awb2Z0JfRSJd1OlapxysZvPZLAFAWN0kD1yfnVrm5wvLaUwgaLGGzeKcsq73Ik6KA1+
	 ptp9qTjWkP3TNXvwtbSmceLn+prvwDmPlsPIDiTZdw4XsewQIRV4kgyHKROOw6LVGGBMC
	 QROJFJwOVrHDWdhJbscKeV2AHTJJ8Sc9cYiEBhZXjTddBxtWACdiDDcEn9afqrQp+5F+6
	 YXmNqs9EoOEr/htthpCiJT0bSbzMcA9QNk7iMpPLerFP88RcekFCRjil7n3n2vUik9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031250;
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
	bh=R/YWZYgQ3E/OzS9nV+EDDBIkyO7qnva6rts3Jfxpfms=;
	b=vwfYpR5Sg7+UZRF9XCRAR0nRYbiQVCt8KN8AMC1zwkQJ9jgIqnLiNnlyS0aYD4tnzP4c
	 DBhCwNKdyGssZX6qWKgfYdNkAxo2LxJ2mUAopeoV4Me1RNfbUWoDHzQs0311OKiB5+kXg
	 DP2kX8UcrRUGVh4X8KiYRpR0BQFeJ0AV9dGaCA8Fy23E5OAqizHsJme8icWsx2YERdgDj
	 bpBP/qBNqSKHHJzt92DzF7wO2y5YpvEbrdqxuTkzd9XK2VnAcvybjMnKOD62ylFuVlyAd
	 mY4/vwUPNXQUR7T4ITf+o1GeYBniau6e14J9m6UKu4EvEdi8UzB0/8bnNxEN0T41hOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bx0t4FtQ;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Z0wHG5IC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16303606A33C;
	Mon, 30 Nov 2026 09:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16303606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bx0t4FtQ;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Z0wHG5IC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796031245; x=1827567245;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Cz9LKHR9jgMQD4Od9+bE/x0zbX5oDQPoU0s+KL4vPu8=;
  b=bx0t4FtQhpin42M0hX3F4wXv6Pm+q59VB6xUTFFesBSe8WPat52PteH+
   2Lbv+rRg2UjyRoeaDUEUoNYD/6xoTOgHBZ2i4QO6mWf9a01TJbnypr2Th
   5pFX6r1CVjAiTKKAMC6uLP9QJdth9Zb1hwAqva/3vN6A1VBfM14AF94X1
   C8yuQtBhT9Lt2M5I5EKSS19G9G713a1o7ebY+cu6Q51AkjK2cPnRaKX5F
   Hb1tfz0FMuOK2zXygIEnZpSw6Cqu2UcEtxGqHMK/UukB3WWjOYK2YIKkr
   Qo4WVvtCHXRNdJnQpVjm2989lKXCfrXmznNQfsrdPCHua5+3Cja8CPudF
   A==;
X-CSE-ConnectionGUID: A641VPY3QkmkZzLBZ61O6g==
X-CSE-MsgGUID: 4kvbURMfSYa2XhcjcBp1ZQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="163072521"
Received: from mail-centralusazon11010033.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.33])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 17:34:03 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4290Gdz7AOmxefB0EkdS+Yp+L6sZdbqutfF2F9KcX3JlyjKtpLE0kNCMx2XcmE8VoKfd0HslgrNaGFdQmdFb+XWbV1JuQ2EYhNFUgB0F3Vl+sMw+C9uZA3ERN/BB+tS+MLrEYQHF5970nRjdPDHbsgSFSr/XCMyLJM9nZdCWBs5biAQPKJ/qAjEjJq8yPHCgg5gCKIESOxyhrDqxup6fh+rF/Ak/5yoYd992HU/sJVijG5QBD4/fHIXyYh4yx0Ap/fAFrEgA7RhzKHuCnOp/vnLXd6bClaZW/x1REreDZzdXxrp9vrTbh2OrMq9l8BkR44JX+OrWFQzSxL6Se4yVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R/YWZYgQ3E/OzS9nV+EDDBIkyO7qnva6rts3Jfxpfms=;
 b=SOGETfOTWCJRADW78FAWX7bpxRySYu0hdxw/YHmQ2E7Kk+/r3vqB6eC1MobHAmXYEv91jx+cXL9wXT2aXzbJh90vfv433e11rsmC4x+HWIGaxnPERN2MYM3x0czdblkYCSWWGe9JSGWCCRKvApYidBgRDrBilYywmBQy7HekHXuTDT/tZpGz1+RUKjAJK/cxQl2Nt1lxaRT+eqKQ+XxWeR06H4i3kwG7qMgxGMKLFFGU82VVYiNW2cJMO9hzrBJ3r/mKNJCjPDm6xSlW+tYs2dLO9XhyPFdBsCbe6MyZhD9tzabbLxdwm0T97KU5P+8l2d1xUITEBAC1zPiHAJWzPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R/YWZYgQ3E/OzS9nV+EDDBIkyO7qnva6rts3Jfxpfms=;
 b=Z0wHG5ICb5tUN90shw5TReasGbnQEfsXq2dsz6YUwoRh5rn9bXW2/QyVSOeFrVd2tuiA7ccuVf/KC1OWgnVGx07r+mEn4auVHB1shaqC6N5iLArf/cUnGaZoOiPRmDQ2Pi7k9JwJcj8uoBnEdL5UFDx5MKuVT6bKV3qI46OvA6s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by DM8PR04MB7766.namprd04.prod.outlook.com (2603:10b6:8:3a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:34:00 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:34:00 +0000
Message-ID: <2e2dcd93-c015-42a9-8ae2-49be89d1ad87@wdc.com>
Date: Mon, 30 Nov 2026 10:33:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/9] fs: add write-stream management ioctls
To: Kanchan Joshi <joshi.k@samsung.com>, brauner@kernel.org, hch@lst.de,
 djwong@kernel.org, dgc@kernel.org, cem@kernel.org, jack@suse.cz
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 anuj20.g@samsung.com, gost.dev@samsung.com
References: <20261125083313.106334-1-joshi.k@samsung.com>
 <CGME20261125083534epcas5p4d3975423a204266a466e04bc8a2651ac@epcas5p4.samsung.com>
 <20261125083313.106334-2-joshi.k@samsung.com>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261125083313.106334-2-joshi.k@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR06CA0498.eurprd06.prod.outlook.com
 (2603:10a6:20b:49b::24) To SA6PR04MB9269.namprd04.prod.outlook.com
 (2603:10b6:806:417::19)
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9269:EE_|DM8PR04MB7766:EE_
X-MS-Office365-Filtering-Correlation-Id: afdf5ee3-1788-4bad-b1a8-08df4ec51093
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	d0adQlZLHxJalb/nj0f8Z2rvL/0Z1ir2GvSCFydOBT8TA6qxJhqFxcxp3auaAalLyEu04NFjRfCsil0BWF3XCVTCnJPkpNIJpEGtTYKT9AV7jedyF6smisuIOHq9h45Pvup57Dog/5VlH0ctfXxeWeAPuYGQDlwQgzG7tDlSj+qN4GOIm81IMTe6j+imqAUEQ1+G8LPtZ4mwn4by3H6gsBrWSRu9q8pN+bMzwalDKTbEnaIoBe1iQYSfY3TKqqvKht7xC1KY3h66UcmsAyw9rsjHk/QIEApZcIToMDoQ0j6N0VVSmA4Xzu2et7IemEeJgLU34b5yeUxzhU3utf4HxLlGqUrWpahAExAFg6g5EQ69eXW0knnGs0dTHbhz6E257E0tVMJs/l5LYBLnCfsPCo0DZhVd7yYQ2SuBa0OrY8PZwpNcUZwkuYtpi7drWrftsi/kYz6/E01H8EPH76m6oB9oQhWOMB13dJTKuS77tdOKIwP18Q9DCfX9W3AvSo44f29cnjBl/U4LzjYXP/AvBSXZqV+6ryBPXxZ2YiKNoB29Ju4CZP+uQBLeTLMqu1FmA+PETb0lf5MQLVubuOYhljOhLbl2U+Fo4gIARpnaQjpRHaiaAG9ADQrBSdaiMMylrbO1KulsxmyvZChh6NjiBk6UUS/8JzCRN60u9ZkN6n0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q0NDemw2VUlmWkd1YlhBRXhmWGxraU1ZUytkSHpoRlljeG9nalplN0xzNmNQ?=
 =?utf-8?B?Ym5rbFMwMDY0UUgycXM2UlJxcHBvaTh4NzN6V1QrRVR1dUwyVG9YL2dVRnNI?=
 =?utf-8?B?RUp5SFlzaU9hNVFMWm9FVEw1eXBwemEyc3VJdUwwbncrSHdKU1NRUG5aeExp?=
 =?utf-8?B?ZE90VmZYd3FjK3BUOWtCQU9jMmhGRktzSFNSTk80SndzL2R6MnFBSVo5NklW?=
 =?utf-8?B?NWxuZ2Eya1EzYkVtQkVFMmtkK2g3TGZjSEJ6MmJoZlVKdk51QzU0cXJ1Z1JS?=
 =?utf-8?B?YVJQd2g5dkRiVlFEbFNKd0lVOW1Ja1FtdytiZmorYmJPMjBITFBIUEFTL1FM?=
 =?utf-8?B?T3lkZU5YQ0RRaW0vbm5DUERqYXNGUnM0U3AzdnRrMDBOVkE1cllqeWtYLzgx?=
 =?utf-8?B?bGJTMkU5RWNzeDJwY1hIeWxHdVJMN0lnNUYzNlBHRkdudUZRNUFncHNwS0RQ?=
 =?utf-8?B?SjRUd3JiUWhKQjF3YktMbGhrZnNnam55QTI3bGhMQU9wMTZOdDBHcVdjOWYr?=
 =?utf-8?B?ckRUSGNKUGRtNzdlUjdscDRPUDJ1cElySlUyQXZxQmwrc0JXWDZkVEFmaDJO?=
 =?utf-8?B?NHpEL2dWWS84dTlOZUVTTW55cVJBOW05SE5VQTA2ZE5TSGFuUHhxelF3TGNy?=
 =?utf-8?B?SVZoM3pJTVVib2NER2o0LzdaT01naDkvMER6R1NoeEVRd2FkeWRtMFBnZkxZ?=
 =?utf-8?B?eStKenc3S3NlYzVFd0xwOWxUUDRnSjFUME5WKysxRjJvV2FkNHQ4UmQzUjFl?=
 =?utf-8?B?a0xMcElodGY2d2VvTjBNTUQ2QW9pemZUSTNhV3RIMnNOYnQxaWZObGwyakFt?=
 =?utf-8?B?Kzk4NkVvTDl0b1lEVUsvRnlXV2pqbzNaVEsxZVdPd3hOWVBKWUJhc0Q5M1Ra?=
 =?utf-8?B?U014WVNWWWlkSlJ3K3VTRWYydndyUW1vMjAzR2Z6Q2hoMUpYRW55aWJZRWhl?=
 =?utf-8?B?dmtseHBJbjR2b2dweHpjUTJFQ3BTdFpNRmVTdU4xOW96cmh3MXZJb1lpQ3Ns?=
 =?utf-8?B?NWNwYTk1eDNydG1sbDJiMDRuNy91emdNQXdMNWF6dUNpQ0hKMzRYVGtaQ1hR?=
 =?utf-8?B?YVZDclI5SmtUV3pzWGdKZ1pPYTFKanlzQ2IxWUtlZkwvZnNqNHFaYm1vVTBB?=
 =?utf-8?B?UVgrOTVCMnVUYVRxODEwbi9TR1NNeVVBM0d3SmxZdWswS0dyUE0yaWhPV1Fu?=
 =?utf-8?B?cU9Da3lKUG9jbTRIZjllVUp2emM0OGd0VXA1NWMrMVAycFhVS1BCYi8zUEdM?=
 =?utf-8?B?dEdpK3R4akVwY3VjNzhBVHZ6VDczaVZraGk4SjFaZGI1SzRuTE1CdE1xZThB?=
 =?utf-8?B?VXZ2U3NZaUo5VnlZNDdFQytFclBkbDUzS3hTN3N3N01tN2lLYXR6NktEV0h5?=
 =?utf-8?B?VTBlSGROS0wrZVlnM0QxQk9vRWxwLzY3cFZaUlh2TDhzQjdoTkN4MHh1Q2Q0?=
 =?utf-8?B?NzlhTHg2d05zYjRVL0JhaWNrdmlobk5QdDV3N2MzdXdZR0szQStHVDZheGUx?=
 =?utf-8?B?c1dPZlFzNE1UUG9ncnk2R1U5SFB5VUk3YUdPVlNpRTJHTnB5c2FXdEJ3aTFr?=
 =?utf-8?B?SEVVWTFCVE9RSHFWR3RQMUk3eG5SVGsxLzZMWFFnbnh4bFdmbmQ1NkdlUWZR?=
 =?utf-8?B?eGNzY0RvejFnN1ovUk5lUDhGUGM2MW03YjdEUHBLWmFqbWlHaTNSTXRiYTBq?=
 =?utf-8?B?cEF3V2xtV3JpaWZ1eTBWam9jejV1bnB1anhERkh6a0x3d2hweUtWY3QvZ2F0?=
 =?utf-8?B?Y2NxNVNwQktKZ2QyZ2lDQy9YYVlkMDREQ1JGNG5VejZFL1ZIeDBaVGdnNmdC?=
 =?utf-8?B?ZzE2OEszL0dYSldvRTFlZ0FZaG8xZC9DbzZKeVZEeWl0dEh1UkJiU1ZoSWRD?=
 =?utf-8?B?Y29qR2hHaXZQRkFNdmZYOG4zbXMvYVNGM0d5OWpGK0pzc1ZGemk5c2FqMGty?=
 =?utf-8?B?ZmxnZklOUHd2QWZENzJPd1IzSjJXdmV1VW9wSVg1RTlzalhXVHgxdmUrUU5X?=
 =?utf-8?B?VThvbGhLYnJDUCs1amZpK0xxcHk2eC9FL3dvYml0emNVZzZWakQxR2d5THFW?=
 =?utf-8?B?WWxaZWVjSGtsQzNNTktEWGhOUTR1WGtYQzFYemZDRGdyallBVUpFZ2ttbzhz?=
 =?utf-8?B?VElXZi9zbnBqUVhqRUFKKzU0TExOM2FNWm80MkZOTVdIUjJBcUd0Z2lSMW51?=
 =?utf-8?B?YUNwdG1MYjRWWWdtUm5CdURUZHl5ZGQ5SHZzbjA1MjFUWjdNT1J5amxNYXlz?=
 =?utf-8?B?ZnB3VDBUNFo2Y0hPcjlsU3QyT3VuQjFEemg5dnNmWlczSnkzMmhVZE5nbGZw?=
 =?utf-8?B?c1dqcng0STdxTHpHbEJYTEduZDhHZUFWK1NETmJQRHJzak0zK2NaZz09?=
X-Exchange-RoutingPolicyChecked:
	UjJ/NFSX7Im9pfOvgAZOqXssS1cyR3d5SoMJERyPN29RHv6IuuzlM4MQv+3Np+rIiiFBaFna9pxDlyeBKFf9fwIUwkC6XhjC70cb7enoTn4OEHTAqaD9HHVq9FO6GnBI8mlMMNZb/+N3QF1qsmp9/Az+U8NOsP3Wr4Kmd4YIzMYU6FLlOSB0IIVrQqExWV5QbYcihEGXY+UWWiGPtUu10d4WHy1DPwbYB2GCZ65l8/iDQM7whls/DTQYKfuJnwkthUNvngSaNUCaP2skUZwdU6W1CDMEiBgp4wnOQZQ+sgIFPj4NCRCqNa2PCl757vVWoAEUqm4ztI5AraOjQ9gNjQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	51GlqHmxtpZhIwgOIjVWTDuX0JU+3P/5G9N97P829p5l+aUlByLRTLpi99CzsyMjG0aHxe+Ss9VgZ94YQMkmqT+VNjTxLjFzjh39TjBx5THMPxVXj4KVzxDNRcGmAZY7rDV2HONwRhsW0PV40W8swU7JCAmOUj2yi9Bs2sSAL/6ugwn9+toYxYBdEH/F6wIxLfY/BJkp/mSx96Q8GjLF+eJ2yEOn4SascS44pH7S+pOULDlmieCBlCkQ2YjkASW1WNxDVq1ihL6Y604rdgTNuD5qpCI4oUrjhatbkH7burQ6+twOiZM1iJBRtMFsHAH3YxPmOyWsd1rxjifd6xuOQbcXues6GbgOuYIuy82cUUxpLp6Fm1hObN/Bbqx67jRNbbMTN64UkrPNrCbrxjdA4vl5fNhmTKA1LSljt9Ugn54EQ3403wnyWPw2pUAe7Gj93BzXy23rMW08JNt+2S5m7d4V34R41JYgFFvy8DOkmFqftsUCAQRkGBcQoMGKpPTc10XcPZQGAq8ezK/PFc7YKtzjAwKsSkSqMe99v0TVZN3nOglTo72HD/gUgKXdW3Sab5FqafOdT9CXP40OsWSNtc4oqSOSqop+8R4pb/NNVP2tYUuEQO1UXbw3eL1YgToL
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afdf5ee3-1788-4bad-b1a8-08df4ec51093
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9269.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:34:00.5720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uQw7aelzEgTNwTjCWbkX2OYEHEB4A07gUDBZwzi5AqzhfhKH5P3eKtT+2w3xh6S/Zl37BVMspvAFbTVLbBJSnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM8PR04MB7766

On 25/11/2026 09:33, Kanchan Joshi wrote:
> From: Anuj Gupta <anuj20.g@samsung.com>
> 
> Add three ioctls for write stream management:
> 
>   FS_IOC_WRITE_STREAM_GET_MAX  number of streams the filesystem offers
>   FS_IOC_WRITE_STREAM_ALLOC    reserve a stream, returns an fd
>   FS_IOC_WRITE_STREAM_SET      set or clear a stream on a file
> 
> Write streams are a resource the kernel manages and applications ask
> for.
> 
> ALLOC reserves a stream and returns a stream fd; the stream stays
> reserved as long as that fd is open. ALLOC fails once all streams are
> reserved.

We'll need proper UABI documentation for this, and I think it's worth
starting to draft it now. Some things that need to be clear:
 
   - Separation from other applications is only provided while the
     stream fd is held. Once it is closed, the stream may be handed out
     again by the next ALLOC.
 
   - Closing the stream fd does not detach the stream from the files it
     was set on. For example: if a file is assigned a stream and the
     stream fd is closed without fsyncing the written data, there are no
     guarantees for separation. The same applies to anything written to
     the file after the stream fd has been closed, so an application
     needs to keep the stream fd open while writing, or fsync and clear
     the files before closing it.



> 
> SET assigns the stream named by the stream_fd in struct
> fs_write_stream_set to an open file; the same stream fd can be used to
> set the stream on any number of files. SET with FS_WRITE_STREAM_SET_CLEAR
> and a stream_fd of -1 clears whatever stream the file carries.
> 
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
> Signed-off-by: Kanchan Joshi <joshi.k@samsung.com>
> ---
>  include/uapi/linux/fs.h | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..baf2219a8c5d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -354,6 +354,21 @@ struct file_attr {
>  /* Get logical block metadata capability details */
>  #define FS_IOC_GETLBMD_CAP		_IOWR(0x15, 2, struct logical_block_metadata_cap)
>  
> +struct fs_write_stream_set {
> +	__s32		stream_fd;	/* IN: stream to attach, -1 to clear */

"-1 when clearing" would be better I think, as -1 alone is not enough
(FS_WRITE_STREAM_SET_CLEAR needs to be used), e.g.:
 
       __s32       stream_fd;  /* IN: stream fd, -1 when clearing */


> +	__u32		flags;		/* IN: FS_WRITE_STREAM_SET_* */
> +};
> +
> +/* Clear the file's write stream. Requires stream_fd to be -1. */
> +#define FS_WRITE_STREAM_SET_CLEAR	(1U << 0)
> +
> +/* GET_MAX returns the count through its argument; ALLOC returns a stream fd
> + * as the ioctl return value and takes none.
> + */
> +#define FS_IOC_WRITE_STREAM_GET_MAX	_IOR(0x15, 3, __u32)
> +#define FS_IOC_WRITE_STREAM_ALLOC	_IO(0x15, 4)
> +#define FS_IOC_WRITE_STREAM_SET		_IOW(0x15, 5, struct fs_write_stream_set)
> +
>  /*
>   * Inode flags (FS_IOC_GETFLAGS / FS_IOC_SETFLAGS)
>   *

