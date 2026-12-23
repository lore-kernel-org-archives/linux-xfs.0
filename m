Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798002009;
	b=2SEAaSwL7sKRqiPlOdDX+f8sZnI9/6ksO+L819DkzYOO6t7uqRCsDJLQs53gUUZJdiA4
	 vOkfDZ1G/NEvYNFT/ap1vK3INqM1PI/y/7u4EAA5Zx6nNbBHbbEWfrMX6vb6DVzcKHr+5
	 6GuPhWn/u4s8MHdZHJyDD+TtyyWac0SGvmAqnD8tw8H4MW94STkkto3AuR337ZToKKaeN
	 iY1iq4YVGpsOdY6mozCiC7rA9WNEi2jLHzMkqnqzDkqeK4yKHKDkni8K9ic98eUin09Qk
	 awimt9OZHVLqiyhltSg0p7NntUj0GkgNyOP9//VgC6RF4rRF1lwNH98D3ucJXbLz5Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-HPE-SCL:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VMhREm967wMz+mwlYY8thBOoy8APBWbR0loa0cZwsH8=;
	b=dTr3GG3v76pwSKljJVM3YD3HUn41qxfgAI+6TgESyXm8/gOIadlR9lFTo8kplFJwuFuE
	 bhH6A6QYvDcNzuZoX1ECEx7HhBIw/WZAYjfrP+Zc63A5XlQYnsR4TnmJZc7ZxtgIzJLlQ
	 P8rkDNNNkxpJ66IAFNkvjTO/ZMgGWKn6U2cUzvdkSD3PKG/tXDUb9DlA9Iv9xTlTMQfaN
	 XBNCYcTs+h98G8yqR1bLBHPb9a8ksIWTIeOkKTKAfWRu8kUiX1x1Ko0MwBtXzNpCfmcWw
	 owKseaxlOTTMMUwAWQ2TBuKrj/3ZwhyZGCJpGHHcQ3orWOY7ZJ+jZlYS6hJRWl8KURA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=ZJ3rs+oj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2017606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 05:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2017606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=ZJ3rs+oj
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44P7o3947847
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 05:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps0720; bh=VMhREm967wMz+mwlYY8thBOo
	y8APBWbR0loa0cZwsH8=; b=ZJ3rs+ojcur0RTIcvkqMVMI8/Z0yacPcZ/EzL7DU
	P5uHULaJnqA44xECONy41J+dYV5luMtp37NOq3uUmyE+og7MsJZ9h47P2M5VRSz+
	JPXHEM1kFHKS1JkoMxQgUBnCkHsMwdnVHKmercUXejxk3nJFOTavUwLO4YKAd1u2
	UTI3hyVZO9Fxny1Rhu2UpcehH415TsMuhRwZ/e+VbZmf/5+qTYuBGPNo6R+s8ylP
	/2LszdcFFMXdx1C/iP1Lvx9JlIuQtBPHWmV1cIJDyzB83XgTmx5QdwUIQSjV88+K
	fQJ5+d/wtVj64Kp0PLSFCEbGYG6msTZjFHq5/WAj9Vq/kw==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jr6x0gfx0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 05:00:02 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 29313800465
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 05:00:01 +0000 (UTC)
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 22 Dec 2026 16:59:38 -1200
Received: from p1wg14925.americas.hpqcorp.net (10.119.18.114) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 22 Dec 2026 16:59:37 -1200
Received: from p1wg14920.americas.hpqcorp.net (16.230.19.123) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 22 Dec 2026 16:59:37 -1200
Received: from CH4PR07CU001.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 16:59:37 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w2JMZvGFl0fzeSFkTjJ7r+/BVttp+N/hdlaZoJCtP23rHYkuyEX+89bHpFp60dd+EMhZgxYC3UgIYg/RKM2uOIVdV3r+4NVDPVXOer0lU6JdSyhyXAcwYBckWU6bPnZVJHrkCeRm+GuoI4mS9ZT++TMzz5isS7lHllR63acC6WbzgKbVS3jLLjCjIHru1zK6hM7p3eEvhy8tCNXeQ4f3AApMrtKInz01z5AT7RgTuPgo/sTsYLSWURSzMtFQDwQuCRaDotoms2taD9gYVAXdGd5qweZdYslUIvsXO1lreyvjs22MF2ubrDZpzSdZA2wexkB0WRBLUfgL/EcbJRjZmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VMhREm967wMz+mwlYY8thBOoy8APBWbR0loa0cZwsH8=;
 b=EN12Vde5CJbIkzGcFDiEl+U9wzgEenVmNgm7yZLBo5c3B20nyrp45qhaLNne0YE7vCAcfWHIOYw0O+tvy2EKzou7oTouBzv4BUMCIFxFOmVlB0cxnVnUsiOKX9KIIa6KBNDkuK0ltj7vrwAX3UES/KJbgFwzGNZlZpUVsUq8r4PutUkM1Ybt4fq3ro1F/O7ZVMSvPjgJ/djh0/H1szUfsWKwnD4AXbM2/jxDSj4OIMVl2nb5I7vusYcX0I2ov0wUR53BDCVnQt20z4y7lx0zTbdiqPeCaqSbCJ3g41Pd9UFrxpZlmjbzYaSU9U0uzb7y6dUwOFOnNLj85KCD8QpWTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:806:268::20)
 by IA1PR84MB3009.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:208:3d7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 04:59:32 +0000
