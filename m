Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030229;
	b=bHNqslEFnhWPItiR75g4aEKaiDPZLrUNcudvEVEkz+8TrUGDc9hJ0hudJwMrMuMeETsN
	 +o1DlKJvGSXgRI3lJDNdxySOFtW6694n2wZ9nyR/idea/+sjWjl3t8SQHo1T73aDDN6+x
	 xb8VVl9V2IBBWo1v7zpwQkndTAXqDEa8Wcwnu159yGnwRFpgqUGFdcKf7qKHG7phUMQpF
	 MRORwd/tGg6ujf6xE6emAjMnR1Vr31I3RP13VC6ZDm1I0Q0HKQEmSb5K4LKVxffDfxUIn
	 vFuHNpGfrkfA8gzhfGDKr7ToFnGqDwpEOYCGI9YNa1Q09PKAIq8bBI2W14vglKmOB5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030229;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=mlDIhD2Zrx2rjpoZC81JIL+xMThWTPw5/OYQ5gQMxzs=;
	b=cxQI9HFpDy9OK+HnkVaagLJN+l3UL0aZBlW1RlgsZbLe6rCZckxQ64qoRd4ZuXHqdTGC
	 4JWTTTuACDw6rXUvrme8RVZ6oo37jh9HD71mAGPnSII8DrbVY7PfhT6Xb/+hKSpbAM8Gm
	 ZquN6/IUArdiSOTyfvKvWCh/YLcc1Liuz5poW6J2iWrXkg60ZfRmal0AvnTxCFZ7EBc1M
	 rfz6xeDwll06PcmKLZrPAZgYKVHhdaC3jFMvoQlwiFGtMyCabuSzcgcMYTUzzKjdIFW8I
	 forapdfOIgJ7A/sKbM4wNTZ2quMHoicHYqzSP7Hyelxi3KYBILG3nFq44uCRSdq7D5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEBUNxTS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98F6606A329;
	Fri, 11 Dec 2026 23:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEBUNxTS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797030229; x=1828566229;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=mlDIhD2Zrx2rjpoZC81JIL+xMThWTPw5/OYQ5gQMxzs=;
  b=EEBUNxTSI9aODf5Zzg6rfUl34fVKxzocJIicJiRSZWpkdz6pdXtn8FFu
   Dw0MaR3uaJ05k43gQI416ESmHGFtD1u/AZol9wOCzclQlmeWh6UKE7VUu
   RJcjVaSU6W6efCYkRGdKUXAkK9KKNX9jMXPEGcXzlTVuHAal7X/TizGQt
   ElG+5zBg/el4iySmXJye9KoKX7oaDhzIDMSXkhXQPRKlyYf7r60G3Mf/U
   wAJD8gQV/AiwhjQoTvCdohCrOrfzYdH37y9LsXFKgqklCjm2H9JLp0iWj
   rA9wJv5s83TaM1xH6pHpc7m4iqmJv5T1u7pwFlgZ2BSlxGIY/3XWwlxER
   Q==;
