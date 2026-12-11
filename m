Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953769;
	b=D2mcrocgbCEIuDkS3zIZ/xJittir08quzRAVQ/RfXF3fKtN8g7ILYw7AXw8IxbowEnlH
	 iDBV90+Xn1LBsGfMgEICD3Hijpnt6hzNrtaEqRm+WQKO1ViTcQ9ilJRLHUFZ1Dw8Q7gKu
	 Co8w0zxL4UvFMOw4B+VHTR8dFj6WjYov5k8XcZ+i0hsAXlX+aolFnkuvyabLpqLv1Yj2b
	 7yL1KWnBF/n5XNz8+8SWW3hYtCVlrpr4AmbzLx8AdeNQw6NSZ/ta371AtmbnI0LlouerU
	 YPUMmxdsa/+NEZ0KB24poYAI4mB9+Ls6Xwh1CjHrHH+OW82FnatSbCL95jXn+EA7p6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953769;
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
	bh=ObpMhlTeGFpszhn9QHZxh33RbS+lUfbyCRM2KXd6x0M=;
	b=1A0yaFZ6pnqHe+1lBSPugtaCZyphT/2WY7o35dDSrkJiFU4rpbX56tSuCZFmObphwBlW
	 tjCfSeyrk5QPcghiDx0ETuJ29JEpQ/dbRNfkOlQFaeJ6X4KvGs7Os2nyx4uYDW0+zeIua
	 ValkA2ZfaIRFi066ogkt1oGkgtilII1hMOqWDrCzAZgrT15j6MoCoaShnxZzFYHvHvYsa
	 pYLwa8P4oF8z1jms5ykvFmWkCwNlsJmUCtbzyudALjwEty0Fud9YashOWE/dJSZ1VBJ/e
	 aP2VFL/i3LpgmTfub+tzKJwfIxOuaoBx3LUFMXWV6sKuEy3fGuvcRI6Wx/nnjKqpHNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZV8x2U90;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA937606A31A;
	Fri, 11 Dec 2026 01:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA937606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZV8x2U90
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796953768; x=1828489768;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ObpMhlTeGFpszhn9QHZxh33RbS+lUfbyCRM2KXd6x0M=;
  b=ZV8x2U90qWLIlxJf56RBjojhN9beuKhWbcY/z8CuNCCOCJRVzuKKmMS/
   v9nBy7lJU3qRDvvt9oP4m+YqBNyqnU+B2e3MXC+TzadxrJgdfR9trpXA/
   0Utrz+otHCXdzOZc2Bv08a2ezxXFeQlQAApek1Jx1B65xXPeZBMYwfKmf
   5r/+qlW+S3aM45z1JK8vU+JCarlpw3TpZLk9DBH9iLAjYIXkny1Wy2Tgn
   UzMS/mfKWRnkjzMXW8AwBjyTFevEL+bvN8a66XpcOz1tCRsWLBQ0kY0MX
   wpTGU5AM30cd1AGWFdSqifcJIRx0YIziSyTf4CZctW4EpF/jt0IqnP7r4
   Q==;
