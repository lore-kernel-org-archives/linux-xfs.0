Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797236757;
	b=EhATPbCwLUF8T+6kKVpC22UfcdzEyjYko6gYVKuuU7AHTQgX6tO55mgqNkyKunWSI1HN
	 UDuQHpmmdkOVYHxGJlhlsbt4WAacgGpqzsTR2LdMgGKL9HLn+YEETyx6KP8bXZ0fOMA2L
	 qcq7oxIHHYn15BeOf9kCyIRxICx6tZsENU/UpgTEoGcY8x9xSTlBa1TugJ14nfETvRRUv
	 Z8Hs3PoJ0rvZzcrkGcwXffGOWs0REaPVaXBXiQTZAZX40DurU1M7iyHSOBtltBjq4q/D5
	 dnf8+L7yR6C1EboojfUY6c8c7j0ft+1r/wRo4KRTubr0QPBw8OmRRjVTpqwYu1ktWJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236757;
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
	bh=ceHGtv+VvRuSabFg6/ok+7kF3Ljy88yQNwE13Eqe6RY=;
	b=QB6voerS4O/TuAaIjLONmHHPnMF/LjnazRubihR/KaD8A4QFT86XKNg4+EoW8ExmZdkx
	 EmxZWff9xB4+fRpFAZ5lbmEac80wHQnUXnCSFDkieW+ug7eM/rbDbWneSYzyhNBlaNT0W
	 VtESFEyIBV/me/vDUr/KS2w09GqidwtJqRGj2yJdq16t9c4hu7cnbX9Es7rPrk6h/ip/g
	 rd3oAW0lXlCcUn+FjTqZSVM5l+lOF65V6vw1fVBAQfLoF5i0Lzy/tGCbL2nJjnmhdoV9Y
	 QFSOG6txLTmoKB6kDsDPSLbE7lpd393MZjUQGQaPaqZaZB56rVZ6JlH7kMT2Ba/ZZ5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="TzsR01/8";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=TlRusmRT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F4D606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 08:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=TzsR01/8;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=TlRusmRT
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797236756; x=1828772756;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=A9FRixbjozsPUm7LClD5c4bNsElVjK9tELa+Wt++P/k=;
  b=TzsR01/8/s47XP1bCdOPoO0D4AMwmpsgLVQXJNoTM5n4X6T7Ih3aGsAm
   rlAYDJTUdB8igcQp9kRhTqceY+7TlxQo2C/3hPRsVHmI3uJ7wyHTCnCwJ
   DkXTzO+haOfqzlWbNKz3WeVIhgsrtPOY0jVHQi/EfTMC0qDh+wVTP9vYs
   2xLGhdNRWudw9TVCr1gzIq7BuhesDcTutBnVjMnPPKrOm8gJDaovBq4F2
   06UWcL7Yu7fYgnkQL+pkxEEHULTKS75F4NXwWQ4TazFlV1lu7G0Ok5+Bo
   8mp/fueg5zQoA5Vcm4JMO/lCZ/nx0jjVfT4Wre4AmeAXo2HIrBej9KMFx
   A==;
X-CSE-ConnectionGUID: Jbxy01kIS4OTH6AdZgJIcQ==
X-CSE-MsgGUID: nOAdATzzSjmADTwwIi/tDQ==
X-IronPort-AV: E=Sophos;i="6.29,98,1794844800"; 
   d="scan'208";a="164264638"