X-CSE-ConnectionGUID: nPToBnS3QjuzQZjHghWiZQ==
X-CSE-MsgGUID: I+dmW0TWSbK5emb00BpamQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6040471"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6040471"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:03:48 -0800
X-CSE-ConnectionGUID: OYVpPrIkT6KZUGdhn1B4ww==
X-CSE-MsgGUID: JpcXnMcmQb2PjAWIFywvrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15772464"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:03:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:03:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 15:03:46 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.41) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:03:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mEE9OhMBEVFCXYzKz4Hr4MAfqhAlStNuXYXECw6WN8cuDIfhN1kvHc4b9qTgKG8IifccpPgWQ7wbvBU3XNDifh7wApbIePVuutib4dxD4UWo0C6A21bWUREeD38JTDylImHrLWDH9a/x2/YgTgnKncV+EejWEO5JOz6936h00d/AzsMVt1WPwXbW8Q6VEw+KdZbSL7r72k65PFs67QPuRlup/j3eBfaA0Ea7X74iHnHzpH3Zb+rPbesr1IaFzt4mQLDLUnxk3SQ2sb+C4vJ5VmmvYcC9/KnaL2bH0B4KZAGGG/okrC+BQkchR/ml4apTP1/pGvsQO0SYCICJ5Dv6mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mlDIhD2Zrx2rjpoZC81JIL+xMThWTPw5/OYQ5gQMxzs=;
 b=nn5B7k46FpUw5xhxNYNHO24lP8VUA0xv4x3Hp2gXeJXzMqduZLlemT4bQ9aH5dT+eXOQB9ThVTUzKQW3Y0OO7HzwYv2eHIp2XejXVAn3GURfLZJa/gPSGIuZZwWT8DX38ut1Y+nlFNCioCtxKKTIV6PaDiSesAGiQOgNYDYKolDKL/hyRhrwm1KeP+L4skmvYVM5Tom5GGAmJ/ExAKDItJ2X8sr7RpczOTjJQHbJZ3SamATKn8GKK216IUE4oX0IbK37j2IHTBJ1bIbNYjBeRx5J/vFxO76OY6Ql5XrK2qLF1C316d4UrVTEMBBJILO83VIvhLGEtZSkC9EmTS9xwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SJ5PPF263E38237.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::81a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Fri, 11 Dec
 2026 23:03:31 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 23:03:30 +0000
Date: Fri, 11 Dec 2026 15:03:20 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <ramon@echophase.com>
CC: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, Alistair Popple <apopple@nvidia.com>, "Shiyang
 Ruan" <ruansy.fnst@fujitsu.com>, "Darrick J. Wong" <djwong@kernel.org>,
	<linux-fsdevel@vger.kernel.org>, <nvdimm@lists.linux.dev>,
	<linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH v2] fs/dax: do not replace existing shared DAX entry on
 read faults
