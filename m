Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868978;
	b=odPI1vSNctuapPs47hkInIxUXtnGXllBBLwiIR71ArtRwYYQQVu3qOgr5pZixKVPD9Sa
	 4TrAWjcSViIiocolj+ZPULwOtNzX+EKsNM6EJPF3APXup8bX8s2eKylhRyWRIIU5u5vqh
	 3bXupyZ/bOHOCD1jHMRd8oMJzTk9Efp/dDsYbJO8kBpjJqZUtSN0UqSzOIQTotAIcWWUs
	 n1HSt4OxGzxNDol/d96phDKZZNXtvJtYFpdbGA8qCtS4knfXRxp3dcdUQYCAxwHrRFoJz
	 Jb/hQ9pBQdyiFnu+2KioABaqFOiKGTMX8+QytHIJRAkTYUtpn+Py3j0vTFOp7500xCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fV1e9uRBX+TyP7F/+gizRBBpqjA3QOTX9e9+ofwY1kY=;
	b=Qd6Kl6vE5pbBgHNY02vZkmhV2+F09VIHULvQRFhghn0m7NiWuyvYUE1jqmU6UtOyGvHO
	 XQImecm117k5nKANHWzXfU/b18pEZM6Juf7ViTKejS8c4A2zkWWy2+CCMQyHV59KuWr/Y
	 zBoP6jM3sl0YUDfrYrIZkGlxAfJtWn7g8slkryKpHLPp0IQ7W5Rq2ex7k+t5esx0Xcwe4
	 Rar4acdZHqFXJttdzkSLCsNV4/Yb+EtcVZItfMRLi6Kq4ptRjxLqmHm1vqbtLza6Hmcna
	 Krp4BdoAXDddAAgLvL9gaYz0SC9YHDzhGxNuk7ceJr/xaN4t1lTDGINWjP+i95/ddkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLoabGjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955B2606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLoabGjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ADE31F000C4;
	Sat,  2 Jan 2027 05:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798868978;
	bh=fV1e9uRBX+TyP7F/+gizRBBpqjA3QOTX9e9+ofwY1kY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLoabGjERjoQC5hxAwGDYF+yEJciCLNoWkaD8NdkkMTjLXDkn6wgy0/K5ACiXEB0r
	 zyKchiRiL6yJWw1HQK6J1sx42Ui3fq65Dy2yzqINS0t1QX4De0xDM4M+cACe9NAQb+
	 g+p8r7zfujsG1nI+aZ4OZVCM2HWKXEyBXcguOEdUOnEoNfP5WhlIXjwmRgVwEkJr7d
	 nTMtn038XObvCPAGsBBmiU28pEs0ACNidXhVRxLINp08Oq9oA7jxpKJ8joIIebNWJA
	 eu1wruWe7Qp03Gpxol6Rncx5UaZ3EO/ms+RF/tyuC/hHSTn3KDpWLk80eBP+SHAhSE
	 TWZgab4NjTJfg==
Message-ID: <sashiko-outbox-295202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] iomap: let filesystems protect the mappings used by
 direct I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eddie Susalla" <ejsusalla@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270102052739.343755-3-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
 <20270102052739.343755-3-ejsusalla@gmail.com>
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
Date: Sat, 02 Jan 2027 05:49:37 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iomap: ITER_ALLOW_P2PDMA exposes PCI P2PDMA pages to CPU
  memcpy/memset
- [High] iomap: unbounded upfront FOLL_PIN and vmalloc in
  iomap_dio_pin_buffer()
- [Medium] iomap: iomap_dio_bvec_length() rejects valid I/O on unaligned
  maxsize
- [Medium] iomap: per-IO kvmalloc_array() over-allocation and vmalloc
  fallback on DIO
- [Medium] iomap: redundant IRQ unpinning and double workqueue hop in
  iomap_dio_done()
- [Low] iomap: struct iomap_dio grows from kmalloc-96 to kmalloc-128 for
  all DIO
- [Low] iomap: duplicate bvec DMA alignment scan in
  iomap_dio_bio_iter_one()
--

commit d8f975f044db9ba0c85c5f80945c3c903ea1283d
Author: Eddie Susalla <ejsusalla@gmail.com>

iomap: let filesystems protect the mappings used by direct I/O

This commit adds ->begin_mapping, ->end_mapping, and ->data_bdev callbacks
to iomap_dio_ops so filesystems can keep block mappings alive across direct
I/O.  To avoid waiting on page cache writeback while mappings are protected,
it pins and dirties user pages up front into a bvec array and disables
polled I/O for those requests.

> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index a6229be2c19df..5a0ba0ba3072d 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c

[ ... ]

