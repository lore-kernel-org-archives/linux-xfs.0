Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477905;
	b=Vvx7MzhiHAYhioLJrFzWDnQsXiRxweS6wmSjDR1IJc50IdMimoSZ8hxSo4m2xWL/IGP0
	 EvlxK4q0UwYoebW0OrbXIRpIrocCA1BPZhKQwRDmeA1pxnXZR1Vb+Hg2MNwXZ/RYxCz45
	 oDX2kl7CYtxqAvBpbdp2BQpkCynYh5SdbK61lNREijcYK1dl6TTQrZC5Hy5sBmA0txhc7
	 1PMBzaygifzPrbPvOwBG9dqc5XPmr3JaeD+U+npy8J3L+AXgIftc/dP67s9nVE6Lp2bA0
	 PtF0d5xpy1D54nSO8Sd8LEfEwpWVjqdcPvtAWvv2oLx0OPgxr4Hmnj1WjoOSiaknyGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=UBx6KaN914KLzNm0krZkqt7SF/kPGaFsgKysi6e9VjM=;
	b=Y830JDC1QDr3up+zf5tMPuK3yyc2iSS8RkdrTTs6VCb5wJMMOMGw/laA3cLlS3CnEUuY
	 RoI1BP3qhg1YpXQGi70aG2P3ofK1KWL7tk2A7AchTSK9YIBsQKxVveHKgFCEto2FJKi0g
	 2SfWZVTvDzg03Mcq2Sx0ykWy8dBh9WrrOInqZqbYNYkYzlCm0nhQ279O/wnZGbC7HUKD+
	 ODF2u3Ssr3U+2mapNFX42UGZ8KWFuWkFXQZmwoYSVrlIsogSrJcGi4bVUBeK/GaPAZij5
	 aO3VCC3FMbKwOdYjHxlwMOAFhgbBDXREnMwJdroBHUVskN9KRIzYjaCMNC/5p7G/RJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=CUlyM1Va;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=RH1T56y2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AFF606A326;
	Thu, 17 Dec 2026 03:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AFF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=CUlyM1Va;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=RH1T56y2
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797477905; x=1829013905;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=GBFv91bSopIxC9euocI5cESkQ+wCtSuFdMIQe/5aZuw=;
  b=CUlyM1Va8pLJXIpnAzyuqE9BNjIwL0JrLt0UozoHR+VH0oTcKhnanACB
   86/EVWpWCEy5rIC1R28xfZDmBXjb1G1H9HV6Gx/D2WViZMWsyiHRpVMZU
   kfQq3ta+k0Fn8KobglXKKzoeFnzUH7yDKGiMXrCq0mN0CKON/KORNJiyZ
   W0ZZcXw5GJ7glzy2sjFQh0Muxeu9/xO6VPaLv5DNWfwQgyzQJm87+XtCe
   qFLIvlrKMAjokT9yWFmljIv6oN921JpcJXmlcXA6/XlEoRva+ll5jSObC
   ZohjwFCpoZFXvEh4bQreS0MonQOsfMUuAAxlFC9ZE+x9Smal2VfYqlSt+
   A==;