Message-ID: <axyBOB8STos-bqxS@aschofie-mobl2.lan>
References: <20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com>
X-ClientProxiedBy: MW4PR04CA0071.namprd04.prod.outlook.com
 (2603:10b6:303:6b::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::9)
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SJ5PPF263E38237:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f705672-3866-45de-00f2-08df57daf8f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|10067099003|261021123027099003|56012099006|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|11063799006|6133799003|4133799003;
X-Microsoft-Antispam-Message-Info: 7Gjk7grOTd2MZQuUABWz/dZK5/LvYRMHEfrsqN4p0l8Dj8ZlrP/8Ys4rKxgU9pOGjJXHdmLdEsgI3BL7tObn/7nBFqCz/YKrb2zaR6J0MjorjhNeJJ8ug/1s7D+ceJU+DZHkgRWUCpYw1LSKlYC2a5+2JyV+vkO+7/+aP7vijSrs5w6mQTavfi9LFhggz83srP7iOhJgyH8Vpq+SKOMl6fiFaBIFU09TGsyrvTbGKTQHL0OnQ7JdslGubQM2ZbNpUmL2nvEKNcYmTXcFFDagvfyXv1pIHmdpwUyUDyDgAzbh6+K0WMfsy0F14jMZ/yy0anAtMgqlvUebSRm7cZckkh8beF4WJZAzbMjfbqNrSPHGnCbO29Z2HsOOk20zCt+hIbc4pNG1RWYs5fG+zBmmjPO0E+LMnJUJiFIKcRnMk8dbM8oWuqmAQyuJzirYfx6+9Mv0oZB7u5DqS1S71Bq3V8PKdJK67NKBbhgfzKZ4YT6VixtgVY8U+X7muZ/stiyYrKpAMl2x+YEvRcESkp8PoUhU33Ur/ecXxaQah6D3f9/mLRWqLVx5gkfNl8QOuZnnifbyOpWhVuXWOM23eT+47mCF5dAQ4Di7WDOd74sHUjLC0Inzr+X7CFW/Z6XJQt1x
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TVQpGCEUz9P1imWLvUgLD/RDkrv9M7yvatbJyNH3FIGqE5uSZd4Oo1gMPjWf?=
 =?us-ascii?Q?Ghz+swAD47JKMjDQU783mgXSNQlue0D6BgA95SYTg/HaQTmkRCe7KRmfVm1B?=
 =?us-ascii?Q?ujEvpiOWypXRuqCpSKM3wf01XzV/sAOAlNHWBRKfmRucHb7sotEgcwe0K3rO?=
 =?us-ascii?Q?n6ySKcI6cThuThndPiC0D3P5PGpEb43pzHVg5SsURr2mXJsVp069CFWp+yXL?=
 =?us-ascii?Q?n9duXS0JyDUcQ1Jf0jzylbs/aSF7/Vf4Vp228eqZqKsr9pryudk4HefdJPPr?=
 =?us-ascii?Q?8dvzolF1/M86istOsXyQ3HWTE4mrmcNECX9TFjkl4WXYX4CI/O7X1HYuvlZG?=
 =?us-ascii?Q?ODyihufXXekOKtMumm8dJetrfqNfBBvR0aIBl46YOnf+MXoW2GDcBCTvv+Je?=
 =?us-ascii?Q?S5olvsd7gjbW0JFTvqbf81ry8qnogv09dLAfOj4rM/SZfDxhSONaRVi2vnMp?=
 =?us-ascii?Q?bY/lDMx5tJ+FidzIMZDgriOqKbvLdwgkXKd/e/nbzPQtReaNC41s476X9mpC?=
 =?us-ascii?Q?/9Wku/lEwx+6zr8WwiNNWCllh6K+oqjKaNXdz7R4AXk5LJMUX2K5PjTZOfvk?=
 =?us-ascii?Q?Wspj+yx8stvi8wDeKywkeOSfe53Aids28b8mebglQH3eaXn1y6gifB/wgx9K?=
 =?us-ascii?Q?0FDOqdxO1Gl9R3mtKwNrZtCLUlurwlz+aL7jsiph44eA/RYXkOnZNxwR2R/+?=
 =?us-ascii?Q?6cO+iZwnseKFtkVtzcBxNSrjatNr4n/cA8g/+QJYEjcq9nFFNPgOJPGbcEDQ?=
 =?us-ascii?Q?DCCj2xa+8Ki0sJnDQdVR6Hnje/GbzbJIy40zWnjh1kMqRINp1Ozo8XUZhiV3?=
 =?us-ascii?Q?v7iMhClTD/lfW8wQJZ7uvazj0jExvSP89ySLw3vdCezGrATHvwC31u0hDhdH?=
 =?us-ascii?Q?sLAIre5eQWCG//eUpZWD6psD9ILQVd8gtIXgY99FzflSRBanbgHJ1MyNRRmM?=
 =?us-ascii?Q?07/+1TjentavqUujyN4k1HO7ykgQeBwanVziRGVKymnHyGt2XtFwvB04tS38?=
 =?us-ascii?Q?zP1eWJzx732dCTZvA+2AakpTVdf6p5/XA6K+R3543yctmU653byxtLEW6O4f?=
 =?us-ascii?Q?9NzPzuVZFzPMAogjOoKtY92kBd89BjYW1nbWKaMOxhxZdcgquY1HKaWTFobA?=
 =?us-ascii?Q?TqW8oFoqGJO0Urw4KsGieRqZ4LYh2QiFP+CFF2V9Me/kUcERjvtiB80lAx44?=
 =?us-ascii?Q?2WQabVOsyxADJShEiGdQq2ZpDzL1E8LF6i1rBuSRngkfLu5mVc/x6A3yfFb5?=
 =?us-ascii?Q?JxUU2rGv7j1XOolie7mnf5u9FcISexFmz7Twm56s7ZUr2GHhvjHq4+IBX92Y?=
 =?us-ascii?Q?ngTSCksFTS840Y+XTkI8karEEtGl0WBLrfWVbug2wnu8MznAbpB2fkUZYWch?=
 =?us-ascii?Q?e1O9hB8qycKmhWoHtKAtXOXFFD4lDZgth94W2joKBadYAqRWyjilhKWzwij1?=
 =?us-ascii?Q?Mwyjnyc7NFOcs3smqDlSpeFjZvX6AN6XclDe6nc+O0DKp7BDcHFdcDle5Ur+?=
 =?us-ascii?Q?M9Po1sihhc83Wuhg+IageTDr1nmT1F39sJsCPSSD7PyGp9648CWmqG5Kdpap?=
 =?us-ascii?Q?S2VE0da4dV1alRUHDDAyfQXlmlBQEkzjRZtqrp+Txns8hG7Uqxj8HNT1k4Rr?=
 =?us-ascii?Q?1ReGt+Lii8tfLKDocCE4a1BGzjwaIfkNLpE02Gb9HYORJaI615/Sj/XNyhZi?=
 =?us-ascii?Q?gN6UoUutkPtbHkaL1XuYZdEmOD40PejZh0Sq7RbEhG1CJ72COFHhnWAID3LQ?=
 =?us-ascii?Q?DLwaJg+SiE9TTvbVGVGjCwNJN1Hw6mg=3D?=