> @@ -38,6 +39,10 @@ struct iomap_dio {
>  	size_t			done_before;
>  	bool			wait_for_completion;
> =20
> +	/* user pages pinned before ->begin_mapping */
> +	struct bio_vec		*bvecs;
> +	unsigned int		nr_bvecs;
> +
>  	union {

[Severity: Low]
Can bvecs and nr_bvecs be placed in existing padding so struct iomap_dio
stays in kmalloc-96?

On 64-bit kernels without CONFIG_LOCKDEP, adding these fields grows struct
iomap_dio from 96 to 112 bytes, pushing every kmalloc_obj(*dio) into
kmalloc-128 even for filesystems that do not use ->begin_mapping.  Putting
nr_bvecs in the 4-byte hole after error and moving wait_for_completion into
a bit of dio->flags leaves room for bvecs without growing the struct.

[ ... ]

> +static int iomap_dio_pin_buffer(struct iomap_dio *dio, struct iov_iter *=
iter,
> +		size_t len, struct iov_iter *pinned)
> +{
> +	struct inode *inode =3D file_inode(dio->iocb->ki_filp);
> +	struct block_device *bdev =3D dio->dops->data_bdev(inode);
> +	size_t count =3D iov_iter_count(iter), done =3D 0;
> +	iov_iter_extraction_t flags =3D 0;
> +	unsigned int max_bvecs, i;
> +	ssize_t ret;
> +
> +	if (blk_queue_pci_p2pdma(bdev_get_queue(bdev)))
> +		flags |=3D ITER_ALLOW_P2PDMA;

[Severity: High]
Can setting ITER_ALLOW_P2PDMA here expose PCI P2PDMA pages to direct CPU
memcpy or memset?

Because dio->submit.iter is replaced with an ITER_BVEC before extent types
are known and regardless of IOMAP_DIO_BOUNCE, P2PDMA pages pinned here reach
iomap_dio_hole_iter() (iov_iter_zero()), iomap_dio_inline_iter()
(copy_from_iter()/copy_to_iter()), and bio_iov_iter_bounce_write()
(copy_folio_from_iter()).  Those helpers use iterate_bvec() ->
kmap_local_page() and touch the noncached MMIO kernel mapping with CPU
instructions, which violates the FOLL_PCI_P2PDMA contract and can corrupt
data or crash the kernel (for example, a synchronous data abort on arm64).

> +	iov_iter_truncate(iter, len);
> +	max_bvecs =3D iov_iter_npages(iter, INT_MAX);
> +	dio->nr_bvecs =3D 0;
> +	dio->bvecs =3D kvmalloc_array(max_bvecs, sizeof(*dio->bvecs),
> +				    GFP_KERNEL_ACCOUNT);
> +	if (!dio->bvecs) {
> +		ret =3D -ENOMEM;
> +		goto out_restore_iter;
> +	}

[Severity: Medium]
Does sizing dio->bvecs with iov_iter_npages() and allocating it per I/O
introduce avoidable allocation overhead and vmalloc fallbacks?

Every user-backed direct I/O using ->begin_mapping now pays a separate heap
allocation with memcg accounting instead of using bio inline vecs.  For
requests larger than 1 MiB (more than 256 base pages, even when THP or
hugetlb pages coalesce into a few bvecs), kvmalloc_array() drops
__GFP_DIRECT_RECLAIM above PAGE_SIZE and can fall back to vmalloc()/vfree(),
incurring vmap lock contention, TLB shootdowns, and unnecessary workqueue
deferral when iomap_dio_unpin_needs_work() sees is_vmalloc_addr(dio->bvecs).

> +	while (done < len) {
> +		unsigned short nr =3D 0;
> +
> +		ret =3D iov_iter_extract_bvecs(iter,
> +				dio->bvecs + dio->nr_bvecs, len - done,
> +				&nr,
> +				min(max_bvecs - dio->nr_bvecs, BIO_MAX_VECS),
> +				0, flags);
> +		if (!ret)
> +			ret =3D -EINVAL;
> +		if (ret < 0)
> +			goto out_unpin;
> +		dio->nr_bvecs +=3D nr;
> +		done +=3D ret;
> +	}
> +
> +	/* See bio_set_pages_dirty(). */
> +	if (!(dio->flags & IOMAP_DIO_WRITE)) {
> +		for (i =3D 0; i < dio->nr_bvecs; i++) {
> +			struct folio *folio =3D bvec_folio(&dio->bvecs[i]);
> +
> +			folio_lock(folio);
> +			folio_mark_dirty(folio);
> +			folio_unlock(folio);
> +		}
> +	}

[Severity: High]
Can an unprivileged user pin up to 2 GiB of unreclaimable FOLL_PIN memory
per direct I/O request here?

iomap_dio_pin_buffer() runs for the full request length (up to MAX_RW_COUNT)
before alignment checks, extent lookups, or block-queue throttling, pinning
up to 524,288 pages outside RLIMIT_MEMLOCK and allocating up to ~8 MiB of
vmalloc memory even for sparse hole reads or unaligned requests.  Concurrent
async or multi-threaded direct I/Os can exhaust physical memory, and the
pin, folio-dirtying, and unpin loops all run for up to 524,288 iterations
without checking fatal_signal_pending() or calling cond_resched().

[ ... ]

> +static ssize_t iomap_dio_bvec_length(const struct iov_iter *iter,
> +		unsigned int maxsize, unsigned int mem_align_mask,
> +		unsigned int alignment)
> +{
> +	struct bvec_iter start =3D {
> +		.bi_size =3D min_t(size_t, iov_iter_count(iter), maxsize),
> +		.bi_offset =3D iter->iov_offset,
> +	};
> +	struct bvec_iter cursor;
> +	struct bio_vec bv;
> +	struct page *first;
> +	unsigned int length =3D 0;
> +
> +	if (!start.bi_size)
> +		return -EINVAL;
> +	first =3D iter->bvec->bv_page;
> +	for_each_mp_bvec(bv, iter->bvec, cursor, start) {
> +		if (!zone_device_pages_dma_compatible(first, bv.bv_page))
> +			break;
> +		if ((bv.bv_offset | bv.bv_len) & mem_align_mask)
> +			return -EINVAL;
> +		length +=3D bv.bv_len;
> +	}
> +	length =3D round_down(length, alignment);

[Severity: Medium]
Does clamping start.bi_size to maxsize cause a spurious -EINVAL when
maxsize is not aligned to mem_align_mask + 1?

When IOMAP_F_INTEGRITY is set, iomap_max_bio_size() returns
max_integrity_io_size(), which is only guaranteed to be aligned to
(1 << interval_exp) (for example, 512 bytes) even when dma_alignment is
4096 bytes.  For a valid DMA-aligned request larger than maxsize,
for_each_mp_bvec() truncates the last bio_vec's bv_len to the unaligned
remainder and fails the mem_align_mask check before round_down() runs.
Rounding maxsize down to max(alignment, mem_align_mask + 1) before building
start would avoid this.

[ ... ]

> @@ -214,6 +364,13 @@ static void iomap_dio_done(struct iomap_dio *dio)
>  	if (dio->error)
>  		dio->flags |=3D IOMAP_DIO_COMP_WORK;
> =20
> +	if (dio->bvecs) {
> +		if (iomap_dio_unpin_needs_work(dio))
> +			dio->flags |=3D IOMAP_DIO_COMP_WORK;
> +		else
> +			iomap_dio_unpin_buffer(dio, false);
> +	}
> +

[Severity: Medium]
Should this block skip inline unpinning when IOMAP_DIO_COMP_WORK is already
set, and avoid re-queueing when already running in task context?

When IOMAP_DIO_COMP_WORK is set (or about to be set by the f_mapping->nrpag=
es
check below), iomap_dio_complete() will already run on s_dio_done_wq and
unpin dio->bvecs there, so unpinning up to 256 bvecs here adds avoidable
IRQ latency.  Conversely, when __iomap_dio_bio_end_io() calls
iomap_dio_done() with inline_completion set from task-context ioend
completion, iomap_dio_unpin_needs_work() can re-set IOMAP_DIO_COMP_WORK and
trigger a redundant second workqueue hop to s_dio_done_wq.

[ ... ]

> @@ -343,15 +500,29 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_=
iter *iter,
>  		blk_opf_t op)
>  {
>  	struct kiocb *iocb =3D dio->iocb;
> +	struct iov_iter *data =3D dio->submit.iter, limited;
>  	unsigned int maxsize =3D iomap_max_bio_size(&iter->iomap);
>  	unsigned int nr_vecs;
>  	struct bio *bio;
>  	ssize_t ret;
> =20
> +	if (dio->bvecs && !(dio->flags & IOMAP_DIO_BOUNCE)) {
> +		ret =3D iomap_dio_bvec_length(data, maxsize,
> +				bdev_dma_alignment(iter->iomap.bdev),
> +				alignment);
> +		if (ret < 0)
> +			return ret;
> +		if ((op & REQ_ATOMIC) && ret !=3D iov_iter_count(data))
> +			return -EINVAL;
> +		limited =3D *data;
> +		iov_iter_truncate(&limited, ret);
> +		data =3D &limited;
> +	}

[ ... ]

>  	if (dio->flags & IOMAP_DIO_BOUNCE)
> -		ret =3D bio_iov_iter_bounce_write(bio, dio->submit.iter, maxsize,
> +		ret =3D bio_iov_iter_bounce_write(bio, data, maxsize,
>  				alignment);
>  	else
> -		ret =3D bio_iov_iter_get_pages(bio, dio->submit.iter, maxsize,
> +		ret =3D bio_iov_iter_get_pages(bio, data, maxsize,
>  				bdev_dma_alignment(bio->bi_bdev), alignment - 1);

[Severity: Low]
Does calling bio_iov_iter_get_pages() with bdev_dma_alignment(bio->bi_bdev)
repeat the bvec alignment scan already done by iomap_dio_bvec_length()?

On kernels with CONFIG_DEBUG_KERNEL=3Dy, bio_iov_iter_get_pages() takes the
bio_iov_iter_set() path for ITER_BVEC and runs bio_iov_bvec_aligned(),
which walks every bio_vec a second time checking the same mask.  Passing 0
for mem_align_mask when dio->bvecs is set would avoid the duplicate scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102052739.3437=
55-1-ejsusalla@gmail.com?part=3D2
