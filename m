Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031993;
	b=C6LAQN9nKxv0w+sEiN4oTylV8ah4JMXmtpkU7Q1kxIVFfNA8h8gzht2sXascfwezwY9l
	 oGYHFp79M/gA1HeWvzOOFnSx5oc4d9KdwGhmL8Wtr6f4OsRzZdniMV4hnUeEHf8YShhD7
	 nJ2pnKdMV+hB1APuSjg9u84K+4UN2MpLsJ1jwMZp00QdkySf7iPXYhXLhGVeXqz787nQ3
	 FBUXJCFmz6n16NSCrY5+VarGAcy3Hx5WE+UvwrpXkWDYbGgzPcaXnSSUvg2NLinHgUNEF
	 8XqWCldyBxAq5NNfhiz3GUxu3TO/UfGKOrR3G5M6/UVH5iRBWbrGn1cN9420wP1PM3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031993;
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
	bh=4XNJym5HcwC6KvoY5rhvGZC9YxZ/wkoWmf6JHDEvDAc=;
	b=NNPbXH5rn3W/PnHLQbHDUrGaFmH7N6eCVp94KyWmj+eYCHFe7tjPa8K0oLZRULJEMQnV
	 yZMMp5ehNE5DdDkRwGvA9IHaeuSp81XjFM57ZZXYv3XU5BMylnOJNOKqcs3B/89j42gMV
	 6BmodQnYFJqucuP/rVKsF+/qcMZsCPloowQyQAlUOKLGu7bGOFD82QUJ8fcu9pM7abIcv
	 8TxY+zB6mtcxOur9GzgzyS6wn8krg39B//P2KcuQp8tv+zxj2RGvps7TYpk+lAiDTR5H6
	 PtXFVtoxtWSq+2WSkfeol4LExuFEy65s4mYTwQKgLDcTeak3lKq9wDUGdnAEb1a6VnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QPlhv+dc;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=kEhAdQ2o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CF8606A31C;
	Mon, 30 Nov 2026 09:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CF8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QPlhv+dc;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=kEhAdQ2o
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796031992; x=1827567992;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qS6WVKBOukpoNI8QPIliGxxqy4QC69MbVzJXRqP1LvI=;
  b=QPlhv+dctFKT5lBaCsQjVqbOZ5RpzXAXhLH8xJWTOsScAVTQyQmHJrX7
   NyFdcVZQU3UFNeacWvh4pPeR+Nysx18N78prEb8Ypt2ku7bfksIHNw8ER
   lxstwRQl20M/Cxor0t8ZFeUF92ZgolQ15ALeq+Br2hy62mfHSQ9PZlT5J
   p47BB1ksy1tpgMA/mNRi0RZl0vJMRiuFHL4nMMoxTE9lRdZbnuUMK6Six
   twFNfmRdkRRXNhib59ZfrS3ER0jj7vfNgFrsrern1gueqUo6SSCnq+GTk
   zf7HtP19Y+NYdQQeRmz//8LxoNXpImsbQt5iELMQoKoC/DUptKG+nvktJ
   w==;