X-Exchange-RoutingPolicyChecked: P+QrwiGVW9B34IwQ7hZFpisbwE8xCWT1yjpRo5b1Iua9kkw3iCSfx0Ua6wDFtjI6VLBR5Vgj0U2P78NsbA5jpVbEnpQAgoagKAXF8EV/UsO/yjIkZ74HcWVtXU4ZQ3//mL3kIrwhE9EttF93o39lBoEJVGoXNZ3+vFZoZzHTugCwJQvQj5lNsWfyI7iGUJHGi1StxAjxDHbbNthJNRo06ZG2fwWE/FeAfB8yUfE3/L93Ci3MBFDT3fgv9TJ5EmxQ8FIhivFOhhNuqcAumiFTCdEvYIkizmtYN/M01sD0Q8qOrRuTKgLC8Rq90yi+5B08h7WdzAIectWQ0wp+PGaPnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f705672-3866-45de-00f2-08df57daf8f2
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:03:30.6952
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbEopWlC8A3lOLxYaj8M7pbhOPCHhEE094JXcjPRbqyMMDRxWOf5RKHrSoD3zpB+/J/WI0GO1zKLVh4TN/PaEsWQUrthHXqAIbETFDnS4Bk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF263E38237
X-OriginatorOrg: intel.com

On Fri, Dec 11, 2026 at 07:26:51AM -0500, Ramon Nogueira via B4 Relay wrote:
> From: Ramon Nogueira <ramon@echophase.com>
> 
> Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
> shared") replaced the write-only cow check in dax_insert_entry() with
> shared = iter->iomap.flags & IOMAP_F_SHARED so that
> dax_associate_entry() receives shared=true on read faults of shared
> extents as well as CoW write faults.
> 
> However, unmap_mapping_pages() and XArray entry replacement were also
> switched from cow to shared. As a result, whenever a filesystem sets
> IOMAP_F_SHARED on DAX read faults (such as XFS on reflinked extents via
> xfs_read_iomap_begin()), every read fault on an already-populated entry
> zaps all mappings of this file for that range and replaces the XArray
> entry with an identical one.
> 
> Two processes (or distinct VMAs) reading the same page of a reflinked
> DAX file then ping-pong: each read fault unmaps the other VMA's PTE,
> causing repeated page faults, XArray entry lock contention, and TLB
> shootdowns. Furthermore, a PTE read fault hitting an existing shared PMD
> entry unmaps and overwrites the PMD entry with a PTE-flagged entry.
> 
> Keep shared for dax_associate_entry(), and restore cow = write && shared
> to gate unmap_mapping_pages(), entry replacement of existing real
> entries, and PAGECACHE_TAG_TOWRITE. First read faults on empty or zero
> entries still enter the insertion branch and pass shared=true to
> dax_associate_entry(), while subsequent read faults leave the existing
> PTE or PMD entry and other mappings intact.

