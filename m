Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269100;
	b=tabaOYEl+oUqoy3LtqlINbX3/segRg9JY4sOA5GMJiFre+0dEcYOiYgZ41eRj/wGH3Rj
	 lts+0iSUkyp+UD4BewBC21FAZxFdXCQ5qRV2RQlB0hSR5xpNvDbJcGR+qsozuWQrqboln
	 tTdocMEkXdrJZzI2Rh8Uj7XZEdz7c+2Cr6gNET2gju1HOCO0ePuLRVIJFcfymA+nPqWDJ
	 12KD3HkdxJhFpEGrvIfii3TOgHw29Jk6GRWmAVNI5VxLemtpc+o7c2NeDvx8yXw5SH6ka
	 JD1wjYKdOrJSkBtI+dHuN3il/77VPoIr8CNjTLTviU/mTxkDhw5kCdRaB3V0dd9V9xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269100;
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
	bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
	b=XNIrPG8Pg0TVoOoaF9sE8ku5W0YPSJ1t9OZwCIt4dYw809aTucY2HAxiRQqC/X3R0wiH
	 +XfuGmnB/+LIsn6MYg+oC9hC39IyPLZoMauzfUiGERxR5cbUospdlbuzUlbeSXi+EOaUm
	 m6Vmz3VvaXKmF3QzBAl9wc/b+/x/hIKbBf1sOzrm8vqH+CVSphcT8a3kGuMKYLO/NjkxZ
	 V967wnrMeN/z1PsdjYXRDTkOeGzKmk6RTLbI7SB3Tlt0DonTwtcApz2FCvpsogcGra6yY
	 KFVdO7N+/CJGHHFUuUTh8nejXyxIAoO8g/Zy4Fa/8hsIRTX2gMIxSKO5pk4fjqMGPog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F8IsbqZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.5
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011005.outbound.protection.outlook.com [52.101.57.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C9606A31D;
	Mon, 14 Dec 2026 17:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F8IsbqZZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rwfq/TJVIDO/eV7YdasGjaeAA9Ix39ccnq3aQUS2ol8t2m4XHqah/quFULF4bQJilhCX/1QVZR/mGzWxfIEI+VbOBYnVMHs8klmI7xFKfsFNoNhup37BMGGycZ4D49/MGpO6lbgnq2K5XPQEYhB2OVF+mWyLQxjofXzc7Y4wcCsgqlK0eEGQ14gs9pmluz/AYfQeyEr13+Oj3Oe2u6MGmyZcYiW0mnBCqxfplwmfZNQrBxGQdGAqsDKuV2TpzKS1PkQC0BkBj0vDa1RMrHTnotXHhI3+U6DIddh8r7SfX1xE+bkChB+BkoZP3J4qFflNEH/ybh51sRM0P1F73Y+HRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
 b=i5Gal7iqcIhaAKJuCZAXjZFL6ow94M8Fkq2f/sqJ73JjQwb3Z/KE4uLvpNjtjF61gVD6EJhDfErgR9PX2XlPfNkqhGVyjqC0Q6+9qoFHZU0J8EX7r83UlOPTp2Ya+6aKzFdkoR5g3nsJlCfDM1qYQHkyqaFeq+Vu68SFPjQIJ5XfC+NTS430ilHxeou7YxmstrKkbzcACQekjYDeIhJApXohTHDUg9nMG6zvQkFn/DJSjVXFoGqx/4oEDyVGW6HPdhBcSv8GQTLIR0e40ffqDMrxAub3NFBeojHPGXv+BxsCE9y5MWcy9bv2yUhbohnP0hxrYRb7MjqEnAEp/1AMVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
 b=F8IsbqZZDbqeLix1DEn+TNX8zOvmLQiQbb+GbfrS3+wSUy2fWLUb4dyn6VSdtjxX2t1KWE/xr6kmCvfYVgwIczIVc0w+PLKNXzt+RmpT9DQLIAe/Omo4Adm8C1dRhp9bI6RrOBTRYR75Ilnp2Bu1YciE55CquSZ+zZS5akr5rQ8bM4T5Tf7dAkKgzS4sKtwbeL6NupA0p2N3fyDRbgngl3gn/K/Prfy2L1vbrJU9RJ+kWhAjZPz3peauRMh07iHlkd+HxuMs9Tm2wu+D02S0yAhdWDvTriI9kE/ZEVHPXe0FlU+PkCNroJRm6TP8buwOpeZ70np8j6iJ+zawtaI3Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by LV9PR12MB9759.namprd12.prod.outlook.com (2603:10b6:408:2ea::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:24:51 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:24:51 +0000
Message-ID: <6eb7c6f5-5c66-457f-9e48-8ec4a00178c0@nvidia.com>
Date: Mon, 14 Dec 2026 09:24:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
To: Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261214091555.2661-1-mason@kernel.org>
 <ayAUTgW7CfRllsxI@casper.infradead.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <ayAUTgW7CfRllsxI@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0010.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::15) To SA1PR12MB5614.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|LV9PR12MB9759:EE_
X-MS-Office365-Filtering-Correlation-Id: bf9a113c-fecc-44d5-c873-08df5a07295e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	c7RtHN6dWB5A1k+c9Cw/eQ4C+ihgTodz2WfUuAyYSrFIfQ77/KIQGDK+3Vd25KjiD4cq63MfDB1H7uaH18wFgQXj4WocXAnVyVutGgPNcrAZ3Dy+YoHpCrQKbiO4YBPc9s0QA2msJFmZ8drSz/c1pYSl1VTW2AnYY2umn2FpbdSmjj8uSvLcsG75uJjZmnjOIffYfCT0jwo6jTKTiMoHWSW0d699LgQbWy+h6bdO3WXHg8qaub7o4XUeuGTL1qEinDeYwDXDMXzRy9FNbdix1npHoZ7FhGqLiSbobcp02Wx1baisuNI3bv+ZJ0xWVrypXgoJNJCzLCb4gb6+kBoOReYidSCZeK1rvTF7EVDbeNEzpnJb/DRiQ0HfgxVHxEkBByewwez3L7s1Dbv4pH2R8bmv3h9X54xUcPBzEDFkRU/Lr+ysb1uxYHaY9Avh11A6LQMOrzA8EqeRgeK5zvgwp/sp4yj7sAkTHBp03dIg00kFYZSZ2bT+AQOeJ92MCuR/o4VSh0l7UzPzJAFdmps2Gx5F+Js/G4SPdHMtsO9V+AWTfJOeQR8mguu63nw9SNDutuLLq6QZMa/+s6Jt3rWQQ4GsMMp33KZGaWrrpvE2SxGmdyHh+BUfWo71QpvDaHXxZqjq6uCNgsrsLcERxNOLuKPEm7L3xPfT0H6y/cmKGmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZCs3ZEJSQkZ5SXEzdXJ4emhocGRXRElQdXY0dUtJZUxRR1FOdnFYYXRBZE5r?=
 =?utf-8?B?aHJmcnFMVCtkSnk3WnhSY3k1ZUJHb0dXKytZYkJOdkZSRzlQNnIxZFNsM0li?=
 =?utf-8?B?Z2krOWVUeEJWVFBaanhaNUJTeS9LdHM0SFJwOVpyamRVMUc2WFJQNkpTRXVP?=
 =?utf-8?B?c2VCT25hN1JuT3dRQjdGMlRqKzltSS9wcERLOTJqNGlKMDYzeUpiVnRBdVpz?=
 =?utf-8?B?NWlOUFhKK3lHU0lBU3hHUnF4OVdMY1ZVZGozdWRyYks5b25MczNiRk1MUnR6?=
 =?utf-8?B?bXpPMXlXRDUxRklFV0FSVThUNnFTaVk4b2FSY3JXNzQxQVZtMnpUMUVLaHBk?=
 =?utf-8?B?SDBGSHlUaThReCtha0NoWUZpcG9nT1RjNktRWjRnYUVWc01HTnVsY0FHUHFW?=
 =?utf-8?B?VlV0R3ExRHY5cVQ1emMydTNhbUFDMk5CdC9yQ3JjY2ZGMitDWVBJc2tibldZ?=
 =?utf-8?B?cTEveFllajhIcW1WUnFlRWxVc0dhc2FtNmtZY21nOXJoT0RiNkhPVzI5WHhM?=
 =?utf-8?B?OFhmdVd0ZHo4UGROVGFydFAzREp2NlBLSDRoZk1tNVdYMm1OVTg2dzF1bkUv?=
 =?utf-8?B?S0pIazZMc1ptYlAxU1dYejk1dGR5KzZQU2pNWGt1NVh2blFBdXFUMmd3cm1w?=
 =?utf-8?B?bmdTc1NKYTIzaS8rZnlWSG85RzE5NlpoQ0V5Wlo0QUFhOHp0MEJRQjA1OUFO?=
 =?utf-8?B?aVFMdzVibmJyWlRycVNlRHdLZld3bmErMzdqTVd0M0tySnB0UlN3ZzVYRDFQ?=
 =?utf-8?B?bnBaTTExcWFnSXFmbTArekhzSXl0cTdXeHNITUlPUlhVc0Y5bEFNT0NEY1ZR?=
 =?utf-8?B?VUxjZmpkSnRqTWdHdDhrOCtoYW4wckM1ZWU1ODkzbXIydG1nMktzTEtZTVdy?=
 =?utf-8?B?NFVHQWE5bVhLdVFnb1RMNEZ5RnlrSXV4azZ3aVhCL0hiZk84RjBSN29aSTd2?=
 =?utf-8?B?K1lZU2htTmM2YjFRNXJtQ2VVaVg3R2p1S1J6YjZiWUVrQVptRjhXU3BEK3p2?=
 =?utf-8?B?czVVOEJJNis2RExwei9Fa0ZBbnF0R2tNS00yancwbVd0b1I0NDFWS1VuYS9u?=
 =?utf-8?B?YVF1Uk1jZU80cHIwc0dXS2VMTWJlalFyTjB5QkFacU85Y21WK2gxZnZ0cjlI?=
 =?utf-8?B?RW14OXJ4SkRaY1hKbE8wYVV4Z2tBT3pDWFo2TmRzWFc5dEd1TWQyNC9wbHlj?=
 =?utf-8?B?ZW1xK0NTRUV2MlhZd3ZGalg2R21NSjBNWUVlY3g5NEtZM2NQZ2I0S2tUam9S?=
 =?utf-8?B?YkxkU0JZb2cvR3UvYlp0VEpKUG5tOVFub1JVcVlleElGbkIvdFlFMzlXVzUw?=
 =?utf-8?B?MDkycytWQUVuTnZsMWNaWllySkd5L29vdjhIYWtVWVFLdi92Y1FlZ0hra0Ir?=
 =?utf-8?B?Z0lyaXFkOFNJU0VHYjRWUFU3L2tvTEo1d3YwanJwNHZkMFNXYmtyQUlEOWUv?=
 =?utf-8?B?NmZWeGVBQ0JyY0ZHZXd4cVcrM1E3cGRzb1c5STVFdHB1aFlhTUlsVjQ2QWNk?=
 =?utf-8?B?NFlxaVBMeFM4dU1FTldpeHlOM0oxZjFIL2IvcURUU2pxdldmY29UdEpBZjcw?=
 =?utf-8?B?Mk41ZkY2Q0J0UUpCcThxekRtbmxOVmpSMnZqTG1HQ2NJOTdHSmZrQkNvbGpz?=
 =?utf-8?B?dW9GVy93ZlJrYkREWExnUVlhT0ZvaCtpTjRsbEhxR1dCeDEvY3RyTTBaRS8x?=
 =?utf-8?B?M0hVS3pUQ0NFV2lCbVdEQm9RWk5BQlo0SlpVQVdQYXRqT3FsQ3daVStMdE8x?=
 =?utf-8?B?NkZMRGRwdnFHUHp1SGhYUDZJVWt6ZmgvcXBnd1ZhUUZzOU5ZckNYdldYSENS?=
 =?utf-8?B?OVg3YVQ1eXZodXNwNkVhZkF4NlAxUkw0eFBJZGdoNU9kbW9jc0UxUENBRjJq?=
 =?utf-8?B?ZFpHOHBGRHJvbTFOUEs0aU5WWENxbDNKL3EwT3pqUFpHUG9vaEdUNFZBMFlJ?=
 =?utf-8?B?NDA4MHdDb0s4UkY1WGd6TjJPcWVMTnkySDRBZm4yVlUrb1hkK3pNVnhPR1lB?=
 =?utf-8?B?U3d3eTFtQUo3ZUdiK2ZybWlqazl4eXAyQmVNMmp0QmE3M3RDZlRmRWU1ZHEr?=
 =?utf-8?B?allxbk9tNEN2eHFIOTFLeHcxbXd4cnk2S3M4KzVDTlpwcktGR3FjK0luc0R6?=
 =?utf-8?B?VEJCUE43UWVQQUxidG5IQnBVa3ZYVlZnM0x2QlRVa2JPbGQvVkRpYnNUQUh4?=
 =?utf-8?B?a1JqMGlUUHhFQUlJa1kvS2JuYkRyd0hCNTlsK0oxeVB3UXVtTHhlcTV5bzJL?=
 =?utf-8?B?RDAybWFidXhPL3ErKzMxV0FvS3BrQUdUMGthTzZ5ZFg4SUJsbExHY0VJaEE4?=
 =?utf-8?B?aHQzenI4anlTUG9nbHhHNHFzd0hhbUdqTnVpMHlVNlpXTUhOSS91L3pGZGd3?=
 =?utf-8?Q?KWtsbon9SFik9FJQ=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf9a113c-fecc-44d5-c873-08df5a07295e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:24:51.6921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w9wkNTqHT/ixVD8sIV+Zbp1VK3BrNSzbMbbsVnmmbMzEoSvOCBXWY3rpBcSVjEw7WcslL9iYA+ZynLvBfFNGJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9759

On 12/14/26 8:07 AM, Matthew Wilcox wrote:
> On Mon, Dec 14, 2026 at 09:27:12AM -0500, Chris Mason wrote:
>> @@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>>   	 */
>>   	if (!*locked) {
>>   		if (mmap_read_lock_killable(mm))
>> -			return -EAGAIN;
>> +			return -EINTR;
>>   		must_unlock = true;
>>   		*locked = 1;
>>   	}
> 
> This is a perfectly good fix, but it was written this way because we
> return a different errno from EINTR.  It would (I think) be more
> idiomatic to do:
> 
>   	if (!*locked) {
> -		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +		ret = mmap_read_lock_killable(mm);
> +		if (ret)
> +			return ret;

Yes. And in fact, that's what I *actually* suggested [1], too, for both
locations: forwarding the exact error, rather than presuming to know
what it should be in this case.

[1] https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/


thanks,
-- 
John Hubbard

> 		must_unlock = true;
> 
>> @@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>>   	 */
>>   	if (!*locked) {
>>   		if (mmap_read_lock_killable(mm))
>> -			return -EAGAIN;
>> +			return -EINTR;
>>   		must_unlock = true;
> 
> (ditto)


