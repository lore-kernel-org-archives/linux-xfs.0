Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236546;
	b=tWXq/Taq0pY04KfNqsgDqgMsZWMR9JSnH4fLXVS+7FXxpAf24O7f507LgZfmrAUHO1c3
	 QymGyjOhKElwO7Nw2ye6Dg+hZSkMPZnR9c+FDK+WAVZal8n1s6v97IMTBHQs4qG/7Gpzh
	 f1hIxDS1PfI8FPiJIzRCujk8udutzSwWv+iHfctQJVoI/03fmjiMq6OyOm6+W7BVt3i0P
	 w7T3Uq4RoPN9cX3EuAAvFyHhoCR1PlTA+HhwY53JqLPNAFN9gN0HcJCh/GBGreWlsdqH9
	 CHSXNL7+L/X/aUg2FEVf/ZhGfpsX085GCskhL94ovjIdfDUo5l2tqDuYB302mOdBw8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236546;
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
	bh=98TxzxtYyVusC2+qBAIiWMgH9upbYvtXSaGapsFVdXQ=;
	b=vQCcLDWqruVc0WReT244s5GXVh2qjTCWe6fKBXaqjazZSFTL4khoTxtMD4qPMiFyYKfb
	 e9x1P9wgToKnoZEWlA4iUXt6FKgnw659KrEmkNL8VhhA3UNyTw2sSEHXFcYcIJkACByuj
	 cC6b4S0GQT2gHojdrseROEIN9qlj2NHH+S2qE2AWfeYW8fc9tlbcpCtGu55tLou7PDWVo
	 gSp6V2uTccpUczF4S3Ivcv0wFIRHWC8iv8qVmjhGrJYKm9HtET7dJboOhPrIdLX32iWKO
	 zcyNS7RtCqjkz7sAQlVcF4/VYm6XgpWxrroTxP4xsAW4pP/noCJ/fDhDqxXv7qi4r1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="dVQ/zfs/";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="ar/IuIM8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768AD606A334
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 08:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768AD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dVQ/zfs/;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ar/IuIM8
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797236545; x=1828772545;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=feUf32TN+dViiGcovTfVQPn9wcaoW2Qcqsa6yFIhGYs=;
  b=dVQ/zfs/0QXyX4jj2eCzlQ921tAix+IvAFAB+syqxqKL/NSXed94XkqI
   xb2Fh4XT1NyvX5oApB+tizVcjwNp2vgwfxZyVPOruiJ3Qc1JNhkagSuGE
   38AB72DkMrmiE7R6ERXM6kJ89goFg4F8CnEhKDBeBZMkzhgItl9WCPHnN
   BXB5tsF4OuUbivOe0xPhWVhdzU/wdG1TA5xehFCcbQ6tq1fpb0ZyCi3nq
   1UJXFVnZugw8Xp1UPBwb0ox8MXRQZIAs67N47iDUzgCpjOlPfOQ4FAoBI
   vBs43LG7rId8b4FrrN+TV99b3Ul+JjAm0O8L/9yWT3augil+EkC9FeWjS
   A==;
X-CSE-ConnectionGUID: vDfSMx9dTqGbW5siBYjyFQ==
X-CSE-MsgGUID: 8OR4BgnlT1Cno4qLMjS2qw==
X-IronPort-AV: E=Sophos;i="6.29,98,1794844800"; 
   d="scan'208";a="159024201"
