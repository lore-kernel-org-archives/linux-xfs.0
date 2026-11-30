Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031845;
	b=RtY+ISLC2myTnyRsgbk740u7GZbVJtZpMl5ffiKGgYvLa8EKp9soQNlYT6BoJCUJYMEU
	 y/l9JbtDoQp01e9vVlDuENOUrpZLaEhiWfEAT6TBQOQWg150Mu+rDaxsK317RB0YXtnA0
	 YP3NjTX0Dp3jsuK6tQKWIBXfOiGb0NUPjYxVzVyNDsAyTWhEzVwApNO84OD7r3jZfjB3u
	 5T7YVT5Omi3Ay3MfoG1fyG/1uBGs2fv3QI3bAv5y5kArPWFCnfh/BwUe0MyyejuBI9jaB
	 v8FNsj2ECUlRP3tfEk36ye/aMfvWw2fevF+9sy9Wl8EM4Mcd1M2wzcfxlo/tyyQUjvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031845;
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
	bh=uUtSHRxa62rRCB7l1QD3Wj6PThX5LUYn2MaTbB5HvZI=;
	b=ihmzPiI6fZsoieIk0V/9xUvxxogrefih1kdUU0ru84v32ZmrLbII1HigxJL8IiyvXmFO
	 ia2SGzrpTUj2v9b4kq/zHvHJV0LlCfermpYMbSIvFuoRiz1pPrPLT7aueIxZ1M9wvdM4r
	 PtGD0YX8lxyH+IdAgpNjnpGgZSLEk+/RmFHeuKsVZCaQ4v+4g8MlQxK7TKEp5O4H00lKo
	 BhtsBK3RbXkvHcC7MZOIo80Btt01Zg1903o+TLwKQyOlrlhPPFW0j7ue2Pk6C/vl4vTcb
	 p01geAH4oVLEDlXHAZyUIwgVuiYn47TV5y48Wzrn0KyTuiV5g+qAKNieUmDqfykh2Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Wj8ku05N;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ay5PTqxW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21360606A31C;
	Mon, 30 Nov 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21360606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Wj8ku05N;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ay5PTqxW
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796031853; x=1827567853;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9g/AnZXskHikjdvyYNNGrwBkTyuL0sP1YA3QIGg5IQk=;
  b=Wj8ku05NZCNrDhaJ4hJjZyXtnFM6Ouu+OCif8yLuh962CfTKps4+oDvK
   h/822aqU0n/8N5/y5R82HjTjVaQ3U5eh3JHSWWHFv/lCpqi+Gn0qgL2nd
   zcebfzo1/3gGGVWReyzMaLBfbDz97inl6NTraq7IKTWbjgGLmhWqXE+1D
   dpWs1vOH9aIVV2smzh+wTvNDY1sNn6e55tNdHJTbjgcojdlPoVxmM7RxP
   ++1KNvfxARwDxxC8GTCmbaIxxfRof7lsQ1h/tzIGNTZDbSVkU1emGcspo
   NVcLvnC5i+vHHt5zbkCt3sKYLJSRrGdcgeeyPQgSrXKJH2ZlYxk9gfnTx
   g==;
