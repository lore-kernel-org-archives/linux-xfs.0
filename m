Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797041849;
	b=1FP1F7B4zhBgkk3f5zeOVAQlaCus+qhC4YOiZheABDReCJMExUiQgMbt7YdYHR96rdH4
	 +vOqcp9liDoHswqtVoAgiVsP9g1gJCuQOp94SY+skgkwirmam4S9e8dqR/VeCjmK4NFbW
	 Jlnl+0k0l+IMQz70Ky2rP+BZwqgKQJN9Ka31cXQSsjNONcTiO8kpa4ziROT7AENSVUBN8
	 STFnS0y/2PTlHDceGznYCsNJNlnqoBQFYHqWPW/S6Hdz+PAXkOxgc+FNqeQ7Fsp6QG0ZE
	 jXSphIJNKMbyeJt+9EqbxN3KwsIlTHXDjruCGVjux+VhltQyXe4hj+Uardh7qATRDgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041849;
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
	bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
	b=vFERG1zoJOTuwi99SIEuqqe+c8ATpMdL0qOA+WNvdZX9iNue7otnydMLckN8W8h7uJcz
	 sSAIw2Uo46OwfDKZ/Cu5XTPFqfXRDBUrzEGCJNqS0Pzg17ZRtfhkIMK0FKJbi+srRCLJU
	 RRX8HA9lOSyDBCHn6fGgKrMyeE7KKth+3vDuDsaMscTbwZy1Ve9rkwYFh3JE7JYKeIfQA
	 SOslAF2IzsNpsOCUryRnP5V0EeKqe0yhAUrWivJJuvqHKs5+fGvBnCPjhim+omdmU9sZ/
	 ClqZfUk/ITFMryJFogWHZv3zsECRYSYH2VaZDqwMk1ky2ZwVQIREIxZ9FHeK0guBVgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c04H3chd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.0
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010000.outbound.protection.outlook.com [52.101.56.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DF7606A31A;
	Sat, 12 Dec 2026 02:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c04H3chd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nTe3a75yu5Fw6iPUF52z/4g51OXM39rk5y00+QnO30AEYOxxkkIn8fsqwhK+iFIaYhRrABcZQzXngzx0vQJJKrcQUbMqQlHOIp3QjFJHBE/yvJo0bPISYC+P63L4X0q5bLov0mL9IBh1/mtSJKmZZJUNNHkqjc1GEneaexYrKv0uchCR7aHBsVdfXBsXnn0d57bFBi1Vn8Dgjmh9aB1LfWWly+dMlIx//szCxKUmUXYWEE/II46Ro+m8VTeSmFucpe44+9668vA5DVx4H8ZAQ53WXwqMiq/AFi/eJNsdGIh1NS7aBqhsq8FaMR0Kj8s31zItSi8qtU3T69Zp57a2ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
 b=hK99zs0/5wC/LFrv+PLjvYgFCvno/eNRgoNVzqchAFf9SHwjy/OTON1Qk0Z0ODSxx/ADyz4g2NF5xXRh6WhG6gHlFoJOa+Td4syeA40dvXveH54hv+Unb/ont+roVQDzAntScxrvNv66BnrtOxwX1NjTfJLQ0AUTyLgtm+P1bAqV08UaVuYfvRsl251r5vE2+C1nxRDpzZoRgTqPvs/4RY7SLT5sjGQwE61UygUS9GwlXF+rGHebi/j+d11M4fFuXexAJ6l/T74FHfTDQTu7wnjGFZYKJZ27bAtUQ3gRxfQJ115pdjdir08VZiy1KlPEdbkPQPAmfaalAkhm1VBiWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
 b=c04H3chd37xsonPJK4eBeOf/laZCecCST60MEmIN2MI6BQCv87xgPmcK2+Lf5HyCjU5r+fO26jGAYOSW2L4oBGG59k0eaLwGQfS2k9EHonZtFYvd0p5ZVZNiktgEdtsPF4boWt4P3D6O3RMB6cwAimqKQvDsX7orcgabKsjGZqmy5eC25rByYzHOxcFEUWH83lt8EtcnuwTNxVETSQdstUXv+lPVm0j/mjfont1xZ1zuLDnUgxiDNXfjEyJLxDbxpchB8qrJFkmHTDMh9plFYebbMVygG8PE6/WXqULZLv4BpdmVlqIop5sZfmJdxaWVgSNUP42g/zSInapdr/QJVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB5606.namprd12.prod.outlook.com (2603:10b6:510:141::16)
 by PH7PR12MB8425.namprd12.prod.outlook.com (2603:10b6:510:240::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 02:17:22 +0000
Received: from PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057]) by PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057%6]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 02:17:22 +0000
Message-ID: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Date: Fri, 11 Dec 2026 18:17:20 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: Christoph Hellwig <hch@lst.de>, Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>,
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261211065803.GA27134@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2PR07CA0010.namprd07.prod.outlook.com
 (2603:10b6:a03:505::27) To PH0PR12MB5606.namprd12.prod.outlook.com
 (2603:10b6:510:141::16)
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB5606:EE_|PH7PR12MB8425:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a176a09-337e-4f00-6cf7-08df57f60e1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|376014|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|261026121527099003|261028144727099003|261021135927099003|261022105027099003|261022075727099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	b+dXEznjgzK5rcsZzZq2Chvmjh2K+GLFeGat7pdkztEmeBcxNlmPNubhTfGVWp6+kW2hZRpScGir5rylZsM2AcoVEcfudRhxUAvpDSHLqBqQQPnLoAtTYvKMlXZLZWgv8jSCBWPZnS1mLWHYp73boNpq4aJ4fsazKw6uKjVinA+zVgSRNcLEK1UOWM2Si+VvXafTtC6FBdpsiCU9yunR8DNM/xBT8ZmnJdKSusCidubGaOK3CpvnoFAcjP+WyFWEC/y1jY6FqoJqrOCTbRf1/SDSeLgyuR6QoJ9YUtBrXGqM092Mi9OG8s0emo0PGpy5a3+vBYPpZaO9Lz6XvEONZo4szE9ROQxXVndIhfiXSK9l9wRYFGYViwTA2BsR3sUrhBwwVUKnHudl112wRC0qQq7Pd1e1wqh2f3VqEiuNM3fPZj5vWJy+uKMLJuQqsJULk6LTY7uW0WOqnTg7hhJTTxI6tOoXOkKJRkgOs/vlRJcAiSTPBa0SY1LG+Sl5xvp0HLtdYJUTAfej8tcB7Fh3CL9iiwO/Uje6A87O+uR87CYIDoT8+BiIxeMbAGmFCJpi14+SbW9fPq8av2lHTKFydmmg2CdgC/WcGNNHDVqF/qwxKPWqnfV4iZSJ4gIawYxxdkYC7zt8TTpZ6yy9DnFaJoyYvk5U/uEsFVmVM+GDiPM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB5606.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(261026121527099003)(261028144727099003)(261021135927099003)(261022105027099003)(261022075727099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2VhbnlaVDk3SDJRT21FNFNtV21qaWpaM0pJQnlPeitSVUUva3hiUGZZbGFG?=
 =?utf-8?B?VnVGY3dyS3hwTS9UR0NQa09CU0dSdXYyK0t1R09jdXFReE5zbGpXaVVpWWYv?=
 =?utf-8?B?ZkhQbGR6cVcxMlJDOWo2Vk9kR0tuWHhUMGgzeEVidmJ0d005aVROYjc1SDRW?=
 =?utf-8?B?cFBKQ20yTkVMQkZMbHFjRWV2YzJZbU1ENlhWMHZJT0dHMGVudlUvQm1xN3lt?=
 =?utf-8?B?emtRVjVLSnhMMjJTMW8zYUtJc3Y5UjBIQTVUZVVCUW0yR0crWDhBSkhsSUhN?=
 =?utf-8?B?NjF4MWozamU3all5aXZGK3hNMUY5UjRqQ2xsZHJhVG1BU1RhVzNiMmtSOEJZ?=
 =?utf-8?B?cmVYMXIyTFlVdTNEdndldXlNbkN4aGQyR3VIY09QRXFkbFlJY1U0Z2ZYeVVy?=
 =?utf-8?B?UWVSVzJXT1EwbEljYlhxT09LNjlEZkxOem14OC9DQTNMTFBXTGRDd2VrRXIx?=
 =?utf-8?B?U1RobWZFZFI1TGszenVBTjFXNld3bUFmQVhiRC9BMUhzci95U2IzM2Z1SGJ2?=
 =?utf-8?B?U2Y0ZTh5cXVjb213bXNQTEJ3VXNVcGdQYWVYdS9zOFk2N0J3MHI2U1VVQ3Fi?=
 =?utf-8?B?MUZxdGMzWno4ekZERmN6RTJGRXh4TVlpZ09KaUxmelg1aEc4Qk9UeEpsa011?=
 =?utf-8?B?Ym83NU1xNXQrQnJ1b3ZGc1ZrZVdmQjVRanR6UzlMTitTalpWY1BOWG53RjdD?=
 =?utf-8?B?T0NPWk56ZkVLSytCMlVldmZwY2REM1NyNmxKODRsalF6R0RkWEZHbUpIN3l6?=
 =?utf-8?B?UXlJVUJFVk16WlBoZGVlRXJMeXdVbVl5NFY3T1hMYS8rUGtic1NmVFc0Vnhm?=
 =?utf-8?B?NHVHQ0cxQThGaDEvL3RqeUxkUTJ3UTJDWVlHeGZpN2RxL3BjeGg3U1E0VlF0?=
 =?utf-8?B?VTJjSVcxSDFHUjI2dTY5RUs5elM2WHp6dkw0VDRTSStuOWFtWXZwU3V4NmlW?=
 =?utf-8?B?VHdjamJRdmYyTjBDRXR1cTBsWlJ4bmVFV3pzVk9waFNPcjFNQ2RxM3NtOEM0?=
 =?utf-8?B?NjBoMFdtQXY3ZTNEZFFVRmI1RzBiZTJlWjdreU5NSlZKTG1zRG9uaFB5dmc1?=
 =?utf-8?B?N2gyN0hLbHI1ay9rRFlnSnhtMjEwOUdxeEgrejZRNCt3ME9mNGs3REZyb0VV?=
 =?utf-8?B?SGhLNmxPekpuR1NLMStFdkd3OWNHeWVxK21zcjVmUXM2MW1sazNYMllwWGdy?=
 =?utf-8?B?WEwrL0diNmoxSW04bkFweHNjRk1GN0xNOXREQzZhc003c0RLQjRQMEJSQWJN?=
 =?utf-8?B?Slkzb3VNUjJMWEtqYXJSYkVkRjZiNWhLRGJKV1YvMFpDQU1KTENoYmVDTVZQ?=
 =?utf-8?B?S2l6aWZxb0loWjg1RERQSDRaaVdZRTNhdGx6bnplNlV0Tm1JL21BeW9rblNB?=
 =?utf-8?B?MlVGUHRDQjVDeTlrQ01KbGtZWnhkbVhmQW8zNlJacTY4MUo1ZXhCajUzV3lw?=
 =?utf-8?B?OU1TbjhjQjdBK3g5TXo0azZIOVBDUk16dmxmeTFENEIxVW9iUUFTR1RMRVNq?=
 =?utf-8?B?Y1ZGZXBXUGp4MmhYZ2lkYkNsakVlaTllU1lVZURhSTNoVkNWbVBrUXNmdkFz?=
 =?utf-8?B?ZlFPTWpxNnhBT212N1hrdnJJUTZERVo3RDFBVk1LNFpMelphTUFUTUZ1eHM3?=
 =?utf-8?B?My9URzl2WEVTc3RpOGVjZmRtaTY5bGtzczRONE9xR0ZHZlY3ZUF6UjcrN3Fz?=
 =?utf-8?B?ZnEwRm93VW1kUXRUck8zR1RmMFBBT3JURk01M1RNbzhTQXliMzBlY09pMy9t?=
 =?utf-8?B?aUdMSlhPRzlMRndQcG04b2RtY1lWeitqUjdIL0RYQlprR3NtNVl1R3R6aHZx?=
 =?utf-8?B?RU5lR0lnVHpLeW5TYW1UZ1k3cmV4NG1Bais3bWlvZmZPOWtxTEFTL1JNT2RF?=
 =?utf-8?B?L0tkUGlkMXB5K0NCVEtsd2prdEFpYTdFd3hYbGJrOURnYzlTTXRHdGpKTWNa?=
 =?utf-8?B?SE9oRkNCUW1LT0MweHpDWXIySThuMk9JYTlDTFVDb1dadU9OWEl5SDJZUGhH?=
 =?utf-8?B?YWpCWkdVZERWTThIa25nWWVpd0ZyaGtNTFhOMEE3dTJxSVQ0cWlhL1VVdk1G?=
 =?utf-8?B?d1pzSXdlWUlweGJsZXFoZTdTZ2szcGFlOG5iaVl2U2ROK1V6RG4vV2tvbXFO?=
 =?utf-8?B?UEhlMzhUNmI3Y2h4S1FZdWw3TGUzb3d0d000RTliZG05UnNCU2g2ZEo5VVpM?=
 =?utf-8?B?TFQ1alhEWmdTejB0UUlFaksvd2NoaWlJUGtYWnBkZnVrN0oxRnZKUTh5MzhT?=
 =?utf-8?B?VHFVWEdOa3hZYWI0M3ltTEsyb2w2QW1HWi9GR3hON3hDRGZaMVc4eWF3UmRM?=
 =?utf-8?B?bEtsK3g0OXFrN050d0hselh6RU1kV0VkNlN3ZVpjcUQ1cWZTd0VoUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a176a09-337e-4f00-6cf7-08df57f60e1e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB5606.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 02:17:22.2138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FAULI3IB7TUhSlHnsAx0aJgWPy48e7kZbwLs3fkgTvzRzs3lxntAKhUYXCRnZbNMl+2WtScpmmXe+YjZy4aBcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8425

On 12/10/26 10:58 PM, Christoph Hellwig wrote:
>> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
...
> 
> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
> but gup randomly returning -EGAIN and propagating it up looks like
> a real problem.  A killed task should not cause -EAGAIN and this probably
> create problems for tons of callers.
> 
> Can we please revisit that design decision in the core gup code?

Thinking about this, I agree: it seems to me that using -EAGAIN, instead
of letting the -EINTR flow back organically and naturally, was in fact a
design mistake. Because it introduces an inconsistent, and I think wrong
return value for killed tasks.

In other words, something like this seems like the right thing to do:

diff --git a/mm/gup.c b/mm/gup.c
index 7d43ce717b24..4dab311c9607 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
         * lock must be released when this returns.
         */
        if (!*locked) {
-               if (mmap_read_lock_killable(mm))
-                       return -EAGAIN;
+               ret = mmap_read_lock_killable(mm);
+               if (ret)
+                       return ret;
                must_unlock = true;
                *locked = 1;
        }
@@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
         * lock must be released when this returns.
         */
        if (!*locked) {
-               if (mmap_read_lock_killable(mm))
-                       return -EAGAIN;
+               ret = mmap_read_lock_killable(mm);
+               if (ret)
+                       return ret;
                must_unlock = true;
                *locked = 1;
        }



thanks,
-- 
John Hubbard