X-CSE-ConnectionGUID: arMzXJnXSjOiP5pnS0ozAQ==
X-CSE-MsgGUID: pogtw0uDQB+EGeWPiPGN7A==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162563788"
Received: from mail-eastusazon11011034.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.34])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 11:24:56 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SmwsOw7pOiBhTYnJyV8hr4/NZKH7imYJSiyebQ7yocZKR8vaYQiKwXjUE4iY6JDFh+L9LG8i91pGYIPbwAvONgwr1D1AjCcwRoXPj35E4dsAvtAaw/wYwPgQ3xCl2BluL9RdouW47Yc1Y8FIxvQJ4DviwvU7zFSsXX7eEIY5gY8EQbg53JBjIDBpbvEdr9i362gEolO2kp2j4eiZHn9RCdzFijHdTntVsH8vsPP4xQp8JObSAQ6ayObx1KetIg8ORHDDxMRy/W2JAzahxgx9xRGO4HGSCkB7bTe8b2IERgiirEMLW8BdM0W2i+jdF9DOEqGNy8dMoKQisMN+vc3DEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UBx6KaN914KLzNm0krZkqt7SF/kPGaFsgKysi6e9VjM=;
 b=KgR7NXukUf+Zuka4a6tPPRT7KISG/RjAP0j7cSjoENSxq7rLUtHrjvu1PRON1ueO5KGsVh7g5JflPHwlmSjbZ+4EYjAbMPqiH2oHoiJpBkhi7yHSL4m5fgeXyouKCtku7SIO1/uFY/8SDUO9g7SPcgtPh6vwrBaxMZ9BkMitYk7bIkBsV7gvumPCmnRSNgmUMif57wGqIJQdZJrggGF9KY4ehHg8L3oAKTyThesy4EZwXLDczP6a/97KK9iQTUoMboPzpckb/oO8mryKJgxu2NX8VN3+/KEy+HT0zXfYi+OoRbJOlzjL3pK/VgS50xchQyTwvkzDDB0u5U+s9luQ6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UBx6KaN914KLzNm0krZkqt7SF/kPGaFsgKysi6e9VjM=;
 b=RH1T56y2cjWJQLAoVpS101E4Qn4WwLu4W6QtRGLj2pp4mKXftI4uUFFSG/ANK+ppr3OD8inWtx/MmpZmqN9p0M19bNFGZ9P0PKCsalvI70/zGIw+VwTzkZqieRpEvOOE2iQ3x5vWqiATe4bm9Xjb0Dc3DR28LEGufMeZrJvDCTA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by BY5PR04MB7076.namprd04.prod.outlook.com (2603:10b6:a03:222::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 03:24:52 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:24:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 12:24:46 +0900
Message-Id: <DNMOQD9K1C3N.3SNEH3W3T3QJB@wdc.com>
Subject: Re: [PATCH 0/6] xfs: BPF data placement policy for zoned file
 systems
Cc: <viro@zeniv.linux.org.uk>, <cem@kernel.org>, <djwong@kernel.org>,
 <dgc@kernel.org>, <jack@suse.cz>, <linux-xfs@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dlemoal@kernel.org>, "Hans Holmberg"
 <hans.holmberg@wdc.com>, "Anuj Gupta" <anuj20.g@samsung.com>, "Kanchan
 Joshi" <joshi.k@samsung.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Christian Brauner" <brauner@kernel.org>, "Alexei Starovoitov"
 <alexei.starovoitov@gmail.com>, "Christoph Hellwig" <hch@lst.de>
X-Mailer: aerc 0.21.0
References: <20261201043452.3866039-1-naohiro.aota@wdc.com>
 <DN94O5A0VHG4.20DQ0YGD1VAAA@gmail.com> <20261201091528.GA27736@lst.de>
 <DNCJC6S59TD6.1BZ9YS02I339A@gmail.com> <DNG0WZRXUVY8.1UOSXEN8JZ059@wdc.com>
 <20261210-punsch-rachsucht-einrad-efa033172d4e@brauner>
In-Reply-To: <20261210-punsch-rachsucht-einrad-efa033172d4e@brauner>
X-ClientProxiedBy: TY6P301CA0009.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3be::6) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|BY5PR04MB7076:EE_
X-MS-Office365-Filtering-Correlation-Id: 045396f4-993d-4260-bb48-08df5bed5052
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|10070799003|19092799006|18002099003|22082099003|261022105027099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	grqFKL3rMX5zYf3ElPcEDSqS1DvZ/To3a/sHv5tsDqYGi8QDgfxx1sg8NsE+MBPY7mO30s0Ekzw3PpOrwTFTXVGMjo5VT8yR9Nk93I1Mh/8NLFRUiyKXQDx5W6TIaDW7/ghQszq798+JNWS1oq+Be0OPuQraT6Y3BTimiPSk4J0CzWi7h4oJWMHoapxiTVZn3XZhTADx9ITvqq4zce2DjbqXbOzBXIAIbHYlMCGZL2WwSxV1BYI/MnCoa/2eIP5pVsm+bInPP6Kcad7L9J0UD4oXqeYmc430umc3ZkyNnFJ9GQlaQJtWI8KJqaa+NRc/55yOER1NyoMM8WymUZeO3uIXpG409w/NUr7wsW5aMrZLzBJ0WA/3ykuf0XiKtQ+7F+/ST9ibuuvzGaGe7YNjE6BkvZdCDe9RZ0i9h8RYKar+9F+GincfWcC567fx1d7r2DtHvNHNxLAXLGAWfAqMHlRHM3Vy6yIA1reIi2edh64qyPk4QrJs4BIRdSE18rx4UIdjvBvHyOh5l9tsROX0ygHuccMiolZY/5AGcAEeu8ea+3PlIWuMi8luKw6Ei8r5XnpyQImBmke9A3vi+SIUxHAaSro8NUoibNrG1ECINuEcch5mqcVrzcJO4IqZeqM7c2KfayYwwG11VlokQiB4zpm09G8J5wOGPfhdoFm1Fpw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(10070799003)(19092799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjh1QkRyS0wxamtmcU9Ua3d0MUorWmVHTDRxa3JhajJJMi9CYmovQ1oremxr?=
 =?utf-8?B?a2Z1NUQzeXBoQXJTMSs0WFFvNG9jMFlGSnd2UXBDM0RITStWSVlGWlE3WG1r?=
 =?utf-8?B?QWtjRkN0ejlXTWswTWNDcFFBczRwbXBWZzdXVktuSGd1UitmaGFFdW45eUUw?=
 =?utf-8?B?SThZNUpqdEUxWnRESHp1c29ZQTAyUE1PVGllZGhqUDBRNUlhSU05amMxS3pL?=
 =?utf-8?B?N1pQdEdPVVRCTkRhSCt6T056VzJLWitqa2lXM0V5d1Q1QnNuazFrUURobWIv?=
 =?utf-8?B?MTRHRjJnWkdSMTVPWU9CazZWNkZXbVRYVXd0SG9IaGJxMnEvMjNmUUFJY2lt?=
 =?utf-8?B?bE1tVGlITWIvaE9KNk5EQW9XR1BrWFU4NVNENjFNRVBhWHJoNUVsa0JDeVdq?=
 =?utf-8?B?VFI0c3ExWktqWWFjMkRVZnZDVUgyd0hublE3RXU5Q25VbVh6THJOSHdDVUxv?=
 =?utf-8?B?cnY4ZXRwbWpTSk9oSGNzNUFJRVY0Y1FKSFdybFFnTVlqZkJZSHQrVUo5d20x?=
 =?utf-8?B?NmNIRittd1ZGNHFtLzc2bW5VNkJPOFhUWVhFbjB0K3FrMDcwMk5aUmpZYmww?=
 =?utf-8?B?U2I5RWRReGxhOUhwTWx1ekowZGZoUlRac1pPcUJFb3JsMzgwL2pLeDlUdE5l?=
 =?utf-8?B?Y015N05OZ0lRc2NVK0VCUmhmMERVZjNUU2w0MDk2bEhzeC8rTG5rVW9NZklW?=
 =?utf-8?B?UUdzVU5DS01TM0tkRUxpQ01LWVJia2x6NGIwZDJkZkdmcElxUDhvMmhWdjY4?=
 =?utf-8?B?UjdwYTFsQlpnNVZHbjkwaE9wejJTTkxjNUo1RFpnOFBvZ3E2aXJlWngrRW8z?=
 =?utf-8?B?bWRnWDFuSS9iamJ3azNvdXc1eDcrVWhLYlBwUUNVcWJRS2lKTlRkaGpacGIr?=
 =?utf-8?B?aDhwQVZtZmpEb0lwZWpjZDJ5Sm5HT3BCTmVyV0hOZ3huNUplaFhCRFhCNVE4?=
 =?utf-8?B?d2l4ZmREM1dOSVdMeGVLa3E1MThOTW9IQ1J1RkFxNkcrdUROTUZhV3pwd1g3?=
 =?utf-8?B?T3dSeXN2RTlsNHRRblZZTTA4SXM1bEJCNU5lQkFsVEZHK2JGSTJyckNqT2gy?=
 =?utf-8?B?NVRUMHpuQ3I5cXVXSWljcWhoeEZDVzZsbjQ3V1RZQmw1UzVFdGdlMWN1VTFK?=
 =?utf-8?B?N2tlanlZdDdmZHExaG5MMU1oRFZVMGdBZGNvMjBia0I2L2N6YnB4Zk93YzVy?=
 =?utf-8?B?WFdUUzk2N0crYUc2T2dvZkVOVng0cDZQMGp1UGEzQzJSVnBwanJSZ092Q0Y1?=
 =?utf-8?B?ZUpOQ2VZTTc4R05tc1RXNnJCTVNDUTcvYnlyNDNvV1NLV21hYXRhYVIrbHNs?=
 =?utf-8?B?YkdMMG1QcHB2ZkJRRWpjcXJIbExGMlpESzVSdGxkUXFYQTZ4MGI1cXVJeU1R?=
 =?utf-8?B?YytvUWVNWUJGdkpFRmNMVHA5elBtN2Z1encrNGs3UTJLUE4rcC9FRmxBeVE1?=
 =?utf-8?B?cmJFWkNIN09MRGhtaWttcStuWHU4VysyVm85QlQzZEFNTk12U2Qya2hobDdv?=
 =?utf-8?B?cEZGb1ZzS1Yzd2ZPcDVIUTBUZjRwVjdUcnVSZnBJSUFjNS95MXVvcFJPR1l2?=
 =?utf-8?B?eWQyeXhDUGpQRFVPZktGMkh5d3NmUE4xQzQ2M3Y4cXg4Y2NQTHRscVBBQ2Fm?=
 =?utf-8?B?U0w3MTJDc3BuWEltcFN2TUlVWHdVYzZVVEpuRVExMmIwME9DOXk3Y25TUlhF?=
 =?utf-8?B?TUlvZDlMUnlRVVpqWWQrM3Erb2xNTUU2eW9kcTVzOFczdmdlZWp1UWpmcFJ5?=
 =?utf-8?B?bVA2QU8yVkJvRXZOQkFhaFBBa0ZHYklabm5McG1rMWZnMHFZYngycUNPRXJK?=
 =?utf-8?B?ZXJFZWlJcldjWUloWDV3WEhuWEI1SzUwTVZCaVdZSVZDMHF1TWlSL21yZ3Vq?=
 =?utf-8?B?ZDJsblZEbXBFVndjSkhHZXNCbWxFWUs3RnowMzM0a3dwOGh1SWoxWVc0eWZP?=
 =?utf-8?B?NGJlN0hlRDB4OGJFMmJ2QWVZdk1mdzFhTXhabStsYVVvOVdrL1pmZTBMSzJC?=
 =?utf-8?B?T2haQWZGS1JLOUROeWFINURha3dqRmpEUiszb3dFQVVVeDZDeUE5R1F1WHlX?=
 =?utf-8?B?aDI4TFg5OEpKOE1GMWRkTUpwU0IyUXA3dVliKzg2OXBqbVI3bzg3c25WbXEv?=
 =?utf-8?B?bXlmOE5GWWtYbjl0STZjakpkMXYxd3BxT210Mk1Bd3c5MEREZ044MGxsaGZW?=
 =?utf-8?B?WEVOS1g1Zml0YWRtdVVSb3pqMmJ0YlNGZkVjYjNwTjdaVGJnV1hsNk9zS1BJ?=
 =?utf-8?B?em5vdDBiWkVxSWQxbGs3Vms4NjBzeVcwQmhva3lmVzR6bWdrUWhGM0NMOE0y?=
 =?utf-8?B?Ni9saCsxQkNxclJkci9rVDRUdEFEQm11ZXZtcmthK0dSU2xoZ1NaTFpDVWNC?=
 =?utf-8?Q?xNbyGAVMAFgBx/iUusd87qbvF4tzeYIAy1bCkpcHRGR5D?=
X-MS-Exchange-AntiSpam-MessageData-1: nfwaxnD1JX67XQ==
X-Exchange-RoutingPolicyChecked:
	ejVHpXVFbX9ivMyIJN6yZXkzpZ/jnHucrPxKSzHx+/kiR/y3HLchiAb7/O/XNRxOzKWIVvs1/xT2O7NbwRGzMjgoGo6luQXjTYxKzbQnv2y8WnDNn5ixKNli2wpTJ5sT42qvmHGg9qLzJMy0dUzw6S8wc77z/I8r3+mlm6nsgyBY2p4N9C9yCDshvdMrQMX7IZjeFuQK+CuFfLOlx+SEvLNjTWSKj+CqNQn4zJGMYUDdoV05pXc/SnsIYp3r7upnsYnFf0zF3U7R0lOHa1bOR5xUqSJM6WYNHIK4zAFnajv5i7RKS1YeQxsFjZCKGeaq18EEcg2oHXV/7MBbptzieg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	cegoSBhZIUW3nH/HRJStShdkVQsiPa6YnV+Ud3Y9Lh5ekfGnMl0dxei0M0oXNr8FylRBnr33AGEVn2dMVEeUCjO3edes9k+VRaMevfB2CUNcbwqPXEGfsFtTiJjG2VQwpGbp03KOmEnqx+HrpCcKxwpYvHHmxKgy/zzN0hLOvZq8eKbI/JV6OzYdzCn704vqWof0ExyEmR8vj//RQvoMjUBeDz0BpGZvbK+cTxzFSjDWSjxm5hhmY7PJ2bE5RMSE+hZO0r2Fw/zogqIIgr4EfG1ZVAylgJFzLg5//us10G9dmjAfSsnwJennnJ6Z62Po57dheMSYUswMjVvZbirEbnxS0KgSRCRNuplyW9UwpF7nw9b4Z2HPN+09eWs0+jtpFlCjzK8DZjlBCOXtu9atujay+UdwzO8oxkADpRD0BlmAVrhBD+Spr4AGdX+XdQ9UKfpsbgpNBOPyDSOVrozQW6hGqDSJnG/2JTu3ys0vHaEP4MGmxQ0qn/hv7lGaL7bhaKlyDKIoDoC/hLyxtnM8NqG1MpAUmT6X0RLtlMH0Xk2d9ZTWPWxUTcOA4ov+Rz8x+aTAH9m7xBDXzeTSxrO935UuFcAZH1pDch/Q1BAYoZih2VjINp5zMcgBXA9in3z3
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 045396f4-993d-4260-bb48-08df5bed5052
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:24:52.5154
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RRfPVtmvY/Ms0cHiPiaO25HgL2ui+HjD+dhBALGvi2rsr7DGoIUQegR+2FK/D9+Qr6z0JiIFKDjJreKJnyHmGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR04MB7076

On Fri Dec 11, 2026 at 7:24 AM JST, Christian Brauner wrote:
> On Wed, Dec 09, 2026 at 04:28:58PM +0900, Naohiro Aota wrote:
>> Thanks for the patch. Setting the hint with a kfunc is simpler than
>> returning a placement struct from an op, and more in line with how BPF
>> does things. It also needs no new struct_ops and no filesystem-specific
>> code. That looks like the better way to set the result.
>
> Agreed. A kfunc that does what fcntl(F_SET_RW_HINT) does is fine.
>
>> It works fine for a single policy, but it is monolithic. A system is
>> often shared, e.g. a database on one project and HDFS on another, and
>> each comes with its own policy, written and loaded independently. Or
>> users run applications on separate filesystems, and each user installs
>> and removes a policy for their application as it starts and stops. With
>> a single lsm/file_open program, something has to merge them into one big
>> program.
>
> What? Multiple lsm/file_open programs can be attached at the same
> time through their own bpf_link. So multiple users attache teir own
> program with their own map. The program checks whether the file is one of
> its own by whatever appropriate identifier they needand only then sets th=
e
> hint. When the party goes away it drops its link and the program and
> its map go with it. No dispatcher, no shared prog array, no shared map.
>
> I very much agree with Christoph's objection to a shared map with an impl=
icit
> ABI.

You're right, I missed that. With each party attaching its own program
with its own map, the case I had in mind is covered, and there is no
shared state to coordinate. Agreed on not having a shared map as an
interface.

>
>>  - A policy is attached to a directory through a bpf_link, like
>>    struct_ops can now be attached to a cgroup, and applies to the
>>    sub-tree below it; attaching to the root covers the whole filesystem.
>>    A project ID could be a target as well.
>>=20
>>  - At open, the program attached to the file's project ID or to the
>>    nearest directory above it runs.
>>=20
>> Does that sound like a reasonable direction? And any thoughts from the
>> VFS side on attaching to a directory or a filesystem like this?
>
> Yeah, no. There's no subtree concept in the VFS and that's on purpose.
>
> fanotify only has inode, mount and filesystem marks for the same
> reasons. Renames move files between subtrees, hardlinks put the same
> inode below multiple directories, bind mounts make the same directory
> reachable in multiple places, and finding the nearest directory with a
> policy attached means walking ->d_parent on every open. This is a
> nightmare and I don't want to expose these details. This is very very
> hairy stuff with great potential for complete clusterfuckiness.

Understood, I'll drop that. Filtering by filesystem or mount can be done
in the program anyway, and for subtrees a project ID with PROJINHERIT
covers most of what I wanted.

So I'll drop the struct_ops and rework the series around kfuncs to keep
it simple: one to set the hint, and one to read the fsxattr, mainly for
the project ID. I'd also like to discuss an attach point other than
lsm/file_open there. I'll send it as v2.

Thanks,
Naohiro
