Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185410;
	b=1NrLt/zYjcsxZ4HxwgX8bcJgzZL/lqgujZPEV13sFHGHNCt/RrvPz4KdpY0xB+D0NYB1
	 OKz55QjAyhMKCX8h0TdmuquYiafsw2MApvS11oKLxDxS6IB5idnHun/VD9wBIWhA4vEAC
	 +R00OMknV5/uN2vP6WSj0eChCBiAqtdfAx8ZbTwi+DoAZQdrgE+dc6gsz+X1tuaFiO4Oh
	 rp9kU5MXumvRn6YipO9F65doVFww0GVTIyGPVDwjHJwyVcp1b2i8vANIBlMzFziWgtTpw
	 X0B1U2CIRDciiQkHzewhpoh0cLorzoc7yU+nJLP5QUct43noJAkQRs7W0Qequ2RxF1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+OCxFraYl6sVK2fS2Xi96wVFR3njEnnw58f93Gkw0f8=;
	b=gDxZqdjZfYj2SpMdxcQMrqoeCzenw1YWHX3amMNlWlLYXyIVN97DuqXZ2+iL9ikOCj/n
	 Zx6XB3bscxyb0Esj8uvjaD4bm3miWVRdx559MjreUy690g84zLvRxHu0BrRNr5AbGWhLW
	 T1Yr6/+fbosP/fgeKYk7vSZluj/AN+cFuvA+fYGZgdrbQS6/sPVY/0IQ+UD+W4wl0Yww8
	 QTI/gc/T3m5oSUjPKGK7KBtxHdp8rVrRBCoAIDuot9bQeSIXcu3KlMCBQgXE6hzzF4iuO
	 92RgA5BqvjuYObvuW4muUesnAV/HA1g27yvI6tUjdE9NdGxQk7gl8Uhk18rqYjVra4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4vSJfcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18698606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 07:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4vSJfcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F5B21F000D9;
	Fri, 25 Dec 2026 07:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185409;
	bh=+OCxFraYl6sVK2fS2Xi96wVFR3njEnnw58f93Gkw0f8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N4vSJfcYkmkvv62GLhW7YGRUBjcHUMCNcMk/sB38V3hVjJyzYUdDmCo8dDrIGxOwi
	 i/BPRtP21bZXnoUOdoAuQJTjrl1wHm/bbGGIyT0hJlMYz2Re8mcIh/YTFcOEKNFOBT
	 DuDxXMg08Y/qNOiA2LPxHRgsdWCSPRixtfpFWJWji0U1rJKN8vDo/pGDsTiqt5W6kL
	 gYFv8GAZFKKjiPtP7yq27lNmQ9NnRqQrlUS4e9pDby2TMdm3N/BXJ6PxNHYrBkWYQW
	 C8hTxXoxqlq63iFo32NndHZWYsOOKAK8pnqavqNwEDurIXOppk2bemsCKqIefrkNVB
	 x7gjco1pVru5w==
Message-ID: <sashiko-outbox-288026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] xfs: fix clearing of an unaligned stale log block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-4-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
 <20261225-xfs-log-recovery-fixes-v1-4-7845129e2819@samsung.com>
Content-Type: text/plain; charset=utf-8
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
Date: Fri, 25 Dec 2026 07:56:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: unaligned chunks cause redundant I/O in
  xlog_write_log_records()
- [Low] xfs: duplicate sector read in xlog_write_log_records()
--

commit f739be4a6f0c60f7f2f9421d3bacbad55bcf7da4
Author: Daejun Park <daejun7.park@samsung.com>

xfs: fix clearing of an unaligned stale log block

This commit rewrites xlog_write_log_records() to read partial leading and
trailing log sectors before updating log records and writing whole sectors.

> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index f35d6d8e18826..df7d543f136d3 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c

[ ... ]

> @@ -1534,52 +1533,39 @@ xlog_write_log_records(

[ ... ]

> +	while (start_block < end_block) {
> +		int		stop =3D min(start_block + bufblks, end_block);
> +		int		balign =3D round_down(start_block, sectbb);
> +		int		ealign =3D round_down(stop, sectbb);
> =20
> -		/* We may need to do a read at the end to fill in part of
> -		 * the buffer in the final sector not covered by the write.
> -		 * If this is the same sector as the above read, skip it.
> +		/*
> +		 * We write whole log sectors. Read the first and the last one
> +		 * if they have blocks that must not change.
>  		 */
> -		ealign =3D round_down(end_block, sectbb);
> -		if (j =3D=3D 0 && (start_block + endcount > ealign)) {
> +		if (balign !=3D start_block) {
> +			error =3D xlog_bread_noalign(log, balign, sectbb, buffer);
> +			if (error)
> +				break;
> +		}
> +		if (ealign !=3D stop) {
>  			error =3D xlog_bread_noalign(log, ealign, sectbb,
> -					buffer + BBTOB(ealign - start_block));
> +					buffer + BBTOB(ealign - balign));
>  			if (error)
>  				break;
> -
>  		}

[Severity: Low]
Can this read the same log sector twice when start_block and stop fall
within the same sector?

When sectbb > 1 and both start_block and stop are unaligned inside one
sector (balign =3D=3D ealign), the first xlog_bread_noalign() reads that
sector into buffer and the second immediately re-reads it into buffer + 0.
Checking ealign !=3D stop && (balign =3D=3D start_block || ealign !=3D bali=
gn)
would avoid the duplicate synchronous read.

>  		offset =3D buffer + xlog_align(log, start_block);
> -		for (; j < endcount; j++) {
> -			xlog_add_record(log, offset, cycle, i+j,
> -					tail_cycle, tail_block);
> +		for (i =3D start_block; i < stop; i++) {
> +			xlog_add_record(log, offset, cycle, i, tail_cycle,
> +					tail_block);
>  			offset +=3D BBSIZE;
>  		}
> -		error =3D xlog_bwrite(log, start_block, endcount, buffer);
> +		error =3D xlog_bwrite(log, balign, stop - balign, buffer);
>  		if (error)
>  			break;
> -		start_block +=3D endcount;
> -		j =3D 0;
> +		start_block =3D stop;
>  	}

[Severity: Low]
Does leaving stop unaligned on intermediate iterations cause redundant
reads and overlapping sector writes across chunks?

When start_block is unaligned and bufblks < blocks, bufblks is a multiple
of sectbb, so stop and each subsequent start_block stay unaligned.  Every
chunk then reads both boundary sectors, and xlog_do_io() rounds
stop - balign up to write a trailing sector that the next chunk re-reads.

Aligning stop down to sectbb when stop < end_block would keep all
subsequent iterations sector-aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com?part=3D4
