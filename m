Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796954477;
	b=VFTwQL1wGMqzqRo4PQ7pc/ZGFSjGxc6dVQdIWlVzwG+PuxEujWMb4OpG7+phvtuLY54O
	 w1WvH/0LRoNcRy1AhKONEmrDio9nxncTu8Y3Wl+0vNQca562C/57W/g+/pbDHGfzJiecb
	 kF5V8v1ho4yL14ztJQ+rtB7DFx6yv/1Mkk1rzBvtuOP/nutIwhd5DUpNg7kmCJzPE8q9Q
	 +vFpVDOwxK9cxh09oQmGgo200y9Z3ryEvWlfI281F5KUExdIXlOdgOoltfU8Cg/xfpGZj
	 7j359jIbjxufpwm0GDvHsD34k0vSjNLerFcAWrStQNtOf5zQ5l0Z+WIhz3Q1iOpHM/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954477;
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
	bh=SjUoq8FUx8rYH2YISkH1qUsiV25CjNfWDHLvjWTpEv0=;
	b=lVq+KRwRHVIKcQPmwHcEwpmofeuHeYEJic3EIm2yhpuJfkFL4P5XCeQUVlgX1adYYxut
	 IR+g72veqco8Ai3pVAYtiSE68TN11PjCsrGCHK/lSYu9Oihe9aFZumnLdqyOd62/QR9zy
	 Mk2BfEzmizuUXRFop1A8gokyjmM4wAeEwCOUFWewi6YiAO/UuqucQhHv/Kh4AcrnMMQMg
	 Wwoow6xJ3UdbDwX6Yoj4sPHbF0T/6TFHacPpqhtTBrsiJVW8vnj70LuZUsxF2e4erkIgP
	 sxWzK0LsC2+eQm/eHJNE9sAi17pyZKoiilQZg7IaKgunBOEaN1Tf7EjMeKjoMAXMYCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TqzC4vdy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA14606A31A;
	Fri, 11 Dec 2026 02:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TqzC4vdy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796954477; x=1828490477;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=SjUoq8FUx8rYH2YISkH1qUsiV25CjNfWDHLvjWTpEv0=;
  b=TqzC4vdyWDsglk0eu3qEqWlw8H5/zi1dzdy5poFofEx8jAx767/S/jIS
   oueUefZnakqKJOmSdWldfmOEiXvfrd2NGRMdxkp+R59rxXU3T4tUYKKVd
   RKYIaKNyFNhKHWrDvyCdoffsxINtoEaAyjLLijAaDwJc5QkMQqgHv3+mC
   p0WHjpUdYnYCeSewxtsHjGKXwGYPDZ0gbN0H6bgcBzBLSpG8cF4brzLXR
   dW09S/rRE5lTSqvivZVn69cxbP6JDqUSWcwEbhTifjAyrKJI19o1BG7L1
   HkGQ1kf4tI9pgTb9YndrKBYgR9ePtnPmcbAZWfD1BwhlObOY0nQRQs7bn
   A==;
X-CSE-ConnectionGUID: sTWH92MnSo2SXWmCq0FSEg==
X-CSE-MsgGUID: 9BgxdR1hRhCd2ZePTQA0aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5899387"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5899387"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:01:17 -0800
X-CSE-ConnectionGUID: jZRbs9y9St+T8uEIf11Ytw==
X-CSE-MsgGUID: LNYuBEyQR66Wg6k1wLLk4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15623222"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:01:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:01:15 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 18:01:15 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.58) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 18:01:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hpYEk/QWIUbMs4eXI4PfDD3IWLgIr0quyv8RXVVVeDTDv4HjMkYJnjUmnci3UA6LAdvLtfy8LQn+Fhvo+O+AkeN8DaEAh2kDtTLvxgpFk6um0z8iB0g7wfzKckp9LB5I9ppYwdWNIQ7hO4/nCG4hcbmc4WI2toy3WL6f5+KKkNI7+0qk1Sr8yjCbTQfz6/eNGiibEO/rgW6o1SFEJu7cZlZug79ddx1vNoQkYX1q7cnezWJuPQCsYaBHcOVsA1MsJYHjH4XIBEgv7DtM41xmQ53kBNJuCF5t3IH4GpSBdLMz3CQQftzWKLZDpPUWyhx3Jj8BAHGZxiVTbSHYgylLxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SjUoq8FUx8rYH2YISkH1qUsiV25CjNfWDHLvjWTpEv0=;
 b=OiQY06ck+7QBv8zpw90HBy/2OTQECQgNI1aYAS5euIJ0K6vhmqYUYAykaT26nghXes52dnDQF9DNhlXJNIHvcJ7t2Dqt3dCVk4P/cdYHMmqzJrF+sK1MGFx0ylmDlF4s/SbSIhwDwFDsGuWuz2M1fHk64nQnwU4LmKYrBEmNdS3sprEnng81UC3ZY78kJdF6iS0/Z1ZkB9CZjRxrUUg+gAB0RDM7VYb0UCqsF5ilMTwFyGqi1O4dGkdC5937rZz+i1d+UKz9J+geEBBW27FqcVx/1+jM/oDNJ1XFgE9D1wSXcVEg1udxwCI+NILebXRPub/8xw0hssgp2m/VJntweA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DS6PR11MB934713.namprd11.prod.outlook.com (2603:10b6:8:4f7::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 02:01:07 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:01:07 +0000
Date: Thu, 10 Dec 2026 18:00:58 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Ramon Nogueira <ramon@echophase.com>
CC: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, Shiyang Ruan <ruansy.fnst@fujitsu.com>,
	"Darrick J . Wong" <djwong@kernel.org>, <linux-fsdevel@vger.kernel.org>,
	<nvdimm@lists.linux.dev>, <linux-xfs@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] fs/dax: do not replace existing shared DAX entry on read
 faults
