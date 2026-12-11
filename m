Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998901;
	b=M32VYfGTZuwjykDPcC80DrhYEvCkKwTCBU0PKBSTV+6Tb3ziaC31UxvxAjiTPZxwxlZa
	 7awseLNke5/6FbIlTqJQ/NXXd9l/M+0SHh8SI3d/HdGXCxa7K9CREU/VCpp+kyp0b6uj7
	 J/Uvih4NIwRoB6pQdV/rhSsKqLoclQgk+Z23NZ2SFzkEJhxOEG97Sc1iZU74Pkd9G/Vi4
	 J3RfrFqQzwqsAL+g14GUOsBaoc44cIUUF3Ht7Xyb2NOyKcvEWilRZRmO7LznWLwy/6gRZ
	 AMeYXkd76jX794o9bOYuFQRbVUr57YcYvjV2WuvPCG6bQsHZEV6vE8WUPGycmpHDAkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998901;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=tUiAJDs3uApNFccBZsUoD5rnIWJIFQNGioaqa7KpEvw=;
	b=U4A/D/SaaqIrb4WTtSP2F69chxEl8b4UEOK41iNmDT9S7mQ9B1POH4K6MF2mN+DypzL9
	 kbVcho54w0DwQksW16BbFtqDz1NTzazFAR0VeSC7+HbpGXrUqRq8nVpb8EmF+6Xen8PEp
	 OleLbYp+W5u8xkj+lOcexZRaie7IxAvTXcCTw3FAKUpk0kKDuKLnHolGjyTjtvNyTeKnz
	 HdZLZzMRl4H3YNJf+zKe+QE2CMhyOGNIJs9WkBwLNE9glm7rFB8fgztHReSB5WMwuwWrs
	 hH1x6/wxgG8Yn5MgNNa2nOCBX/z3u5cFmD9zQofod3bRozdP0eK3pizIP/QKTmpB+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wdb49gvR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aoUzukph;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eWcpz+aw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YxYcw7Lg;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F82E606A31A;
	Fri, 11 Dec 2026 14:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F82E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wdb49gvR;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aoUzukph;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eWcpz+aw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YxYcw7Lg
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2398E21CE0;
	Fri, 11 Dec 2026 14:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998898; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tUiAJDs3uApNFccBZsUoD5rnIWJIFQNGioaqa7KpEvw=;
	b=wdb49gvRrRn0CTmwdPTK7bZ2WtbT+aLoD/S54zxMSK9UZY5F/5mhpkaf5j6wtO+kRFiSil
	EBVY3z+hER+mmkQHgXh2HMUgy6rQ4fBIW6bW5nomaV5LVIa4oDRG+5EnwxnfWMt13VAZVW
	OCPlHixrR63+m9uJXBc1D9aZyQjJAqU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998898;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tUiAJDs3uApNFccBZsUoD5rnIWJIFQNGioaqa7KpEvw=;
	b=aoUzukphufHVOSrpeyYMl2ns0+pzz6G9cDneSDG8mUlhhcj0/xOEQWX/2b7C0+zewNYAsH
	v03+jqVZ9hkK2WAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=eWcpz+aw;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=YxYcw7Lg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796998897; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tUiAJDs3uApNFccBZsUoD5rnIWJIFQNGioaqa7KpEvw=;
	b=eWcpz+aw6ifzl3PaZeeQ4ZgA2lPvjIyzAouIrp4EuO/AHLRwrFA0OzPBdynkAGSkXN0F6h
	r2DqC1BPIxWV3fEYs/SmN6Mwq9HY8MhfM8laXN+4XcYlpeVaeFyZVSS2F2y1rmaZAAbcuq
	/0fUnpf4aHJUguxzb2LaLTVMJJqw1J0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796998897;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tUiAJDs3uApNFccBZsUoD5rnIWJIFQNGioaqa7KpEvw=;
	b=YxYcw7Lgsk+rnvQ+CDlvhA6WYXEsAXwmRRdwaETaZPtM8e+a8Vcz3/otitvTHYidCztTWR
	CwAIDPh0FLUrdYDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 01294134B2;
	Fri, 11 Dec 2026 14:21:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mdeTNfAGHGvJfQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 11 Dec 2026 14:21:37 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 88A38CA203; Fri, 11 Dec 2026 15:21:32 +0100 (CET)
Date: Fri, 11 Dec 2026 15:21:32 +0100
From: Jan Kara <jack@suse.cz>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
	Carlos Maiolino <cem@kernel.org>, Fengnan Chang <changfengnan@bytedance.com>, 
	Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Carlos Maiolino <cmaiolino@redhat.com>
Subject: Re: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the
 simple dio read path
Message-ID: <72v6togxlfputzc2i3ie7ffix4de4rug7lhzsndpw5bzrfiat5@s6ddu55ypxjq>
References: <20261211075044.4000714-1-hch@lst.de>
 <20261211075044.4000714-2-hch@lst.de>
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
In-Reply-To: <20261211075044.4000714-2-hch@lst.de>
X-Rspamd-Queue-Id: 2398E21CE0
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[10];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:email,suse.cz:dkim,suse.com:email,lst.de:email]
X-Spam-Level: 
X-Spam-Score: -9.21

On Fri 11-12-26 08:50:34, Christoph Hellwig wrote:
> Since commit bcb0d867a601 ("iomap: use bio_complete_in_task for
> buffered simple dio read failures"), the simple read path doesn't
> ever use the per-sb dio aio workqueue, so don't initialize it.
> 
> Signed-off-by: Christoph Hellwig <hch@lst.de>
> Reviewed-by: Fengnan Chang <changfengnan@bytedance.com>
> Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/iomap/direct-io.c | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index f00b0841fdd0..0d6ce1a30b2c 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -1001,13 +1001,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
>  		goto out_dio_end;
>  	}
>  
> -	if (unlikely(!iomi->inode->i_sb->s_dio_done_wq &&
> -			!is_sync_kiocb(iocb))) {
> -		ret = sb_init_dio_done_wq(iomi->inode->i_sb);
> -		if (ret < 0)
> -			goto out_dio_end;
> -	}
> -
>  	trace_iomap_dio_rw_begin(iocb, iter, 0, 0);
>  
>  	bio = bio_alloc_bioset(iomi->iomap.bdev,
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