Received: from mail-eastusazon11011029.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.29])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 16:22:18 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=druo8L5zd/o/zXJSNVwytzClrupH+8yXHzfyvtBA45otcI+flh3rhvWN5i5rhXH/ZZLYwTOj0GsyLr6A80dBB+URgUIVmcZ12WPpwMjN9QPvi1nKQULqFuq6GueaYhhWhXl/5LdEivmwH2Xim45rtjh5Gm3G0b3cIP3iW9Zuwv4anutbDFqciQN8Idppyf+cBNlOHSG2L2UbkbuoDaNJM1U5lu6G9ccNspw/hXdJrULF38rkBILAgsupGW6a0N+sLmSstruJmuVJkI78F+yn+prz8P1AKQAINlCnNcILBHvhe80Z3Lx379u9OYErVEkU3SgFxKHO9WsNuH+ilh92QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=98TxzxtYyVusC2+qBAIiWMgH9upbYvtXSaGapsFVdXQ=;
 b=iYpdzBdYIEZpkIliHCTOsMzZa9uZA5HTPTUtejF9Yd81PiQj5WTM+u+X+c2ZXKL7i9e2PF3k1l0GhiVTi5YnihUJEtGUK8gIn2XT86fsI+0OHc8s3SxPAPUU7VbX3h9OMQWqcaOkFef/5V86ySTeczs/iwtpg4rvQsO91nTBmZh/P/wvhwYUjnQxvDvA7iaxXp3XaGc5YwB/dYjg9QkTwePtn6DL2Y/97qkEzkPDeHfHJieKeYGzWhGr3Xzy5zuPBUMwgXHgvPUz70hbGIn8yUzQNVjedXeXiPyE0bSwdzqTkM7hCNBkf9vQErovc6otvoZq4KewpC/B/h77QR7KOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=98TxzxtYyVusC2+qBAIiWMgH9upbYvtXSaGapsFVdXQ=;
 b=ar/IuIM8PvUHUNuvlbf1MI/PHu9qI/tcjiVTvd3NtDEtzQcy+YVu5oYhyeFiDdUrncBPL5X2UvPN/MjoHgsqRiTlGVYB1lHuwSa4KIDZRIOnmxXA8FuDEUuPcP5o6qbeA5UpBmUzQoQ4i4qsXOSalQjvFozT4hsDb0EWCKC7/mI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by DS2PR04MB994505.namprd04.prod.outlook.com (2603:10b6:8:4ae::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:22:15 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:22:15 +0000
Message-ID: <3eca8a73-12ce-49d9-8a10-58cfd76c4441@wdc.com>
Date: Mon, 14 Dec 2026 17:22:09 +0900
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] xfs: add a tracepoint to track records in a zoned
 GC victim