X-CSE-ConnectionGUID: C2mrk5EsSs6p5ezdFxIwRg==
X-CSE-MsgGUID: 3RohLeupQMSf0l0ZB1kCqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5873806"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5873806"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:49:27 -0800
X-CSE-ConnectionGUID: zrJPJaS6T22VmRwSB8pFjw==
X-CSE-MsgGUID: oa5PiPB4S9GGthrCCyJ/8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15786188"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 17:49:27 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 17:49:26 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 17:49:26 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.36) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 17:49:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T0wZfLNn0UDPu/qp5U6VhUZrK40dfph0ki3HAoS0OWSv0IMBgTNGbSloHQNttD6ozsF7pHI0MqC4CDKpEFLz/+n8+M+CTSemyTP7t3+fyjCIeiYL+qlapkwnz/Yv25gP3QN2xFJ5wvf7qeq+BBVv7WD5/1yVhRtcnng18zrT85cayIPIZYS/XzAHgszJp3niwj4qx7DTYA1qGfQONM4wvzodPwEu2TNabxzB0xs5sGLzITKWrp/k5mzyyb5EB+g4JeUwKRAdb41iwyAo06PinmN0A7tliICCkHNPOETS/4XakNQ5/4Lc+2TSLkyzJF5nvqA9Uo51fMxQrKGRdX8JRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ObpMhlTeGFpszhn9QHZxh33RbS+lUfbyCRM2KXd6x0M=;
 b=W7cLcVL6Vx8jefzQ5SUIqdDkMjH3o68egaMel0TxVgEADvg0HmjajgepkmI8kSy2y3K0xAAHnYub+7PaLbb91l1jeRcn4LlM5HAigBM5vfAeK28C9iO0NWIsXjZM6cqj+Vmn6gl52wikCOFhf4UxKB122lMv8NgpABMpsb1+ZOzT48gAIYmT0lcVvDKyOXEaHeUek0cZwmz9XxDay9nA6aWqeiA9OSRull7MPPEs+idEENo+ZjCtvG5gbrVZ7pMkMfOKUahCTRYND8cUMCbuXaXuWj7kinzZOpWdb08chrEqulXyaF0Nj9MoT/dUjB3h4LUrnQ6ZhDgm074u+3fTcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by BY1PR11MB8127.namprd11.prod.outlook.com (2603:10b6:a03:531::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 01:49:22 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 01:49:22 +0000
Date: Thu, 10 Dec 2026 17:49:17 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Christian Brauner <brauner@kernel.org>
CC: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, Ramon Nogueira <ramon@echophase.com>, Alexander Viro
	<viro@zeniv.linux.org.uk>, Shiyang Ruan <ruansy.fnst@fujitsu.com>, "Darrick J
 . Wong" <djwong@kernel.org>, <linux-fsdevel@vger.kernel.org>,
	<nvdimm@lists.linux.dev>, <linux-xfs@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] fs/dax: do not replace existing shared DAX entry on read
 faults
Message-ID: <axtWnQ8-dElzsd5i@aschofie-mobl2.lan>
References: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
 <20261210-ankam-skeptiker-barzahlung-da28dbd23b49@brauner>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-ankam-skeptiker-barzahlung-da28dbd23b49@brauner>
