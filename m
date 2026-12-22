Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797901039;
	b=dGCTV5muZIsA9ih+vnv/hBhpozV8k5rS98n+k94ifht+td23+3bgXSgfQEDSl0ugFcr5
	 Lmp5NKJQgCeBY2Sy/Ao/w637unozVsSlfV+FvD1FqyCESeoYxC5a47rIhYHbj87D3iSNG
	 j0xF7jHVRwdG2fQQE5xrq89oSbkj/xqlGqHolQ5HkyYcIV5Cxgzvhb8RCERr1rs4DQzmw
	 JWzR4aPPmgEpOvlZNpTw6xKELdqZjStWcREECiklHKJ9ZkPoaulzhiEtdJSLZizNqOnSa
	 o2dE9VrahaL5aAvWM4TS/SFrtyCpHaQTdp1tM1VD22C1j1fZSabCXD+jhuo26YYUzxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901039;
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
	bh=LtMJRSazfnuh4yU3PZ4En1OBOKNxqi7kiYQb0jitCB4=;
	b=Wh8uEZTEABLxL9wuPu65gFfF5QIZOB2xRowwJarD7n4Jn2GXCuyaunfo8uNvqsdD/dX7
	 Vks7uH3w2es5lRGCN3YVBNBzfaFOra1DVUOs4gVAcGzQW1cLhlwpVxoz5V1oNlMnsoChZ
	 14eNa08hTcbAbTQOjCDa4j8R3VkBEf4KzmpInt6eeL5/g5TRKqVclitrwXYEUtcJui6/f
	 3MQZVV2YWCI43wvsE3T1hKYAPtYt0k01zJkFMgWfcau68s/rcqhg3pifBu8ncX5YrFq6J
	 dR1lPOcMvz7wT4iIMWf0mzJy4DazjWGFi9P0SzsW87YDd9b3+/nQrYZ6o7xQB+Ns17A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kmTtx+A6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.19
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011019.outbound.protection.outlook.com [52.101.52.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352EA606A31A;
	Tue, 22 Dec 2026 00:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kmTtx+A6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MZz4S6canUZDvZKaLpEeZsg9tjWD5ukLbR1bwp0noSH5WEJpi33VlSVOLmDIVu3VkKFr+7rxKaH1Urj3Jl+6mfaOoh2MCLNbCAf3J7j65WrXHUdYAI9hTYYDUkMAYunscKOsYWUSR9nM1+1083Gs1tMGlKIxhalBqwGNubYl5WWm+AFEl6g39LkBnGigC1Eqo3iRP5LiOrf1uiekv7j22VZjp2jWzYZh2GvQQD1eJKgk8m6Hiv/fjq4DAeW4v76+WXF3MKvbcVBxuLgaR9gr7Ba6G9zb9liCvJXspanzBogP9pV0oqKvFmNGQ3juVB22h39FFkr5JXtLgUAynb/h4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtMJRSazfnuh4yU3PZ4En1OBOKNxqi7kiYQb0jitCB4=;
 b=ADxmtXjj9Dna9Sa2OXiOJVu852k6BLtrtxQR8hAypzvygzTBoZiBcoNvP6EaQIoQJymOJrbwyPYbC3fxAVC9B6yaETtG7yGd0+YsXdfGf6Ing3V5I3OUcsTruql5NhmdtU/pBBuinAOeT+yOovVsNiDOjrVXVjLOcywTdfRHYHStLh4bV7scUaW/MU2NYT5bjjP0L744g/19TTmtGzfC9vM4uhrJyvJWX0bz2pxG5kYQkuRb7gzcMRgqSvwr4gRRi9UcBH+j2Q1m2tvqibbC9nwhiQ4FaRiFzz8OvXgwbcw7fo5MoU9Kiyy+bLTm6j2rqljsTdu92ggpccd4v/dn4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtMJRSazfnuh4yU3PZ4En1OBOKNxqi7kiYQb0jitCB4=;
 b=kmTtx+A6YO4ehAo2qK3HQczeOYjHBT7fT2PaQJMK6m10KazlahgBNh/u9FUsDUoH3QSjZpX5PnimGf3cQ/hGGmGMqmG5iys6zESepA5R6uzj1L3qgMg4L5Fmp8Yt7CWHIpTkxLLr9L9p19+MkJuaQbJ2rIyx01Uks8+6AhxmaaFr/kbeJNOLdpzjS9ZyvH0lnO6EhIz5+RIDINJ8rywcSZgZ2YZWXLncWjCwxxuZT5PkbPNpTRtnGzUWxe5aPGdvhbudbRHSs5G2emhi2nk5Xg/loCq/bTUnQvZz4/YbLj0+FX7YXKTTSA/1dx2dvmRsnaUlERMIuVy/k/n/Ro2gmw==
Received: from MN2PR12MB4159.namprd12.prod.outlook.com (2603:10b6:208:1da::17)
 by DS8PR12MB712524.namprd12.prod.outlook.com (2603:10b6:8:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:57:15 +0000
Received: from MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee]) by MN2PR12MB4159.namprd12.prod.outlook.com
 ([fe80::5f4c:13a2:f9f8:8aee%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:57:15 +0000
From: Chaitanya Kulkarni <chaitanyak@nvidia.com>
To: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>
CC: Theodore Ts'o <tytso@mit.edu>, Carlos Maiolino <cem@kernel.org>, Fengnan
 Chang <changfengnan@bytedance.com>, Jan Kara <jack@suse.cz>,
	"linux-ext4@vger.kernel.org" <linux-ext4@vger.kernel.org>,
	"linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
	"linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>, Carlos
 Maiolino <cmaiolino@redhat.com>
Subject: Re: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the simple
 dio read path
Thread-Topic: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the
 simple dio read path
Thread-Index: AQHdiURb/hXFRVT+/UOUnnyssFnl1bdoTDyA
Date: Tue, 22 Dec 2026 00:57:15 +0000
Message-ID: <2703a48b-dffb-47da-9731-63e3934e3abb@nvidia.com>
References: <20261211075044.4000714-1-hch@lst.de>
 <20261211075044.4000714-2-hch@lst.de>
In-Reply-To: <20261211075044.4000714-2-hch@lst.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR12MB4159:EE_|DS8PR12MB712524:EE_
x-ms-office365-filtering-correlation-id: edd5abfb-debd-46a9-c955-08df5fc68582
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|376014|23010399003|7416014|366016|38070700021|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
x-microsoft-antispam-message-info:
 PMbN9VMKD7URdea4euuhMlYMNAaz4Y5PCTH1B7L8ydk0/RLwfIhiC0cbEZ0t77OoaBJgnkS/mMlGDQSL6U5LIpZSWb1QTfpswIroPzuTHQAh432u5bYHSpbtPVo6UCj4GhJC9wLTjWNCVm2RSVNILb0BrOPlDc+MpO01NaBZf5EmcFc/jidPIDLn8ARdJgFhOHJ520yPPx6MbjTo2FngNoWtYuDddGDbXj7tWcv/FGQgswSe4+PWnOoQ0A5HBZHJzLUpspEZo/b1+d6d+UdDWdFw8M7vFLMeldBNxJOWRF4Xk8tKsylXjVvFU3Cn73tMAkLhoszNfKzAy73y47ITSnfBxuUHDy/8s5OGCn5OuVDpwuL1elBXvU7IztPER/eCdeKFxNhBg1JAE8uPmePql8oY+lij/F2X06QT8QjrPHlITf6OYIGTMgmmUO6JXdDhuA7Z0C7b7XIyiHvaM3hskbtTdm4s71L2AfOXWAFY7IFDTkTrJ3iOhQOEGrbFRfwMvF9u3KKEvFCDX/pNjuVNfszzqzQ26hJr0Ba84SAQO5g5xluuiR4ej4VadjyBR1bBwJgdz/nc7qSM5TQX0hIdhLocHaohPKrkCkU04scVs6F6lTty81lTnDb7CroxMz8kX1D9GAwheWIBqruwhC1EoO1LJI/ReoaNG7g01WYogRk/mpWJ1zNX0OPNYNFKZxO0QMEBehgzj9pIoHYwM6TaBBt/ktY14lNuHp7OTA8ckSA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB4159.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(23010399003)(7416014)(366016)(38070700021)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K2xaM01HaTdZTTdRYkwwVnUzanhiT0FOV0JJSGRWU3gzdXNSMjNIMUZuMno3?=
 =?utf-8?B?cDRKRENlaTVKWlJ5Y2NMTklDdm1LMjg5alhkR3lvVm9KbS9mR0dNd1laZUJO?=
 =?utf-8?B?eXZNY0ZNQVBXNDFtejgwSk5BeXBpM090VzNnQXNHU3p5bVUyRmlFTElVby9V?=
 =?utf-8?B?Sy9lSXRhbWk0QXJXQVMwUm5DVFNCTFlwamFCL0pHM1pVcitjbFlYWHA1b3k3?=
 =?utf-8?B?blVCT0V3T0FnQ3RPck9oVm1QTWs4WE1Xd3FJTUNSV0M5Vjd2SWYzUUNqbkZI?=
 =?utf-8?B?THFHdGx5VHUzWDZGT2lSQTNEYXp5bEc0TGlpU1ViL042TVF2M3FiWElKREVG?=
 =?utf-8?B?YXdVaytEa04zY084ZnN0V2JkeTFHSmlnUG8zYzhQV1praittL3NtcWFuWWVa?=
 =?utf-8?B?VDVUZEY1WTRiY0QzTm1rYktsNGRjZk9zRDhkSHhmUEZySnZ1YmxFdUxtakpr?=
 =?utf-8?B?ZlROOVlxMGFpL3BnNkdrUFcwUUNEUEw4YXh6ZUExYjNqeWFKV3FoZlRHY0cx?=
 =?utf-8?B?b21pVjBZSkl1SGxIRkVwN2JjbC9lTHdJRnk3VlBqK292ZEVjREs1dTN4YTg2?=
 =?utf-8?B?V1JYY2ZqZVhaQ0dmTG1jb2gxMkt4TytUNHdYc1gxQU55Y0R0K25MWmV0KzhE?=
 =?utf-8?B?ZGZ0bWRJQ3dvUUZxMzM5UitEMk5hZUdzQVA4ajJTZnFiMTFXR2VIRlBBakhm?=
 =?utf-8?B?b2laeU1hVU0xSFBWUkw4WHpDbGlkOER4WTh5a0JBQ0VGYzY2TmttZTI4V1Zs?=
 =?utf-8?B?KzhNODFMSHAwNlpqZXc2VU1pck1mdFQrMDJIRWc5L0FmeXk0VVp1UVY3VVpN?=
 =?utf-8?B?OU5lQktkQkV2OVpXR2VlZEdZUFJzQ3A4ZjAveXhEVGpML2g0bnhQczZ1b2Zr?=
 =?utf-8?B?MVhabFFSeFpsazFscjlaMDdIRnk4ZVJ1Qng0ZE1sT2VUcDhUSVBodmU3aUwz?=
 =?utf-8?B?K2RBTlluaThDT0RmQXMvUDJSVk56Y0NiUkRvek1nNGp6ZnhIZEZJT3MzMTVV?=
 =?utf-8?B?SGFkRU1YbkJpS2MwY2lsOFhTVjh0UXQ0ZUVpcDFCN3RITUlwSnFwdFRJYjUy?=
 =?utf-8?B?bUFFZUR6RUV0eEFCSzQxcVBGcVRBUGo5QXpmY1JmV2RLbWRycWNDcVhWZkpD?=
 =?utf-8?B?dEtGV2RrRDBxRkpoU2tMaWo3YVZvMllyeVRDL1Jyd0VWNmtYbUJhQWJwQ2pO?=
 =?utf-8?B?bWg1NDY4d2dIMzhLTXVsMW4wV0RYRzZjOU9hejJiN0xrdm5MWUZWRStuSkFC?=
 =?utf-8?B?Y1dWc0ZEeTdNMU9JTUI3aVdxSUdINE5rMkxnMlN5OFdSYkcreG50Sm9mYURF?=
 =?utf-8?B?NlJSTjhPbWZDbUlhUVJLUlRpTjdGRys3OGhueldaZkZWT3hFODZPYVhJZlp0?=
 =?utf-8?B?V3QybHpscG9HYUMwM1JoK3p1Qm9Wb3VkY2ZLekFxY2Y2b1I3QXcwYXhpWU9z?=
 =?utf-8?B?RENTdjRVK29nVzFvKzVoTjhJQzB3WGNRZ3FlWW9iWEIzYzVWMy82S3NoNnJn?=
 =?utf-8?B?aGowdGdpR3R0TGZBV3lTdU1xRC9XQ3pyVTN1b3BWZEl2Qi8yM3E0cUxSVW1J?=
 =?utf-8?B?dnVBbzJuR3VZRW8xWjBBeVpiN25EdXF1M0h1UlhmQUpIK2o4UmJhY21COFdv?=
 =?utf-8?B?VFdFbFZYeEZ3bFJlcDQxSkRySmxqbW1UWDZiNjJwNjhPSUdMNisxM25IM2Yy?=
 =?utf-8?B?N01aYURpK2ViaUsvUUtsd0FlN1llM01IN3QyNm11dFhDN0lGU29jdUhQOU52?=
 =?utf-8?B?a3RIcjRJb1U2eElHa2IxRjdWaTJpV3dhQ1R2ZjgwTTd1dC9JNDFmQ2JITktD?=
 =?utf-8?B?VUxUZTVKNFptUDBERkorMUVIK3VmZ0JOMzlkTzVuazRQNHhNUE1meXZOWmNS?=
 =?utf-8?B?YStwTDhwd3FpYkxRSm1QeDM1cENjYXplWUZDOVcyK1JhMVVYZXV3SVBBTldK?=
 =?utf-8?B?VTZWNklpZ2IxeFNpVDcza01zRWt6blJwMlNXNzlnRWl4OFYrM25ibEtqR1FJ?=
 =?utf-8?B?YzZadXFMS29XY3NSZEpQeDRleDlvWUtURjFRL2dmUUNFOWxNRm44cktPcUxF?=
 =?utf-8?B?U2VpeStUd0VNNHkxUDd3WTh1NXB0eWpGU3htYy9aa2EvK29EaWVuYXE3Smdn?=
 =?utf-8?B?S21zUlArTFpHbzZUU0RtZnRCemd2WXRZbldjTm9uYmJRaFNRdmpNVnU5NEFU?=
 =?utf-8?B?Z1dkVjZEMFc2YVRWUTNFOTBaMXVUaEdkYklCbVlFdllpa0dDNWZSYUNFZ25z?=
 =?utf-8?B?dWJFSklUN0NXVUd2WklNYitoc3ExSW5xd2c3d0pnMldpaWJlT0ptUmUzV0Nv?=
 =?utf-8?B?cmdBWE9uWnRxRkFSbWdtWjZ4RTlEd0RDbkplczNvVTkxUWFMV0JhaDNLeHBO?=
 =?utf-8?Q?1fv7Ci3ceVvNaJxAkDWjXXVTO/9qXA5jDCl1j?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8DE5B3967345C846A93F9C45755AC116@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: edd5abfb-debd-46a9-c955-08df5fc68582
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 00:57:15.7632
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vLEYPoLeOQJNYtxyOwliQayP7Dt70ma40n5fqRsGa3WD4/WOZBypdulrBB4hOW2lRF7cnV1oqfV6cRYpp+GI4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB712524

T24gMTIvMTAvMjYgMjM6NTAsIENocmlzdG9waCBIZWxsd2lnIHdyb3RlOg0KPiBTaW5jZSBjb21t
aXQgYmNiMGQ4NjdhNjAxICgiaW9tYXA6IHVzZSBiaW9fY29tcGxldGVfaW5fdGFzayBmb3INCj4g
YnVmZmVyZWQgc2ltcGxlIGRpbyByZWFkIGZhaWx1cmVzIiksIHRoZSBzaW1wbGUgcmVhZCBwYXRo
IGRvZXNuJ3QNCj4gZXZlciB1c2UgdGhlIHBlci1zYiBkaW8gYWlvIHdvcmtxdWV1ZSwgc28gZG9u
J3QgaW5pdGlhbGl6ZSBpdC4NCj4NCj4gU2lnbmVkLW9mZi1ieTogQ2hyaXN0b3BoIEhlbGx3aWc8
aGNoQGxzdC5kZT4NCj4gUmV2aWV3ZWQtYnk6IEZlbmduYW4gQ2hhbmc8Y2hhbmdmZW5nbmFuQGJ5
dGVkYW5jZS5jb20+DQo+IFJldmlld2VkLWJ5OiBDYXJsb3MgTWFpb2xpbm88Y21haW9saW5vQHJl
ZGhhdC5jb20+DQoNCg0KTG9va3MgZ29vZC4NCg0KUmV2aWV3ZWQtYnk6IENoYWl0YW55YSBLdWxr
YXJuaSA8a2NoQG52aWRpYS5jb20+DQoNCg0K