Received: from mail-westus3azon11010070.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.70])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 16:25:49 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vMOEmYqGJBct6EEPS07r+aE0qMi8dHNzpPCiXgg/1SEzE3/3PIQyoEzU2DoRO71xoDpYALQLS6YRGsfKoc/9VeNdOYzGjziiMmmzJwDrBJvo5dPyNWInadfu0jZUF+MgTrsR9SSnNlB1WVspTBAGygfx0e956bIg2apzjlvl86dtsxYhIKffkwKhEVevejWFcp0lRGtOAW3YitiU+h1tT0Eo65/kABm+RECdDOuw7SX2B70XVeM/98oQ7jifWXnV4st7nVIeTNuEY4n95/UyTxT8t1lSy+Ds1MejfYNHaI5u+VaUHiQMEvxNE9docErWggKkLuggEdI7VgwdqliPvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ceHGtv+VvRuSabFg6/ok+7kF3Ljy88yQNwE13Eqe6RY=;
 b=ZnO6gY+ESdQxVNuFVXuFefpxU+qwdiuelbYODJyRESu6E1c/lPLt7WkEuabWm3B/fj93Q5e2cB88Fi1EWPJwXZDc8nfhOZepTAiKTCjnzgTVM0OrtlKLIyHULwRq72dmddg9uS32oAei+6MdFXOtbQqDd4Fy5c7R6gIeLiUwjguRPnr7gaimUvh0G0VHPXU/iRHtJCf4aYkpUpAHmtv7HG37lfkQkjJzIOXlVYUM3l6NE6VsCku89UKmjb9XBl9BCxgRsDLf4M+lwvvEBs51Q5Q/h8RtTMZy+1QsR4h0TbpZrqfr+8ceUb9UO5txhUEk8NhdURpSnKCYhijMftfw9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ceHGtv+VvRuSabFg6/ok+7kF3Ljy88yQNwE13Eqe6RY=;
 b=TlRusmRTOfBWKpGdSFwy2MYIYBZg73HWcYP0dSMT/GywmZir26wduODEHLUSZFN0VBLC7ThKk7VklQZsbufyjbFGDPn7V/jsbn/l+I0m6oavzSGFySow+hyg4Rn9Lw6QwgYqJ85UcrWzCVqgaVSpIHwxlcxW2EV4BZB3T/CMpdU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9269.namprd04.prod.outlook.com (2603:10b6:806:417::19)
 by DS2PR04MB994505.namprd04.prod.outlook.com (2603:10b6:8:4ae::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:25:48 +0000
Received: from SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94]) by SA6PR04MB9269.namprd04.prod.outlook.com
 ([fe80::f392:fdab:14ae:7a94%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 08:25:48 +0000
Message-ID: <5184318d-ad27-4c5c-8c56-c7060bb1053f@wdc.com>
Date: Mon, 14 Dec 2026 17:25:41 +0900
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] xfs: define a new xfs_zone_gc_chunk_class
To: cem@kernel.org
Cc: hch@lst.de, dlemoal@kernel.org, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-4-cem@kernel.org>
Content-Language: en-US
From: Hans Holmberg <hans.holmberg@wdc.com>
In-Reply-To: <20261211132703.430929-4-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GV2PEPF000480FE.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::42e) To LV3PR04MB9259.namprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a4ef7fed-37f4-42e5-bbcd-08df59bbdb19
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|3023799007|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jo80MtoOIyTq28OEYplQgYvmX7rzpi5ITcsf62hqQLUijiK+a2n328av2kXNFArNRgRUZzzq1FEaWHhUMe11+QhrztqBzmilarzoPiVFZhAbTdnG8twAqE7pbV9nDLrm0o7ca5FZqzNi04CkbDZAIX4GuwUjsFu9ksSRQqlTf+LCqywPoRj1nhNKcjAtUIluS/vnx8bBtwYq7YsRjZLwx44YIQgm3KjgxfKQVJL6D9fbOkN7Tp4f5mrVQ9KlP88P3tRC3jXzZFGaRRlyDEevMn/4iVt6llDAmxnNAU3idmnw37s2XGaygAGHnseaOOiQUhjuyVnUknMHZxJbFKNKRuwvv2E6iQ1NVN+WQQI9eU0gHjbMKbhNUE2dFOQJHYB20NyQVX5LqKTU+cdSlaaDAqVU5wg5bAo8l6C7EqhwvNnNE/gyhK1i2ZY28gTyduZgI1XUQbNRjobzvhoPudqctH0CMQoV4T+MVoAv39EwCDdAlH0+WGP1tmZWpt/lGE8akIEowyNBqTv9/E0pZnho0kIPWkupcRmDOUP5zOsrQ6kGVgrdj+S2KbZz8mfpPacrrZFcH2DDqkRnea9jmLxfng0R0bJt7gk5IGu7xjKxiVJnB0WypA5vz+xTD1QXxHl9SviDgupzCWO07mPLO2qTwaifr7t3OK4Etz1IJBsSrMY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9269.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(3023799007)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTB0OEFKa3VJZ3IvdWkrdEgyT0pQb3pqd3VDaUNrL0ppTm01UHZia1Q4Q0t4?=
 =?utf-8?B?ajdXa0FnRThBTmVDVXhaOW9qWS9uR3pxbFBNNjQ0VXI0a3RjSnVMLzF5NGdy?=
 =?utf-8?B?RVlycnU2UDVvNG9sWE83Y1ZzaWc4QlNnaWhQTDNkY2FCaDR3U3dEQ2hPMUdG?=
 =?utf-8?B?Ryt2cmVkdFJRMjVpN0V0V29TY1o0RnBkTG5Iczk4b2JvQkRCanR3WFliWFRG?=
 =?utf-8?B?dW1IcEpvV1czNmNVRElVWlhBU1I3SUkyaElwc1RRdWtKWFVDRlZ4TkNVR1lu?=
 =?utf-8?B?Z3BFV2NtWVRXSjJMQWJjdlh5YjU1RFl1alpTLzBua2YveWlNK0lOZHF6cmsw?=
 =?utf-8?B?c3o5eUZFUmxVSWF1RDBnczMvM3BhY2VndzhGV2JqZ2g0Qi9ycEJ6WmdQd1pI?=
 =?utf-8?B?Q01FdFN3dFlVTGVxQS85QTZJa2lvcG1PV2lFQm1RTnhZZGl0cHNjR2ZRR2Nr?=
 =?utf-8?B?Q0t5MDkwa0VWbjI4WDFua2kxYVNEVW1SalBhQ21jblNHbUsvbjJVaDlKdWRi?=
 =?utf-8?B?bEEyVC95c0lNb0U4Rzl2OVkwTUpSbDgxMkNnbTcxOFh2SW1hZVRRR2xocWtt?=
 =?utf-8?B?Q3U1d3I0c0Rha2ZzMFBYV0Q2b0NFdllNakR5ZTNxQnJJZ3pVbHplUFQ5Q1FK?=
 =?utf-8?B?d0lsSTlHRy9FUGhTcXowZThURHlQb0kySHg0RWV4TnQrRUl2WmVQbzlKYzNq?=
 =?utf-8?B?T05NN1IwUHhSZWRlVVBkcFFyVlJBOUMzZzFlWmJKTFFCVk1POEhEMkVva295?=
 =?utf-8?B?WDkyNWtEazdZNEhNSXhSY2FURE1HbmdYblFxVDFrcXY2OEg0cXdPTmdvdHhL?=
 =?utf-8?B?NkpHVk5hRGcvNnJuN3hoVkdCVUp0UXhCTCsvRHozSnhraStzM3RCK3JGMFJs?=
 =?utf-8?B?STQ1S09yZGZLalhvQW80UDVveTZLbTNxMnBoSnkxMEFoT2VDQmVibUd2T2hi?=
 =?utf-8?B?REVVTlgrZEpUdnNHSnlnR2w3UzRGOUdJVmkwZkgreFBxSERaa0xMVHkybGRM?=
 =?utf-8?B?akJ1Rmo0SzA2cDJkMEIwRnFBMzh2eCsydUg4NnlsOUFMSFFoczQ3NGJIQ0la?=
 =?utf-8?B?YkwrNytxamJyRnREa1Y1L2w5Z3RrM2xFNHpHOENsTElsMS9qaGt6LytnbTRp?=
 =?utf-8?B?cHZtcXoyYnUveVJ4VzVyekxrRkFuclJ2SkFRU2JWTkx2dGF3a1NpdXNtMWFP?=
 =?utf-8?B?UUp4N3NMZjRXVE1EVFdRcEx0bVhwUE1PS2VPVTJ1aXRHdGFDcVdOTlFVVEVy?=
 =?utf-8?B?a1gwaUZrNE5ZanRheXB5V0U4NVFIN1dITm9IQ2Y3Wk96WjhQQnJsYXJwdDRt?=
 =?utf-8?B?ZXQxVlROdFZNclVJQVFWblJkSStFamdmZFpibVB2RWZ4R0xhMUtwU1hGZkdQ?=
 =?utf-8?B?TFNTSXQ3YXF4YmV1eTdlZ3g1T3FqRmVvNnk4aEZUenhCRlpLbmdweFlBV3du?=
 =?utf-8?B?MHFHWUJCazZUR005cllmb3F5N0pJY1hoWTdIenpOMytLR2E1M24vK0N6Z3o5?=
 =?utf-8?B?MFdUdVAxdTBZYTIxVlpXb29WR1dyNndwTDJhMlFkWjExRm05UXRQTHVSY2Vo?=
 =?utf-8?B?S1d1cVh1b25VenQzeUkwS2kraTgveHQyd1l0UUVDcmQzUnpRTzR5TlcyV0FX?=
 =?utf-8?B?eUM0TlM0NXlnMFM4MWF0WHYzekgrRzJpSWM0NGwzMy90T0RkWllOWlU5dWVB?=
 =?utf-8?B?R0FTZ1lyKzFBWG1xT0hhd0xZNG5DWk1HZ3VWbmhOYStDelR0VFV2RHpnQ3E2?=
 =?utf-8?B?U1E4TUdxWG9GRGQvbGdWNU92amZjL1VCTEI1OWJRVGZxS1pMOUtDRUVqVUdk?=
 =?utf-8?B?cndMcU05WXgvakNodFBPR1ZUcEhmUXN3WWMyaGFmUEgwc0ZLMFBtMmxoQWo4?=
 =?utf-8?B?UUFRRk1rb2JLZnRWUXNXRlBqeFNOam02dC85S215RHlRbXJpalFOVmhKaktW?=
 =?utf-8?B?V2xBUVh3bHJrSmVpaDdZR0tkQXczMEF4R1JrSUpzVHpCajF1eEVJS0gxMjZH?=
 =?utf-8?B?UDArSFRaa29NcTB1R2xPU0FPRE84ODBsNHRzaEV5VWxUakdpcTgzU2RXRHBa?=
 =?utf-8?B?VFk4QSt2TUE1QzBENWU2U2c1MkdIZkpnaVBva1JWckg1YVk2cTNVUk9lSHBt?=
 =?utf-8?B?K2hhT2MzUEF6MzQ2RU9OeG92STl1RGpZSVJoZDlPTVlXT3Y0cnNES0FVWGFS?=
 =?utf-8?B?UU51UGErR1QwOC9VMENnekJ3ZjA2VmRYOVZJOFNXdVppdzJOeU91VDY5TnI3?=
 =?utf-8?B?N0xFZVJ4QzBMbUdEMDc0YUVjSjdZQmNZYWNuMm9mVUxrU1Zhcm5CNjNQMTJ3?=
 =?utf-8?B?Y2M4ZS9tSXJ4NkZENlIzdEszcmFYc293azVWejFZMUlQVWtubkU0UT09?=