X-ClientProxiedBy: MW4PR03CA0201.namprd03.prod.outlook.com
 (2603:10b6:303:b8::26) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|BY1PR11MB8127:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a9624c8-554c-4c66-cecd-08df5728fa38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|11063799006|18002099003|22082099003|261022105027099003|261102123227099003|10067099003|261022075727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 7/kdomeQmkqyQhIcypNtq66Ux6CY0ByFwjEKUuyCRvnJ8x3isGwKz5kBee+x+fud8dq5K+t1jqQDWt0/c+Y7ZBSyulGYqJPHeruAmut1RWG5mg/g5U3dE1mQYxmenkY6JG3wGFak9GJixxLPsa5xgYYXH9L567yQUoolyW3zsaawLq8GqnSIgCl7mIAoZoKI75WphipTEWRROpfg7y3et6ClZILaDLVkfPlz9sFCaSzkcGd8USZDOeW2wuxcO2tBumwF6qAUru0eM34kZox5hMcXXpdR1rwCYft4n1RdY0/lrsprF1Y4ywuhgv2uIit2HmdPM22KiIFQWCpL2u4HvlGU5g2hviYuUC4QzopVd7o6qqAfw1MXCBTbY/9ierbXSt29spEIW1xdjPbs+YJx9jlw1L/57PEOUXnkq8NlcydnilOjDXWenI3fiRfL6Lum69rxEg3IA61tgR++6sy+a0pEo11C2FGQJkgkukCy1GMTCNAJSo2WWzvYKhafq5dxRnrXFG3TqhfK2MXtiYfNpHCmywvMwVQL6Ans788a880+WGaKJ+2qKljL4T86lt3af4gwWuDEWlA5HNJ3qTIhhnjehUhoIB2Ycllo46QUogjgQ3hcAjeIB6LC0eExb5oH
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(10067099003)(261022075727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UJtN0etHfu1xy4GSCyoxsvFougNoajVlDFANGBOM6DaxY19KtVUkv/5WTMro?=
 =?us-ascii?Q?a640LejTQUuwYnRZU3bWzmxILX5Qe+QZ3faBXsCJ2Oo/4KZ3bqNeb8yr+Mhz?=
 =?us-ascii?Q?Pu5OaDn48gfF/rxPKwj8meYXB7dMPhFlrssxKaxNBRBLtEHERqDJaWru+mqu?=
 =?us-ascii?Q?G5+g1bebA6+cDPtZqm2LDC43I9Gz6owcwfEZHrfui2fBCgzM89/yrmIzpF5G?=
 =?us-ascii?Q?AKjnCA3Fe8M8OackpnLBm7YVzdVpPifnduzb91H7xGzZKQH9pBHpmirm4wn+?=
 =?us-ascii?Q?GQDYKPLGIq2mEiHosYnjhvgjACj4Nsey9epbvXVi1SbQkFDMT/r4/9WS4UoU?=
 =?us-ascii?Q?Asg0Ihj5DJz5XdWjuAm3UYmksjn45OeoNAn0JwDuyDHEZsvbKxzrcPe+QZgB?=
 =?us-ascii?Q?GCqLl7ZWQ3g5QzVj7NeEvSyOCJg2Y8zrt2e/LL5HeFOtT7iNAp3rAvRdFbHY?=
 =?us-ascii?Q?vCOeOHQRFfAETxwNS9V2mztQh0zGhi65qLFTGgByny+w+ySP+lKI73g0o0xm?=
 =?us-ascii?Q?vPekVCT6B1NNOuUw6k7g2S9hdwB2d9peYZ+NnY2F3r4T6UXLsTq5jVATI0xa?=
 =?us-ascii?Q?2phv2htEFSX8WVOPHPzXYHkf/zWKmiRBiz6Dl5pU0ikl64YS0KIkTq2sJ7zD?=
 =?us-ascii?Q?FWzlFSHC243zuL7NFlrIpObEzaSfhcAtacsTgd7BC61dU1TLY8VsIzjs96GI?=
 =?us-ascii?Q?z8AVSW3ZJnMAUDXnd5e2YRQ8SlLT4FgxLI7DwoS951Rswq0SbN8Mk/RF/TIs?=
 =?us-ascii?Q?kD9+/IRMv/RoWreWXdUR9KnMU0PfXWwH1qXgX+ESGOiYmL8dEkDWo52I6sl0?=
 =?us-ascii?Q?XmswfR6hFsdDix4p5v1dcWDnxqUBeFLETCBEOcdOnf7MXFMlSQ7YKkuyEKHo?=
 =?us-ascii?Q?qSCFsexOu5nHDV7rNs9dYHW4w9uKvDDBFMVIWTyzsudSxChGEq50OFh8b1hr?=
 =?us-ascii?Q?rvASSW+vv1wilA0Bw99gZ8ZxiwGyLGesAJv+m2CPPRO2ACID+3xf0i05M8UX?=
 =?us-ascii?Q?O3zsAfn/fgcRNqJU3Oh4lun/6LdSF4fISdBM7W3uFu33CKrSts9v4mOVFOW3?=
 =?us-ascii?Q?qStNLh3co9eUzkMIsxU+OTzp9S4ZnZBz5up5a0P9CutdrQovdbnF/EzuIAqj?=
 =?us-ascii?Q?R7TgT3o/3nzgD7DaaX/Ks04LX6M/48y3FdToBRbG1XG3Utnn258a1JXm+tKk?=
 =?us-ascii?Q?nqzzRleIShmCALes8OSX0C2gAIpCiYKQL6cZO+MVCdkkiPmxEZGlczW3kepj?=
 =?us-ascii?Q?Xyp3JKkDAeISAU/VfsYt7PgvL/K+XxtVZUodUvwzfpfh4O3a7wC++fJL6+f4?=
 =?us-ascii?Q?dHVQUzbVvQTCM4h1s0J5s2zwCyk0IcA67qObcSar4e+c/H9GtrsTmVhF/dsM?=
 =?us-ascii?Q?zIBKRFhqJh+S2sT11pFNOKp75hyxF9J3lvpb0AfxZPYrOt8Fxv2jjIlUp+J8?=
 =?us-ascii?Q?o/MdNfA9Lwg5eAic4ihB13FcGIbE5ch4IZlcGgIS9ZA/3W071pZZgZcGOtDc?=
 =?us-ascii?Q?EfkjBZM8aLngq+nYwZNpxw0yxgLHYztOJZvOYBtWZIxKo+Q1oTSQ8ToSwcm0?=
 =?us-ascii?Q?g4PxSRcpuRgoQRpK3SZGR1XBTlA0pnosEoWfNqdXGWzk8l5Y+7oz0Bp1YPgB?=
 =?us-ascii?Q?rAwSoz9qOW7RKr1AHCcLH0J3aAjJ/pPTnB/A1T4IDUWc10K5tFdDwJKzS2tJ?=
 =?us-ascii?Q?b/KNvMDMq17Mk31qnY+gIa3TiHl4cMac+PYlsXwbG0wRR/0qM5eXtQt6V0TV?=
 =?us-ascii?Q?DIMg2tNCDnb/4yGkcJA25XBNenEKNO4=3D?=
X-Exchange-RoutingPolicyChecked: aOUxDGP47w0DkrWesm9m1IrvTSJqI45m7vsO0M4+B8323Kwx4fTZhruzx48DguuZLEGARGX9eLOdsdYIf6MlDWB33ydupejFzD9A91OpNMu4lCzipv729rujJEUuLloR0BcVauWQ+6r6JLmiEZh121C397S/CKsdrZKlPUYod3GJr9AUGzlfvXSgg2Yti1YbtGiAMBrlv0fNtZdf45Ua3YtjkHyp34Z0Bz4XP8FzsMBUGgudGKIRbAVp4IAX0lmHJW0wZGXOkF8Q4NpItE/ikuHtNcIffLUt++xM7/mTW088zbkeSeLWx+Rv3zqGsMEc8Gwq85JsF8+on7EcUojKNQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a9624c8-554c-4c66-cecd-08df5728fa38
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:49:22.1711
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bqu2kwB0OiIwqU01XNYVEiXxfOPTMd4Ro9MTy+w+A2s11Nqa+1m0n82HEVNJqC33YTd4V3mrjb235qpA4aYqbIo3xyg5FHFX9e9CQ8MnnCM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8127
X-OriginatorOrg: intel.com

On Thu, Dec 10, 2026 at 10:05:56AM +0100, Christian Brauner wrote:
> On Fri, 27 Nov 2026 08:32:51 -0800, Ramon Nogueira wrote:
> > Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
> > shared") replaced the write-only cow check in dax_insert_entry() with
> > shared = iter->iomap.flags & IOMAP_F_SHARED so that
> > dax_associate_entry() receives shared=true on read faults of shared
> > extents as well as CoW write faults.
> > 
> > However, unmap_mapping_pages() and XArray entry replacement were also
> > switched from cow to shared. As a result, whenever a filesystem sets
> > IOMAP_F_SHARED on DAX read faults (such as XFS on reflinked extents via
> > xfs_read_iomap_begin()), every read fault on an already-populated entry
> > zaps all mappings of this file for that range and replaces the XArray
> > entry with an identical one.
> > 
> > [...]
> 
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.
> Patches in the vfs.fixes branch should appear in linux-next soon.
> 
> Please report any outstanding bugs that were missed during review in a
> new review to the original patch series allowing us to drop it.
> 
> It's encouraged to provide Acked-bys and Reviewed-bys even though the
> patch has now been applied. If possible patch trailers will be updated.
> 
> Note that commit hashes shown below are subject to change due to rebase,
> trailer updates or similar. If in doubt, please check the listed branch.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
> branch: vfs.fixes
> 
> [1/1] fs/dax: do not replace existing shared DAX entry on read faults
>       https://git.kernel.org/vfs/vfs/c/fb34f7b1013b
>

Hi Christian,

I saw your generous note about cleaning up this corrupt patch, and I was
willing to go grab the one you fixed, but alas, I cannot find it.

I'm a NAK because I cannot run against the dax unit tests, as I'd like to.

-- Alison




> 
