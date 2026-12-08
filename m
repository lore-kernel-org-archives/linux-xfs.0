Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738428;
	b=GfV/znC0tPdosrtY/mKaH7ED1OV5QtktcpCsY/kfVxE6csNaMXGSjfcHqhNAgcH9JXIm
	 xaR5XFz2EjHJKTqR9/zSSR5OauOP1p9eucASoJuQJgJ1RS7L7XnS2MKAw/PNa/DeJWtOS
	 3YhYAtLy3bMYL40+G+mrkz0JCoE5IbdRZIAjYSC5LUE2lBOdiXUtfE0ESn0l8L1FFdZuh
	 wwKB+0zWEo6RUJrVEvNTu1gUdrQc+OlVLZRiKlAROuh6Vs57NjqgqQLDlg9i3bxZ7tvC6
	 dm6QF/beqG8XLCUPJrYCPENlFs/MqCxXwGN/4hwmKZb0FcFVg+K+h9g/MBtFSj5UGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738428;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=Vfebpg2sjIxfGd9TmhtGryPj0xsJfbWKMV2PIRtTTSU=;
	b=MPQUKm5YxkZCkbpbpPfOOh2C8BPGa7+Oy6LkWv6fzUBgI6//PZwQbK2tSM4XXJS1szvf
	 KrbtFeuKMWQR3GGzwgkKChXgGs5OogBzyBKaeTnd+Wq0bVLUXS0whW+WVUAc6/MBhfa08
	 GeJ4Gz8VWXe/fm99XjWidB49s/yMX/sI2DHfWpGvMHQb/keNm5pI/Vgw463E7K3C9fGTl
	 lxwIQpJwRY6AAw3ypryGUhioFqctvqCCP5Zl946d0fgfF/ZMX3v7fGGErieORv4s7gTom
	 J1PnctSOem0jg0RVb19W8ZpaCoK3QzjIRUX4caBxIpjkZu5stNofjBqumN2Ng5FMEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mv0M6lUy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ituwUuHC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mv0M6lUy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ituwUuHC;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8924A606A31D;
	Tue,  8 Dec 2026 14:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8924A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mv0M6lUy;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ituwUuHC;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Mv0M6lUy;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ituwUuHC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AAED81FF11;
	Tue,  8 Dec 2026 14:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796738424; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vfebpg2sjIxfGd9TmhtGryPj0xsJfbWKMV2PIRtTTSU=;
	b=Mv0M6lUy2Qvl2NICh0jeh7JFqsy9hTOXy7BAGgpxQmN39bDKg6pS08Bg5hvghLSsHLCNLU
	3ah1nb2BLvgV6b3qxVwkmAjrL0WGzZLBjDfmq/cTvEtgDxfM/c0qCwyP2imK+cJuuKxzF4
	r70Vlp9qdU08sbSZOMMmGMijKWGACVI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796738424;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vfebpg2sjIxfGd9TmhtGryPj0xsJfbWKMV2PIRtTTSU=;
	b=ituwUuHCmSooqkqf16DOca8GVJLdc2zt2EKckD6FDtEAshYo5WHl3O3M2ZP2AoTcVNb2wq
	a0/0bWYkAnvqwmDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796738424; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vfebpg2sjIxfGd9TmhtGryPj0xsJfbWKMV2PIRtTTSU=;
	b=Mv0M6lUy2Qvl2NICh0jeh7JFqsy9hTOXy7BAGgpxQmN39bDKg6pS08Bg5hvghLSsHLCNLU
	3ah1nb2BLvgV6b3qxVwkmAjrL0WGzZLBjDfmq/cTvEtgDxfM/c0qCwyP2imK+cJuuKxzF4
	r70Vlp9qdU08sbSZOMMmGMijKWGACVI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796738424;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Vfebpg2sjIxfGd9TmhtGryPj0xsJfbWKMV2PIRtTTSU=;
	b=ituwUuHCmSooqkqf16DOca8GVJLdc2zt2EKckD6FDtEAshYo5WHl3O3M2ZP2AoTcVNb2wq
	a0/0bWYkAnvqwmDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7F947134C6;
	Tue,  8 Dec 2026 14:00:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xqYwF3gNGGuVBQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 08 Dec 2026 14:00:24 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EFF4AC9E0A; Tue, 08 Dec 2026 15:00:19 +0100 (CET)
Date: Tue, 8 Dec 2026 15:00:19 +0100
From: Jan Kara <jack@suse.cz>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, cem@kernel.org, dgc@kernel.org, jack@suse.com, 
	djwong@kernel.org, hch@lst.de, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, yangerkun@huawei.com, 
	chengzhihao1@huawei.com, houtao1@huawei.com, yi.zhang@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-ID: <kw2kuugvdhutoepbdkewlzksrnu2jncv5l55sp3ao55lzbjg7j@cgvj3kbva425>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
 <20261205011151.3117141-2-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261205011151.3117141-2-wozizhi@huaweicloud.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,huawei.com:email,suse.cz:email]
X-Spam-Score: -12.80

On Sat 05-12-26 09:11:51, Zizhi Wo wrote:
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

Looks good to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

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
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