X-Exchange-RoutingPolicyChecked:
	Ah98E3V4DpryfC4JnqInVIQeAPU7yazKiwaQFFe5HVc53xElzS43PI970BLscgipOOeqOa+k3aHHrofg+E38CeOLqPMkwmuDIV8R2VA5B5R5BOPb0H0TUwYrVjMpJWOFlZpODsqOYGdBP8q7F385YVoHPhoSM1TCVH5LjcfBYXlk9fTaLgg4+qJLofQOyVQ7kA5QH1Vaq65gsS9mbJCLF+L8p79iXBdimwu5QXD/dwqZLoTz4ofcc4rMXosXtc/jNASk4/6a0QIEuLyJslho8c9fHBGL5O70zbhPWeWkcxsXCpANjOaAAP20p1nwUSVp1eV1aPbyUu0yP7l9emjlzQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	XabxuiWo6sYjeDiz1hAzRM5dZVjgG2VR8glkvvuE+1SUPmwyoyO7SWdrc0RAfuiNzfhzMB7w7AXt+Vx/u8+BWzmG2brXG1+2Ak4deLXqli8JIhN2BGXnGlPx+RT34i/xBnMRlU956uz9U0ob5Obtmqnv3JgK/wvA01RmkmJ1N46vUIJNj0oEQ6Vu/8ixO7atjSHcu9mg9f2VfGb1+GaEs6opNdogGCC8KusH6KGNpBIttDWhPvocLh4qqWQ4ukwj4xpeSlLvPVG0cMHn7NW1lAyrwb1Pwz0nLx9ELXlN2ouX+8WHUkwMiBtCJVkdf+vTKLKxMtwvoPbY37MWpduPl9WvpD5jP4ldbRSbZX/Wl5iGbMo6T8hoyxq7jnHoN1Wr0+JgHqX97f4TeTbOI+bB7+T5dWqEo5PiAGGvVBuKt5w6gLPpV3rhRNazj5P3BQOtjXBGFWdKEfdj8U4xq/3YV6GeA+YvrhP3wbiVUgvxERSxT32ddZCUTk65qbq0yJPQJJhXRJvujzsfscDz+KYvuPboWrQVaRZ7uEZQWSeozgNtNn+jsLsMWPtI9xaQtcr7G7OoYC20cKYmgXOXugDmFT9IXjoDgC29EJ2tAtzHKCY0ZQvtvsVu9I2eXmY8W1Yy
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4ef7fed-37f4-42e5-bbcd-08df59bbdb19
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9259.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:25:48.3710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: na0iXGz3Nebfpi42xZUBcjvQVi2MZjlO+h/zfZhdRzifvWAHovJe9EdLaVRLpXpQuGuY8jWkJzvcpF2NCfcjag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR04MB994505

