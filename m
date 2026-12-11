Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998932;
	b=qhuZ2kIhF4V2Sld5rBmGm/0s+hQAoPaXMMEbXnz/DKSTxNss8oR9wQDLsRUJe6GR8fNw
	 xis99p0Y2UBKkj9L5zqwNcXfBV8nJc5uY3rVa1I9CYfkP17QsmhM68hb+Ip90UXNnjlnm
	 DTGwUzqmgDRzh8JhziiOGyu80o1LCVGL17MCjAKaTFFttQRNf+cU2eHjTlwhS1miDwZPe
	 97athJ63Vmlj4Zu3Dw1UrbyE9D8m29S56KpmBawsrizzJcyFy4wWyEvxKYWJMFMQBmaF1
	 ZGJbGm4lzZ2FiDbFHoH4mHih3PRw4254yFXpc5kELhfQH77UJ0SQVlH8exMTLkoNNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998932;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=ofOceW6BsDoQpRH49J/VI5SgLVXoevlJTi/Ygk9xoVg=;
	b=zsZzf8th4KzjDfpvi96W8Omw1TPKANtxvD729/uME/DQ0SSMkgw4ucQYqP6vH2+WY+VR
	 bPnxUfKOPn0DzcpCL8jluTQeOK57K0FASJm5cKxWRNKnLPI50qsVJj7DDnUHxIFu0tVVB
	 oLQFVqL34hax0Y8WuWfqFeL4mwBVdlLTkfHq1zCqouQUo0j0bZTK5vGmNJ0DyzUzVM7pI
	 pglJ44PlSd6C1IfOxk/pQ5jWC9QYKaIqfvzOfAsXwqTJ1hFFyTUKBHu6UCRM9YsQOdHPF
	 o/0eigQjyhb26JjJSSNP1H9rJyUPRPP/CLHjdqBH6cMSOosNBcO9T8mPG7p4q7gMw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PHmtCRMI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6jlSctp7;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="XmF/1ywQ";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xn1ggj6e;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ED4606A31D;
	Fri, 11 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ED4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=PHmtCRMI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6jlSctp7;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XmF/1ywQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xn1ggj6e
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7F84622484;
	Fri, 11 Dec 2026 14:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998930; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ofOceW6BsDoQpRH49J/VI5SgLVXoevlJTi/Ygk9xoVg=;
	b=PHmtCRMIwaa9z4JeORA6ZPoU1qSU/02M2JPaaXrqMKtxI27OxznCTWVQ/HyjpXkL4ri1np
	ppqy1VwcR3vSWUq9F2z3/krUn5sTe5NGbvCL7Blx6a54eqjyAIhC/asd/UndC7qCZz5SO3
	ODlhUnkJE9VCxH7JOvxXBw5crD0556A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998930;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ofOceW6BsDoQpRH49J/VI5SgLVXoevlJTi/Ygk9xoVg=;
	b=6jlSctp7ycmLsEOJI0aDBaqwQRC8ywwTcPHH0+yOST90baPd+Mnjkk5U0xGxeyLvZ0iAko
	qjQ8HCNaa1IwRfDA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="XmF/1ywQ";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=xn1ggj6e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998927; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ofOceW6BsDoQpRH49J/VI5SgLVXoevlJTi/Ygk9xoVg=;
	b=XmF/1ywQd/ZCdT3Hk6uheIYUPmUlHt+yH4lnFK/InuU/T1O6zjN997A57XkRBvUPdHp2fu
	gyBoMzkA9w/97hUzGw919gzDSbwfbeWJttwlf1ETTmSZXVQPcmpOSl7DsZThRWCXtE6uJZ
	7pb+BY108ezAzT90wVMVPVPzZGPhREk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998927;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ofOceW6BsDoQpRH49J/VI5SgLVXoevlJTi/Ygk9xoVg=;
	b=xn1ggj6ehGi/riejLVyevCUi1om2qOOtean2433KglsSTvFtiDRxQL08+X0G54V79jgFAK
	hU2uNd7A3eBOhoCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 42723134B2;
	Fri, 11 Dec 2026 14:22:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 93BPCQ8HHGu9fgAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 14:22:07 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id DE920CA205; Fri, 11 Dec 2026 15:22:06 +0100 (CET)
