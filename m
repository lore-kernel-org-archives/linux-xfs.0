Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612039;
	b=fb4chUGQr2pONomkCTaE56zHW0WWb25w/5BqnOATsRLhXN3Nw2NzivEN3a+3/rxb+gSn
	 o6Zw+WpXzHO0MRuMiGA/yo1glEhOvgmzlouQiUqVO9YWcguV3DwpuEGyfJWsGKcqg7//6
	 mPcjkiiF+67lUye8j8iJmSEyGt92I4ejZ+ns4O97Qa0sDz1p/o3USwBRGGHUz3ygSlDnC
	 53tHOI0gZgbbqLTN3sSyOnSYL4n9Bu6L+V7oMkvvtJmIPkKTpXX/drOGCZ6jjwj68aPVf
	 NpHzVC+1FzJ6Fx/nPFIWkqk51YDIKwSI5NaIFKtg/sG/yiLV8u5i/iIDUvxeMrGSN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612039;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=A1d3FoBYpE8k+u2gnFWBjH0+SrQeA3A2/rQKAJhbbAQ=;
	b=5pp6v+TfL5FEFMNPhYpWrEUoeSiXY0GA135kF7U7pFbMEdKpborJCmWAc5SgPPtANaLy
	 yyzfH/lSlsLlA6JRh1HZvu17FHq2TZ2s7FhDg1mTdtGhq/v1tPjm48dpxECrOcN8SWhO/
	 7uKyDy+P1Rn9ATN/zOQYu9/gW4ln5oyanRJoOhiF4DCdnWSpctJ64Z5fXyiAyg9tfqZnN
	 UezPH3RvqEUXJKBspFHDcIKzBZ37Ow4cwz7XAcIwZs34Z6rCjBNRm/iKe48iDiZSoZNag
	 OH3nTQqBk40L2nI7VqGs0Vrr5HHmwlnNaIDvsupjpQ5nLoSkq0cmklhuthLZbTVEenw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uKub1Lz1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNVPEGvr;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uKub1Lz1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNVPEGvr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAD4606A32D;
	Fri, 18 Dec 2026 16:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uKub1Lz1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNVPEGvr;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uKub1Lz1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNVPEGvr
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F3C51223CE;
	Fri, 18 Dec 2026 16:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797612035; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A1d3FoBYpE8k+u2gnFWBjH0+SrQeA3A2/rQKAJhbbAQ=;
	b=uKub1Lz15MJtt6S4dd4EXRAeVBsdy0l3xecKMu1QnP+Ly1DLXGHxQ5/rAb26Qc6rBCaQWh
	C05HpJArqoTbd/3MSfnJDha2U/sYEaOe6XyNt6+dfa04752egSHX1HxUuJAjw+70ZQQ3Rg
	A2C7VpfSOWzN2gmoNqaTMNjspeCBhMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797612035;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A1d3FoBYpE8k+u2gnFWBjH0+SrQeA3A2/rQKAJhbbAQ=;
	b=UNVPEGvrhEIQlPuO5vbJUwaO4pqy7jffWod35L0FP6zYNxfx8cay3dHgr6hajAKCTtSfYZ
	vshRTirpe3QH1XCg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797612035; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A1d3FoBYpE8k+u2gnFWBjH0+SrQeA3A2/rQKAJhbbAQ=;
	b=uKub1Lz15MJtt6S4dd4EXRAeVBsdy0l3xecKMu1QnP+Ly1DLXGHxQ5/rAb26Qc6rBCaQWh
	C05HpJArqoTbd/3MSfnJDha2U/sYEaOe6XyNt6+dfa04752egSHX1HxUuJAjw+70ZQQ3Rg
	A2C7VpfSOWzN2gmoNqaTMNjspeCBhMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797612035;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A1d3FoBYpE8k+u2gnFWBjH0+SrQeA3A2/rQKAJhbbAQ=;
	b=UNVPEGvrhEIQlPuO5vbJUwaO4pqy7jffWod35L0FP6zYNxfx8cay3dHgr6hajAKCTtSfYZ
	vshRTirpe3QH1XCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 17B7D134F4;
	Fri, 18 Dec 2026 16:40:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id SbxlBABiJWsNAwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:40:32 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A396519241E; Fri, 18 Dec 2026 17:40:27 +0100 (CET)
Date: Fri, 18 Dec 2026 17:40:27 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	jack@suse.cz, yi.zhang@huawei.com, brauner@kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 3/3] ext4: clear dirty folios in ext4_iomap_writepages()
 on shutdown
Message-ID: <ykr7kt57c25ztl52commukimwye34k3baiqzyqoe2d4dvomdai@rzy54auuiyez>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-4-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218102353.2641547-4-sunjunchao@bytedance.com>
X-Spam-Flag: NO
X-Spam-Score: -9.30
X-Spamd-Result: default: False [-9.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,suse.com:email,suse.cz:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri 18-12-26 18:23:53, Julian Sun wrote:
> Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
> immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
> folios, bypassing iomap's standard writeback-failure cleanup.
> 
> On forced shutdown, only return early when the mapping has no dirty
> folios, letting iomap_writepages() run its standard error path to
> discard dirty state and delayed allocations (matching XFS).
> EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
> dirty folios.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Fair. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index c1928102a492..0aa78edb3e37 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>  		.ops = &ext4_writeback_ops,
>  	};
>  
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; let iomap_writepages() discard them so they
> +	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
> +	 */
>  	ret = ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +	}
>  
>  	/*
>  	 * Submit the pending zeroed EOF block range if the entire
> @@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
>  	 */
>  	if (!ext4_inode_buffered_iomap(inode)) {
>  		ext4_writepages_up_read(sb, alloc_ctx);
> -		return 0;
> +		return ret;
>  	}
>  
>  	trace_ext4_writepages(inode, wbc);
>  	ret = iomap_writepages(&wpc);
> +	if (!ret)
> +		ret = ext4_emergency_state(sb);
>  	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
>  	ext4_writepages_up_read(sb, alloc_ctx);
>  
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