Hi Ramon,

Testing this I hit a SIGBUS on a read after a 4K CoW write fault into a
range already mapped with a PMD. The read completed with a WARN before
this patch. It seems the CoW fault is still replacing the PMD entry with
a PTE entry, that the subsequent read now keeps.

-- Alison

> 
> Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is shared")
> Cc: stable@vger.kernel.org # v6.2+
> Signed-off-by: Ramon Nogueira <ramon@echophase.com>
> Reviewed-by: Jan Kara <jack@suse.cz>
> ---
> Changes in v2:
> - No code changes; resend uncorrupted via b4 (v1 was line-wrapped by Gmail's REST API).
> - Pick up Reviewed-by from Jan Kara.
> - Add Alistair Popple and Alison Schofield to recipients.
> - Link to v1: https://patch.msgid.link/CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com
> ---
>  fs/dax.c | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef..de3931788 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1078,11 +1078,12 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
>  	bool write = iter->flags & IOMAP_WRITE;
>  	bool dirty = write && !dax_fault_is_synchronous(iter, vmf->vma);
>  	bool shared = iter->iomap.flags & IOMAP_F_SHARED;
> +	bool cow = write && shared;
>  
>  	if (dirty)
>  		__mark_inode_dirty(mapping->host, I_DIRTY_PAGES);
>  
> -	if (shared || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
> +	if (cow || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
>  		unsigned long index = xas->xa_index;
>  		/* we are replacing a zero page with block mapping */
>  		if (dax_is_pmd_entry(entry))
> @@ -1094,7 +1095,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
>  
>  	xas_reset(xas);
>  	xas_lock_irq(xas);
> -	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
> +	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
>  
>  		dax_disassociate_entry(entry, mapping, false);
> @@ -1102,12 +1103,13 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
>  					vmf->address, shared);
>  
>  		/*
> -		 * Only swap our new entry into the page cache if the current
> -		 * entry is a zero page or an empty entry.  If a normal PTE or
> -		 * PMD entry is already in the cache, we leave it alone.  This
> -		 * means that if we are trying to insert a PTE and the
> -		 * existing entry is a PMD, we will just leave the PMD in the
> -		 * tree and dirty it if necessary.
> +		 * Only swap our new entry into the page cache on a CoW write
> +		 * fault, or if the current entry is a zero page or an empty
> +		 * entry.  If a normal PTE or PMD entry is already in the cache
> +		 * on a read fault, we leave it alone.  This means that if we
> +		 * are trying to insert a PTE and the existing entry is a PMD,
> +		 * we will just leave the PMD in the tree and dirty it if
> +		 * necessary.
>  		 */
>  		old = dax_lock_entry(xas, new_entry);
>  		WARN_ON_ONCE(old != xa_mk_value(xa_to_value(entry) |
> @@ -1120,7 +1122,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
>  	if (dirty)
>  		xas_set_mark(xas, PAGECACHE_TAG_DIRTY);
>  
> -	if (write && shared)
> +	if (cow)
>  		xas_set_mark(xas, PAGECACHE_TAG_TOWRITE);
>  
>  	xas_unlock_irq(xas);
> 
> ---
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> change-id: 20261211-dax-shared-read-v2-a8da537939de
> 
> Best regards,
> --  
> Ramon Nogueira <ramon@echophase.com>
> 
> 