Message-ID: <axtZWjI-IGSLfuke@aschofie-mobl2.lan>
References: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
X-ClientProxiedBy: MW4PR03CA0009.namprd03.prod.outlook.com
 (2603:10b6:303:8f::14) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DS6PR11MB934713:EE_
X-MS-Office365-Filtering-Correlation-Id: 73fe3b89-2a22-421d-0595-08df572a9ec7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: awnmQbMC9rPimc3sp9LwfKdsO0Ft8A+obVF8mGxLX79iubITmj1iQIKYnzO92k6136dFhWEZqsLmL2/ttbUlpZaNIIlizPbm3cmz9SDdKKAOuf9w/S6I1A4M6kmRmPBCFahWGsctP7q784gLKgVru+wWr03mR1+YowQ9IxS362r4YWEjeawHULn+dMXdcYKX6jOk7W8tE6WTI2f0a5mYvwFW5UEw8AQirlXIKpNr0ydZDUUB4iAWUSA17F4DK7nK6F/9UJXMrJ6Jt6G51E4I1w4885+nqFP3oNLOC4YOaH1XaUEXPQ535OKinW4dUeQZB75Mzp7QuLqU06H+ps8n99Q4E60GiwshD2TDimXJKMUKbLJ4ork8xLc6Qlmm42iq76Sh27tDTNtKTb6eG+sicwGf4vrnIzrEYdEexCCt0K/dFgHPdw7X9YSLOA8l5Kwm7deRRukxBj7zNPIFmY4XR+tB/QRKjkOlT7Dwh+h/OjpfFRbQc8IgoXk96TRHrIjgBDEC2IUBwkWruG8m1dPHQIJqCDsHuT0vdgEKWnitvpYK3DTGXdMMCFBZTaf07hJjHf4alJ2TxALiP+AT0/LqJIAZs5kv4ZhXp1g/7kY5kiHRLU4UL1BHcNYXWgsmq+xkiIbj+W4CTGwyYWXqaKxEdkSuSeAVETgYAf0S27YI80Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ynbh1yGbA4YCDLpD1NMA/SATyk9eC+cVNk6uhRxyTJV2qZz4lbAwDyTmzdZ+?=
 =?us-ascii?Q?b1aI8iIHcu94EuCs754mODEYzW+cfb6MwCBbRAGnoUoj32MzQg5UiHOI45EW?=
 =?us-ascii?Q?Tt8ARwaMZxDICI68zz1HDh8Mtq/1nbAnscepO7i+6Tj45IliMuNntBj3nHWk?=
 =?us-ascii?Q?DK7bghzCs+QogeYSnXIZNUph/RJ8LhDssZDUK1KbZkKK3Yq1YNS1qWKycOd3?=
 =?us-ascii?Q?a1LsAn72I5raQ8LqGzTthWrqMTxUpfSfaXnWqSxviXSz9fDP6rDl2XN6idoj?=
 =?us-ascii?Q?QEqxD14g7ZLgB9MJlwZ4mY7UommC6U74oOL/8BWM39XJqbA1O+Q4FdW/12BH?=
 =?us-ascii?Q?y9pFnWg2rZsBgQsruPFuRurzKXmqK0P/Did7lsuWmdUT5s6ExfdGrfk63WUp?=
 =?us-ascii?Q?k2HFKulfA8J4y8VkVIcJ02lGBcfhGF26ssbSY4Imh9lwKqriiQwS61XCsMle?=
 =?us-ascii?Q?FXCMu/ZWWcGiHKGxMoXC9+YPduac9WUIR/2krXS4cMA23H5i5Gg4AMj69wiF?=
 =?us-ascii?Q?F12IX/16W69ldedItbfO7tara7tJ9wtjDHEPKGMjv3Oe2P/FI1LLS0HemJ87?=
 =?us-ascii?Q?iyVQeqqF2iEopYZzvnBAw3pgdNNvsGtxFGWJG70PWDPiu2idTQZdEOhxyquO?=
 =?us-ascii?Q?MIvpc7tU6Bb++qmiUzcH43uZTTIGIquFmx0Ie7UYI6bVnwC2HoXyto7jPo8/?=
 =?us-ascii?Q?AZfrgjtMKH72h5jws5YSRt04/4W9xkdU4o8LrtlKmR8fJN/XFK0Hr77QvrWV?=
 =?us-ascii?Q?ptkOsNpkwlLiVW8573/B125LUMNbJDyMCohasebzXSyrzc8tEQN3VikGOwaH?=
 =?us-ascii?Q?DT9EIuvXct++WFtjCPwu/bJiAfjewyfPLzBIJ4k2qHWhJhgPR6/P2JT0B54G?=
 =?us-ascii?Q?rIPGwIl+98E/Huvqjj5Mqcwrd9IXOUr2COERjokSAkJAcNzLdFb8qb0QoQ75?=
 =?us-ascii?Q?JbOZ16Th6n9f3xsH6Oy5iDs5ZPXAuAA87TRP1J3dWaTZCt+wYvyNfAza8F+F?=
 =?us-ascii?Q?86L/XPHhcepsYk89FRnJlOtBVMb/S+FnsDR0brv89Bma+nUg8ydpOf3Kmexd?=
 =?us-ascii?Q?sH0jKbk0RCxt/DcPisJ4ujGbMuns8Khz9hf/0aDE4IMLtxHzqZ2ackA6KK3f?=
 =?us-ascii?Q?/lam7jYAJLQZRyQeGW4rxj/DrHcWY4OuDxqiPuZ/WOvm/X+2BNz91iGJiwJe?=
 =?us-ascii?Q?d0aZ58kCANEYV33ud4zMN0m0/mj0oGKDjjvpPTaP6942GyveOi/0fMhUBBOH?=
 =?us-ascii?Q?4x6+tVKRQJhtPBXWJcuYG4Q2dy+qpMqx9+dTQgeEWnmlpnuETiR64LRPQvj2?=
 =?us-ascii?Q?sgp23HXKTYzS3EnMwsAaIpmDL6UZADZXGleU6yV3f5iwW+mB9gMuyXF1sHFc?=
 =?us-ascii?Q?7LNPhEmlZQq1Trej3Kqab3s9CsR/3vRIBjobOo5lM+yr71Y+w4mDHZ0Dzk7e?=
 =?us-ascii?Q?LS8TjcXmfE9ksORHzHK0uzsfq/HnY1f1Sxm0m1tmqlxvn0/yOyqGLNdg52b+?=
 =?us-ascii?Q?HE/45VgxEJHvAo/gldEryDQcCC1NOQTqExdwI1RVwTX55AeVQ6kJlD4Qx7fq?=
 =?us-ascii?Q?H4KlGzF/OPz7PKPI0Exhkuf6cFhMTB2JlHLu/27aRUpSmCoB+tUmASrG24jk?=
 =?us-ascii?Q?1nDLU8hYY7K94UKfhD0bxWiSPrfy7jr/B5pN0p5WdSd5fnE65m8SezHQlJ9i?=
 =?us-ascii?Q?/45bK6tDHyhjk6t5vNnnbPlNTDHQuFzOPZFgd9NOveI2Jsj7bQN093W4IUFO?=
 =?us-ascii?Q?wJZD8fXMXI2lG6IHz701kO406C50HUw=3D?=