X-CSE-ConnectionGUID: TFP3DLrKSAqs2plJKZng8g==
X-CSE-MsgGUID: wkMJRXNSRVOFEi3tjjVkbQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="161111808"
Received: from mail-northcentralusazon11013058.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.58])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 17:46:31 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EHKni9u8gpC4bIu8UdahxZgDG+0yZ9hatS346cs17kFp/42lOAp/rUppJUktIUwPMauMdPFDMySSMYshyMEl2XHCrNQ7cY16LrpMC5cNrgGmdEnxPZodVwIxEGnmzGJJMrPMU7mR1/XekOKeRiv5hSjXgCPbxOE3nqvxRh9VdHL3P6mcJ8P3yurvbzcmmbpz/UR4wAPeL7DXQZKYrSGplt26fGoCQVeZDD9U5R05TynesvffbTxZUTV6yBJ7fT+NFr0DneW7y4lyb7dQdHnopZt5mm3Q+tG8JAHZDB5effPK0OtcjcMoSH+coCGUGu44/0ODbVvshY1HvWbPYmulKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4XNJym5HcwC6KvoY5rhvGZC9YxZ/wkoWmf6JHDEvDAc=;
 b=dXKngOkjL1iuaD8IyqbLrJy3IBAqctTYcrw++Pqsym/R9/4Ig6yxpe0juTrkjB+hBbDHETF+2mLU3h5Kha2dJNvOTa4nynPV26QT3H42QyylW9QFbWkOmsYTJmJ8N0xfWzSzFnXv2VL3dp4xw7+jHV1EYMMqVBjl1q6ccvsmH/UAQzqbCRw/6nQpH0i+iCtDdg7cAtM8Gde7NLwDQtemWB1XU1J1f8yFvx1ZlRrb9IaQgKZSzx7BELruixYR8pBoP+RKJ3SQ5uiTGEaBzdbcbnzVKqNuPrxPbHua63KYUu9rNkYkmQbY44QXCrLq92SadOFwmfBofPV+YjXMdc89IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4XNJym5HcwC6KvoY5rhvGZC9YxZ/wkoWmf6JHDEvDAc=;
 b=kEhAdQ2oBFsjQAmMgPzR6VZhf4moCMmP8RXX0b9BQLjCiNqF9Y4JT2y6cWtYskNG8DbNcgZPIqZr14jrsAHY7oyDC+EASn5DEdKeKJb6SxoeRaHoRST0fvufGO2dFVdAVSrvyt97/DSUE20lN/QQfL3wooOQ2nG3O++yYhJkNB8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by CH2PR04MB6630.namprd04.prod.outlook.com (2603:10b6:610:94::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Mon, 30 Nov
 2026 09:46:29 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:46:29 +0000
Message-ID: <ed24ec41-f73b-4903-a8ed-f6c7605c1d41@wdc.com>
Date: Mon, 30 Nov 2026 10:46:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 5/9] xfs: implement software write-stream management
To: Kanchan Joshi <joshi.k@samsung.com>, brauner@kernel.org, hch@lst.de,
 djwong@kernel.org, dgc@kernel.org, cem@kernel.org, jack@suse.cz
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 anuj20.g@samsung.com, gost.dev@samsung.com
References: <20261125083313.106334-1-joshi.k@samsung.com>
 <CGME20261125083541epcas5p36a4382ecbdb376bd2bc505967de8bf0c@epcas5p3.samsung.com>
 <20261125083313.106334-6-joshi.k@samsung.com>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261125083313.106334-6-joshi.k@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::14) To SA6PR04MB9269.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6520181a-53a8-4a80-010b-08df4ec6cf20
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|19092799006|11063799006|10067099003|4143699003|261022105027099003|56012099006|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	cDuboIcI5QCEAIk1c5L/MDUtH2ivhZOxXpdfFlcP5BYW6cb/r/ZrmH2BDUY8Brq283+TSjlEmuTH/E02pAyea+BQRc4u/+XrYwZTFRLwTFRxwqq3r0R0YzTAIj9c40u5Vn1twIt/8pJsokG/+43oeXg5C736dCgsfp9xRIlbC+0Q40PKRkI55/zd4JupwpeFiCsKuYtmJUnH0hfB8+8E6285bQ4ULrciHbnwIOWMHhc8fdbPnWUlroQlzeh98oPe0+zUMJU8C1LhsMpRisYxKpQXnIpL0BECtG3gU+1+xuSsB6o7fvaeNNijBnlQN6cB0VcnB1zhDHMZovC1vMS+WCLTztgyjWJTiZlCXm+du0LG5/mFP0KXO5NLOPSUGCN+CYtYRhe0sbIXGw4mGytZv+AQ3Y5D9Xl2yEHLC5iSVsAqUkaovht+xBVxvQW9Uf3BwSDI5f8SKDwQCDzBEQvEB2onYnq9CyyohMFnq1/uK6DiL3DHBhGQgMpEl5SwLUnXUFdPtS/Nhi5qvFo2TG7XO/O7fR5XhQR8+do9sUYa0o+vBk7ALSLeI7DlpbKz46t7ZDG95N2nRQVA5UBV1suh+dpRrbWDRZiOI7QesrHjRI8DHvS38P5m2IuYT2/AyUKt5L27Xs13iP5r0SM2rZU3zFC3bP2v2+gvkToy2cIOqJE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(19092799006)(11063799006)(10067099003)(4143699003)(261022105027099003)(56012099006)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1VBb2R2Q3NoWEliUHlMNGk5cis1YlFDVEpIRmRsdVFTRGlpL0hHNTduTm5l?=
 =?utf-8?B?Ly80bitlY3NVOTZQeE9HM21jL3JaRXFtRUllUnNLQmo4WVN2eG93bldsUUZp?=
 =?utf-8?B?QzI5NTBUL2JlMFhueE1yc0luUkYvOWFxUXRieTJSK1J0ampPNHpUQWQrQ09q?=
 =?utf-8?B?L0dsRjdiU053ZDMwbnF1NzVGc0wwWWd1aWNjRmxNRVRmVWNmS05pQzRzN3Jt?=
 =?utf-8?B?L1lHUmg5endONHc0a0RPTUlzUndVTVdMVjczMXAxbG9NeE9YRTZaQnBpclRU?=
 =?utf-8?B?UUYxbGVPRllHSXVaWU8rUC9mc1k1UVBSK01EMk94NjY4dTZmSFFqaXNnTmxh?=
 =?utf-8?B?anZYQmUrMndqaU5BYnk0K1lWQUx4VjdKYy9WckdYcG1OK1FUaEhwOHJGL3lw?=
 =?utf-8?B?VkF5RkpEWTFZYjgrVW0xd1M2THhqencwSkJ6YXIvbHNBQkYvdklUZE5jNkNq?=
 =?utf-8?B?QnBUZEc0eHN3bE5ueDVGYjJlcjZJUnNzVm5oeExWUzREekhjNUxtU1pIZTdP?=
 =?utf-8?B?Z0FCMjBHTjVkekk4bnp1Z0tBMWVlYmtiVnV4aTlWNWdnRDJkbVphOGh1N2w0?=
 =?utf-8?B?R3BiY0NXcUVkdE1oUUIzZ3hZUmE4NGNtSXhOZ1ZwUVdDdjhEdmIwdnI2SlA1?=
 =?utf-8?B?b1RGRGp2SmhOaldpNm5wYXE0cDJTNHZyS1JBNHUwR1NxcWZqSG5SSkM2ZC9X?=
 =?utf-8?B?QnVpYUVPaHFZYVBVNGZ2U205aHhUU3hYb096T2VaM05sTzdjcWp2RkcxRFNE?=
 =?utf-8?B?eThTd29rcm5Xa2svVHExVGhYNkdIZzdqZG9VM1ZmM0NzZ1Blb2M2OWNzOSt5?=
 =?utf-8?B?alNSUmVsZ05IOUlZcWJVWUtFSzNiK3JLZ2YxOWVKUmRxeG5aRVdqdjZwRC9F?=
 =?utf-8?B?TUdrUnQ1ajR1UXhwdE1GeFE4NWVMd3F0cEY0WUgvQlFOZURaY1hGU2RqYnBv?=
 =?utf-8?B?ZDJWeDVCeFNnQnlyTGQwaWsxR2tCL2Jsdnd0eEdMYXNKeVd1ZnY0eVB3bnRY?=
 =?utf-8?B?YzQxZTBrU2thYVcwbnd6Z25nTW5SaUtrVXBodkIzMnAwbHo3a3dERHFHYzB5?=
 =?utf-8?B?VW0zZ0NVdHZwWEdaYmZJY05LdXB6L1Jady9xOXZ4M2IzRk9PSWhDQTZPSTFS?=
 =?utf-8?B?YUROVGxVRzIzTklZSWJRc0FQNHVUUW9QeG5oTEtZTWFscXVDQVpBS3h1RkRF?=
 =?utf-8?B?dmxvWWlGVDJWaU85Z1FqQW1Kcis1RmhhK0FYYmdSVEFFMnRTY2VBVitlMUIw?=
 =?utf-8?B?c01QcUhIaTJaTzdrZkxJS3pQdzN0Q2d1eFltanlRNFZZS2NwWmtEQVBnd09S?=
 =?utf-8?B?V1M0cGtxaFNHUUNUTVVIZHYrMHpMNXdycm9oNDRNWEE3L0M1YVJFQ1hKVDdT?=
 =?utf-8?B?WHVoazNFZWFUeURmNXNQenl5YlZpSEFsME1lSHo0RGZUbk82VUxMeHo1NzFS?=
 =?utf-8?B?UW9pREdTdVZzVzR0dEZSZDNob3RlYVRPTUdsZ2xHaW93TXJRSUFBbEYvQlRh?=
 =?utf-8?B?ZmhMZnM0TWF3dWZ3b3BFK3FrY1lLY2ZXdWVRcjcyZnB2ang5MnNGOFJ2MERv?=
 =?utf-8?B?Q21hOGJ4MHBLbXNrUjE4K3o4eHU0WVFmL09ieUpFQWs0YUtTM2pGY0pILyty?=
 =?utf-8?B?UDF5Ulo3ZVl5Z1pONE5hTzBqZzNmU1FOVkh0V2pnRmRXbkV3Y0t5aHlma0VH?=
 =?utf-8?B?aFNGK3BmTXNuT2J5U2hHaUhjdk9ReVFMY1ZnZHRrbjAxMWRpOUtWcmM0WXFX?=
 =?utf-8?B?YXl1c1FGeEhpNVorOUIxOEQ5S1Y1NVI2T1VqcHhLbmNrN1RrWUVveFJhbTk4?=
 =?utf-8?B?RjZMMkVvR2trNGN0cjZhVng2UmJOd3FWbTdSUHZ1YWJ4b3BWSWhjZ2RxalEz?=
 =?utf-8?B?bmNDQXlKeHpXeG9XdkZCODdXZ0NCTldLVS8wRVpJNU1jZ2dxbjZrc1lGWmd5?=
 =?utf-8?B?T2hDanJJOTY4QXc1RXFqZ0FDbU1kSXNLSkJRQWpHVTF4c2dHL3ZKQy8zVGN5?=
 =?utf-8?B?clpPeG1TdWpzdFhwL1BZeVYwRVZUa0ZxSHlic1hkdStxTXlrdEw3akpOa0NE?=
 =?utf-8?B?ZGh6VkkrbVdYTDlvcGlLWmd5Rm9Cdnd0RjY4MCszNkZnMUt2SWEyb21yaDEx?=
 =?utf-8?B?SU9tU2xQZGhrN2w5VGJoV29KWFk2YnRQcWpVVXlYYXhCeWRTcWR1eFZEOUZL?=
 =?utf-8?B?SktRRExJdFdULy95WnBMTHBnT0h0RERxbllxSldMcFRCazVVR0hmU3ZzNGFi?=
 =?utf-8?B?WnFuQ2VHTFlYaUlidTNremVFaE5iZGFRbU1qWDdONGpDTnZmaUp6dzhaM0x3?=
 =?utf-8?B?ZlZ2ZTRqM0s0SmhrdGFDZmFtcXlORjZONWhDUkpmZFh3cUlhSjl3Zz09?=