Date: Fri, 11 Dec 2026 15:22:06 +0100
From: Jan Kara <jack@suse.cz>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
	Carlos Maiolino <cem@kernel.org>, Fengnan Chang <changfengnan@bytedance.com>, 
	Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [PATCH 2/2] iomap: don't use struct iomap_iter for simple dio
 reads
Message-ID: <dxwmi2t7jltpudacl4am6spklf523hoj5inzxoclmxe3wwf7dw@aq3ewplplwbc>
References: <20261211075044.4000714-1-hch@lst.de>
 <20261211075044.4000714-3-hch@lst.de>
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
In-Reply-To: <20261211075044.4000714-3-hch@lst.de>
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	BAD_REP_POLICIES(0.10)[];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.cz:dkim,suse.cz:email,lst.de:email,bytedance.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -9.21
X-Spam-Level: 
X-Rspamd-Queue-Id: 7F84622484
X-Spam-Flag: NO

On Fri 11-12-26 08:50:35, Christoph Hellwig wrote:
> Simple dio reads do not use the iter model, but instead always map
> kust a single extent without calling back into the file system at
> completion time.
> 
> Given that cacheline usage and zeroing costs where one of the main
> motivations behind the simple dio read code, try to optimize it by
> not using the relativly large struct iomap_iter, but only a plain
> undecored iomap and a hand-crafted callback.
> 
> The downside of this is a bit of code duplication for the file system
> callbacks, although even that has the upside of only inlining the
> smaller special-purpose version compared to the generic one.
> 
> Fengnan Chang tested this with the workloads that originally motived
> the simple dio read code, and the results are encouraging:
> 
> Single-core performance improves significantly:
> 
>   ext4 / IOPOLL:	+4.77% to +6.86%
>   ext4 / IRQ:		+3.51% to +7.73%
>   XFS / IOPOLL:		+4.77% to +12.03%
>   XFS / IRQ:		+8.74% to +9.30%
> 
> perf stat reports a reduction by ~201 insns/IO on ext4 (5155.6 -> 4954.2)
> and by ~365 +insns/IO on XFS (5501.7 -> 5136.7).
> 
> Signed-off-by: Christoph Hellwig <hch@lst.de>
> Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>
> Tested-by: Fengnan Chang <changfengnan@bytedance.com>

