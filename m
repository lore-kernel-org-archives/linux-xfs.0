Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797900664;
	b=38xgMy5ToWu/QgZiDSfE8KpBN1RRFap3bg+cF5N7/q3LMVQnLU6yoI95NTCq6fmGjNCy
	 TQoWVoON6AGPbGiIKAIqsLT2y834cmRQimV+34QnSNRV2JJRC3VnWigK+mTtadOL6zSh0
	 2zUvr6/CmsYVBbtersdusu9L2Ch7zXGZYaA2XfHBjLd76XJqW6RxrDNWVcKWeIyQuobs9
	 MVNNERqTO76KGF4eC/RJOCNWl4aTU9v66qefkRAmJL04aoQhAP/oYoUp092I+DNyMRUtC
	 Cu1mqeFn60DDwiAUsp5BJLUAb1GMg0s+91UPsCaLHdPovojC6oZzVkT380AejTpTwAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900664;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0ai0bg8GHs+gI6Lyh4mt6Ohg2KyvXfJtKWWebyAUXuc=;
	b=n8hdElDVhXZcfqAeByI4cHtTgWjf0a2UbU2UmYw4WlFJG/uzRSQ1wq80ds2AD21HH8W0
	 jksf5vAset/P4sS7IVONplBPe3AeLlVB8BMj7Ep/p37nWQybTDYipVdEEikMBjJHCaU0O
	 UoiTrE3E1NosnOu81xo//q5zz610DvU6zB5dyUe72lq5KhoIwzGCGq8fWhBZdPJB1Wqul
	 QFigFNl/OKH3xgPTgtNXq5zyPqaXo2UvszqbigT3diW9KNJpTqugho81eJAsxy+J1bB0n
	 a2Ae9hT36a0sBOIkrpOifH5EDsxCyngRKlAA7xODB7xpDo9jo0JzrL/da5A2oJcg8eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hni1quwM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.66
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011066.outbound.protection.outlook.com [40.107.208.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C50606A31A;
	Tue, 22 Dec 2026 00:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hni1quwM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vqfj4LB8UM2rIUhz3GDsOLxRq0a2cUzdJeftrmuA5jjAkBVFeN5mX9VIEGPRObTdQUv1UjFSFMTPjVqL4Fw9WejblfsN3M9YOh7vnZvCtdhMSjPTpnxy7CN/95emmMl8DazGcpAgAACEe4E3MuDVDizUEHBUzeEC7FUA8JJo835O4bhmHGjsrJCxu4bJIZVW4gIhKMbkWPCayqlTi2n/CN+jM3VLUIkDhNCJV77mUFBEaQ2XG+FsTGvNQ34KoIVkWk/89tnz0pz6fjiWmcUZQ/9dk4T43YdEJYgePApelZYLMh0BP3xO8VlY3UbK0nq0iXNsEPvuzUJ+QcZEYPmWWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ai0bg8GHs+gI6Lyh4mt6Ohg2KyvXfJtKWWebyAUXuc=;
 b=svBLBh+YEp3c/HXsG+sEz59YZ85E94EbXKvrdghwBb/mktk5SQevqLU+0vPQ19rdak0omP5+7aaAMEvxd+oXtQEoPIXf1gxLg1slBTrbRczXZj5KGAb5WiiY9GE7kBRZ0OAsb+pPy0DRNsBWUDwM4h3txDEuAC1+kfMUe/I65IN9wFilhVf2h3gZfSdaK7WjGPWG38mzAYboYBjddx9pC3wTqLEow3iXwxyl/fDq6ANcgYqSbKBlkLd6f/M/2mwRrnGJwaRuwA1p2MVRicKrpzkpUYY5Cpv957ObEstkUgMo2JqVImz1hvVPBOhE3etcye4IFxOF3YtpvFe5Try+Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ai0bg8GHs+gI6Lyh4mt6Ohg2KyvXfJtKWWebyAUXuc=;
 b=Hni1quwMNmcK0HH+2NZVZxKNVUSGfY0tnKIiiismPbkekBqZq29Cmgc+vBiwndleApO8QX4hYTL9nORBO9zpyp26iqumq5/jGy4HZxfh9XuI53SdnhW8HzFYjFxOAro96mcrr7TmU0/0nDvhPiS5znNz9pz1anDHOlEPd0+s/OPBi0uTp48+SLzpJwqQ+UP8uJcqrtvhOc3Mljg/z4bTJZoSADVZdsyO00LM26/um8YfZwVnwNI8C+aj8tFfR09/ZQQleYNPTyGgjQx9gplpW1wR2U9UQZ+TjtEEMxHxmxMpD2AvoMZwoLgZO9C62i2EYPkRp7mnarfTuyKIQDyduQ==
Received: from MN2PR12MB4159.namprd12.prod.outlook.com (2603:10b6:208:1da::17)
 by DS8PR12MB712524.namprd12.prod.outlook.com (2603:10b6:8:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:51:00 +0000
Received: from MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee]) by MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:51:00 +0000
From: Chaitanya Kulkarni <chaitanyak@nvidia.com>
To: Josef Bacik <josef@bacik.io>, Carlos Maiolino <cem@kernel.org>
CC: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dgc@kernel.org>, "linux-xfs@vger.kernel.org"
	<linux-xfs@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] xfs: report if a log force flushed the device
 caches
