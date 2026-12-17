Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515863;
	b=U+fjJsrGnhvnneuAmpoH8jNf9Z66gMrBC66KWbTCpacXepxvzUj/8vtjuWcfdN4l7k4D
	 t7Bkqlv1wuCDzcSvlgLAAGnfVifyP4iSJKByfcVzq+YVHKRtsehGWyz+Ay11ediqHZUJu
	 LMQfkpMZ0G8sQp6NlP768cdaNbk8uZGHjhx6CHYMnTQUwGzEACF257uG5Tyev5YS9WOjx
	 XV2RTf1uUtSrlmpw+oIOPSj349bbUzv6Auj8Sy03hV7wrsWpc/1g601AX/KOcGlPYZ5Qz
	 4VLILaR3VJEPBJrUx4xhXl4ptO/j9qfFCyXieeCmwMM/NUHV2EZGcejf2R3SJQ4paRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515863;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=DDahjcUM75wYRcW6YETB9TURoJozED0NrazU13jgreU=;
	b=Km53GX+jTzW8u9rwFudI+GAutX+04A5wEpqDbTrcV2kixk8NaQbZ92G0HvCu1+2iI5pP
	 0bMhgKPsSGKik8HfNuFXLaz2v4f8htVDWzGVe7QznRTUz2B4XsHKEbcz7foNRblYyRg+B
	 MCfrKxJEKzfXeVrwfHycO0ZGDbeUFxnrLT0TqHplYvg95UlwO9Hmz6H0SjF+OPIamK4+o
	 d2VvYVvqLa/5nnh2za5zFigTLl5hj1OA6klrZBAedHTAWHvQdHrnl1pTjCmlf50hMWdpZ
	 KKgfuneuVPej7THlsreCJM5O5Xv7NBojEEpgAZzGwlnroTogIWHiYNUEdflUndSc/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qP4OUN0r;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=01HcJDVc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VxJXpCxv;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="J69n/nJI";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9330C606A31D;
	Thu, 17 Dec 2026 13:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9330C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qP4OUN0r;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=01HcJDVc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VxJXpCxv;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J69n/nJI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4CA002234A;
	Thu, 17 Dec 2026 13:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515860; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DDahjcUM75wYRcW6YETB9TURoJozED0NrazU13jgreU=;
	b=qP4OUN0rsOo/wnsbDO5N0PZ/YpYj4XHvFCiRFz2y5XqjgJzTkbJimoKRaK9v+SNXPg/F2X
	tVzZ7q8PbfVnSOVpiV5Oe4DuTrub7Q+TjHgPxmALtbYfrafYpb0hDeku0fmZ6vJhExE2gJ
	9m/b/rE11jZev+mVWD5S4r3gp9FjiXk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515860;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DDahjcUM75wYRcW6YETB9TURoJozED0NrazU13jgreU=;
	b=01HcJDVcH5pIPyi06Dq4aGaxYDxApvvaCaj5001fgJT6mgBop+pL1Kjf+EkGoJL5GkyWGS
	qhUxQKIppJuRxRCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797515859; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DDahjcUM75wYRcW6YETB9TURoJozED0NrazU13jgreU=;
	b=VxJXpCxvfctyaR+Z9SiPzlcmmy3wVVTheDTCT05mCQgJmuli+0cQk3lcStYpKxXf8XNWcG
	Vl4qmWgWpqalVTqv1yGHrThP0j2LN2sj6rJSpdaf5TIPPRioAJmkuDpJV/HfFwlHpBxdmy
	H+wCOqO0/NPnU++u9foiZYhIVxdKqpY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797515859;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DDahjcUM75wYRcW6YETB9TURoJozED0NrazU13jgreU=;
	b=J69n/nJIzuCgDPTzzGy/NuIkub0qcexgZL0koyNGL/AqLMeqy7jk6D16OwZo9ypCwcRAQG
	IHhyyFpSMp1tR9Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0FA4313408;
	Thu, 17 Dec 2026 13:57:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0YrlOVLqI2uDegAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:57:39 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id A161519093E; Thu, 17 Dec 2026 14:57:38 +0100 (CET)
Date: Thu, 17 Dec 2026 14:57:38 +0100
From: Jan Kara <jack@suse.cz>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, agruenba@redhat.com, tytso@mit.edu, 
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
Message-ID: <tt7ba6dmtosneubyr7q2ykhlus3wgtudaj67s5dk2dqatp35zh@ozfficivp3qg>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Level: 

On Wed 16-12-26 18:39:10, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> iomap can now materialize the ifs when partially invalidating a dirty
> folio, but a folio without private data is skipped by
> truncate_inode_partial_folio() before ->invalidate_folio() is called.
> 
> Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
> so that iomap_invalidate_folio() is invoked and can clear the invalidated
> range. Clear the flag in ext4_disable_buffered_iomap() when the inode
> leaves the iomap path.
> 
> Note that the flag is mapping-wide, so folio_needs_release() now returns
> true for every folio of the mapping and filemap_release_folio() no
> longer short-circuits to true for a folio without an ifs. Instead, it
> reaches iomap_release_folio(), which returns false while the folio is
> dirty and calls ifs_free() otherwise. One side effect is that a dirty
> folio without an ifs can therefore no longer be split, though this is
> also consistent with the traditional buffer_head path, so it should not
> be much of a problem. Most of the other paths that could be affected
> already test for dirty folios themselves, so there is no practical
> impact there. Clean folios are unaffected since ifs_free() is safe with
> or without an ifs.
> 
> Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Makes sense. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/inode.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..0a4793c7f71b9 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -6260,6 +6260,16 @@ void ext4_enable_buffered_iomap(struct inode *inode)
>  
>  	ext4_set_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
>  
> +	/*
> +	 * Let partial invalidation of a dirty folio without an ifs reach
> +	 * iomap_invalidate_folio(), which can create the ifs and clear the
> +	 * dirty bits of the invalidated range, and avoid the race between
> +	 * partial punch and writeback, which could otherwise write to freed
> +	 * and reused blocks and corrupt data.  DAX doesn't use that path.
> +	 */
> +	if (!IS_DAX(inode))
> +		mapping_set_release_always(inode->i_mapping);
> +
>  	/*
>  	 * Install the iomap end_io handler on the shared conversion
>  	 * work.  This is safe at inode initialization and during the
> @@ -6274,6 +6284,9 @@ static void ext4_disable_buffered_iomap(struct inode *inode)
>  {
>  	ext4_clear_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
>  
> +	/* AS_RELEASE_ALWAYS is only needed while the iomap path is used. */
> +	mapping_clear_release_always(inode->i_mapping);
> +
>  	/*
>  	 * Reinstall the buffer_head end_io handler on the shared
>  	 * conversion work.  This is safe during the buffered I/O path
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