Looks good. For iomap & ext4 bits feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/ext4/file.c        | 35 +++++++++++++++++++++++++++++++-
>  fs/ext4/inode.c       |  1 -
>  fs/iomap/direct-io.c  | 26 +++++++++++++-----------
>  fs/xfs/xfs_file.c     | 47 ++++++++++++++++++++++++++++++++++++++++++-
>  fs/xfs/xfs_iomap.c    |  2 +-
>  fs/xfs/xfs_iomap.h    |  4 ----
>  include/linux/iomap.h | 41 +++++++++++++++++--------------------
>  7 files changed, 113 insertions(+), 43 deletions(-)
> 
> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d5728..ea2f23d5c679 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -66,6 +66,39 @@ static bool ext4_should_use_dio(struct kiocb *iocb, struct iov_iter *iter)
>  	return IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter), dio_align);
>  }
>  
> +static int ext4_simple_begin(struct kiocb *iocb, loff_t length,
> +		struct iomap *iomap)
> +{
> +	struct inode *inode = file_inode(iocb->ki_filp);
> +	loff_t end = iocb->ki_pos + length - 1;
> +	u8 blkbits = inode->i_blkbits;
> +	struct ext4_map_blocks map;
> +	int ret;
> +
> +	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
> +		return -ERANGE;
> +
> +	if ((iocb->ki_pos >> blkbits) > EXT4_MAX_LOGICAL_BLOCK)
> +		return -EINVAL;
> +	map.m_lblk = iocb->ki_pos >> blkbits;
> +	map.m_len = min_t(loff_t, end >> blkbits, EXT4_MAX_LOGICAL_BLOCK) -
> +			  map.m_lblk + 1;
> +	ret = ext4_map_blocks(NULL, inode, &map, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	if ((map.m_flags & EXT4_MAP_UNWRITTEN) ||
> +	    !(map.m_flags & EXT4_MAP_MAPPED))
> +		return -ENOTBLK;
> +	iomap->flags = 0;
> +	iomap->type = IOMAP_MAPPED;
> +	iomap->bdev = inode->i_sb->s_bdev;
> +	iomap->addr = (u64)map.m_pblk << blkbits;
> +	iomap->offset = EXT4_LBLK_TO_B(inode, map.m_lblk);
> +	iomap->length = EXT4_LBLK_TO_B(inode, map.m_len);
> +	return 0;
> +}
> +
>  static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  {
>  	ssize_t ret;
> @@ -91,7 +124,7 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
>  		return generic_file_read_iter(iocb, to);
>  	}
>  
> -	ret = iomap_dio_read_simple(iocb, to, ext4_iomap_begin);
> +	ret = iomap_dio_read_simple(iocb, to, ext4_simple_begin);
>  	if (ret == -ENOTBLK)
>  		ret = iomap_dio_rw(iocb, to, ext4_iomap_next, NULL, 0, NULL, 0);
>  	inode_unlock_shared(inode);
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d3..e15b4b001e57 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4012,7 +4012,6 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
>  	return ret;
>  }
>  
> -
>  int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
>  		unsigned flags, struct iomap *iomap, struct iomap *srcmap)
>  {
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index 0d6ce1a30b2c..65f2928ef217 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -980,30 +980,32 @@ static void iomap_dio_simple_end_io(struct bio *bio)
>  }
>  
>  ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
> -		struct iomap_iter *iomi)
> +		struct iomap *iomap)
>  {
> -	gfp_t gfp = (iomi->flags & IOMAP_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
> +	gfp_t gfp = (iocb->ki_flags & IOCB_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
> +	struct inode *inode = file_inode(iocb->ki_filp);
> +	size_t count = iov_iter_count(iter);
>  	struct iomap_dio_simple *sr;
>  	unsigned int alignment;
>  	struct bio *bio;
>  	ssize_t ret;
>  
> -	if (iomi->iomap.type != IOMAP_MAPPED ||
> -	    iomi->iomap.offset + iomi->iomap.length < iomi->pos + iomi->len ||
> -	    (iomi->iomap.flags & IOMAP_F_INTEGRITY)) {
> +	if (iomap->type != IOMAP_MAPPED ||
> +	    iomap->offset + iomap->length < iocb->ki_pos + count ||
> +	    (iomap->flags & IOMAP_F_INTEGRITY)) {
>  		ret = -ENOTBLK;
>  		goto out_dio_end;
>  	}
>  
> -	alignment = iomap_dio_alignment(iomi->inode, iomi->iomap.bdev, 0);
> -	if ((iomi->pos | iomi->len) & (alignment - 1)) {
> +	alignment = iomap_dio_alignment(inode, iomap->bdev, 0);
> +	if ((iocb->ki_pos | count) & (alignment - 1)) {
>  		ret = -EINVAL;
>  		goto out_dio_end;
>  	}
>  
>  	trace_iomap_dio_rw_begin(iocb, iter, 0, 0);
>  
> -	bio = bio_alloc_bioset(iomi->iomap.bdev,
> +	bio = bio_alloc_bioset(iomap->bdev,
>  			       bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS),
>  			       REQ_OP_READ, gfp, &iomap_dio_simple_pool);
>  	if (!bio) {
> @@ -1014,7 +1016,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
>  	sr->iocb = iocb;
>  	sr->dio_flags = 0;
>  
> -	bio->bi_iter.bi_sector = iomap_sector(&iomi->iomap, iomi->pos);
> +	bio->bi_iter.bi_sector = iomap_sector(iomap, iocb->ki_pos);
>  	bio->bi_ioprio = iocb->ki_ioprio;
>  
>  	ret = bio_iov_iter_get_pages(bio, iter, BIO_MAX_SIZE,
> @@ -1023,7 +1025,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
>  	if (unlikely(ret))
>  		goto out_bio_put;
>  
> -	if (bio->bi_iter.bi_size != iomi->len) {
> +	if (bio->bi_iter.bi_size != count) {
>  		iov_iter_revert(iter, bio->bi_iter.bi_size);
>  		ret = -ENOTBLK;
>  		goto out_bio_release_pages;
> @@ -1049,7 +1051,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
>  	}
>  	bio->bi_end_io = iomap_dio_simple_end_io;
>  	submit_bio(bio);
> -	trace_iomap_dio_rw_queued(iomi->inode, iocb->ki_pos, iomi->len);
> +	trace_iomap_dio_rw_queued(inode, iocb->ki_pos, count);
>  	return -EIOCBQUEUED;
>  
>  out_bio_release_pages:
> @@ -1057,7 +1059,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
>  out_bio_put:
>  	bio_put(bio);
>  out_dio_end:
> -	inode_dio_end(iomi->inode);
> +	inode_dio_end(inode);
>  	return ret;
>  }
>  EXPORT_SYMBOL_GPL(__iomap_dio_read_simple);
> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index ad1ce4f99ad8..80408663b990 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -189,6 +189,51 @@ static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
>  	.bio_set	= &iomap_ioend_bioset,
>  };
>  
> +static int
> +xfs_read_simple_begin(
> +	struct kiocb		*iocb,
> +	loff_t			length,
> +	struct iomap		*iomap)
> +{
> +	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
> +	struct xfs_mount	*mp = ip->i_mount;
> +	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, iocb->ki_pos);
> +	struct xfs_bmbt_irec	imap;
> +	struct xfs_iext_cursor	icur;
> +
> +	if (xfs_is_shutdown(mp))
> +		return -EIO;
> +
> +	if (iocb->ki_flags & IOCB_NOWAIT) {
> +		if (xfs_need_iread_extents(&ip->i_df))
> +			return -EAGAIN;
> +		if (!xfs_ilock_nowait(ip, XFS_ILOCK_SHARED))
> +			return -EAGAIN;
> +	} else {
> +		if (xfs_need_iread_extents(&ip->i_df))
> +			return -ENOTBLK;
> +		xfs_ilock(ip, XFS_ILOCK_SHARED);
> +	}
> +
> +	/* Hole, unwritten or dealloc? Pass. */
> +	if (!xfs_iext_lookup_extent(ip, &ip->i_df, offset_fsb, &icur, &imap) ||
> +	    imap.br_startoff > offset_fsb ||
> +	    imap.br_state == XFS_EXT_UNWRITTEN ||
> +	    isnullstartblock(imap.br_startblock)) {
> +		xfs_iunlock(ip, XFS_ILOCK_SHARED);
> +		return -ENOTBLK;
> +	}
> +	xfs_iunlock(ip, XFS_ILOCK_SHARED);
> +
> +	iomap->flags = 0;
> +	iomap->type = IOMAP_MAPPED;
> +	iomap->addr = BBTOB(xfs_fsb_to_db(ip, imap.br_startblock));
> +	iomap->offset = XFS_FSB_TO_B(mp, imap.br_startoff);
> +	iomap->length = XFS_FSB_TO_B(mp, imap.br_blockcount);
> +	iomap->bdev = xfs_inode_buftarg(ip)->bt_bdev;
> +	return 0;
> +}
> +
>  STATIC ssize_t
>  xfs_file_dio_read(
>  	struct kiocb		*iocb,
> @@ -211,7 +256,7 @@ xfs_file_dio_read(
>  		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
>  				&xfs_dio_read_bounce_ops, 0, NULL, 0);
>  	} else {
> -		ret = iomap_dio_read_simple(iocb, to, xfs_read_iomap_begin);
> +		ret = iomap_dio_read_simple(iocb, to, xfs_read_simple_begin);
>  		if (ret == -ENOTBLK)
>  			ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next, NULL,
>  					0, NULL, 0);
> diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
> index 50eae7ff6145..08bd39294ebf 100644
> --- a/fs/xfs/xfs_iomap.c
> +++ b/fs/xfs/xfs_iomap.c
> @@ -2201,7 +2201,7 @@ xfs_buffered_write_iomap_end(
>  DEFINE_IOMAP_ITER_NEXT_END(xfs_buffered_write_iomap_next,
>  		xfs_buffered_write_iomap_begin, xfs_buffered_write_iomap_end);
>  
> -int
> +static int
>  xfs_read_iomap_begin(
>  	struct inode		*inode,
>  	loff_t			offset,
> diff --git a/fs/xfs/xfs_iomap.h b/fs/xfs/xfs_iomap.h
> index 071fff666507..975201b7aad0 100644
> --- a/fs/xfs/xfs_iomap.h
> +++ b/fs/xfs/xfs_iomap.h
> @@ -66,10 +66,6 @@ xfs_aligned_fsb_count(
>  	return count_fsb;
>  }
>  
> -int xfs_read_iomap_begin(struct inode *inode, loff_t offset,
> -		loff_t length, unsigned flags, struct iomap *iomap,
> -		struct iomap *srcmap);
> -
>  DECLARE_IOMAP_ITER_NEXT(xfs_buffered_write_iomap_next);
>  DECLARE_IOMAP_ITER_NEXT(xfs_direct_write_iomap_next);
>  DECLARE_IOMAP_ITER_NEXT(xfs_zoned_direct_write_iomap_next);
> diff --git a/include/linux/iomap.h b/include/linux/iomap.h
> index f23e0a4eef73..6c2172249bcd 100644
> --- a/include/linux/iomap.h
> +++ b/include/linux/iomap.h
> @@ -750,23 +750,22 @@ void iomap_dio_bio_end_io(struct bio *bio);
>   * Any other errno is a real result and is propagated as-is, in particular
>   * -EAGAIN for IOCB_NOWAIT must reach the caller.
>   *
> - * The caller can only provide an iomap begin handler, and the iterator
> - * is never advanced.
> + * There is no iomap_iter that can be advanced - the begin callback must map the
> + * entire I/O and fully initialize @iomap which is not pre-zeroed.
>   */
> +typedef int (*iomap_simple_begin_fn)(struct kiocb *iocb, loff_t length,
> +		struct iomap *iomap);
>  ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
> -		struct iomap_iter *iomi);
> +		struct iomap *iomap);
>  static __always_inline ssize_t iomap_dio_read_simple(struct kiocb *iocb,
> -		struct iov_iter *iter, iomap_iter_begin_fn begin)
> +		struct iov_iter *iter, iomap_simple_begin_fn begin)
>  {
> -	struct iomap_iter iomi = {
> -		.inode		= file_inode(iocb->ki_filp),
> -		.pos		= iocb->ki_pos,
> -		.len		= iov_iter_count(iter),
> -		.flags		= IOMAP_DIRECT,
> -	};
> +	struct inode *inode = file_inode(iocb->ki_filp);
> +	size_t count = iov_iter_count(iter);
> +	struct iomap iomap;
>  	ssize_t ret;
>  
> -	if (!iomi.len)
> +	if (!count)
>  		return 0;
>  
>  	/*
> @@ -774,29 +773,25 @@ static __always_inline ssize_t iomap_dio_read_simple(struct kiocb *iocb,
>  	 * early as it's the most common case to fail for typical direct IO
>  	 * workloads.
>  	 */
> -	if (iomi.len > iomi.inode->i_sb->s_blocksize)
> +	if (count > inode->i_sb->s_blocksize)
>  		return -ENOTBLK;
> -	if (iocb->ki_pos + iomi.len > i_size_read(iomi.inode))
> +	if (iocb->ki_pos + count > i_size_read(inode))
>  		return -ENOTBLK;
> -	if (IS_ENCRYPTED(iomi.inode))
> +	if (IS_ENCRYPTED(inode))
>  		return -ENOTBLK;
>  
> -	ret = kiocb_write_and_wait(iocb, iomi.len);
> +	ret = kiocb_write_and_wait(iocb, count);
>  	if (ret)
>  		return ret;
>  
> -	if (iocb->ki_flags & IOCB_NOWAIT)
> -		iomi.flags |= IOMAP_NOWAIT;
> -
> -	inode_dio_begin(iomi.inode);
> -	ret = begin(iomi.inode, iomi.pos, iomi.len, iomi.flags, &iomi.iomap,
> -			&iomi.srcmap);
> +	inode_dio_begin(inode);
> +	ret = begin(iocb, count, &iomap);
>  	if (ret) {
> -		inode_dio_end(iomi.inode);
> +		inode_dio_end(inode);
>  		return ret;
>  	}
>  
> -	return __iomap_dio_read_simple(iocb, iter, &iomi);
> +	return __iomap_dio_read_simple(iocb, iter, &iomap);
>  }
>  
>  #ifdef CONFIG_SWAP
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