X-Exchange-RoutingPolicyChecked:
	oR7ONE58YMAuiVZ1cNXaJtXdeWtIQ2OjB8oMIyBwT2U2EKHLkFIL22OXkfhI06J8VrDjZpe4PExXkyt8zl4FUcfVGxMqep837sfq+NXHGSt6uD+HPNRTAM7hkJ1GvwUfJMLYUisCC65/RsQ8pg2AHmr14Q6l4Vn78jh6RW0/sSXzpr6ywhwr0qj3BB6NXtJ58raqutRW0lWSQG5NsBWnd+dkbtXY1zs2OYpPQ2mJb9r2DysJzKEwX0fKHAoqdmTSZjoqD486RN1m8N1UQAywb9Riwk/Gn9wVeI3fHwYEoRFnK1yenG/BEXQunpcn6zgGxg1qAftrjfogXmYIG+Or3A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	WuybrchQ6x4P2xL4etIGnyh9e8ufXB35C+IAki2i4Thx1JKImxf42IsOYPAZWQGONmAxDJm0cOkj5Hh2nUz4Q9AwCZN3xpB2mG528Pcjl2hLpov937ByTigv0wLii7H50Y4OEKPoR2/NkBKm14ymNHLjS8RsJwo5Er6xgi4qrODcmrcANsSl1ef2ngcidMmKw0+hTk5cLmatLqfk7wfJPGKl1YKCNHMzpsg8hgXEsQMxCamdN4WVnQJc68jWCLP3sMyzdoUsRjRx1CDU2ffl13pM3QngSd3eAWuSmGJTTeYLGmGr+veJetH0sTM+A+5nBZy4VF45+AunzlNVH9eiQA/FyTfYx6sG1MRONEShmBKhmldMa+duJKr/jZIJIzFX5SGNp/s0yjUEl2k5TrfItmLnFmXcJng0Rj+DYGXYCivKb7zJVC9nMq5YMhAp/wf86JDur0QiaqELncCEX3L22Cc3kAd3jcZwsO0TyroCQ0g/nJ7UEN4118hxCkHZ91S7cBk31Z0Y//xh9khClHfEeB4kbOoQpHFLL+YJZySJfvQq0FCh/9WPrXGCk+Yjehej/UQFLgzL4ksSp1HE/7ghLnrB8RaAYOvoV56Nzl80GaDgvrLHh/jJUnOk3GQBlTXa
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6520181a-53a8-4a80-010b-08df4ec6cf20
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9269.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:46:29.7119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +NaqY9VPSSky0Lnh4uCizonwtHRH9ftjIfrEfhiNRxv9fQ2S5IZ6trTvMC7eEfXFlZgqpSGahoM4mDBUSRpXMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR04MB6630