To: cem@kernel.org
Cc: hch@lst.de, dlemoal@kernel.org, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-2-cem@kernel.org>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261211132703.430929-2-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GV2PEPF000480FC.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::42c) To LV3PR04MB9259.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b22c861a-ba89-4d55-95a9-08df59bb5bce
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261021121427099003|261021135927099003|261022075727099003|261026140227099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p69uy11cb7x5ssIjrBqRXlk+us+ayJrMagrw5mue5IBtEXTW4bolHtZa+VxfDXRghMpIGTEMzUCuLKJZMmljmk+p5j3ydEoF/uFOXqjqngiX/QMrLNslXHPdYlM4+NThBMN2NMYwwoZYdRzPPPi3gW4gw+1LP4/bJ0hSkfaeoJvFd+NZjbv9IH7J5M+bGBwlRgc+aEq5DAsHRw81mRF70wtJCp9FWArte+sIIvv65UPFmZyOVhDvgJtaTPmnFcsaFXqWw4L9GcmvRJ443fdz2IPLEMvEWSzrAE0+jSbW3zJDnDY3WV0O1KU8nzQLbqA0IhKmHqPdom47Ww5sWa++Nya43LDr6UEJXbysXtJD76im2fywHRrLhtgEkdQntOLvPfQbNwuZP3UPCC8id2xb1K5WVeEzVz55ohE2MbD3MdmrYUvCsyo6awyfNq6w7GCA3t3w+DnRivF2iOPVOKSriLFIsfmuVqn8/0ONCS9z/ALz5bNLljYu3XrDM5nn73uAD5628kQXBdax30ZantSJVr074Z68av46wb1O6rZidu8KqRQ6lSX5EZhdqLKzyXG23nmXH/hUcZeiUS5f9QspVg3zbxeflDFHoHEIKxqlpM/kmy/KJ9WX3ZN/nf/tk5942khI6Xtaf839qM81B5D76hP45XfkfNan7un//x2ciYI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rk9rR0luUVF3NDFsWDRjYmt3U3A0NDB3VWQ2eDg1MTZlV1J5Nnc5aWhTaUFa?=
 =?utf-8?B?NGhnREdYN28ySVduM21ZaW1xUjN5MFJTaWV1R0tWeGFDTk13RWtOd2Q3Z0dZ?=
 =?utf-8?B?TVBhYjBCTFIxYXpGcmYvYjJrKzNKZ1FNdDFBUkV1SkxhblhGN0JwTlVrZTFr?=
 =?utf-8?B?TnN0VXNaa0NRVWh3emY4MGRSL3laV3Qxano3SjZHNGhKUUFZWDNSWlZKV1NF?=
 =?utf-8?B?alI4L1VJV2ZHVlEybDJkU3lhSE5YSTRMSCthc1RldWZyY3lXQVRHMnZscTJR?=
 =?utf-8?B?OFlIM1JPZktXZmJVS3hCYXBuMGVVY2hrRnUxQXltQVR4RG1Wb3BEWXEvQVdn?=
 =?utf-8?B?R3J5L1JnMG9lYTBHTTY4QWlmM3ppYlc3WHJJZEJqSmx5eXdqR2NUWkJlUUNt?=
 =?utf-8?B?aWpTSUVlMmZIOWhWMkxXL3IrODY2L2lURzJlcHNxckhMNEpHNWZ3ckxzN0pY?=
 =?utf-8?B?Rk51a3ZzTGc3SlpybDNmY2FwTHl1SmxQMld0V0VXbHhuR0xaVk9UMFFBZ1ZE?=
 =?utf-8?B?OGZNbW1pdG13bEVqMFY1Sjd3TWhnNXRTZ2psbUZvYUIwR09oZjAzM25OWERh?=
 =?utf-8?B?bG1temxKL0pnclNoU1BkVFFuc1pjQUVmRlFDdjFzTndxejNnWU8xTWZFUUVU?=
 =?utf-8?B?cnhuanhrUXNvQXVyb0ZSOVdDMWZOdUJHVzFYbEtsY2svcTNITEh5amUxU1V5?=
 =?utf-8?B?ZmJQUjVyR2pRMVBKbFd5MnRsQ3I3bEJHVkhRK3FiaCt6MDEzTkNkamNISHEw?=
 =?utf-8?B?ajhpSWtGVFYrdHZFVEtsSU5BRHJRWFpLS05SU0ZGYlJxUng0VjhYUHpkcktl?=
 =?utf-8?B?dE1uUEJYdjhyZVQ2Rkw1RjJDRHlzU0ZoM2tMMTJ1dGErRGpQTGdocW5MNnV1?=
 =?utf-8?B?Mk1JS0Z2QlZRRVYvTU5RSDl3R3pZV2lWbWhTOERNMExXbmZnbjV4Rm9WTTVZ?=
 =?utf-8?B?N1JTVTZOVlN5SFJ0NWp5a3B0R29Ra2JpelB2WFBGVzRSS2R1WWE2M0NwaUxS?=
 =?utf-8?B?UVB2U0tlVllBKzFHUko3cmp6aUdlbElNRk9ZZXQxc3JybHphRmkxMmpPdlY2?=
 =?utf-8?B?UmEzaVJwZktJMnFTd1o5NG1CSCtnUlMzd0UwbXVQdTJTbE0xVExhZHRJTFFj?=
 =?utf-8?B?VUFFUzBzRk9zNDNnWXJqbjdYN0h3aHVjT1NlNlFFdVg3Z0N2dzB2Q2Zta08w?=
 =?utf-8?B?N3JoRy9LYmE0a1ptUkJZRlVESVhSYnBoc2lLdVk0THN0aTZMOXpZclluKzBa?=
 =?utf-8?B?Y2I3Z0lpMVVwV2c5OTRaZEl0SUtMU0w4OUxUSEdWZkJqRWQrY2ZlUFhHcEhl?=
 =?utf-8?B?aUtEUWZrMFJPcHNGT3lxb1RaT3gwK0dIOGhjOG9LZ09pcjIreTErRit1VmNh?=
 =?utf-8?B?YUlnUkFsVnVKOXFGeEc5bXhWRmd1UTlKeE9XQmRXYVp0TmUzdzNmaEswYjB4?=
 =?utf-8?B?RFpIRS9iQUxvQVNRcXFGWW1XRWNSdFRkVzZNRVVGelFNSEdldE5RdDhyczlK?=
 =?utf-8?B?amhoYjRnTHJGekJxb3lGcm50cUwyV1RzY2tOOGlaOC9IY2p3Ym55NDg0U3Bh?=
 =?utf-8?B?WE04THpNeE5KQjFHRFlJQzFnL0Z4VTR6cG5zRTdnRDJ6V0tBaWJOVmdTL2tP?=
 =?utf-8?B?Slg0V0dWY0crUk0zQnFJU3Z4S1QydU12NFZsYnRjL3pkcDZSNGRpc016RE56?=
 =?utf-8?B?SE1HZG8vMkVlbnJpdVk3M2NESm5ad2VHd0pEbDZ5Tms5THZYWEdNSll3aGc3?=
 =?utf-8?B?V2VxeWxtVVYzSStJWnJVWGN1ZVNHZEpRWkNzTzhBY1Bab3UwQU1EMjI2ZnpH?=
 =?utf-8?B?cU5tSmpzUzArNkNTT2dPdjkzQTk1TFBGZkdrNzhnRlVPa0NpUmRFQWgvQmJK?=
 =?utf-8?B?MHdtRHVlU2srSDJ5cVN3a2J5c1dNVWx5STNFcjVrZjdpcW5WcitOTkNtV3Vt?=
 =?utf-8?B?eE8yMGJDb0xSK3llMzlKT1lncTU3NkJEek5maVlVMkJpd2E1T1FkOVF3YXhy?=
 =?utf-8?B?R1pkdU05bTJxSGRZRjc1YXAyMHViRTRncExHYjduSlFhVTFiRjBHV0NHME4v?=
 =?utf-8?B?QjV3bU1nNVE2RUYyWHdJMytmN21SdmNBYlVPYXdGa1JsTTdxWGZRMWZOeDVn?=
 =?utf-8?B?ZzN2a0svQTA5U3ZzY3M1MVNPVnVhOXp0S1krMEVZMEw1ZGxSRmdOWmhUbHYv?=
 =?utf-8?B?UWhPcHQvazMvU2c0NVlyUVd4NG5hWldydFd1a1d3NGpXYkx5ZXZXbzhwazJC?=
 =?utf-8?B?TW93SVFUZmNEOFU5ekVFU2ZFanNXRWVuclpTanlJRmxPS09rSWFWV2NVZ2pO?=
 =?utf-8?B?eFo0RXRlU21hWVNJeitraHBIQ3ErdW83YWtPdE1kUTZhNHcxT1N2QT09?=
