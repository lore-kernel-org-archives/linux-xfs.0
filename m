Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515698;
	b=GAWNv/ZWSzR9GbOUiXq9yDqcsJ28n9W3vnbKlWSmlTKMHdRXjFyMj5PEYz+HtvdKQweW
	 KidXk6RStzpbmkYZkf7ZWDokhMhmk0S5wfMKMNmfqNRLmi3CtiiF0xrzXEHd9WVpNQoWB
	 vdVRGcGpzn8rNIb9dC8hHsJ9NcYH7RcmVF6YTiKhKcwt5/djrBUS5JBzUaxKe9mZ6PteY
	 pq3uF159sBpxxOSmuFZ/KDq/FcIVu8j2wcsunAjAzqzn9oSsUO1AXoA7TOjEFwFL34I4g
	 Fc3Al8TVTAHTHIUxIxJok0T6oLn2o4VwC6FfrxenkMGPnrVsdlCVkZ7nuQbh9ADKRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515698;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=8Wn/dt5zsK2Pu3StebH6H8ygKxSBxjwGYd12baMSHCg=;
	b=V4Ce/gS5/VGZgU7cRy8YjCedu5EePpN9bjRzE1e7VEtnPfPXAYrYYdNYaCo37S/oRU2Z
	 UrF47fSAhdPMEzvkVhmLa2eCbDgje2SpNr0w/OWXBY1bvZxQcNEEnxJkx941BITHlF6RB
	 JiNCxtxBOKM9tYcjVY5b93OgGM9ekRdeD8I9MPdOnXVY7kR+9n8ZMn/g+wy1Gu4L1BUd8
	 NRNpvX7pLmd0JUl49dvXagnBqAeJzx7DGTHaJVk3aGZq6ZEiVxL71yQ/ID6bWV75JNAzU
	 GpPLBThdnlVPK/1sL9mTY28Hs59VHx/SRPvAzEEVWLK3fP/frRYmxk52dCCdHpLo3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dgqh2u2U;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F3DKBJbV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dgqh2u2U;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F3DKBJbV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836B3606A31D;
	Thu, 17 Dec 2026 13:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dgqh2u2U;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F3DKBJbV;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dgqh2u2U;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F3DKBJbV
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7653222348;
	Thu, 17 Dec 2026 13:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515695; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Wn/dt5zsK2Pu3StebH6H8ygKxSBxjwGYd12baMSHCg=;
	b=dgqh2u2UjqWQDnKWJU0+NnnDYvJbNbZodMnaNvtR5HRsLcYR2KAxSrFDB7aTJQduKd2ABI
	NQCG3s+CVW1AdrrWZlWJ738IPNUf5vEzLEnuf0fUclguk+Jhd5Sm2/AWkG1BX+8Zbgicgh
	sFAX5E7zICsFaIdRisHOJ9O5maOCDwk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515695;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Wn/dt5zsK2Pu3StebH6H8ygKxSBxjwGYd12baMSHCg=;
	b=F3DKBJbVpaalLoohu67xd6cK449j1Ezgvid3A+pxsF8kYAc0LWOoZq7F9IAmL7WyZlpGl9
	bZtzPzzCuZAZzbBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=dgqh2u2U;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=F3DKBJbV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515695; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Wn/dt5zsK2Pu3StebH6H8ygKxSBxjwGYd12baMSHCg=;
	b=dgqh2u2UjqWQDnKWJU0+NnnDYvJbNbZodMnaNvtR5HRsLcYR2KAxSrFDB7aTJQduKd2ABI
	NQCG3s+CVW1AdrrWZlWJ738IPNUf5vEzLEnuf0fUclguk+Jhd5Sm2/AWkG1BX+8Zbgicgh
	sFAX5E7zICsFaIdRisHOJ9O5maOCDwk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515695;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8Wn/dt5zsK2Pu3StebH6H8ygKxSBxjwGYd12baMSHCg=;
	b=F3DKBJbVpaalLoohu67xd6cK449j1Ezgvid3A+pxsF8kYAc0LWOoZq7F9IAmL7WyZlpGl9
	bZtzPzzCuZAZzbBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3F43613408;
	Thu, 17 Dec 2026 13:54:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RZbrDK/pI2sUeAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:54:55 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DDE5A19093C; Thu, 17 Dec 2026 14:54:54 +0100 (CET)
Date: Thu, 17 Dec 2026 14:54:54 +0100
From: Jan Kara <jack@suse.cz>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, agruenba@redhat.com, tytso@mit.edu, 
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 1/3] iomap: materialize ifs when partially invalidating a
 dirty folio
Message-ID: <3k3bbzy656rr45t3kxlautihjnkyixvqstej5sarej6hbp7m5q@nba6q3tnx7c2>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
X-Rspamd-Queue-Id: 7653222348
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[19];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,redhat.com,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,infradead.org,kernel.org,huawei.com,fnnas.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -11.51

On Wed 16-12-26 18:39:09, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> A folio dirtied by a buffered write that covered the whole folio may
> have no iomap_folio_state (ifs) attached. Partially invalidating such a
> folio, for example when punching a hole, cannot clear the dirty bits of
> the invalidated blocks because iomap_clear_range_dirty() has no
> per-block state to update.
> 
> When the folio is written back afterwards, iomap_writeback_folio()
> allocates an ifs and marks the whole folio dirty, so it submits
> writeback for the blocks that the punch hole is about to free. If the
> I/O completes after those blocks have been freed and reallocated, it
> silently corrupts the data of another file. Most filesystems drain
> writeback before punching a hole to avoid this race. ext4 originally
> did not do so, but adopted the same approach as a temporary measure in
> commit 3c612a5720942 ("ext4: drain writeback before removing extents on
> the iomap path") when converting its I/O path to iomap.
> 
> Materialize the ifs in iomap_invalidate_folio() before clearing the
> range, preparing for ext4 to drop the writeback drain in
> ext4_punch_hole().
> 
> Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Looks good to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/iomap/buffered-io.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 5d789655b8600..883b2afda1247 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -830,8 +830,9 @@ EXPORT_SYMBOL_GPL(iomap_release_folio);
>  
>  void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>  {
> -	trace_iomap_invalidate_folio(folio->mapping->host,
> -					folio_pos(folio) + offset, len);
> +	struct inode *inode = folio->mapping->host;
> +
> +	trace_iomap_invalidate_folio(inode, folio_pos(folio) + offset, len);
>  
>  	/*
>  	 * If we're invalidating the entire folio, clear the dirty state
> @@ -842,6 +843,8 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>  		folio_cancel_dirty(folio);
>  		ifs_free(folio);
>  	} else {
> +		if (folio_test_dirty(folio))
> +			ifs_alloc(inode, folio, 0);
>  		iomap_clear_range_dirty(folio, offset, len);
>  	}
>  }
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