On 25/11/2026 09:33, Kanchan Joshi wrote:
> From: Anuj Gupta <anuj20.g@samsung.com>
> 
> Give xfs write streams on any block device: keep a stream pool in the
> data device buftarg, sized from the AG count, and pass the
> FS_IOC_WRITE_STREAM_* ioctls to write_stream_ioctl() with a callback
> that returns this pool.
> 
> Write streams and filestreams are mutually exclusive: filestream inodes
> get no pool, and setattr refuses to turn on filestream placement, or to
> change the realtime flag, while a stream is attached. Realtime inodes
> get no pool for now.
> 
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Suggested-by: Darrick J. Wong <djwong@kernel.org>
> Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
> Signed-off-by: Kanchan Joshi <joshi.k@samsung.com>
> ---
>  fs/xfs/xfs_buf.c   | 31 +++++++++++++++++++++++++++++++
>  fs/xfs/xfs_buf.h   |  6 ++++++
>  fs/xfs/xfs_ioctl.c | 26 ++++++++++++++++++++++++++
>  fs/xfs/xfs_super.c |  5 +++++
>  4 files changed, 68 insertions(+)
> 
> diff --git a/fs/xfs/xfs_buf.c b/fs/xfs/xfs_buf.c
> index 6c93b4f5629c..d8ce03a9f49c 100644
> --- a/fs/xfs/xfs_buf.c
> +++ b/fs/xfs/xfs_buf.c
> @@ -1648,6 +1648,7 @@ void
>  xfs_free_buftarg(
>  	struct xfs_buftarg	*btp)
>  {
> +	write_stream_pool_destroy(&btp->bt_stream_pool);
>  	xfs_destroy_buftarg(btp);
>  	fs_put_dax(btp->bt_daxdev, btp->bt_mount);
>  	/* the main block device is closed by kill_block_super */
> @@ -1685,6 +1686,36 @@ xfs_configure_buftarg_atomic_writes(
>  	btp->bt_awu_max = max_bytes;
>  }
>  
> +/* the block layer can tag I/O with at most U8_MAX write streams */
> +#define XFS_MAX_WRITE_STREAMS		U8_MAX
> +
> +/* Heuristic to derive software write stream count from a group topology */

Could you explain the rationale behind this heuristic? 
> +static unsigned int
> +xfs_sw_write_stream_count(
> +	unsigned int		nr_groups)
> +{
> +	unsigned int		group_set_size;
> +
> +	if (nr_groups >= 16)
> +		group_set_size = 4;
> +	else if (nr_groups >= 8)
> +		group_set_size = 2;
> +	else
> +		group_set_size = 1;
> +	return min(nr_groups / group_set_size, XFS_MAX_WRITE_STREAMS);
> +}
> +
> +int
> +xfs_buftarg_init_streams(
> +	struct xfs_buftarg	*btp,
> +	unsigned int		nr_groups)
> +{
> +	unsigned int		nr_streams;
> +
> +	nr_streams = xfs_sw_write_stream_count(nr_groups);
> +	return write_stream_pool_init(&btp->bt_stream_pool, nr_streams);
> +}
> +
>  /* Configure a buffer target that abstracts a block device. */
>  int
>  xfs_configure_buftarg(
> diff --git a/fs/xfs/xfs_buf.h b/fs/xfs/xfs_buf.h
> index a4729253b56f..b5292e5731e3 100644
> --- a/fs/xfs/xfs_buf.h
> +++ b/fs/xfs/xfs_buf.h
> @@ -15,6 +15,7 @@
>  #include <linux/uio.h>
>  #include <linux/list_lru.h>
>  #include <linux/lockref.h>
> +#include <linux/write_streams.h>
>  
>  extern struct kmem_cache *xfs_buf_cache;
>  
> @@ -102,6 +103,9 @@ struct xfs_buftarg {
>  	unsigned int		bt_awu_min;
>  	unsigned int		bt_awu_max;
>  
> +	/* slot pool for stream fds on this device */
> +	struct write_stream_pool bt_stream_pool;
> +
>  	struct rhashtable	bt_hash;
>  };
>  
> @@ -360,6 +364,8 @@ extern void xfs_buftarg_wait(struct xfs_buftarg *);
>  extern void xfs_buftarg_drain(struct xfs_buftarg *);
>  int xfs_configure_buftarg(struct xfs_buftarg *btp, unsigned int sectorsize,
>  		xfs_fsblock_t nr_blocks);
> +int xfs_buftarg_init_streams(struct xfs_buftarg *btp,
> +		unsigned int nr_groups);
>  
>  #define xfs_readonly_buftarg(buftarg)	bdev_read_only((buftarg)->bt_bdev)
>  
> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index f81b6e52ac40..48195143b812 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -46,6 +46,7 @@
>  #include "xfs_verify_media.h"
>  #include "xfs_zone_priv.h"
>  #include "xfs_zone_alloc.h"
> +#include "xfs_filestream.h"
>  
>  #include <linux/mount.h>
>  #include <linux/fileattr.h>
> @@ -557,6 +558,11 @@ xfs_ioctl_setattr_xflags(
>  	bool			rtflag = (fa->fsx_xflags & FS_XFLAG_REALTIME);
>  	uint64_t		i_flags2;
>  
> +	/* refuse a filestream/realtime flag change while a stream is attached */
> +	if (READ_ONCE(VFS_I(ip)->i_write_stream) &&
> +	    ((fa->fsx_xflags & FS_XFLAG_FILESTREAM) || rtflag))
> +		return -EINVAL;
> +
>  	if (rtflag != XFS_IS_REALTIME_INODE(ip)) {
>  		/* Can't change realtime flag if any extents are allocated. */
>  		if (xfs_inode_has_filedata(ip))
> @@ -1436,6 +1442,21 @@ xfs_ioc_free_eofblocks(
>  	return xfs_blockgc_free_space(mp, &icw);
>  }
>  
> +/* Pool for the data of @inode, or NULL if it cannot use write streams. */
> +static struct write_stream_pool *
> +xfs_write_stream_pool(
> +	struct inode		*inode)
> +{
> +	struct xfs_inode	*ip = XFS_I(inode);
> +	struct write_stream_pool *pool = NULL;
> +
> +	xfs_ilock(ip, XFS_ILOCK_SHARED);
> +	if (!xfs_inode_is_filestream(ip) && !XFS_IS_REALTIME_INODE(ip))
> +		pool = &ip->i_mount->m_ddev_targp->bt_stream_pool;
> +	xfs_iunlock(ip, XFS_ILOCK_SHARED);
> +	return pool;
> +}
> +
>  /*
>   * These long-unused ioctls were removed from the official ioctl API in 5.17,
>   * but retain these definitions so that we can log warnings about them.
> @@ -1575,6 +1596,11 @@ xfs_file_ioctl(
>  	case XFS_IOC_VERIFY_MEDIA:
>  		return xfs_ioc_verify_media(filp, arg);
>  
> +	case FS_IOC_WRITE_STREAM_GET_MAX:
> +	case FS_IOC_WRITE_STREAM_ALLOC:
> +	case FS_IOC_WRITE_STREAM_SET:
> +		return write_stream_ioctl(filp, cmd, arg, xfs_write_stream_pool);
> +
>  	default:
>  		return -ENOTTY;
>  	}
> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index 5a06132aa384..a541e97b580f 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c
> @@ -608,6 +608,11 @@ xfs_setup_devices(
>  	if (error)
>  		return error;
>  
> +	error = xfs_buftarg_init_streams(mp->m_ddev_targp,
> +			mp->m_sb.sb_agcount);
> +	if (error)
> +		return error;
> +
>  	if (mp->m_logdev_targp && mp->m_logdev_targp != mp->m_ddev_targp) {
>  		unsigned int	log_sector_size = BBSIZE;
>  