On 11/12/2026 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> Implement a new class to enable tracing of zoned allocator's GC chunks
> throughout their lifetime.
> 
> Also create the tracepoints derived from this class.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> ---
> V3:
> 	- Add the other users of this class
> V2:
> 	- fix patch subject
> 	- add dev id to the trace print
> 	- replace some formatting options to hexadecimal
> 	- rearrange some of the fields in the output
> 	- rename the first tracepoint from the class to
> 	  xfs_zone_gc_chunk_start. So all other tracepoints can follow
> 	  the same pattern: xfs_zone_gc_chunk_<location>
> 
>  fs/xfs/xfs_trace.h   | 41 +++++++++++++++++++++++++++++++++++++++++
>  fs/xfs/xfs_zone_gc.c | 14 ++++++++++++++
>  2 files changed, 55 insertions(+)
> 
> diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
> index b937dbbcea8c..2508b2872d33 100644
> --- a/fs/xfs/xfs_trace.h
> +++ b/fs/xfs/xfs_trace.h
> @@ -507,6 +507,47 @@ TRACE_EVENT(xfs_zones_mount,
>  		__entry->blocks,
>  		__entry->max_open_zones)
>  );
> +
> +DECLARE_EVENT_CLASS(xfs_zone_gc_chunk_class,
> +	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,
> +		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,
> +		 struct xfs_rtgroup *rtg),
> +	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg),
> +	TP_STRUCT__entry(
> +		__field(dev_t, dev)
> +		__field(xfs_ino_t, ino)
> +		__field(loff_t, offset)
> +		__field(unsigned int, length)
> +		__field(xfs_fsblock_t, old_startblock)
> +		__field(xfs_daddr_t, new_daddr)
> +		__field(xfs_rgnumber_t, rgno)
> +	),
> +	TP_fast_assign(
> +		__entry->dev = rtg_group(rtg)->xg_mount->m_super->s_dev;
> +		__entry->ino = I_INO(ip);
> +		__entry->offset = offset;
> +		__entry->length = len;
> +		__entry->old_startblock = old_startblock;
> +		__entry->new_daddr = new_daddr;
> +		__entry->rgno = rtg_rgno(rtg);
> +	),
> +	TP_printk("dev %d:%d rgno 0x%x ip 0x%llx off %llu len %u oldb %llx "
> +		  "daddr %llx",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->rgno, __entry->ino, __entry->offset, __entry->length,
> +		  __entry->old_startblock, __entry->new_daddr)
> +);
> +
> +#define DEFINE_ZONE_CHUNK_EVENT(name)				\
> +DEFINE_EVENT(xfs_zone_gc_chunk_class, name,			\
> +	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,	\
> +		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,	\
> +		 struct xfs_rtgroup *rtg),			\
> +	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg))
> +DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_start);
> +DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_write);
> +DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_finish);
> +
>  #endif /* CONFIG_XFS_RT */
>  
>  TRACE_EVENT(xfs_inodegc_worker,
> diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
> index e6d8ba701546..4f75590287b8 100644
> --- a/fs/xfs/xfs_zone_gc.c
> +++ b/fs/xfs/xfs_zone_gc.c
> @@ -765,6 +765,11 @@ xfs_zone_gc_start_chunk(
>  
>  	WRITE_ONCE(chunk->state, XFS_GC_BIO_NEW);
>  	list_add_tail(&chunk->entry, &data->reading);
> +
> +	trace_xfs_zone_gc_chunk_start(chunk->ip, chunk->offset, chunk->len,
> +				      chunk->old_startblock, chunk->new_daddr,
> +				      chunk->victim_rtg);
> +
>  	xfs_zone_gc_iter_advance(iter, irec.rm_blockcount);
>  
>  	submit_bio(bio);
> @@ -794,6 +799,11 @@ xfs_zone_gc_submit_write(
>  	}
>  	chunk->bio.bi_iter.bi_sector = chunk->new_daddr;
>  	chunk->bio.bi_end_io = xfs_zone_gc_end_io;
> +
> +	trace_xfs_zone_gc_chunk_write(chunk->ip, chunk->offset, chunk->len,
> +				      chunk->old_startblock, chunk->new_daddr,
> +				      chunk->victim_rtg);
> +
>  	submit_bio(&chunk->bio);
>  }
>  
> @@ -924,6 +934,10 @@ xfs_zone_gc_finish_chunk(
>  		chunk->new_daddr = chunk->bio.bi_iter.bi_sector;
>  	error = xfs_zoned_end_io(ip, chunk->offset, chunk->len,
>  			chunk->new_daddr, chunk->oz, chunk->old_startblock);
> +
> +	trace_xfs_zone_gc_chunk_finish(chunk->ip, chunk->offset, chunk->len,
> +				      chunk->old_startblock, chunk->new_daddr,
> +				      chunk->victim_rtg);
>  free:
>  	if (error)
>  		xfs_force_shutdown(mp, SHUTDOWN_META_IO_ERROR);

Looks good,

Reviewed-by: Hans Holmberg <hans.holmberg@wdc.com>