Received: from SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::515d:b06f:acd8:aec6]) by SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::515d:b06f:acd8:aec6%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 04:59:32 +0000
From: "P M, Priya" <pm.priya@hpe.com>
To: "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>
Subject: Reclaiming quota file space online after deleting files with sparse
 UIDs/GIDs
Thread-Topic: Reclaiming quota file space online after deleting files with
 sparse UIDs/GIDs
Thread-Index: AQHdkpou+a93eHi4MkS2wioP7U92TQ==
Date: Wed, 23 Dec 2026 04:59:32 +0000
Message-ID: <SN7PR84MB3231035581E5FBDB7022A7078827A@SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SN7PR84MB3231:EE_|IA1PR84MB3009:EE_
x-ms-office365-filtering-correlation-id: b7468cc2-799e-45e0-36ad-08df60b18859
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|18002099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|10067099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: vxAY4pkLWkwDrT6L76yL0dmaA8Lw/WjSMwkF4t484hNOp5TvHKIv8/bIziKnEq8U98snEXjPCyfxLtJzr8H9jeWHNfBAyRxgBncQ9Sh3v00lWE5kIIMCIOlsh1cgE7hqHBJGJy28IACCrgHIY1vKvyAWyBV+0XDfuX1AhHiUJci61bC+nCynUh3EPQkvmeJurpWCfRhzq0c8WgRsSrci9LViRxQq2xi+yMj2xFdVoADdGgYAZx5G5Gauu77zZgwq57xQAJUwl2LkF0ed4JaG+l87NSBF0zhz4l5EK8gr0nBniCQuNx5omcv8ia1E3eKLMNO+WqPn/11j6h77zTT98eRH0sN2MzIFZum4EI8xahG3and9cpisA+e2Y/8GB1Ky1yRxQzTy1A7LvV6QI2GhtdsYaSTEuPWtKY/33r5a4TG7r42HhR+pGDdZeDHGD9mfiErfJuQPe7f12gAsl3/PL5hVNxBVf6K7RJz9nBpspJyh6cPAZ4DQ/Ej7ph5in/Z1lPqd+wTAZHxV3sW/BGy/Pu4bsw43FfrNFoyVbXzWeJPrJYWtVbuEMftKgd59NwWK4x5EqmKHksw7QnyvyP3TfnJzEvziiEaNPuUuVwXMaGLYAkeM1hLwW9K4X4V0cuLC5+Hb4WidzEYRFthOzidjDL+zkQiU9O/F60xC3HXqK51qqcBmG3qDL9Wk9SRnDLq4Voctat9VuQ7v+Ibik1OuUGPgnKK+rsJDcogxv/xco1g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(18002099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(10067099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?BYVrMQtfeC72o6JoAPta7zR2N9n0Dsusc+24GRmaEXqmoPoqemoW0tvi?=
 =?Windows-1252?Q?H8T98EwnRKhLeR4rvV6mMGXfzcTuPvcoPnCPqLMuEQhf4BdMEZi+ryZz?=
 =?Windows-1252?Q?/QLWFJaaQLLqG2TPHARc9xfuoDloR3CEVP04Am1rfghciFPd/HqQAmsX?=
 =?Windows-1252?Q?p5OnGzydCeqebzP3lpF9cF+ntGYAtr9UonXu3FHjujyuYmOdNaIYJrWF?=
 =?Windows-1252?Q?A+dCmmrUQ0C/A7+f04sZEN+/+STfgCqx+K22nDwQJdnmTP/YGNQTrzc8?=
 =?Windows-1252?Q?qoTDEMJzSyuAHNyI0DZ/8YBy+gayc/ILnMCytGI0Woigyyf/ttedHJNC?=
 =?Windows-1252?Q?3XzUAbXT7XWMhH+OdZeT8pkskg1x5UH3ks+W47Snn0WFmPHJc0IJX8R+?=
 =?Windows-1252?Q?5dLmOMQleTVrqbus+miDkD9u1hTpXtAMvOXFkWaJMTd7PANdriNnL4tM?=
 =?Windows-1252?Q?LmrjXgnmCmSXGMs6dnjTMM84yRWN2efRR0+jejFi1lalpl8KfDHXQLnp?=
 =?Windows-1252?Q?g4IPhCBT4VgxuuoIdWljXQUZvVzPmOSpnGWWESk/6l3iLg1XJpkhkA2z?=
 =?Windows-1252?Q?vAVM0T61kzjzMOPIoNApZ+f5ukEXlgFwiMLRTH2HgOqMP6d6YY6tWl0S?=
 =?Windows-1252?Q?zOG4oHxz5jHpooDrQXdZMydkj2KyhqUebrKtiRvkU2fMH79XjBZGFCSV?=
 =?Windows-1252?Q?wd+Z0OpIyncGySbRUzj8wjuQ8rubr4syJWwwQc2rmwJaM05CBTSD8iKX?=
 =?Windows-1252?Q?lzmuCF5ic9oLPqzvZz6HRyPf+sU11Xm4Ec7PC0A34JApCWMyilAX8ZaO?=
 =?Windows-1252?Q?oD5mzgJrjXliemnhCaA9KHFG7zy7MtLKxsekcwbN8/tFuEW+SxcfwKfV?=
 =?Windows-1252?Q?P9+tvh6YgbvgOjDhzsUHDO8Dk7+KvH36bQf2EuWNcvNqFo94piqgstYE?=
 =?Windows-1252?Q?QrE6R1UrxnBhxQLABj0/dmCput/6FHqQxA6SDy2GCNyhgAoGleho6gl6?=
 =?Windows-1252?Q?oIJACrtyCtRxWQNbIVbFuMNOKLJOmt+moaHe1mA6SQs1zRwmTb0keJeW?=
 =?Windows-1252?Q?+1C/uiHu6kzkBu6x9ESHdOAkpvMr0XedMtYYep1u+7djI/qNJxQCBMqB?=
 =?Windows-1252?Q?32dyWdtw4JCjNbPaT3t3pIgM7o+nSr8msCwigV3PaU27ITXdAUyYom/k?=
 =?Windows-1252?Q?VKrc/Bw53zyoijns2cfsdaOm/xktHWc6zWJNDVhggAtT5WptP+FxKpkn?=
 =?Windows-1252?Q?xtJCzXjYZxd+R5ScPS91L6uxBgaRLoY0k4tHXfvFpGkUBJZ57woLavHw?=
 =?Windows-1252?Q?lhj530P6E/y0XEm59eI9mn4mtPOQ1JpyCk6w0dALuWUkBlgDF/y1+OxD?=
 =?Windows-1252?Q?Z50KX4V8vTxPzBkV4WlHKEM5Mm1m+PRjoovp9HsRZB39s1RCsGkubr5r?=
 =?Windows-1252?Q?v3I2iS+exZSQZ9l1+ZSfu5Y3ybRWAAEUOYUHoXCtXejYgMmvR69coH2w?=
 =?Windows-1252?Q?8ZZ3TRX/Uo8GMCsZ51f+GQmgMukWKp7rHY6YnCWSXSwPazrudINi3R90?=
 =?Windows-1252?Q?brfYTmxxxIifMLKiU/oMdNw5g1JR8WxjmJURnbgJDngq7N1VIOdRjNdr?=
 =?Windows-1252?Q?CvE5tphiQ9JMKFl6e7nVO8jtjEH7ldJzch+MFmbQDInOyDt1rczx2GTa?=
 =?Windows-1252?Q?9s24fdYyVgiwFPiLxWH98bzaWhXDykZjGVvmGm/hgoJr2sso9SZJKstN?=
 =?Windows-1252?Q?tQgZmOV0EgYKifeuwZEbwOXzSAEBU16ANGWe+w4kuOgeOLP7/8rdG0QO?=
 =?Windows-1252?Q?wDGE16NPEdEfKKtL37sx068junGqK9b54dr2mOaUnYYFI6sNb7PZ9+du?=
 =?Windows-1252?Q?7HIb+UElvsvzQw=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RKV6yTb0C60lAl/mH+trWxZIyrDlz3ljqqQ82eIJrsxmTpT2aTRLG5yNBnE3IdjptETNzOrw6IeJOQ+bkUu248ZsIA5rh9Srd0+GyKDFPQcJVtKjLKdD/8NebJ0jprojV+Qzc7XSYuyz2b2K7TvgoXOakJjcdXnmwfC5r8pxFCiG74F2aHZubIfiHmROk9stUcxV9Sb2D5VLRY5P3s44OUKS/Qvdi6QMnaFBBooGPlikldp+QANiRn601P9VGtnVv9g0hIRhax1KktS9utvuoOq91aj4BuBJzHTP5vgLB1b15eIkja6V1yXOBuwKTL2F8Pb3dUvsQc5+eLZEPf0HOQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SN7PR84MB3231.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b7468cc2-799e-45e0-36ad-08df60b18859
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 04:59:32.2092
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PTKiRLCs3Sw0+N6zaNC+bCZfkDLUjAyt9JfXEx6Tv5tYtep1dgKPfVdUtAsw6B4xNINZSZ9bSyMbJ5Ez/ej+fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR84MB3009
X-OriginatorOrg: hpe.com
X-Proofpoint-ORIG-GUID: cN0csDPq54fCtcNwhjK9Niljp8gIJewK
X-Authority-Analysis: v=2.4 cv=P9mvFSAu c=1 sm=1 tr=0 ts=6b2b5552 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=N659UExz7-8A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ModqzXLkJJ0tFyq98apW:22
 a=JfXmUrLLk3AxpHsGWKkA:9 a=pILNOxqGKmIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNyBTYWx0ZWRfX7cDCxuYl1eUh
 o1kYbX8/4I9mmLT8jWHQg+TEBfmwFKGVrTHYGOtxH9thIYSNwFyVSUKbUaLWNBvQ3FpJiF+zh9k
 Fgc9hM0+R5FIMGvX74AzmasYZ++ICcU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNyBTYWx0ZWRfX3mRPAdZH5Ty5
 0H4wht6in1H/CptA2LkyFl4oDGldkIaJi2bZruQ+XDetAS3OoPJhWV3IEO4gLY3sojmO5CJHi8E
 nT2LEmkAjVl2QCgUITkFFGdKXh4vrX9QkwEaZ7QXmIiPrfL8ems4hQZ33Ux2lt7j54abQhIkZ9J
 A1ez1xVP+nOyokxOMDmmyieJo7c1HxuBVUiZPIkW4CkkeTuqTQtW93G2sg57TZWseYy9RRcXQHB
 knI8HIm7yEjxGNpEbQYPcNTbyU8lsByubkPn9Sp0HSbWV2WDJWVVyp2rpAKIwaDqo2nmw3fcyUV
 4tj+5vD2QwESs3Svmtavt5pg6g/A+8GP3are3fs1WPcpvr03q8xzQKEBm8/JwaL8jPZsByLv35z
 Jv8cMvb/hlSX2uDtUKtHvQXURNdnKP+uD5O2vh0EJ0Te9sbltEfs1ulV6krhvjo3sA6s6FyEvaF
 VYlkIJln8drc97SP/uA==
X-Proofpoint-GUID: cN0csDPq54fCtcNwhjK9Niljp8gIJewK
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 adultscore=0 malwarescore=0
 impostorscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230017

Hi,=0A=
=0A=
I am running into a space reclamation issue with XFS quota accounting on wo=
rkloads that create and delete files using sparse/random UIDs and GIDs (suc=
h as ephemeral container or user-namespace IDs) without explicit quota limi=
ts configured.=0A=
=0A=
When quota accounting (uquota, gquota) is enabled, XFS allocates dquot reco=
rds in the internal quota inodes for every UID and GID that owns a file. Be=
cause the IDs are sparse across the 32-bit ID space, each unique ID region =
allocates a filesystem block (~8 KiB per UID/GID pair on a 4 KiB block file=
system). When those files are later deleted, the dquot reference counts dro=
p to zero, but the quota files never shrink and the allocated blocks remain=
 pinned indefinitely.=0A=
=0A=
Reproducer summary:=0A=
Filesystem mounted with uquota,gquota enabled (no per-user/group limits set=
).=0A=
Initial used space: 1.4 GiB=0A=
Created 500,000 files owned by unique random UIDs and GIDs (~1M dquots tota=
l).=0A=
Used space grew to: 9.3 GiB=0A=
Deleted all 500,000 files: used space dropped only to 9.0 GiB (only 0.3 GiB=
 freed; ~7.6 GiB remains tied up in quota metadata).=0A=
=0A=
I am aware that unmounting, mounting with noquota, and running xfs_quota -x=
 -c 'remove' frees these blocks, followed by re-enabling quotas. However, i=
n production environments where quota accounting must remain active without=
 unmounting the filesystem, this offline cycle is not practical.=0A=
=0A=
Questions:=0A=
1. Is there any existing way to punch holes in or compact unused (zero-refc=
ount) dquot blocks while quota accounting remains enabled?=0A=
2. Has online hole-punching of empty dquot blocks=97either asynchronously d=
uring dquot reclaim or via an explicit xfs_quota / xfs_scrub maintenance co=
mmand=97been considered?=0A=
3. Would it be feasible to avoid backing zero-limit dquots with on-disk blo=
cks when usage drops back to zero?=0A=
=0A=
Thank you=0A=
Priya=0A=
