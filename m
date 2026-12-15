Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797303991;
	b=DReDN03Ja6Y3+Mg4wfELqNOpiyM7X+2H68pSgufbND76V79RQtmh7RFe4yAI1HLXM0Xb
	 R3bV/8m8VHfoR00hfnB8dHLGdo2k9hh7GJPq8qzo6tCV0vRF2BWhytb+1wE0qpncueKzx
	 UasfpObcgIXUY78kjanQcUG/rqoXQGtt2mAJbXyuFJtE2ScZQtq//BtM4h/FNaZi91GN0
	 +Veqo98IR5LmAoSuO2jIZSlpmUlsij/+kV+YVTF8OYmZO8MhvEiM1c2/X8A0OBAVQc8Rj
	 b/hIG5GS//TS/I6CdA9VdFHwNbd2ZfrPWAWkQGzrVJYppCvbx/sRWpE/ypF92J1+ksg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303991;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
	b=p5Zx0kOCXluz5PuTRtvP0NDcRzZTeoQVDs+N7xElEVsBRvRIf92uOTjW/zClszc+/UBa
	 sICPFTz/CXRxsf/pby5YSdDpCWo2FdHmlkWT8JLvRPg54DyurGnCjgYX6kw91uVSa/SVh
	 gUx+db3gdjkzHyMIi5pfbQxB8krA47FLmtrULjzbwGwkjzCOSOQvrgAv0Ig2C6/j6ALhv
	 hBVwdQGJFmd93IGE3JGhAa2ZL60fp0A9VLeSVEOzSHOaYknDhvKpHf15jUAnmNQVWD90n
	 JHqogZck/jm7ILsbodCfLehK49iDSbbX9PDXlD0/e63Byme6R/jz4EcQrT9l44ctwQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dKhXKWB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.35
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243A9606A31D;
	Tue, 15 Dec 2026 03:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dKhXKWB4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQs9jmTf95B77VPC33HFoMI2rCGdN+u7hptTgEw/b7rjPwUkP0jSq65Ch1rWXPX/sLbrhyY0WrT8JyZJ2qb+lI83KEe57e3tkbV6BtTj7XlbYsLOUZAhSPJIjgiRSVsJ1+W+CjQwpJxliONkiiixOJFXoCz873S/K/l74oSUBc8NjYwOzrJMZaQdINtd3SQiDFebdbM4KPBMl3+lBFxpz1KMmIeAxsEtc8bOnwvpfT9hxEqkG/xXGmneUTVDSgz1yh000xXMBjodS8H2/0MgGrDiRLfOgB9Oavb0jcl9EMVf/FJpVLBPWbWrk2AXgRqT9QI+r0Dmjx2Y4neNI3W9Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
 b=p/lKhkM2Pbz9FO6/qkUiGIbPBf+oNCr48MzHa0Fp/Ub97XbE0sImxq5TaHtVZft9YSQj9PaajP/OYYrBgPOV8LN+wI9MdyTvRAbz8ijY7DjJ+PsrBSYMDQ05OhRh0c9V4LvWA4ud07JCastyaGxQyi0tRSEwOqlAoMThyxdCIJ4g29UxDug8rhfAgl337BApbxPYIGDOOu14lotKmK2KdVsxXNi8ZgsksHMqOYXOxTgzrx6bpfpAHQASBpPTIx8v9USiO0P1qrOtc15rcJLHUgqua9VznwyabyxUFi3Ptf6Hr5pESkkkDwOGcgAhUaFciJcbj+fyxHgS+9d7m7W0Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
 b=dKhXKWB4Um0Y6rj0V8CodHonlx+pLX9676KcUAS26yfPq03Mh1kLEIca+6vvzWETYS4FCBoiEcART8hcY/juIXgx0jpHrupTQ4ITOwFlNg6Ks7+ld/IFxbFqDiysQGV9tfkTMh9YFI+f2ujd9bU7BoDDErOUgZVPbGGQv1tI+NN2C/CbBHTh5oVWEmfsMEsrYCgh/nvS27i+q6uTtXxRmOCr17dATKL2Bk8Rs33iJ5ayAWFmDLrcHhvqUD+bcd1GQCsKI0/yBYTXAaFzM3ntznNLAjZ8Q6DlGqVclLn57CWNVzOrn58pQh2FX7OwnxAkh9lxqklE10VZSC+QWM5yXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by BL3PR12MB6641.namprd12.prod.outlook.com (2603:10b6:208:38d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 03:06:27 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 03:06:27 +0000
Message-ID: <20ddf528-eb7a-48d2-b854-dac6d245fafb@nvidia.com>
Date: Mon, 14 Dec 2026 19:06:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
 <1797277056.1.20537.0@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <1797277056.1.20537.0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR04CA0008.namprd04.prod.outlook.com
 (2603:10b6:a03:217::13) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|BL3PR12MB6641:EE_
X-MS-Office365-Filtering-Correlation-Id: 883028f2-f594-4ae0-7860-08df5a58690f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|22082099003|18002099003|261026121527099003|10067099003|261026140227099003|261028144727099003|261022105027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DoSCfRUKGPQJpBvEDAo7xXgVwLpL7S0aHw9HLTxhXVZdn0ru0lojRoFKi7I2Eqrzk6llMtfSFPt1sl8WSc7SEtaQKbNwM6xZebcRGM1hKqHe+JhATRwvMT2vKuKT3m2MuxC8XrYAlfQ66PM4HKBR14iNZrV1e4pYs7XfAKIyAbwITRUykH164BKtS5k+RzntbCehyRV/LkejeOCvRAzLBog9LwfGOu4jPfqH8fLCSCSy4w0Ms+4NdWBvC2b9aLbEmrti6+dKxOV5Pr9wwS5NSLF+EltswhYBvaYfCMVxyC5a/QppCOcANBAOcBGB9BLgsg5twRG33FfBt1qYD4cZmkkxQyr19YUqPoW2Zr04t7usZ2H+9sJIICEyr5DYkmsdVEmMzy/yvp3XnfbYEmCznVAlmhrtBNIdZ+EjaKnp9WuJptBP/Ugb5sO2aRGZqHpHcmp8tfP5LPUB6H2U9p6RorKzZoa5Bko/W7zh5g7DseCrdlC8T346Hksu/xiH5TMfmoZycQeLHInMz4OzQm1DiV/mPb/Fx0e3Y2ioBcic4QqKKRW1i7usexGLJ8Vm471TcXrJ/Ed/a+3WD7a9pxUv8l73gxPDvJI1RjjsvZuUXXgdCGWlH8q6MXLxP5jwGuRiuCpX2clQfvx6/yWAB4lMm6A9QX08lnmFgczRWCq5BGk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2xIUTdqRll5VXE4d0xFWlFONEtrRWlTUmNka1JSdjFkc0FyQWx3eEU0K1Bn?=
 =?utf-8?B?R3J1VFdBeHZLbzhnUjZjdHNnUE5NNE1VRHllMFhaOEw3V0lOWlM5ZHMwL2FW?=
 =?utf-8?B?KzhMcmxCb09XWjRqaXZuZlVzbzJFSDBYSEtpUG1NSmtCSm4rblBOMVZvUGxn?=
 =?utf-8?B?Uk5aemVrUzZYNXF5QWRNMHZweS9neFhqemZJWW9IMTNuK2hyS0F2ZzNiS0d1?=
 =?utf-8?B?YzVhMndOQm1uZUgxRWU2bjFGb0QyTko4S2poRXJVT1FtbGl2dGwzeTcvUDFw?=
 =?utf-8?B?ZllLSkhGQ2ExVWEwNGFIanVqOUFIditaaHZ2OGlTU2hYaTIzLzkrZlFCN3JP?=
 =?utf-8?B?djR1OGVHcUx3YVRGSXRDZUw1cytTNXNOQ1lTdHluTkprWm54ODNWNHY4WG1P?=
 =?utf-8?B?NTJmSlFROVArZHVxOUNOSGc5SXpDZ0ZYR1FvYXNCY3pMMEJ3OFd6YXpSWVpY?=
 =?utf-8?B?Q0JUSWJDWkZPS1hJZGR5eFVZZU1vN1p1V3laUVlzKzA0MmNlMzdJbkVJSzJ2?=
 =?utf-8?B?ZkFld2IwajBWNklJNEYydzZBaHo5Ly9iS0dwbm92TTNsaHhMbEdTV0doQ01i?=
 =?utf-8?B?bEswQ1NGNzN4UUM0OVBxaVZKYXIvTzFvSEF1dmxUUXhDZXBVZ1JibkNsRnA0?=
 =?utf-8?B?Wm9tNVpOSmRLUVFBek5BRncrd0dRT2wzdzRvbzhsb3g0YzlRbE9tYXhYRTRt?=
 =?utf-8?B?MUpVT2d0ckxwRGNBM2J2czRRK2hRa2dTaktQc2pVNzIvZkdTZzZQRGZTbDRh?=
 =?utf-8?B?dTdXSzhQQlpLVlVmdEV0dVdZK0N1a0Y3VURhcUVOa0lHOW5OQi9IRURxVHA0?=
 =?utf-8?B?R1piOWZ1b3F6TDlMdU5wMlJYTnpRRHhia2FJTHdqRzZ1aWEyQm1BMGxFNDJo?=
 =?utf-8?B?M0FsdFc4ZlViOXRWKzArOUpKS0Q5SGdGTDdZQk4rbEdqT0tvTWNPWFBRWGNx?=
 =?utf-8?B?UkdWWWF0T3R1Zk9BRnBWYVlqNEpmWmxueStDMTJicGVjUmZkcHdjUlJrVzhy?=
 =?utf-8?B?OGdRSFBBWE5hd29rb2NuYzJmQk4vdGhsc2FwVzV4VElCeW4vL3grWk1rNFUz?=
 =?utf-8?B?QUZNeFVEN0ZrTnczTFkzUzZ3TWNUbVdsa0ZuQW5pRllMNTFTRlhGSWkrUnlU?=
 =?utf-8?B?eU1udEgvV0ZDcU5URTVMekcwT3JQSlpYRHY3QmFCK0Z5Zkk0OTg0dnNka3dr?=
 =?utf-8?B?L2dwTTVtblhFMUpRTkV2UWpnR24wSXhVS1BKNjAxeE05M29zQ1lVY2tLR21a?=
 =?utf-8?B?cVEwZTJ3UkdaVXRjcUN1U0NhbWcweEREdnNDSnZXaXNqanJDOWwyenBVVW1j?=
 =?utf-8?B?S3c0Tk9yc1BtZjgxMUV3YkQwUG9MRDA5ZmEvcmNJVlllbVBLemR6RHFaWjJ0?=
 =?utf-8?B?ZjFkMXBzNW5ERHBCYWM1RUhVYk5RNFM2cExDVHpPWjhuUlZSZzAzWjdwNWhW?=
 =?utf-8?B?M241azBSS0JJZko1S2t0RzQxb0xBaDJzdGVtTWsvZ29zc3BYajFaTlBsUW83?=
 =?utf-8?B?L01lSldHZEhXMEswdExJUTdjS0lYK2ZQbWwxbG4xWVdKL2N2aTZacVhQQjNt?=
 =?utf-8?B?T0l0ek1TU2VjN3NRcjBrTGdRbm9ub1REMm9IZWhMQTRXZXBQRHFZUWxkdW5M?=
 =?utf-8?B?Wkd2NUVGeUdMWkRlMHN2ODZpKzdUaFJDNXhwdkMxTXVMNTgwTmRHYnR5cFdp?=
 =?utf-8?B?YW8yaHoyVTNYUHlmNC9qNU9BaVErTUpYU01IYXhVWi94NkRKcFZCbk1nTEVv?=
 =?utf-8?B?ZU5HeVEvS3dPcU9TV0VrM1pOVm1UN1lEUklxQ3NwVmw1YlQxY0pncTdjeVJy?=
 =?utf-8?B?Q3dlbERhemY0NTE2eDcwVzNsbjcwdnBWNWRlZEpQQXlQR0llcWV3VWVJN2VX?=
 =?utf-8?B?NVRZemFKZjhwck5nYk1jOHdnM1d5OXBPZ2RKUWM3dXpZQko2aC9qWmlvRFZy?=
 =?utf-8?B?U1k1U3Y1Y29zOEM0WHV2OElyNDZESEhxcWlzMVlMNE1ZbFgxZWM2K3dlaGJS?=
 =?utf-8?B?cDc1ZE9iK0thV2xaMlpYNlpzRzMrdGVFQnZibXJPeTZaMGlOYUpsRzJ6T2J5?=
 =?utf-8?B?WHJIZnptM2owRG9KNU42VUYzemxOOUx4dVdTUDQ0QldLazhKV3pYNXJDZFp5?=
 =?utf-8?B?SmM1bnIzWWZSN3h4OEUrUFg3azgwbW1tQzVMY3doMU1SN0prV09xQ05wdnh5?=
 =?utf-8?B?clo3VEpoT3djckMvYklyc0dlS2NVVVhTVzF1bjVxVEx4V3BLVXltRXBTQTAw?=
 =?utf-8?B?UEJLNE9MakZUNVVPc2dycU9mYUJveFFTQ295OHplTTJJQVI5Y0FVWTh0UEt6?=
 =?utf-8?B?WXQ0cU4wcXR3SjhMWWROanIvQWlaK2dsQWQ2a2JSMDlYYVV5MEFKQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 883028f2-f594-4ae0-7860-08df5a58690f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:06:27.7244
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0c+2P2lYPqFHB5ZLPn3lgclWaUL37n5+PlJHXAvEbDeMz22AiJ99Sbb4PG5DDGw14e43Jd4tmFn2bdzydyo6Dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6641

On 12/14/26 12:05 PM, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
>> In other words, something like this seems like the right thing to do:
>>
>> diff --git a/mm/gup.c b/mm/gup.c
>> index 7d43ce717b24..4dab311c9607 100644
>> --- a/mm/gup.c
>> +++ b/mm/gup.c
>> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>>          * lock must be released when this returns.
>>          */
>>         if (!*locked) {
>> -               if (mmap_read_lock_killable(mm))
>> -                       return -EAGAIN;
>> +               ret = mmap_read_lock_killable(mm);
>> +               if (ret)
>> +                       return ret;
>>                 must_unlock = true;
>>                 *locked = 1;
>>         }
>> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>>          * lock must be released when this returns.
>>          */
>>         if (!*locked) {
>> -               if (mmap_read_lock_killable(mm))
>> -                       return -EAGAIN;
>> +               ret = mmap_read_lock_killable(mm);
>> +               if (ret)
>> +                       return ret;
>>                 must_unlock = true;
>>                 *locked = 1;
>>         }
> 
> Thanks John, if you want to go this way:
> 
> Reviewed-by: Chris Mason <mason@kernel.org>
> 
> -chris

Yes, great. Although, how would you like to proceed? I had kind of
assumed you'd just post a v2 of your "mm/gup: don't return -EAGAIN
to a killed task"[1], with the above diffs. But if you want me to post
something, let me know.

[1] https://lore.kernel.org/20261214091555.2661-1-mason@kernel.org

thanks,
-- 
John Hubbard

