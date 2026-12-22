Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952458;
	b=SRe9NPdNcYT8d4pcwro9FH1AVIEZ9arqKJQ+kqZ/dInatj/XxIxucxJYndKumAvtKvNi
	 s4No9cWQCdWfPZZU9v5jhOTO1R17f7TRl9ZpdX1usnT5hmzSjpF2J+zPBI7V4wXPniU84
	 6QVEXc2BEpW6tmqUzxw3OzRV+BXP4c8q3ga3jBod+/LvbSJgFxzvD1l7NK3earDycc7rK
	 XGzZS+AvVE4bYZwz2dwnyX0VyQGEvAJbzOUw57FuF4IePcnvdr6xKG82KCSC6ayxAeC5E
	 gcL5C/3MdO3FCU1QrrWdJ28Ejbj2gSn+NVRRleD76k4ov+IuEoaRrXF8S+vHvmc2IUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952458;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=ONlhrYa33q11PwOuSWMMlMGHcfq+YQ9W166ygHxn/JY=;
	b=RHG3EX1/jKmTqU3w6Q1PhG1AIaLogyx1V5ClfsO3RgKi/xNXhKbSSwd1tzeSEtZneA7l
	 wyjuqSoS8Sekugx3m71yWCb/LN4o+bXwgOX8YTxsNIgQwgLqLfP7Iln3xTZ9jfzk2TZe8
	 A2rEDZ3Lb2J9AjP5u+FmsIABrb6mcIAln1Ypw4akOM82paHRa86JUnYQ2zuzFPFyuDcbn
	 Gqs/Y08nUZrnDij9wzYq4xqLvGLtNknrQrwRQ5bY4gfkGFG7z0VahlWnsQwe8MtgOh4Cb
	 T98f3Ke/P63PVtxOUye2YrGHnmcSuU3VMtfyRuW9+jTKWuWAjhBmxBOiYZ7GcHj2Cvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkH588wI;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B2606A31A;
	Tue, 22 Dec 2026 15:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkH588wI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ONlhrYa33q11PwOuSWMMlMGHcfq+YQ9W166ygHxn/JY=; b=rkH588wIM34/M7InNiTb2WYseY
	0mGGOZUoYevB6WtWj7xCHjGiuDYPjbEaL8gOzEE3xEyAe30vOpc5VsM+CtOhQWD2A9WmAp0hgN1HQ
	iivcRREGVABoEvAj6mcK/Rdh5wWgDvSV7XYMfa12mYw5S+82Ap0HeVGNddHMIixzRacshD0xo7m2u
	22qbtEuc4OuxQr7u7fBtxxuu5qUDxWXCju9YnpX32CBTVrK4msxlMKILvIn8Mwomce6VoTvYYwI1w
	ZAPvV8ikUBl23siM3DCWMpXbCCCTX7uVuO/dCQCbguKfYfDM7aSW5AWRoi6Q400Yh25a3Ze3MS4xN
	AlOUfrSA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Z9-0000000Av9c-1t2V;
	Tue, 22 Dec 2026 15:14:15 +0000
Date: Tue, 22 Dec 2026 07:14:15 -0800
From: Christoph Hellwig <hch@infradead.org>
To: shao.mingyin@zte.com.cn
Cc: cem@kernel.org, linux-xfs@vger.kernel.org, hch@infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] xfs: clamp XFS_IOC_FSCOUNTS freedata to zero
Message-ID: <ayqTxza_-Vk5DPEI@infradead.org>
References: <202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 22, 2026 at 07:03:22PM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
> 
> xfs_ioc_fs_counts() computes freedata as the estimated free block count
> minus the number of blocks that are unavailable for allocation.
> xfs_estimate_freecounter() returns a signed value, but
> xfs_freecounter_unavailable() returns uint64_t, so the subtraction is
> performed in unsigned arithmetic and wraps around when the free block
> counter is below the unavailable count.  The ioctl then reports a
> freedata close to 2^64 instead of zero.
> 
> A filesystem can get into that state when the administrator reserves the
> free space: XFS_IOC_SET_RESBLKS sets a reservation larger than the
> available free blocks, leaving the free block counter at the unavailable
> count.  Freed blocks then refill the reserve instead of the free block
> counter, and subsequent freespace btree growth increases the unavailable
> count without decreasing the free block counter.
> 
> Commit 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as
> available") changed the FSCOUNTS ioctl to subtract the unavailable block
> count as statfs() does, but only statfs() clamps the result.  Commit
> f0b9e58eee23 ("xfs: fix f_bfree underflow in statfs()") later restored
> that clamp in statfs() after a refactor.  The FSCOUNTS ioctl, whose
> freedata value is used by xfs_io statfs, xfs_quota free and xfs_scrub's
> fscounters, still reports the wrapped value.
> 
> Factor the clamp into a shared helper used by both statfs() and the
> FSCOUNTS ioctl, and clamp freedata to zero the same way statfs() does.
> The 5.18-6.14 code uses percpu_counter_read_positive(&mp->m_fdblocks) -
> xfs_fdblocks_unavailable(mp); backports to those series need the
> equivalent clamp.
> 
> Fixes: 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as available")
> Cc: stable@vger.kernel.org # v5.18+
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Factor the free block clamp into a shared xfs_freecounter_available()
>   helper and move the underflow comment from statfs() there.
> - Wire up the reproducer as an xfstests test (sent separately).
> 
> v1: https://lore.kernel.org/all/20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn/
> 
> Tested on 7.4.0-rc5-next-20261204 (29beb21c21ad) with an x86_64 QEMU
> guest and a 2 GiB XFS image.  The guest creates 3000 64 KiB files, fills
> the rest of the filesystem with one large file until ENOSPC, reserves
> 100000000 blocks with XFS_IOC_SET_RESBLKS, deletes every other small
> file, syncs, and calls XFS_IOC_FSCOUNTS.  The unpatched and patched
> kernels are separate builds of the same commit and configuration and
> differ only by this diff.
> 
> On the unpatched kernel the ioctl reports a wrapped freedata instead of
> clamping it to zero as statfs() does; the patched kernel returns zero:
> 
>                             unpatched              patched
>   freedata (blocks)         18446744073709551578   0
>   f_blocks (blocks)         521728                 521728
>   f_bfree (blocks)          0                      0
> 
> The trigger uses the root-only XFS_IOC_SET_RESBLKS ioctl; the underflow
> magnitude depends on how many freespace btree blocks are allocated while
> the reserve is pinned (38 here).
> 
>  fs/xfs/xfs_ioctl.c |  4 ++--
>  fs/xfs/xfs_mount.c | 18 ++++++++++++++++++
>  fs/xfs/xfs_mount.h |  2 ++
>  fs/xfs/xfs_super.c |  4 +---
>  4 files changed, 23 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf95..ab73607b2425 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -1245,8 +1245,8 @@ xfs_ioc_fs_counts(
>  	struct xfs_fsop_counts	out = {
>  		.allocino = percpu_counter_read_positive(&mp->m_icount),
>  		.freeino  = percpu_counter_read_positive(&mp->m_ifree),
> -		.freedata = xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
> -				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS),
> +		.freedata = xfs_freecounter_available(mp, XC_FREE_BLOCKS,
> +				xfs_estimate_freecounter(mp, XC_FREE_BLOCKS)),

I think we should move the initial counter read into the helper as well.
Currently the two path differ in doing a full _sum vs _read_positive,
but we should probably stick to the more accurate and more expensive
_sum for both given that statfs is the much more heavily used API
anyway.

