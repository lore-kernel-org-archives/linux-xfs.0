Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890166;
	b=fno9VpAhp45NfOoOqCn7O1rn+FOWHRuAasEUVD6b7OGTEvJ0nmv3kxC3coFHZvrmB1wK
	 MIsKCLW9l9WuYs5lBI90XbvKYJro/X8O1h9+ALbbK2yVd2848BjERCgMB7Kf09l6SYk30
	 bMTVW6rcsFJjHl1X8ptcNQfuQ0uwje563oU1/O4xICDg2nxKN68HeNRqT1HpB2xYRatDy
	 XEXWTibmk3ZCTCcNlVemhl6YAQDcNKlsOxP0Omu2kNmb4sNtk+8KlUClOtagdElUKKoAX
	 2a1a7h8hxnkeTSo23VtL0lzpyKj/rtMLpQUNiHSR4fZKtdbq9KJ8pxrXVVcFVx8KWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7hkIujrRDlCzdsp1uWUstHkpUcLfJXfjl4r1xHTM+lM=;
	b=EU19xnrRTxvIhg6huvmdkyJy41P0oTMW6x4ESnirnfG9USKGayUqngJnfk0JTY4noBz3
	 E3miu93m8/W76F4+n4HI4LpyQgE2aQraTuKlHuE5ZXnakhL5g30hGgoXrcXWOc3Pc3jvX
	 ofN3yCrWIdyVJJpMn+s3MRnNrSMp1x5DE9f/nhDWVQlr3oIT5UdLgJqvJr/eyT1WnYg6y
	 xFFhMp3dEmpGF0ogvEjvMcTH6f/mKlxx0RJecVk7bf8ldhQt0zaEmAC/QAO3w9osU5j/R
	 pSlRuPLFi0pERGbwe1TCHBZHeZM706vQ04QJ3iFYfeQ1gO3U86gr1pZh1l6kHOxp4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4pCZSj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDEE606A31A;
	Thu, 10 Dec 2026 08:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4pCZSj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C037A1F0092B;
	Thu, 10 Dec 2026 08:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890166;
	bh=7hkIujrRDlCzdsp1uWUstHkpUcLfJXfjl4r1xHTM+lM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e4pCZSj229GUKDNXbBRh1xw5Yv+Nwtt2Z3udbw/jeG9m3fa87ime4VYrY++o8mQrF
	 PiD3ZUMJgTk0dIwAztG9VyxxNgdXo0Kfi6R3fNMrnqw1wbs117ZW4U52zmCTN0lSct
	 SG9s3M7W4HXEw9CpzU7itSRuHaJXfPKjvacZ9UINiYod8tBTcmRXYyHNypAFjSiRcE
	 ES0RbDfAFr1RqCqIK4cndv0+JIJr39rxOqBCMe0g3wsf1/QJvynr845cLmPSTotdfG
	 /YDL3toXSrAf9VNBPsCZMCEUQGoYH7AdZdoO1C+9fj/d6ChzpuXxX5FyU+5P/Pt3t8
	 PoRbdVIYnr94g==
Date: Thu, 10 Dec 2026 09:09:19 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, dgc@kernel.org, jack@suse.com, djwong@kernel.org,
	hch@lst.de, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	yangerkun@huawei.com, chengzhihao1@huawei.com, houtao1@huawei.com,
	yi.zhang@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-ID: <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261205011151.3117141-1-wozizhi@huaweicloud.com>

On Sat, Dec 05, 2026 at 09:11:50AM +0800, Zizhi Wo wrote:
> From: Zizhi Wo <wozizhi@huawei.com>
> 
> __iomap_dio_rw() only rejects reads that start at or past EOF. A read
> that crosses EOF keeps its full length, so the bytes past i_size are
> still processed, and a hole among them is zero-filled into the caller's
> buffer with iov_iter_zero(). Those bytes are reverted after the loop and
> never returned.
> 
> The extra work also costs performance for every iterator. For a
> user-backed iterator it can also fail: if the pages past i_size are not
> writable, the read returns -EFAULT instead of the bytes it did read.
> 
> Cap iomi.len at round_up(dio->i_size, i_blocksize(inode)) - iomi.pos.
> iomap_length() bounds every extent operation by iomi.len, so nothing
> past the last block is read or zero-filled.
> 
> i_size = 8K, block size = 4K, read at offset 4K with length 8K:
> 
>              0           4K           8K          12K
>              |            |            |            |
>   file:      [============|============]
>   request:                [============|============]
>   returned:               [============]
>   old:                    [= 4K data ==|= 4K zero ==]   <- extra zero-fill
>   new:                    [= 4K data ==]
> 
> Use i_blocksize() and not the device logical block size. With
> IOMAP_DIO_FSBLOCK_ALIGNED, i_blocksize() is the unit iomap checks.
> Without it the unit is the bdev logical block size, which is only
> known inside iomap_begin and can differ between mappings (xfs rtdev,
> btrfs multi-device). Rounding up to i_blocksize() is still correct:
> those filesystems reject a block size smaller than the device logical
> block size, and both are powers of two, so the rounded length is a
> multiple of it.
> 
> Truncating the caller's iterator would give the same bound but is not
> safe: btrfs and gfs2 reuse it after a partial read and i_size may grow
> between attempts, so the part beyond i_size must stay in it. Capping
> iomi.len leaves the iterator untouched.
> 
> Signed-off-by: Zizhi Wo <wozizhi@huawei.com>

This looks good, but I'm really interested on how this has been
identified?!

For the patch:
Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

> ---
>  fs/iomap/direct-io.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index f00b0841fdd0..b1a6583b57fb 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -738,10 +738,20 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
>  
>  	if (iov_iter_rw(iter) == READ) {
>  		if (iomi.pos >= dio->i_size)
>  			goto out_free_dio;
>  
> +		/*
> +		 * Reading or zero-filling past the last block of the file is
> +		 * pointless, and the zero-fill can fail with -EFAULT on an
> +		 * otherwise valid short read. Cap this call at the end of
> +		 * that block.
> +		 */
> +		iomi.len = min_t(u64, iomi.len,
> +				 round_up(dio->i_size, i_blocksize(inode)) -
> +				 iomi.pos);
> +
>  		if (user_backed_iter(iter))
>  			dio->flags |= IOMAP_DIO_USER_BACKED;
>  
>  		ret = kiocb_write_and_wait(iocb, iomi.len);
>  		if (ret)
> -- 
> 2.52.0
> 