X-CSE-ConnectionGUID: sTefwwMeSlSxIjgG2Fnjng==
X-CSE-MsgGUID: DL+g1AaiS5+fnCzX9+0VIQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="162087755"
Received: from mail-centralusazon11010051.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.51])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 17:44:05 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uihZtiimoZ2CWwEQf0Ke0Cc4FEW5WbCTaGeCp42RsK4QcBTDz1BH8EDtZtGvnmQxMdyypDc2nfpOGvESWnomteD21RCOkOp0DB3LO5uyeraisvwbRKNR7yhUz0P1JQsAxoB7B5SHmBfw5d5CEIKtQWeJBEYFQURhBMDl8kzETt6SF2ML0YdFXGpBz32a1ApmoHXUvi1xkn1BPNhatK7eHZtaAy6hxa7cPv1uQOQiLI5Dm3aJ19IbP/qI2G6CuYB11JhAOGo07ou6eRX9x91srK8zb3Hh5GzIsH3s69ieBMi4p21ho0e74bZ2TbUpdLGh/HhAV/+y7TJ/ofEJwUj+xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uUtSHRxa62rRCB7l1QD3Wj6PThX5LUYn2MaTbB5HvZI=;
 b=wZylihW3D2FIfwcV4HlDxLK4qENlqO0qNd6sM3peF/yWhC1v58AYgiRIGQ4HXNPN55ALr+/KVBAeuNqJ5F2JhTmLaYgbQsxboBH0pebf0MLK5AGldKo83pnjtZMwF/Q770+r2me2GJNhgzWiQ8q2Tr77idt6x4xwKUw0gHK2ASTziSm6grm1C+ELmz9duUIWQb1psOzGH2UtfZSyFJZzObDJj9slikLALDAhSnejVPh4T1v0wblv+iYOTFVV0M2i7dK3tkZQp+1trMleS9jB2G2e7Cukp8aTmwxxE1/JTgNDDo5Q8vmwTXi6RpUp+9ZSc0VcqaXKUdM2EHCDEi6F8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uUtSHRxa62rRCB7l1QD3Wj6PThX5LUYn2MaTbB5HvZI=;
 b=ay5PTqxWFC3RK7oH8FyJnHrrvkYymZF3CQF1yyaQ6GryG8tMGosXBil78ex1pxJ8J8+675lbFzEKyetE98loOjhIMOQ4s5a8sMrjBYpf6YhgXBy5Mn+lSF1brLlsPQ/6FN+HTuNjO0v0DYy1zPUui7H2LY+HNKhWNHCVvzyBA+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by CH2PR04MB6630.namprd04.prod.outlook.com (2603:10b6:610:94::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Mon, 30 Nov
 2026 09:43:54 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:43:53 +0000
Message-ID: <6092c7f6-848c-48cf-8071-ecf6e5aafa29@wdc.com>
Date: Mon, 30 Nov 2026 10:43:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 2/9] fs: add generic write-stream management
To: Kanchan Joshi <joshi.k@samsung.com>, brauner@kernel.org, hch@lst.de,
 djwong@kernel.org, dgc@kernel.org, cem@kernel.org, jack@suse.cz
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 anuj20.g@samsung.com, gost.dev@samsung.com
References: <20261125083313.106334-1-joshi.k@samsung.com>
 <CGME20261125083536epcas5p2ad037e16d31d94ae028af92a5f77c356@epcas5p2.samsung.com>
 <20261125083313.106334-3-joshi.k@samsung.com>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261125083313.106334-3-joshi.k@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR06CA0491.eurprd06.prod.outlook.com
 (2603:10a6:20b:49b::15) To SA6PR04MB9269.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9269:EE_|CH2PR04MB6630:EE_