Thread-Topic: [PATCH v2 1/2] xfs: report if a log force flushed the device
 caches
Thread-Index: AQHdi9zTx/g49daZr0iXlKB5VxokcbdoRUwA
Date: Tue, 22 Dec 2026 00:51:00 +0000
Message-ID: <5b014a4a-f88c-467c-b13b-dfd4f93ad4a0@nvidia.com>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
 <20261214-b4-xfs-syncfs-flush-v2-1-d7d5dbbddaae@bacik.io>
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-1-d7d5dbbddaae@bacik.io>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR12MB4159:EE_|DS8PR12MB712524:EE_
x-ms-office365-filtering-correlation-id: fb119731-cb72-4214-4f82-08df5fc5a5dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|376014|23010399003|366016|38070700021|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
x-microsoft-antispam-message-info:
 JFY8Ii8zARY2nb9FO3LaywQUYH/ZUtmOBmu8UekLwxuGdHz6KrwHbhFyfiWULRsXsW6iIW4mptQMCR9I8VSUsvwyFodmTsp+0SHER4m13K7PmPAwZFvnnI1MPmZ819O0kiVrpbjAoNkURCdFzgDue5k6N4fTzUaxxIXVENnvXBsTVj+UVQDymzsfbyHM8Z2+79l64BlLZKYIMDp32EUUBBs/s6P/CvOP3kTSOUsDJ1ClRLAi47UU9Crlln56UUxRFS6KjiU+ydkdWN/cr4rumESMYdNdd3a6Ios5PtKCQG90Pjsc806O0I/3aTBYxoGhnbdsOU/0QZ8pbNHFXEdTXjH9w+nWjqawrLKknY4WJYEu7MPk/XgAIr2xeMfFPQlNVm0kJPJH5898PQvhI0TdjplaV178ix1ymjC+AIgOxeIgj5g/CAsEzWcfYRNLzrJtlI6ia7Axd/5q1VKQA/jlswMrRlQ6AskHVmBL6fDqU2iUYIpLCF9O2VTsafnW6Zj1KLXEoPqwzoQVUw2HvO6hiOKotMQcCfqvmZl4cInDw4VEe2AjHNcNE3f3omDtMiD0gTcF0g+KrCmB+HUlbSlu7FAlUeVMk17LwtKqPXaZHXEmJGRoI74anc2Pj8UHjQpAngfd6Q+ztPQWwmZLbELBbYVdaptLg2FALJzqnktc1fQSG1wxzEiKfUNAcfG8CqeOuyM6g50X21EjDUkZOnZ7FYZ8UCqEJcib9OWmxtcsmAw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB4159.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(23010399003)(366016)(38070700021)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SVVGRDdhaWVRTzNrcHcrRC8yN25oQzJXZjhucFNhdTl4WTI1dytPYUxDSE1M?=
 =?utf-8?B?VWlTRWNBeG9ydzVRUTgwQXh2N3RtZ0FEdVR6NUhCeWM0d0J5TGwyWm5aay9k?=
 =?utf-8?B?Z2J2NW9qeXZtOHk5UDNEeS9McWhZSTRvZy9ERmdVZVpad3VhZTMya2NqWDZF?=
 =?utf-8?B?dFd4cTBhUE9Ed1Exd2dXbW5XRXNyZ2NsQ2sva2NWTWxJZWl1V3hmaVRxdENw?=
 =?utf-8?B?N2V6K1VmT2RQM0FDM2xZUFB3bzNoZE9WTjRQT2JTZjdGdXR1TXFlUCtRTGhx?=
 =?utf-8?B?dUs3Q3JLNVgwNGpIc2dUcHZaTkQ2VnpncmlULy83NGpaT0FhQllRZlJwcUo5?=
 =?utf-8?B?Sml0RkJvbXM3VFVwbm5nbThXOUdrdVFJVm5wcHZMTDJuNnRDYmxNeUNxZmMr?=
 =?utf-8?B?T0hMQXBpVUxuWmkrbE13Q1FmZ3hZUDRHYkxueENlVUd6b2Zkc0llOWVVeksw?=
 =?utf-8?B?ZU4rR05rS2UrTFBVU1grYkNiV2JnTGtQbVdoN0lsazZCVmZOZlJHcThNYmpF?=
 =?utf-8?B?VCs2WExIMmpCREVkV1hKd212OUpCdWtzSWRnZVBtMmdQNEJSczdybGlsSjZK?=
 =?utf-8?B?K3kySWJZOGJ2VVBEVlVJUzBiQUJoYVhtTnZoQk1FRWJDamlsTVd2SDVNUGpa?=
 =?utf-8?B?Z1pyYlN4NktIL2YyYjFXbHYwcWU3MXZQYmFyejR3NVFVM3lFdEh3bk9nMXVV?=
 =?utf-8?B?aDVXVTFhR0FlcW1XdVl3VjlYdWJQd2lELzUwSThRU2p5cXlpUElwNzFKQjRm?=
 =?utf-8?B?SkZVQ3VtWlVIeU9Fb1VDbGU4WmpoeWFhc3FIUDl2U1dGblhqMks1dGJXK2FV?=
 =?utf-8?B?Nm0zVlBqRVp0Yk8wQ052R3c5b1YyOCtDVjlFaHdaOTI4R2hsN214Z3pjdlV1?=
 =?utf-8?B?aEt6K0NJYktKYlh3MVpTR005R1BjenBzY0dqQXdmWDBucW84VGo4U0VRWGh6?=
 =?utf-8?B?aTkxZGFlUndpL3dqcmgzR1dZSjM2RVNJKy9PMDk2dGRmcHp1TWs1bGd1eHdp?=
 =?utf-8?B?UXJuSWFzOXR6V2NjcVhXVkNLK0x2Z2QzSlc2aVZIUjJHL2lHaGQ2T0RkV0JM?=
 =?utf-8?B?SlVRWldxMEhmK295dFBiVEJ6aFFqMWFXQUd1dzRxZSsyWitJRGdTcStINDNY?=
 =?utf-8?B?YmpGWW9NSnV5ODM0dzBCMkIvditzbEdZZ29udnNQRTB2WkpUQnNIT0hnWVN1?=
 =?utf-8?B?bVBkazRqYVI0SERHNTFBSE1FRDFpWlM4a2Ixc0RyOHlSRlExSWwyTEI4WW9i?=
 =?utf-8?B?SnBOczFualZ1aW5XekVGOSsyOG5pQmJDMmJJUDVsZkFjdnRCYStheGdTK0RK?=
 =?utf-8?B?R3Z2VXJmMEFLQUVVU3hGSkJOVU91MEt0Q1lILzl5R092SEVVTThGZzMyNTVP?=
 =?utf-8?B?dWZIakNFQVY0R0d0V0pTNnRRb0dJWUQ4YU9TbHhYTk9yZ2daUUVDSHlPQm5q?=
 =?utf-8?B?N0syTUs2eU9OQUVVWitvczBtWUN0VUlsSUVIU0ZkOVl0V1JZL2cvRFpSckk3?=
 =?utf-8?B?cUdnMU9LNVVMYVQ0YVdCYUp2V3hEWUg2Qm1jNmRiVHRWTlppellMbjhWOUlm?=
 =?utf-8?B?UWdHY2F0UGJoUStWM2tYNVNSeW85Uk94WjFKSklVU0tZV2FIN0wwb1Rva05v?=
 =?utf-8?B?U3ZROVRpT2VOTEhiQjdoU2x0b3ZuTENOalBrYTRRR0ZIeWU1RmJudHVDOXBP?=
 =?utf-8?B?bkM2VzlOT1lmOXRPZk9lVmswdjhMQVF5clg1c2Y0U250YlZGQ0p3dDFSb2Uw?=
 =?utf-8?B?Njh5UE9TaWd3WHN2QnhWenk0b3pWUU1Mclp5WjJCSG54MThBRWthZm9RWjVG?=
 =?utf-8?B?Z1l4M0pnUXV0VXZlbTVQMjMrcUVtZlZZS3RZV0hna1ZzWEhUTEcxa1NXdGxi?=
 =?utf-8?B?dElUWXVQbVZKK3BkKzh2NVhsVjdkeGhEeGh6ZG5PUlBCem02SDFtem10S3Vo?=
 =?utf-8?B?Wk9MdGt6Z1huWjdFMU0rcXF2WUtiVVZjc1RHL1k5N1RoVTl5dEg3UFZ5cWRj?=
 =?utf-8?B?VTZvcWVZVWRuS3ZjUVd3NUs4M3lJL1Q5WEVvMHpvWHhDbHE0MVBlNnR4cDA5?=
 =?utf-8?B?eFNYc1dJd2srenF4TVovWnhpVm5rdkd2dmE1akgwaEhvRjlPQndraHRVNDBC?=
 =?utf-8?B?TDFiVk52VWtoY1VrNUFOWFI3MXYrVEl2ck9NcDBLbForTHMwaGR5amVLNGhO?=
 =?utf-8?B?UVFqWFRVa29MTG10YnUyVmZvcG12bUtlUWJ6RCtBUTFJQ2sxbXJseXNrb2ZT?=
 =?utf-8?B?UTlmaGtIQzd0SE9aTkFkNHFndG5GNTJOTW1BQlJZWGlpTC9nUVRGdzUvQm0r?=
 =?utf-8?B?a2xybkM3RGF4eTdXbFZvcFM4d1ZGQnprWTQ0anFrcUNQemVUak1qTkxoS2w5?=
 =?utf-8?Q?IOIGw0PBc49wD5bhk9v5ZYp9KPk4Oc9qCU0Hf?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DDC16BC1DFEF5146A0C092EE40807167@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB4159.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb119731-cb72-4214-4f82-08df5fc5a5dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 00:51:00.5407
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 75Q004w2k6mH6gRuGZRn5ZrbHj+0BwnXS47UF6Fi88NNX4maAvbmfIZuIbKEEcCq4gHJGS4ZMFAsJRLIkfxaSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB712524

