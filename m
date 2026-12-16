Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454836;
	b=I5H+uAfKpNZCbmuq2jBiFHDvidAgmTipeAEilufQJejTXSFIhiubCSM2j7QcGrefAnZ/
	 Ec1r4/uLLddupW/Urt9sY3fAX6lhI/FNnmK01LjODy3ELtxCNDQ1+cYYY4G/YnNyT+Jic
	 mD6QW7SBa0n+ZuWGnHP5cr4/T4wDBBcHf+Ypmu0qDbImBW3h2cX4ImZehLxGI1auEG/4A
	 Ljrny5H221JjIoOHSw30+opbek2f00cAHl4OOM1ohYjmfdufoO+h8lsb1qoG6VatAl7ce
	 oresQ5U0An93h1NGwjnNR7nR/DlJJl/tk2teZ7RPZGyx+peylv1G7CdmFhHn4HIT8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Ho5j4CIXr0Ex5wYEh4QNir0BOe/tk1V29O6FN2//y4=;
	b=BbHsE8ToZw4Ci9xR2vFX8k/CpC/X34KyfBj6RzLXazctI8E8lEm7MIm+TSyb2vBXC1wq
	 PE9vo+WSNVl3m2f01t5DuJUCntsq51G+PuL5oxePUwcHV1az2WIFEXfik/VrrZkOsHzZV
	 hEEZsy9G991DgQPg9qF7nmpCD+oRQEybWlX3Sxk4SO7RW/WrKdRTWLcXDmICQwQiBJ5y9
	 cUzCpmo8HWIRyt40vtbu1lAZogRGBDjPrT8cbnNmlDaZO4KemdzJYB1YARR9jdM0w6MNG
	 Gip6rJeQrSU6zPsgqpLHCUkEl/MnEn7E1XerBUMYmaeJIYuIdt51EUWMpRmOrttAJOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6P2YGVZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C07F606A339;
	Wed, 16 Dec 2026 21:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6P2YGVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36661F00936;
	Wed, 16 Dec 2026 21:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454836;
	bh=2Ho5j4CIXr0Ex5wYEh4QNir0BOe/tk1V29O6FN2//y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6P2YGVZMM5RqRRiTWbj77iRLFa68RiQoEWepYgEPz2mP6cSDmLeWl5udMOjLCyqb
	 KpzCMnGSLltaa0aP66l+UMgQptGb1XkgO132i4IW+MMZUy6UQNykDxaEBYTdQRxvEX
	 fOT4vl6bvbAZwlLmIX+wZu+SjR1oSQ91yqnZOGBuLHc9lq/mKwC1gHdb8cmabHbA8D
	 ed6OrYHWl3OCAnpXBeAhyhSE1Teh6yywo98/D6D+9KHUl1oBPRr8Kh8a81ObGJmulD
	 42vW6gWtlCPVLxqumzON6hdXiqQ2n4bP7xW5AIev6haYVkDJBzS8K06wUGElYYpJnq
	 wBWpYn3ltbjeg==
Message-ID: <sashiko-outbox-273874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] iomap, xfs: don't retry unaligned direct writes
 on -EAGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-xfs@vger.kernel.org
Cc: exfat@lists.linux.dev
In-Reply-To: <20261216185153.1450-3-mason@kernel.org>
References: <20261216185153.1450-1-mason@kernel.org>
 <20261216185153.1450-3-mason@kernel.org>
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
Date: Wed, 16 Dec 2026 21:00:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iomap, xfs: missing Fixes trailer on unaligned DIO bug-fix
  commit
- [Low] iomap: contradictory IOMAP_OVERWRITE_ONLY contract in
  operations.rst
--

commit 56c6d02fe128989eab21bf2ee2b9834df271c486
Author: Chris Mason <mason@kernel.org>

> iomap, xfs: don't retry unaligned direct writes on -EAGAIN
>
> XFS also overloads -EAGAIN for unaligned direct writes. If a lower layer
> fails a blocking one with that errno, XFS corrupts file data, livelocks
> or loses the error.
>
> XFS and iomap reject an IOMAP_DIO_OVERWRITE_ONLY write with -EAGAIN to
> ask for a retry under the exclusive lock. A stray -EAGAIN causes the
> same retry:
>
>     iomap_dio_rw()
>       submits part of the data        /* advances the iov_iter */
>       returns the stray -EAGAIN
>     iomap_dio_rw()                    /* retry at the same ki_pos */
>       writes the rest to the wrong offset
>
> If all of the data was submitted, the retry writes nothing and the error
> is lost. If none was, XFS can loop for as long as the error repeats,
> because the exclusive attempt retries on -EAGAIN too.
>
> The fix used here is to ask for this retry by returning 0 bytes written
> as well, so that -EAGAIN goes back to the caller like any other error.
>
> xfs_direct_write_iomap_begin() can't return a byte count, so it asks
> with -ENOTBLK. iomap already turns that into a byte count, so XFS
> doesn't fall back to buffered I/O. IOCB_NOWAIT writes still get -EAGAIN.
>
> iomap also returns 0 now for a blocking IOMAP_DIO_OVERWRITE_ONLY write
> past EOF. Only XFS sets that flag in mainline so far.
>
> Signed-off-by: Chris Mason <mason@kernel.org>

[Severity: Low]
This fixes a data-corruption and livelock bug on blocking unaligned direct
writes.  Should it include:

  Fixes: ed1128c2d0c8 ("xfs: reduce exclusive locking on unaligned dio")
  Fixes: 213f627104da ("iomap: add a IOMAP_DIO_OVERWRITE_ONLY flag")

> diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentati=
on/filesystems/iomap/operations.rst
> index a5784dee08509..d2dfd9aff69c6 100644
> --- a/Documentation/filesystems/iomap/operations.rst
> +++ b/Documentation/filesystems/iomap/operations.rst

[ ... ]

> @@ -560,6 +565,8 @@ IOMAP_WRITE`` with any combination of the following e=
nhancements:
>     The file I/O range must be aligned to the filesystem block size
>     if the mapping is unwritten and the filesystem cannot handle zeroing
>     the unaligned regions without exposing stale contents.
> +   To reject the write, return ``-ENOTBLK``, or ``-EAGAIN`` if
> +   ``IOMAP_NOWAIT`` is set.
> =20
>   * ``IOMAP_ATOMIC``: This write is being issued with torn-write
>     protection.

[Severity: Low]
Should the IOMAP_OVERWRITE_ONLY entry under fsdax Writes later in this file
also be updated?  It still states that a rejected mapping must fail with
-EAGAIN, which contradicts the Direct Writes section above and
xfs_direct_write_iomap_begin() (also used by xfs_dax_write_iomap_next()),
which now returns -ENOTBLK when IOMAP_NOWAIT is not set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185153.1450=
-1-mason@kernel.org?part=3D2