X-MS-Office365-Filtering-Correlation-Id: 12a11675-8a56-48e9-2cdd-08df4ec6724f
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|19092799006|11063799006|10067099003|4143699003|261022105027099003|56012099006|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	BRESOHowtLpMZR0U/SLa2oYplGGbsf1SRH9TcFmh8rCHee7Z+4Xk3YSaXPEAAzMQ2XEUS+z/UxjimWH3FP9bhtYKE4sCXWhm7XYrvsee2nepCsf6rekfUZsbpCXhruahh68ATZn9FKiHTT9eblpHGGRMwnzep+WCEJXsYBmK57a3oo/14lDEVJ5wRDzNqdrGF/X4uzWfyc667lZrznzoVNKaDd883RT/8XGU86mbvMB3A6ySsrcEYkOivwaDAQOxpsYxAFzHT2/A+wywxsxO78d8u3XUUkKVC2AHkLQSTx6F++HsC6NUGkHvdNLxhPcltqYGbWLuaxNqrCs3XrCyxUkkbJswp0Wt3IyrY+3Smfi1qHnyUQp+4cm1XeHm4P27UOCZKIDeyhJNle9G+Nts3V9U6stQI+/OuopQTEMAoTlL58NUgllnWHiM8lFFZhxKN7hwY6/es2AnCmItqDTXpR6rk9uTe3cgKem7JrtBUVbFwxoiO/WNU88bYCe0CAoXVMYw8Z85gXFkVTf2uePWx7vIG2iLzBiVOUdpHBCFmp9/SrYnU+DAJ01Eg+J8TZ0TxMTwmOKIzukWAWOmJ04MilEa1VEQS27uSkiif/WDpBvmedpQoiGp1kvWspGeOlxFp2YtlZeoyoPQpc5ZYw2Aw1BiGN6VEcdNUscQlDDauYg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(19092799006)(11063799006)(10067099003)(4143699003)(261022105027099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WnlzMlAzdlNGOXM4MXJTK3A5ZzlvRjhRemRLY1FtQjBzMnlaaVhQeXM2ZExE?=
 =?utf-8?B?djNNdEdjL0kwS29xcHVXVDc2MEdnM1Z4OGRQQzJIeFlwREFuZlI1QlRLQVJY?=
 =?utf-8?B?dTlPN0ZVU1dveDlsRzhMaXlWaUt3SERFUU5Jc2JGMllRajF2SWhtYVJJZlc3?=
 =?utf-8?B?NmYyQm5LWXFKREpGWXRubFV2dlV1NDQvcVhvNC9wcW5pQzZOMFltMjcrT1Vu?=
 =?utf-8?B?dGd4cTdvWmI5bUt3bTNDdXdvL0NQbklaNUduaW9WbGhNWEgxd2doNjJBZnFN?=
 =?utf-8?B?bG5KK2FBVGw3eit0TzdCZEp2U1F1Q2xRYkhnYzNmRitjZjY3a09xMVJXSS83?=
 =?utf-8?B?d0NrR29ZcVFhRlVKNHRtTGF2L3g4TGxETUZTbVRzZWVBZW42WDRVV3VVVUtq?=
 =?utf-8?B?RmZoQVMzM01lVTJQOTd5T09NWktoaHdRMEV5NTZrWExqVHNSK1ZCVkdzTTc3?=
 =?utf-8?B?VkpkWGZsaU1qaFlqVzRCMTdYZXI3eWxWdXl2MXEwc2NUVUx6Tm5qdUNYcmEx?=
 =?utf-8?B?MlVUMjF2bkVlZW1QcmxyZXl4aHZQd0w0ci9TNmN2Z1ROTzB4YVZLTW0xeUtl?=
 =?utf-8?B?MWhXeXdNRjM5RXFvSHdrc2xqbDY5ZFlQSzhxQlhseVNKWXo1UWlEbzlJSFFz?=
 =?utf-8?B?UXl3YlE4TXV6azExeENHakhBYzJqSWxqQzVlZ1FIMVhpN1hqRGhsczJpK2lE?=
 =?utf-8?B?VkdRVTFDRVJPOXBEdlVHbFI4Zi9aUWppQXBJQmc0VlVpLzBzR3IxWTV5eUxL?=
 =?utf-8?B?N3F3UzBLYmswa2JUQm43MWVlaWhHQlNQQ2FjYWVMZExlVXlMeXF4Y3djbVpY?=
 =?utf-8?B?YjN1bG5EZWR2OG5jV1pZTkFjb1Nja1lKYXNJMFVjT0FsY0NSSHRCM0JzcG1N?=
 =?utf-8?B?ZC9YMmZJQzNJTHgzZ2lSNzV4N1lEU1d6K1BxK3IxMlVVWUpTb1ZWVnlNTmRX?=
 =?utf-8?B?OTNaL2RCQ1JFNnhvMnlnN2JjZEs4QWJHYXIvWVlIWURyQUh4NGdTNll5ZDFa?=
 =?utf-8?B?aGNLenMyU1U2Z1lXMk40NWxXSlUwK3gyM3BkbVdWZ3lVdVBHT20zaUJNaFQ3?=
 =?utf-8?B?RXRBbGFxQ0NFbytIZk1EQzZ1ZGprTm81aS9IdHFjYXdXNytLeEd2NWlKT2k1?=
 =?utf-8?B?Z1lNZVpEK1ExNFFnRFRVZk5PR0lyMGMrY2w0SlBGSGc4R3Y3WG1lSU9KdUkv?=
 =?utf-8?B?dExnMFRmWS9XTnM4dHBoZytEN3krNEdvaHJuSFJuYU9sVzRqeDlzbHp0YUFV?=
 =?utf-8?B?NEFHQW8zS0daN2FmQjFIUDdZN3BTaUFCNVQwKzh5TENWUjFwK2g2VkxUZ2F3?=
 =?utf-8?B?STZoZUZmcDBuaVhPWEJ2Y25ldzVncEQrQ0Q4RmdQNFlvaHhBSUNPcnVqZHVG?=
 =?utf-8?B?c0E1NHBSWWhVbllaVUY1K3MzYkF2L0xvZXlLUXhuWEtqYWNub3g4SmR3VWlq?=
 =?utf-8?B?MjVtcnF3ZWhCY3kremVnNzVUL3lmYjZWV2dpSXhPajBHOUFTenFBSmlaazAv?=
 =?utf-8?B?USt1RmV6bDFEOFlKTkpyYmpwK2VLM2VSZFJCOWtJb1lOcmIrV25JMHJhaHRj?=
 =?utf-8?B?UmZsR0RLWWpVcDREeElJMHFQWGZIRFlnSjl3VkFwV1lFZjhua25aUElWZkxv?=
 =?utf-8?B?K2ExeEhCNmtJV2R2MUpFdDdhaGljYUNCdUtiUGU0UnovazYrQVNpeFZRVjdO?=
 =?utf-8?B?b0pwbkpTcmRuL3o3bVMzTmVBTmFCSFhWZXE5VHN4Z2s1dURjTHJWLzMzcWZ5?=
 =?utf-8?B?T055NVVsQnZxV0NPTGNyVWE0dWtoWUpsTFhvMWNYVExxQUZWR3dFSExPRzVK?=
 =?utf-8?B?T1hMVDh3cklmQWJSaXNJNFFpQ3pzZnVlOHU2cGc4VDlUT1cyQm9FTTZnS2ZL?=
 =?utf-8?B?NHpXRUpqSklpQUpkTmdIbkFHMzJnNVA4SjBlUVlZby9tREtYRzR0SzN4UmR3?=
 =?utf-8?B?SUdRU0xyei9GWklPR2xvTjJKcVZEK1VRUzFTT2JkenZUUHdFMm9lUDk0SXZ2?=
 =?utf-8?B?VEZNS0JmMU5hZTZwVCtWMTJqdC9lUG93cUJvN3NuNkUxWWN5YnoySmNJUTZw?=
 =?utf-8?B?YW8vWm9CZDh3MWo3M05QYWdtVVdVTUQ4RDZuaEpkRElOQ3JJNGNCUFdSbTc0?=
 =?utf-8?B?TDluSWYxQXZEZlVIcHBBaXhCV1hXS09Xcm11ck5XRktEYkphTGswUjlaVExS?=
 =?utf-8?B?UWFzS0hPM3dtd3NqUnN5bERTK3FPdFYrSCtSV2lHcVZKY2pIR3pvTXlvZTFO?=
 =?utf-8?B?RGRCUGxqVW5NY3NNc0FMRFAxMnlVVmRLRDZiWDRKYzM4dHRtdjNnSUQ4RWdG?=
 =?utf-8?B?TVlzK3lOR2hTc1dFNVVOVlZGQ0d0QXN4cGk2TzR6OVU3OFlqMjA5Zz09?=
X-Exchange-RoutingPolicyChecked:
	U4Yx9BLwC/A1VmFrGkLlXPpja+F2nPTlUaDBOkiBnpVsfVpLN85gjkmBfyOnILi1JUnEzjO6iGK+rGiBMQpgN++JCFVaALiRI/jVNkipGv0OFiJrge/YINBZfxiwm5SgCj1hcrYWH3Ri0TVSsuw7udVKSGmud8vtcvZUcNQ0JFlx5L6e5k+H3oIBsQrjKecxcvQCCiUAxCLHktz1jyW5bIRJH/5N9L4CTaoqu/MU5bn4kG89TTkvySidNMPyI1XcUjJBUoe8xPzbTFDDBokbm1LJ91okVk8TG8nGi7ppk1rwYnyIzJtloeQjL4WpB2dxFbHgN2Uq6RimEIRRCA0uyA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YSQlh9vPokDZf/3lh2LVOwr9xUL5vWRaDIsQiq7MPoIZsan8M/GaI2/oTBiodiEReqQwP1JnAZgWIFiv+7Xaad3U4/uW9fjRGcNnP86dgSJPGl9oeG3j+dJeqFL8WYqVtBtaenu4rxnyUose7nbxFbEUfywJEnwUYyrHikSwe7HBlzDH0fQwLTx04KzWsDP1tkwORA8ylsdqS/3oF7Xfren00y7/ky0KLfpx9NIusrGnc4ZQdZ/DSSXS/QpaDZ4DoniIqryVIGVv8IMnyFvrb8CNqo8yRlxPOXHSi/ZrukE2F0igxHCbcbA+uCrcVVxg+LcyU1rtxQku+3QE/NMbKTxFdPrt+lv6pHsr6OuZta/UgMJeNHs5nQsWbCEB64XwuGMVB77QffUIIy8fbo109VlQ3P41qrMvg5auzHsQsD0Fn4+WZK5r8DO57yUvio61ZmJHRcaOvURqLSXqTqwX6RBj0K16r070PtMuvVlJAxgjpM149bDxvv1GnLs9+c0aeBod67mlFGEqgcwOOFK7j+DxLrnNAwVTWbA1oggtm6SLesYsVMHq6J4N9AsnTEhPgBHyLMulSJMwuBygyFT9PnVcKg2iZCBWGVaZmvRCsaXmgZlS3AYGCPYNmfsh3UqZ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12a11675-8a56-48e9-2cdd-08df4ec6724f
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9269.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:43:53.9247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d0Bu47DEXv8xUHqD3ey/fOt6TBOeFeDnn0L1pO2zULOGLPJud/mGav7RC2LTb4i7OO/B7hwCHVruqYA0tpDORw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR04MB6630

On 25/11/2026 09:33, Kanchan Joshi wrote:
> From: Anuj Gupta <anuj20.g@samsung.com>
> 
> Add a bitmap-based stream pool and anonymous fds for reserved streams.
> Helpers initialize and destroy a pool, reserve a stream as an fd, and
> resolve a stream fd back to its id.
> 
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Suggested-by: Darrick J. Wong <djwong@kernel.org>
> Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
> Signed-off-by: Kanchan Joshi <joshi.k@samsung.com>
> ---
>  fs/Makefile                   |   2 +-
>  fs/internal.h                 |   8 ++
>  fs/write_streams.c            | 142 ++++++++++++++++++++++++++++++++++
>  include/linux/write_streams.h |  29 +++++++
>  4 files changed, 180 insertions(+), 1 deletion(-)
>  create mode 100644 fs/write_streams.c
>  create mode 100644 include/linux/write_streams.h
> 
> diff --git a/fs/Makefile b/fs/Makefile
> index 16f1108b64e1..2a6d5f98cfc9 100644
> --- a/fs/Makefile
> +++ b/fs/Makefile
> @@ -23,7 +23,7 @@ obj-$(CONFIG_PROC_FS)		+= proc_namespace.o
>  obj-$(CONFIG_LEGACY_DIRECT_IO)	+= direct-io.o
>  obj-y				+= notify/
>  obj-$(CONFIG_EPOLL)		+= eventpoll.o
> -obj-y				+= anon_inodes.o
> +obj-y				+= anon_inodes.o write_streams.o
>  obj-$(CONFIG_SIGNALFD)		+= signalfd.o
>  obj-$(CONFIG_TIMERFD)		+= timerfd.o
>  obj-$(CONFIG_EVENTFD)		+= eventfd.o
> diff --git a/fs/internal.h b/fs/internal.h
> index 967c8556c17f..81c5a65a08e0 100644
> --- a/fs/internal.h
> +++ b/fs/internal.h
> @@ -368,3 +368,11 @@ void failfs_get_root(struct path *path);
>  void __init failfs_init(void);
>  bool failfs_mnt(const struct vfsmount *mnt);
>  int failfs_current_chdir(void);
> +
> +/*
> + * fs/write_streams.c
> + */
> +struct write_stream_pool;
> +int write_stream_alloc_fd(struct write_stream_pool *pool, struct file *file);
> +int write_stream_get_id(struct file *file,
> +			const struct write_stream_pool *pool);
> diff --git a/fs/write_streams.c b/fs/write_streams.c
> new file mode 100644
> index 000000000000..d277e12dc890
> --- /dev/null
> +++ b/fs/write_streams.c
> @@ -0,0 +1,142 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Generic write-stream fd management. */
> +#include <linux/anon_inodes.h>
> +#include <linux/bitmap.h>
> +#include <linux/err.h>
> +#include <linux/file.h>
> +#include <linux/fs.h>
> +#include <linux/mount.h>
> +#include <linux/slab.h>
> +#include <linux/write_streams.h>
> +
> +#include "internal.h"
> +
> +struct write_stream {
> +	struct write_stream_pool	*pool;
> +	struct vfsmount			*mnt;	/* pins the mount */
> +	u16				id;	/* 1-based slot number */
> +};
> +
> +static int write_stream_release(struct inode *inode, struct file *file)
> +{
> +	struct write_stream *ws = file->private_data;
> +
> +	/* ws->mnt keeps the pool alive until the mntput() below */
> +	spin_lock(&ws->pool->lock);
> +	__clear_bit(ws->id - 1, ws->pool->streams_in_use);
> +	spin_unlock(&ws->pool->lock);
> +	mntput(ws->mnt);
> +	kfree(ws);
> +	return 0;
> +}
> +
> +static const struct file_operations write_stream_fops = {
> +	.release	= write_stream_release,
> +	.llseek		= noop_llseek,
> +};
> +
> +/**
> + * write_stream_pool_init - size a write stream pool
> + * @pool: pool to initialise
> + * @nr: number of slots, may be zero, at most U16_MAX
> + *
> + * Return: 0, -EINVAL if @nr is too large, or -ENOMEM if the bitmap cannot be
> + * allocated.
> + */
> +int write_stream_pool_init(struct write_stream_pool *pool, unsigned int nr)
> +{
> +	spin_lock_init(&pool->lock);
> +	pool->streams_in_use = NULL;
> +	pool->nr_streams = 0;
> +
> +	if (nr > U16_MAX)
> +		return -EINVAL;
> +	if (!nr)
> +		return 0;
> +
> +	pool->streams_in_use = bitmap_zalloc(nr, GFP_KERNEL);
> +	if (!pool->streams_in_use)
> +		return -ENOMEM;
> +	pool->nr_streams = nr;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(write_stream_pool_init);
> +
> +/**
> + * write_stream_pool_destroy - free a write stream pool
> + * @pool: pool to release
> + */
> +void write_stream_pool_destroy(struct write_stream_pool *pool)
> +{
> +	bitmap_free(pool->streams_in_use);
> +	pool->streams_in_use = NULL;
> +	pool->nr_streams = 0;
> +}
> +EXPORT_SYMBOL_GPL(write_stream_pool_destroy);
> +
> +/**
> + * write_stream_alloc_fd - reserve a slot and return an fd naming it
> + * @pool: pool to reserve from; must live as long as the mount of @file
> + * @file: file whose mount is pinned for the life of the stream
> + *
> + * Return: an O_RDONLY | O_CLOEXEC fd, -EOPNOTSUPP if the pool has no slots,
> + * or -EBUSY if they are all taken.
> + */
> +int write_stream_alloc_fd(struct write_stream_pool *pool, struct file *file)

Only users in this file, so this should be static.
> +{
> +	struct write_stream *ws;
> +	unsigned int slot;
> +	int fd;
> +
> +	if (!pool->nr_streams)
> +		return -EOPNOTSUPP;
> +
> +	ws = kzalloc_obj(*ws, GFP_KERNEL);
> +	if (!ws)
> +		return -ENOMEM;
> +
> +	spin_lock(&pool->lock);
> +	slot = find_first_zero_bit(pool->streams_in_use, pool->nr_streams);
> +	if (slot >= pool->nr_streams) {
> +		spin_unlock(&pool->lock);
> +		kfree(ws);
> +		return -EBUSY;
> +	}
> +	__set_bit(slot, pool->streams_in_use);
> +	spin_unlock(&pool->lock);
> +
> +	ws->pool = pool;
> +	ws->mnt = mntget(file->f_path.mnt);
> +	ws->id = slot + 1;
> +
> +	fd = anon_inode_getfd("[write_stream]", &write_stream_fops, ws,
> +			      O_RDONLY | O_CLOEXEC);
> +	if (fd < 0) {
> +		spin_lock(&pool->lock);
> +		__clear_bit(slot, pool->streams_in_use);
> +		spin_unlock(&pool->lock);
> +		mntput(ws->mnt);
> +		kfree(ws);
> +	}
> +	return fd;
> +}
> +
> +/**
> + * write_stream_get_id - the id a stream file names
> + * @file: candidate stream file
> + * @pool: pool the stream must belong to, or NULL to accept any
> + *
> + * Return: the 1-based id, or -EINVAL if @file is not a stream file, or is
> + * a stream of a different pool.
> + */
> +int write_stream_get_id(struct file *file, const struct write_stream_pool *pool)

Same here, should be static. And *pool == NULL is not used anywhere

> +{
> +	struct write_stream *ws;
> +
> +	if (file->f_op != &write_stream_fops)
> +		return -EINVAL;
> +	ws = file->private_data;
> +	if (pool && ws->pool != pool)
> +		return -EINVAL;
> +	return ws->id;
> +}
> diff --git a/include/linux/write_streams.h b/include/linux/write_streams.h
> new file mode 100644
> index 000000000000..b7f097164f2f
> --- /dev/null
> +++ b/include/linux/write_streams.h
> @@ -0,0 +1,29 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _LINUX_WRITE_STREAMS_H
> +#define _LINUX_WRITE_STREAMS_H
> +
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +struct file;
> +
> +/*
> + * Write stream slot pool, embedded in whatever filesystem object scopes
> + * an id space.
> + */
> +struct write_stream_pool {
> +	unsigned int		nr_streams;
> +	unsigned long		*streams_in_use;
> +	spinlock_t		lock;
> +};
> +
> +static inline unsigned int
> +write_stream_pool_count(const struct write_stream_pool *pool)
> +{
> +	return pool->nr_streams;
> +}
> +
> +int  write_stream_pool_init(struct write_stream_pool *pool, unsigned int nr);
> +void write_stream_pool_destroy(struct write_stream_pool *pool);
> +
> +#endif /* _LINUX_WRITE_STREAMS_H */

