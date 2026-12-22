Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900121;
	b=ulNeVE2KNyQ7I69f+OxaTra4Ni0qKmvnZeUAxFLidaJUQYjVSlWBLsfKzQ6+CJI+k2Mo
	 t3Klp6udp316Z4SW0ooI8Z/Tjj3PvbkFHIDPqhF/3Z6CKwp+eRH30yxYabyCr9CxJbHj/
	 uttpdieEcIys7WMoo8xgw8RbPKvpe/wBMNqfNvuHOSYXY+EXU7zS31xSJrgZaKlF494GK
	 9gM9hgsO49sso8s9+UAE1yfK8qJ/tW9YtYeU61XFi/cJjIVG3y0npNqsn/mgdYEs2JIB/
	 jNbYm4q5zzJw8U1zBinz/kwduEVbT4hXdxMGTLnw0Z6RuSMEEi2i4gfDgi5VdewwB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VJ6sSNPruaWlsAQz55fUVkmdyuuSw3vg5qIIxxmP7Z8=;
	b=BA7lACLrooC1QtSDH0DhjOQaMP8Rtty0cuIuXGjwd+NbzoUAU2OWWvy/loXdeEioz1m2
	 PVmHNRuayuyJjPoFvnVOdpIgWS0GH7omlXvkTAmwygsdMSveW1mr7TkJNeAu6hWp12una
	 rAqP4oMaagHeSe6aKMcJ4m0B1FpnhWRgNOTIR6YOgBCaThhgPXSbRBAAGpAddOdAtL8x7
	 /QulfyqyGcsSVdCs5+pwdigdLPUP51au5lGvtHTsT0UC2AkMsZDZzwLfVh9Q9etN5UVH/
	 mVwasjkv11HEOZ4B8h0DTvbTj06MwCyWGT6NTObJ6B3R0hhpOrcBZ5c/F+HZivAm0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwtYCMa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D676606A31A;
	Tue, 22 Dec 2026 00:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwtYCMa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD97B1F000D9;
	Tue, 22 Dec 2026 00:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900120;
	bh=VJ6sSNPruaWlsAQz55fUVkmdyuuSw3vg5qIIxxmP7Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XwtYCMa8qCdLLPdWTRilciqUa+u89CO4vZm21AYWLtUFM1wajtdaGGiK0Lft0I7gZ
	 FooxhgepzVIfJRJGE2K4pSS+DH10/44FZzV7K33yNmrX6V4e7gdRpmGy4DzDMcGt/z
	 N4GNpWzw5FP07Xb1M018CxNdJrA85oFQCCiYpjl3DJLAJG+sjR8axNrJBDVUgNIrA+
	 2QfFGS16JXbUl/FgB3zbApN/o0NJ4y9MrnUA06Obh2CQ2HVLsMJcZVxuJGC/bw2uTe
	 P0UvAxiVyjEVat+3KLqSjOpBkqOKwJyDslkvLeSGDrGOqKl69pWxZqGNsxuMSWk2N7
	 mXEjMmBVnWzHg==
Message-ID: <sashiko-outbox-283558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 02/22] iomap: add a helper to mark a range of a
 folio dirty
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:42:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iomap: iomap_dirty_folio_range() omits clearing PG_reclaim
  before dirtying
--

commit 53449eb9c3b4260749e94056a12444e98409ba86
Author: Ernest Borowski <ernest.borowski.git@proton.me>

iomap: add a helper to mark a range of a folio dirty

This commit adds iomap_dirty_folio_range() to mark a folio and only the
blocks covering a byte range dirty, sharing an internal helper with
iomap_dirty_folio().

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 35969318a5746..18d215de17ded 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -847,15 +847,35 @@ void iomap_invalidate_folio(struct folio *folio, si=
ze_t offset, size_t len)
>  }
>  EXPORT_SYMBOL_GPL(iomap_invalidate_folio);
> =20
> -bool iomap_dirty_folio(struct address_space *mapping, struct folio *foli=
o)
> +static bool __iomap_dirty_folio_range(struct address_space *mapping,
> +		struct folio *folio, size_t off, size_t len)
>  {
> -	struct inode *inode =3D mapping->host;
> -	size_t len =3D folio_size(folio);
> -
> -	ifs_alloc(inode, folio, 0);
> -	iomap_set_range_dirty(folio, 0, len);
> +	ifs_alloc(mapping->host, folio, 0);
> +	iomap_set_range_dirty(folio, off, len);
>  	return filemap_dirty_folio(mapping, folio);
>  }
> +
> +/**
> + * iomap_dirty_folio_range - mark a range of a folio dirty
> + * @folio: the locked, uptodate folio
> + * @off: byte offset of the range in @folio
> + * @len: length of the range in bytes
> + *
> + * Mark the blocks that cover [@off, @off + @len) and @folio dirty, but =
none
> + * of the other blocks of @folio, so that writeback writes only those bl=
ocks.
> + *
> + * Return: true if @folio was clean before, as filemap_dirty_folio() doe=
s.
> + */
> +bool iomap_dirty_folio_range(struct folio *folio, size_t off, size_t len)
> +{
> +	return __iomap_dirty_folio_range(folio->mapping, folio, off, len);
> +}
> +EXPORT_SYMBOL_GPL(iomap_dirty_folio_range);

[Severity: Low]
Should iomap_dirty_folio_range() clear PG_reclaim before calling
filemap_dirty_folio()?

Unlike iomap_dirty_folio(), which is invoked through folio_mark_dirty(),
iomap_dirty_folio_range() bypasses folio_mark_dirty() and leaves
PG_reclaim set.  Because PG_readahead aliases PG_reclaim, an uptodate
folio populated by readahead can be dirtied with that bit still set.

Neither folio_clear_dirty_for_io() nor __folio_start_writeback() clears
PG_reclaim.  During writeback, shrink_folio_list() then treats the folio
as congested, and folio_end_writeback_no_dropbehind() prematurely rotates
it to the inactive LRU tail.

Calling folio_clear_reclaim() when folio_test_reclaim(folio) is set, as
folio_mark_dirty() and btrfs_folio_mark_dirty() do, would match the
folio_mark_dirty() contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D2