X-Exchange-RoutingPolicyChecked: jy88KLHYEuFhJZ+Y39mdBNZbDpG1g1vgeEHHY3BroPJXKib3M5OtAKBSi062l9aB1qj4frBhDyHtcafcqP5PGDm32vzoxcJaD8QkJ6RRUC7oZU/NcsaUmCxWF5OdH8Ea+peJKhulueMNLJaPewejZVg6VbBlbZA1z2319lFGCCgFSsBDRJEDcnz3Y+Y+8uk2I0C53YWgXRHqbDFDl0fkCGrNAXQy/z//8wGsuQQU746uYiv+ze4bqj5o59wssZPuypTKLM4JpjlXb3klabwjElMoYtg1lTNcTqNEw/rZcnZwYudN2nFmKuv6iGf5o+mY7ZKqdJootq15l6NEkL/nJg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 73fe3b89-2a22-421d-0595-08df572a9ec7
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 02:01:07.5705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7WdodXv+IW5gYygnRmAfwnoE/VmVaz2fzTHUDA7A0eGMKQvNDaF5iYHCYdAk1s4fjNol8CwArxh48M+aPiJGh+9c3wYh6Wjy1hENW1rEwEY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB934713
X-OriginatorOrg: intel.com

On Fri, Nov 27, 2026 at 08:32:51AM -0800, Ramon Nogueira wrote:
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
> 
> Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent
> is shared")
> Cc: stable@vger.kernel.org # v6.2+
> Signed-off-by: Ramon Nogueira <ramon@echophase.com>

Patch is corrupt. Please fix in v2.