X-Exchange-RoutingPolicyChecked:
	a0yneTtkN2NWeI4uasCVNqSkAYdtga7H2FyNnp9SrqOYOL5Kd7IMzUDVCEbOitDQtryQYBAICljHNzFMxdZwWZMYM6zkAeJEY8VpwreBIVXu/NVqSUFamEMMqhYmhX+YyZG3i5l3L56Ayc9HlLTHo0UB7r8SP1w/gvyiSeJ0k73rxYAqTb865TZYVHwxFfc/XsvJHQZEavYFFZG1teQ0l1MtE64M52InkbPu6oUyY8EhHgL3uIEYn7cz4X90zvP2QC/C7++rpm7sihNDPIQN9soJm/EvFzM86+9uHV8mKceO0s2Odq6DLfdxTUdBLAqAqbs5sU1lnTKRCQvoG4uN6A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	O/j2FjetCr7uCbneOqQnoRs2+J4nhAOnyj1EVJH274pqxNjnF0HMt8J3TAiM3kd6++BCpExhMVmNdsuZMIdpm14pn8zzbhbmfc05cWFy0rGntsyflrW1Qg1QSengmLxv+yis5sdF9xNcoma39HlnG1+D8whdbbSyKhuq+wVjdtUOQJ2LVCJYrulgqVR/B6qWzkhsmH/Ay3vP17HL72SKPGjFvPS+xshrpCjlnMNIAl0Sw2aAlzKvaBvCtzGtaqMN5plm/6NJ9/d0FnGxTvI/v1J9vA9PfLDs5oYlmcqjao5R2xkeuV6uQviKipOTV9EscRAoElEEPrUaC97mZ+0IzNXOxprf76m07ZfEkPYVpyvvSsK4ZNZYXkp7mfZ8lSwU1ftY3MMecOM8+32Ck3HNwabSeYKapKlFrG0hql3ayzMaLH3rq/qT2N7X8cbQApSNHPI33pMvwaJFZ56TwVYKQd7uwxtU525o9k1jS6bEYrXXSmRbNuvlPHqX6JtgF+uhmQSAqRx5PSVgp/CR6klhNkUrSQxTV49j5EaGnkf/kZ3/JHZHxK7JU1yXX8ZPs1bcnPcP8e3A0R2C4sqdJ5u6/g4o8BSODcjEEaAmBHpn2IaMELrlZVsTvf+Vg5BrVJiF
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b22c861a-ba89-4d55-95a9-08df59bb5bce
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9259.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:22:15.0784
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RdYR8Z/bx0qFG8LQTXOjnO2pEsVLawCX/jzOMMhK2yORYLrGXW/71tARiQ0hHvhESYmdOec9FpckYi56DNss9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR04MB994505

