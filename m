Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515970;
	b=CxUKh+uzLhbRvyCyrE1heGQlpCDuQwRbi9uZQYYI6+GlImUXQLlCW2VCxj620sh6t0k4
	 olpLS6L06RnSUKQ006Qo+xiGmAClNHNh4utxkuj0jsA21FV47ZgRaFFwXaWKHIbf+Fpdd
	 JnMENOR9qztwGz7LUTM9lo/FLgKPYLJ90zbjexZh3bhbkxnXmGWVqeelu8oJYZBC34LLC
	 UpZALdEvHb9mXQUfsKy/xGCQT4x1UWzz9a6VA0FDnJK+hV8LFYc5WZtExImZkiilbyCiG
	 +KUsbsxfDi8HC535whp49NR70e0WEn8INKJ8k4NgmG7n6X/wn70vDKvPvzA4Mgz0zqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515970;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=TkptLx7Ft6dAjs4bGcWVcMbe35udd+jsDed3aZ+Ick4=;
	b=CdkiMn70VhxBnejgZf0u280VBMtxrndWWvNKQbujz2qe3jvXGMD4Nf2nZlL70DD1/HV1
	 u9sSf8TvKIghpa/JW96jXw4MgWwsChhQxYnTUi5w8Nq5dxcC1H8MYG4oReMJ/9eXOXIa5
	 lyaip8fcSa5uIMU5c7laRrXuxVU/qXVxLdbiPfgABuPUHIvH365F27BI6/oOh0Hu5ogwT
	 Lw1ETY7OYhY+OgsgT/ZvbYC8zgY9ugTk8t8cM5sv4qPW9NgvLluw8I2NuJCD0zSr+R6sm
	 RuuHgFW0ExTdSlF00GRM8E+nHjPtCUmsecR/gwAQIoDwkk5XdfsWcAcvxrXhuXmSC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1RT1v7oY;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5qx5A7Uh;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y3YAwxcB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LBVfZgoG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D34606A31D;
	Thu, 17 Dec 2026 13:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1RT1v7oY;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5qx5A7Uh;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y3YAwxcB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LBVfZgoG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id EE64F2218B;
	Thu, 17 Dec 2026 13:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515968; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TkptLx7Ft6dAjs4bGcWVcMbe35udd+jsDed3aZ+Ick4=;
	b=1RT1v7oYj6ge1Pt29TDe2hmHArSQBG3jZRlDs18ZmKTOmcQS8LkqUWH+UkMux5sBAIhtDE
	y9ePVN2ca7lJTeSScViXHWpOwk8ZeJKojRRyMm3B9WRsHcuRtp+pgqgmHZmT6mQeqRD3aZ
	gsfsLXJ3o1K8m3LQ/+2j9KRWwuHUN7o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515968;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TkptLx7Ft6dAjs4bGcWVcMbe35udd+jsDed3aZ+Ick4=;
	b=5qx5A7UhNpFepX95BMcHKJ6t/JyIyXhh0lfQ1i5Kx4rUGuLwG3reKSdOvIJH/X5jVDOlwS
	AWZYakXskMYVARBg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515966; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TkptLx7Ft6dAjs4bGcWVcMbe35udd+jsDed3aZ+Ick4=;
	b=Y3YAwxcB/cvaUgzL2oBBNP6XqNaRRyxpsc+ZrTgrTSSfHW8dpxVaef9IZE+afxsJAXQBAd
	QvxwF/Dd1DKS4zgB06oQ/0Sy2vZM0Uj9WOw5tOyyu+MFtvvHeVWfYYZ5xDAoSwWayH468M
	2kxr9oMwtVRE6dSIRZFDYfRU/TtWZ6o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515966;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TkptLx7Ft6dAjs4bGcWVcMbe35udd+jsDed3aZ+Ick4=;
	b=LBVfZgoGS7Al+lpJvdhN4dMREvStKnKzvz5nxjEyirjWKUqtIR4iEazfIpvM3D1/qS3Unm
	NzlQZpcglwm7gEAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AD67713408;
	Thu, 17 Dec 2026 13:59:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hqr8Jb7qI2sqfAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:59:26 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 52CFA190940; Thu, 17 Dec 2026 14:59:22 +0100 (CET)
Date: Thu, 17 Dec 2026 14:59:22 +0100
From: Jan Kara <jack@suse.cz>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, agruenba@redhat.com, tytso@mit.edu, 
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 3/3] ext4: drop the punch hole writeback drain on the
 iomap path
Message-ID: <hbxjrfdy7ljgxyxb4w7vgnsgr3pqndlegux3xynliyzrzre6vk@tetcwljwt2sw>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[19];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[vger.kernel.org,redhat.com,mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,infradead.org,kernel.org,huawei.com,fnnas.com];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email,huawei.com:email]
X-Spam-Level: 

On Wed 16-12-26 18:39:11, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> The drain was needed because a partial invalidation of a dirty folio
> without an ifs could not clear the dirty bits of the punched blocks, so
> writeback could still submit I/O for blocks that were about to be freed.
> 
> This is fixed by the two preceding changes. ext4 now sets
> AS_RELEASE_ALWAYS in ext4_enable_buffered_iomap(), so
> folio_needs_release() is true even for a dirty folio without an ifs and
> truncate_inode_partial_folio() calls folio_invalidate(), which reaches
> iomap_invalidate_folio(). It materializes the ifs and clears the dirty
> bits of the invalidated range. This happens under the folio lock, which
> also serializes with iomap_writeback_folio(), and
> truncate_inode_partial_folio() has already waited for any earlier
> writeback before invalidating the folio, so writeback can no longer pick
> up the punched blocks. There is no in-flight I/O left to drain.
> 
> Drop the unconditional filemap_write_and_wait_range() added as a
> workaround in commit 3c612a5720942 ("ext4: drain writeback before
> removing extents on the iomap path").
> 
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Nice. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 0a4793c7f71b9..24bffa6534995 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>  	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
>  	if (ret)
>  		return ret;
> -	/*
> -	 * On the iomap path, partial invalidate of a folio without an ifs
> -	 * leaves sub-block dirty bits uncleared.  Drain writeback before
> -	 * removing extents so that any bio in flight on a partial folio
> -	 * completes against blocks still owned by this inode.
> -	 */
> -	if (ext4_inode_buffered_iomap(inode) ||
> -	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
> +	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
>  		ret = filemap_write_and_wait_range(inode->i_mapping, offset,
>  						   end - 1);
>  		if (ret)
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
