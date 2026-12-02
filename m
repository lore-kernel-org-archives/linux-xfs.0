Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176610;
	b=adZ/01Z5cBCDDgVrb+khzz/aacZovp4tAxhGw9wvoYjVa3diEfyhK9NjLqoNXdDaUJlB
	 4zpRC7hbvO60jeSZ9jCgzTsgTv5XFjGk336D83Hx2xs85uKsNUdhbHcqZgBGORl/9qezX
	 7qEZH2/Ir8TEOARsnKnOb8h5q2ZPUglfdCtzN7VX+wqbDLifLYf8ymi6u8vnqG/+zNYa3
	 mSlVlhWJDIDvlmra0cPCt+kOWeWoioKbHnSRL0eiqnmK/swEgQ946P3/yizmSf72qMD1g
	 bz15LJqM525qsY4yP+GYnsSt/nGPFhne4F9oo2J7u//x+1erpQmS/pAWTVdGKGLazJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176610;
	h=DMARC-Filter:DKIM-Signature:Content-Type:X-Lms-Return-Path:
	 User-Agent:References:X-Original-From:Content-Transfer-Encoding:From:
	 Subject:Message-Id:Mime-Version:In-Reply-To:To:Cc:Date;
	bh=WRVaMcIfq9f2F2vDIy3MYktk9+XLKSPzWgoYhiR8O7Q=;
	b=EYJteRyoNUB8fCMN6PLpCPH/Zzrot/XtatjSOLeHozxo/tu0zG2zvf0M6wj7k/VlvEFu
	 MEkYzN4aHXGo79okp14TYdcEeVqRVT4kf6X5JWaW2+8nf6AtRmHuI5jk3g42nXsErUSlr
	 geQDzu6CP003X2PPjCVg3zfpObggbGEvcvTNEj7ZkBfempIPu8Ye6fPupTCXZ+Rm4r+4R
	 JBXy6Qnu3NKh3NrbFGDMXObvWJ5wR8ne9gmzRTx8NNSXRfVB6fI6ZCkUPmgsCwQrsvHLW
	 Scw3gr+STz7yKBAQK8l79Ja0mMqY81srEwyzkfz8C/W9Pvwe8WbnMEyaQx1LWWMapjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5SXsD6F;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB2D606A323
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 01:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=X5SXsD6F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796176603; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=WRVaMcIfq9f2F2vDIy3MYktk9+XLKSPzWgoYhiR8O7Q=;
 b=X5SXsD6FUWHcdUtvOaTgPllNx1M/GMRHf/UG2LaUPxWQX0kM4YEpq17tkJiZU9dmVdDmoi
 lVmPgzXbMO9eu2JIeGim1NDsE9zWYKlJJMMpYtVTcXkU+HxA5KxG2RtnUPQi/x5URBaqCe
 fUkxtCDtkLm/2DHlpxOtgDIC9+3SqC8t+6Y8Jjvyxgu3tBMYQxvnhPqqsC4PN1uL+ire1P
 BrdG5WRkerksAmNYSpFWEx58xi9g6QKm5XvQ6oG54UD1sf7AHsS2Wp4sizL2d8qZ+wS5h6
 l0m5Xoft5UpDfdvVYchi5kwWxOvCtK15OJCkYEc5/pf88fYN3ChxRZ6Ia8LQkQ==
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b0f7ada+3586b4+vger.kernel.org+changfengnan@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <20261201034922.203226-1-changfengnan@bytedance.com> <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
X-Original-From: Fengnan <changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
From: "Fengnan" <changfengnan@bytedance.com>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
Message-Id: <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	<linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, 
	<linux-ext4@vger.kernel.org>, <tom.leiming@gmail.com>
Date: Wed, 2 Dec 2026 09:56:29 +0800

=E5=9C=A8 01/12/26 21:26, Christian Brauner =E5=86=99=E9=81=93:
> On Tue, Dec 01, 2026 at 03:49:22AM +0000, Fengnan Chang wrote:
>> +	if (wait_for_completion)
>> +		iocb->ki_flags &=3D ~IOCB_HIPRI;
>=20
> One question. wait_for_completion can also flip to true after we've
> already submitted, no?
>=20
> * partial -EFAULT with IOMAP_DIO_PARTIAL
> * -ENOTBLK fallback
>=20
> In both cases it's set after the iomap_iter() loop.
>=20
> By then the first bio might have gone out with REQ_POLLED. Can't that
> end up in the same stall? I might misunderstand.
>=20
Yes, you're right, thanks. Both the IOMAP_DIO_PARTIAL -EFAULT case and
the -ENOTBLK fallback set wait_for_completion after the iomap_iter()
loop, when the first bio may already have been submitted with
REQ_POLLED, so they can hit the same stall.

Clearing IOCB_HIPRI up front can't cover those. For v2 I plan to poll
from the wait loop instead, i.e. call iocb_bio_iopoll() while
iocb->private is set and fall back to blk_io_schedule() otherwise,
similar to what the loop did before sync polling was removed. That
covers the FORCE_WAIT case and both late paths. I'll send v2 after
testing it.