T24gMTIvMTQvMjYgMDc6MDYsIEpvc2VmIEJhY2lrIHdyb3RlOg0KPiBzeW5jZnMoKSBoYXMgdG8g
Zmx1c2ggdGhlIGRldmljZSBjYWNoZXMgdW5sZXNzIGl0cyBsb2cgZm9yY2UgYWxyZWFkeSBkaWQs
DQo+IGJ1dCB4ZnNfbG9nX2ZvcmNlKCkgZG9lc24ndCBzYXkuICBBZGQgX3hmc19sb2dfZm9yY2Uo
KSwgd2hpY2ggc2V0cw0KPiBsb2dfZmx1c2hlZCBpbiB0aGF0IGNhc2UsIGFuZCBtYWtlIHhmc19s
b2dfZm9yY2UoKSBhIHdyYXBwZXIgZm9yIGl0LiAgSXQncw0KPiBpbmxpbmUgc28gdGhhdCB0aGUg
dHJhY2Vwb2ludHMgc3RpbGwgc2hvdyB0aGUgY2FsbGVyLg0KPg0KPiBMaWtlIGluIHhsb2dfZm9y
Y2VfbHNuKCksIG9ubHkgc2V0IGl0IGlmIHRoaXMgY2FsbCB3cml0ZXMgb3V0IHRoZSBpY2xvZw0K
PiBpdHNlbGYuICBBbiBpY2xvZyB0aGF0J3MgYWxyZWFkeSBiZWluZyB3cml0dGVuIG1heSBoYXZl
IGZsdXNoZWQgdGhlIGNhY2hlcw0KPiBiZWZvcmUgdGhlIGNhbGxlcidzIGRhdGEgZ290IHRoZXJl
Lg0KPg0KPiBObyBmdW5jdGlvbmFsIGNoYW5nZS4NCj4NCj4gU3VnZ2VzdGVkLWJ5OiBDaHJpc3Rv
cGggSGVsbHdpZzxoY2hAbHN0LmRlPg0KPiBMaW5rOmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2Fs
bC8yMDI2MTIxNDA3MDgyOS5HQTgxNjdAbHN0LmRlLw0KPiBTaWduZWQtb2ZmLWJ5OiBKb3NlZiBC
YWNpazxqb3NlZkBiYWNpay5pbz4NCg0KDQpMb29rcyBnb29kLg0KDQpSZXZpZXdlZC1ieTogQ2hh
aXRhbnlhIEt1bGthcm5pIDxrY2hAbnZpZGlhLmNvbT4NCg0KLUNoYWl0YW55YQ0KDQoNCg==