On 11/12/2026 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> During the zoned GC operation, it's useful to find out what records have
> been found in the current GC's victim RTG so we know what should be
> relocated before we can reset the zone.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> ---
>  fs/xfs/xfs_trace.h   | 1 +
>  fs/xfs/xfs_zone_gc.c | 4 ++++
>  2 files changed, 5 insertions(+)
> 
> diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
> index 28d49f158b22..33c0c9452a09 100644
> --- a/fs/xfs/xfs_trace.h
> +++ b/fs/xfs/xfs_trace.h
> @@ -3429,6 +3429,7 @@ DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range_result);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_find_right_neighbor_result);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_find_left_neighbor_result);
> +DEFINE_RMAPBT_EVENT(xfs_rmap_zoned_gc_record);
>  
>  /* deferred bmbt updates */
>  TRACE_DEFINE_ENUM(XFS_BMAP_MAP);
> diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
> index 00644d997963..e6d8ba701546 100644
> --- a/fs/xfs/xfs_zone_gc.c
> +++ b/fs/xfs/xfs_zone_gc.c
> @@ -297,6 +297,10 @@ xfs_zone_gc_query_cb(
>  	ASSERT(!xfs_is_sb_inum(cur->bc_mp, irec->rm_owner));
>  	ASSERT(!(irec->rm_flags & (XFS_RMAP_ATTR_FORK | XFS_RMAP_BMBT_BLOCK)));
>  
> +	trace_xfs_rmap_zoned_gc_record(cur, irec->rm_startblock,
> +				       irec->rm_blockcount, irec->rm_owner,
> +				       irec->rm_offset, irec->rm_flags);
> +
>  	iter->recs[iter->rec_count] = *irec;
>  	if (++iter->rec_count == XFS_ZONE_GC_RECS) {
>  		iter->next_startblock =

Nice!

Reviewed-by: Hans Holmberg <hans.holmberg@wdc.com>

