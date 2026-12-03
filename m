Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288486;
	b=LTVtzd9eEQe1CShbBNi6gFESbHKxmutaM+bNXX5Qnbkh8VshGii2SzK3jrVZMtOOAWgT
	 BlIsQrZWGgj2LWLSYI0P2tpM0jRoGs7K/t8TJLfLK3zvK8nvf1SnDy8YZFwIpCAhBFC61
	 c1zmLWtniQWFPhRxnpvSzpGFtw6eLNpcf89B4rPA6s/yhtIWIBxeEVH3JmJEzw1aDxpWI
	 oW5Vc2xwBJEpchvxfSz49cX8wwnFMIRZ+UDpd5Zz/NGR5CMWnE/i+3lnRsdKcYmMQi14Y
	 +WjvQkN0H2nyMVZnHsQQ+psuR6CGZ7qsJuRep5gHOwqtg0pXp6BjAVHqvBIMAokrwkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288486;
	h=DMARC-Filter:DKIM-Signature:References:Content-Type:Date:Message-Id:
	 Subject:From:Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding:
	 To:Cc:In-Reply-To;
	bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
	b=XFoel96bpKFGZ6Rzz8FZ3/341LIiIphs30WeCcBUaXrFIIWCALzLcrnT9rPKZbAwagRt
	 QLjvbFpZqZf+0vAyRSDEPwi4I0A2szmfjgJm8o2kN5jBDwndhVgyilCFCn2qHhYEorbn2
	 mbeo6LCZ9rvgFUHE4RMKUtJCqPSvSUg+aY+ugQEQsxlGF/WX/tIhm+msigsr+8c0+2kXZ
	 YPHYdDT77wkYag1BP8wlpDoo/UZbTtxeBG3tXQwHr0yWqry698jnSS4cFhchu+b6rT1ex
	 KiLhvnd2hLMLIx/fxqovPSvKeznbhpiPHoF40QwHEa1g/9+SxCgWLrHr5o35x7QLvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J9hUHoEx;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9A3606A322
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J9hUHoEx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796288483; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
 b=J9hUHoExaMrGAZC2mNEwBXdIowDCXPm049E7bbMXDDQy4ycD/g6IIqL1aHkKDKm6wtT8py
 Jj8mqb5JQqtEOKbaQvIKPlZZwaUfW9iJEgN2Tg0IIurQJDpOFy3OqbHGAQELQScamu61uD
 /jtQFGqRjAHcjDc8NckxHi/fZ154wzGGeRtcvMweTej4e+93ygtlYvjpbvBKQhtkFaMRBI
 38ihhSGBYE5eShY1N89oTqIhNkMmJRsh0J14ieY6LDrkUUYmYGlfI0HsdLCsmG/dnjqf4I
 +edVjDBexhLB/CNPxUrb6WByAs/ZuZrAPmVLOVWNvJw0ZXASteqco1Bmd6WzOw==
References: <20261202121922.1633960-1-changfengnan@bytedance.com>
	<20261202165105.GA7048@lst.de>
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:01:04 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.3db8bddc.2255.44f8.b2a6.62152dc8c860@bytedance.com>
Subject: Re: [PATCH v2] iomap: only poll direct I/O that is a single bio
From: "changfengnan" <changfengnan@bytedance.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b112fd4+162b58+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	"Ming Lei" <ming.lei@redhat.com>, "Jens Axboe" <axboe@kernel.dk>, 
	"John Garry" <john.garry@linux.dev>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>
In-Reply-To: <20261202165105.GA7048@lst.de>


> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Thu, Dec 3, 2026, 00:51
> Subject:=C2=A0 Re: [PATCH v2] iomap: only poll direct I/O that is a singl=
e bio
> To: "Fengnan Chang"<changfengnan@bytedance.com>
> Cc: "Christian Brauner"<brauner@kernel.org>, "Christoph Hellwig"<hch@lst.=
de>, "Darrick J . Wong"<djwong@kernel.org>, "Ming Lei"<ming.lei@redhat.com>=
, "Jens Axboe"<axboe@kernel.dk>, "John Garry"<john.garry@linux.dev>, <linux=
-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.ke=
rnel.org>
> On Wed, Dec 02, 2026 at 12:19:22PM +0000, Fengnan Chang wrote:
> > @@ -729,6 +733,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter =
*iter,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->error =3D 0;
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->flags =3D dio_flags & (IOMAP_DIO=
_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->done_before =3D done_before;
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->wait_for_completion =3D wait_for_comp=
letion;
>=C2=A0
> This double assignment to dio->wait_for_completion is a bit confusing.
> What about killing the local wait_for_completion variable in
> __iomap_dio_rw to clean this up a bit? =C2=A0We can also do this as an
> incremental patch.

I will do this as an incremental patch. a little busy now.
Thanks.

>=C2=A0
> Otherwise looks good:
>=C2=A0
> Reviewed-by: Christoph Hellwig <hch@lst.de>
>=C2=A0
