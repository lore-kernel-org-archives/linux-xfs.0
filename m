Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298581;
	b=HVfUDcqwWR3zTuUxFYM2KyFUXfdS2bg28IG+D+kAoSdzmGZAhIubGmY9f8e1HpSq3TlN
	 qCVq+ntzn4tzEPIAIWLuyvwJ2YpSb3geA14rD2nOwn6hw6MZvWuENVFnr5JpF2LOOHk28
	 DgInxYi7rsjTqRviLVudyh+LhoqCg7dfSiI+lIU6OYtxyvwQuYJBnilGQtaIvPpReZ11L
	 2iaoVxEwriqS63tGFfdye9nplmOZKbhV15esNJzRpEOt/CI9sdvaYcyrQvQ6a2i8ubH4+
	 gIzf1G2nD4XEmGcwQcJdBHCbuc/+H5b0uSvGqkm38AHz+4GhVRk377F3RrC+9w3xUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CrzxTLUDwaZIJXCVtVjYTFMVP2/h0n1929l0HrunT24=;
	b=UC6q5bNoo/gKFRwHYUyax30E02G6uSWPc63s5k1gNposhqri/iYj6LRqDUatXYf+fakb
	 Xrqij4i9CsxAo6h3PQdIR1zPIVPaGmwgLUnn5Lm+rHGGJ8XD4lcj4CDadWoVK2PZlJiAA
	 0W7e+6GG3auWGc6uY6nTkMj0EHL6rWvKq4lCMyTxuBs0kLujPsWG35vY/2nUi685pAW7d
	 2IwEKN3LcptBUZiduW8eUjkna+Clbho5S3tzZGGqn5NLkzRBTZ3Rmq6Ei1Enmo/n+6Hf/
	 gPDV9gFQ60MTe+6L9k9OJIqqgjZsBZXDRXZdPOEn5EeBv0sL2zOXvaRY8/Te5MZBWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEV4nwJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB380606A31D;
	Tue, 15 Dec 2026 01:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEV4nwJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99FCC1F00936;
	Tue, 15 Dec 2026 01:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298581;
	bh=CrzxTLUDwaZIJXCVtVjYTFMVP2/h0n1929l0HrunT24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NEV4nwJFrmAUHVF43MXTC5sgpYDPKOj8sOFxweVpqdkTx5KwBHambaL8HRrMovL1h
	 5QJUJY5L+fxvl1V1uJif/q8LCXiRzTSghTG9F2pBeHmf9HqWw80qxePDAwQf+6t47n
	 N0Y7RcLWNGTGobuPHw+8GStjYT9nDXqKXg+Bw8/vg25OQZn/DlOySTjjtUApBDxeRo
	 tdvIgTbp1KS7DvknRyoNqLQFXVrsv5R/PMYjRif9s4Y3KeXy/WtTGWWVjNFUsk9+Oq
	 OfYaG1iOLq6A5hxaBZTqBVj3svf6amKz2oUDj1D3h0MSc1gytD77eEz/oFq6YVwlUt
	 eocHlTfibpgWg==
Message-ID: <sashiko-outbox-269789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/18] ntfs: zero the rest of a new cluster after a
 short buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-10-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-10-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:36:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: ntfs_write_delalloc_release() skips tail zeroing on
  0-copy and delalloc
- [Medium] ntfs: ntfs_dirty_cluster_tail() error leaves delalloc tail
  unzeroed
--

commit 5db6e07fe5c5389743199dd3e42b244c86c77a93
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the rest of a new cluster after a short buffered write

