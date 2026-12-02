Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202207;
	b=fd3QJnp6+r5t6T6ZArizOyE6JhsLg/UtgHF2XzB7gjcIvYsvbC7q6uK6B4bEzLBeZs5n
	 jK6oB1NuxjkIXWzYcoIU6gGPcKJo5CWMGi3zNirKdWLf5IRRXCGbJy4sWUtxtv6rbMBUO
	 gEBS1FJx7RSk3vL3ojA34EqRqOriNtFWR6UqbBut6fH4cNXTUKCL08m8HhmhHyQtGWt+c
	 NKHCnXIktauUhJeTU1RMgUPg/j6KQzkOFqXrcUdo1NHLEB4XVj9Ukdk5ialRJCm731Uqa
	 LZiZ9yS/Uqc089HGjmcgkzrgO9Pl4xAx/NVLAZ7eHe82xtisZndko7V/f23zoyBXM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202207;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:To:Cc:From:Mime-Version:
	 X-Lms-Return-Path:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 Subject:References;
	bh=r/6GNCbtUS5SfZWYfaVHE0MYAyCRWIHjGoFChUX4tPc=;
	b=NYteF4MnW0UU7gMf02dv9kJpYBcoOnEtcbU2ZrpMk11DxNnQ04/sNe4r59t9eSk3cRex
	 X1n4BDRhAEJu+8W09HAvS2VN/w4298mBPXH6sooOw0ZxrNmFY10ylVLYO4DJWt1eSpfge
	 XnVqIZ2EBP5f6ezNldo2aH82se8mtpzWgA5nvlsLTwK3nbAoOcdDxqX+pF6qQHvnU+V1z
	 Pgi1RB1heS9MNLCTsUruzg0DrjJIcvY+kEObdF5tMo/7nQpJPkLICOAlfSUecehq5Xrb+
	 j7SL7qAn28JyyIHH+PWHhXXwsnIpQ4F2tKaM7VrMZx7VYOyDgPe96XrHjdqo9K6TBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JBg7vYzy;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55B6606A681
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 09:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55B6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=JBg7vYzy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796202199; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=r/6GNCbtUS5SfZWYfaVHE0MYAyCRWIHjGoFChUX4tPc=;
 b=JBg7vYzyc3C35jXcue81UuaaSHfe1/DPBAmXMbG2kbfVGHPWvrdQTOp8ki5TUjg0GlSY+o
 8C9xS5SgUPjt0N07g0PWPCUU3yrc0I0lQmc4/bW7Q2d6kMDKFcpHZlN5M2FiV/dzDeWKiZ
 9hdNo7+KgkwvPEx9l9mlRnCxcdYmuZ3+P23wYh+EABd+dA+WaZHEfxIjQaOEvXHZ/JYhJG
 BCZSc0jiFn01Scp4aigikEfiArbzhNJOIZ9Au3bTuZQ/Ul+KLdoKK6EUU5WNdlNAvkhYVw
 kOAj200edbXDLjad3voewNZe5M/IQ4FiJbilkztCmFXPlgRvqKm7Q0T0Gjb3Rg==
Date: Wed, 02 Dec 2026 17:03:14 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.be5b28c8.0ab6.405d.b063.f46814ff7c44@bytedance.com>
To: "Christoph Hellwig" <hch@lst.de>
Cc: <brauner@kernel.org>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>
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
X-Lms-Return-Path: <lba+16b0fded5+fb55fc+vger.kernel.org+changfengnan@bytedance.com>
In-Reply-To: <20261202082058.1799710-1-hch@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] iomap: don't call sb_init_dio_done_wq from the simple dio read path
References: <20261202082058.1799710-1-hch@lst.de>

> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Wed, Dec 2, 2026, 16:21
> Subject:=C2=A0 [PATCH] iomap: don't call sb_init_dio_done_wq from the sim=
ple dio read path
> To: <brauner@kernel.org>
> Cc: <linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, <changf=
engnan@bytedance.com>
> Since commit bcb0d867a601 ("iomap: use bio_complete_in_task for
> buffered simple dio read failures"), the simple read path doesn't
> ever use the per-sb dio aio workqueue, so don't initialize it.
>=C2=A0
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Looks good to me.
Reviewed-by: Fengnan Chang <changfengnan@bytedance.com>

> ---
> =C2=A0fs/iomap/direct-io.c | 7 -------
> =C2=A01 file changed, 7 deletions(-)
>=C2=A0
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index f00b0841fdd0..0d6ce1a30b2c 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -1001,13 +1001,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb=
, struct iov_iter *iter,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_di=
o_end;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0if (unlikely(!iomi->inode->i_sb->s_dio_done_=
wq &&
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0!is_sync_kiocb(iocb))) {
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D sb_init_=
dio_done_wq(iomi->inode->i_sb);
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret < 0)
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0goto out_dio_end;
> - =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> -
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0trace_iomap_dio_rw_begin(iocb, iter, 0,=
 0);
> =C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bio =3D bio_alloc_bioset(iomi->iomap.bd=
ev,
> --=C2=A0
> 2.53.0
>=C2=A0