This commit marks buffered write mappings created from holes and zeroes or
dirties the rest of the cluster when a short write stops mid-cluster.  It a=
lso
switches edge zeroing in ntfs_write_simple_iomap_begin_non_resident() to
ntfs_zero_range_unkillable() and truncates partially zeroed folios below
initialized_size on failure.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index ed4c08faeb60d..105898dfc66e2 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -850,11 +870,94 @@ static void __ntfs_write_delalloc_release(struct in=
ode *inode, loff_t pos,

[ ... ]

>  static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
>  					loff_t length, ssize_t written,
>  					unsigned int flags, struct iomap *iomap)
>  {
> +	struct ntfs_volume *vol =3D NTFS_I(inode)->vol;
> +
>  	filemap_invalidate_lock(inode->i_mapping);
> +	/*
> +	 * A copy that stopped inside a cluster which was a hole leaves the
> +	 * rest of that cluster neither written nor zeroed, but writeback
> +	 * allocates the whole cluster and writes only the dirty blocks, so
> +	 * the old contents of the cluster would show through.
> +	 */
> +	if (written && iomap->flags & NTFS_IOMAP_F_WAS_HOLE) {
> +		loff_t start =3D pos + written;
> +		loff_t end =3D min_t(loff_t, round_up(start, vol->cluster_size),
> +				   i_size_read(inode));
> +		int err =3D 0;
> +
> +		if (end > start)
> +			err =3D ntfs_dirty_cluster_tail(inode, start, end);

[Severity: High]
Can a zero-byte copy onto an already-uptodate folio leave a new delalloc
cluster unzeroed here when written is 0 (or pos + written is cluster-aligne=
d)?

On a volume with cluster_size > PAGE_SIZE, if a cluster-aligned write into a
hole below initialized_size hits an uptodate folio with no iomap_folio_state
and copy_folio_from_iter_atomic() returns 0 (for example after a concurrent
munmap of the source buffer), __iomap_write_end() still marks the folio dir=
ty:

fs/iomap/buffered-io.c:__iomap_write_end() {
	...
	if (unlikely(copied < len && !folio_test_uptodate(folio)))
		return false;
	iomap_set_range_uptodate(folio, offset_in_folio(folio, pos), len);
	iomap_set_range_dirty(folio, offset_in_folio(folio, pos), copied);
	filemap_dirty_folio(inode->i_mapping, folio);
	return true;
}

With written still 0, ntfs_write_delalloc_release() skips
ntfs_dirty_cluster_tail().  __ntfs_write_delalloc_release() then skips the
dirty first folio and rounds the rest of the cluster inwards to empty,
leaving the cluster as LCN_DELALLOC with only its first folio dirty.

Writeback then allocates the cluster without zeroing the remaining folios,
exposing stale disk data on reads.  Later buffered writes into that
LCN_DELALLOC cluster leave IOMAP_F_NEW and NTFS_IOMAP_F_WAS_HOLE unset in
ntfs_write_simple_iomap_begin_non_resident(), skipping tail zeroing too.

> +		if (err) {
> +			ntfs_error(vol->sb,
> +				   "Failed to zero [%lld, %lld) of inode 0x%llx after a short write:=
 %d",
> +				   start, end, NTFS_I(inode)->mft_no, err);
> +			NVolSetErrors(vol);
> +			/* the write returns the bytes copied; let fsync() see it */
> +			mapping_set_error(inode->i_mapping, err);
> +		}

[Severity: Medium]
When ntfs_dirty_cluster_tail() fails, does leaving the cluster as LCN_DELAL=
LOC
still expose unzeroed disk blocks to later reads?

On a volume with cluster_size > PAGE_SIZE, a folio allocation -ENOMEM witho=
ut
a fatal signal makes ntfs_zero_range_unkillable() return -ENOMEM directly.
Because written > 0, __ntfs_write_delalloc_release() rounds start_byte up to
the next cluster, leaving this cluster as LCN_DELALLOC with an unzeroed tai=
l.

NVolSetErrors(vol) only marks the volume dirty on sync or unmount without
blocking I/O, and mapping_set_error() only surfaces to fsync().  Writeback
then allocates the cluster without zeroing the tail, exposing stale disk da=
ta
on read, while a transient -ENOMEM permanently marks the volume dirty.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D10
