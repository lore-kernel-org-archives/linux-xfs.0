Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611926;
	b=uos5Zrim5+QG1P6NVlJ/Z/ZBWiBTL1L/HP0tcE8ANFIgM7AyKhzNRQAkhZ05TGoZAHWi
	 8nkOtMl+VWSydn/wRNKyooKUhNymBmWyRL7mDsdsKU869+2uplN9TC76RRjJTHI1lQfR9
	 9A6X/N8gko52Vl+KrSSLT3wPJ3/6isyGOVzNzXHsqXOjrrLrbk4vNFESwsipDKgVexI5n
	 nkDuxBxwywW7CrDUjVSYckZiTwRAwZZypj9/7nc43iOTIqsIO/ZIBhmwX81dRf3e02mRN
	 X96v7FYrCbYEN05GSGvPkaHvntoJxix5fBYnA8pNa8rB45vX4JQlOR3dZTvZVSRdkEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611926;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=qlGF4QqVN3Du0U7dP58iSzkQnm9fg5ohCzUG3MJZmnA=;
	b=KhFdtjUZX4ECSdac/vK/EV3O/DbeMwm6OZLck6VPG0FRRiEZGChAVVKOsbxOGEKN53ho
	 ivWKabdVxyVlHwlOwEo6pvG2ijIyLFcu0f86DYg1ks1fO3vyWfWD+IJ16FdXyLd3Jrryq
	 QzFZP8sAC1yzXDXLQFoZT5/DPHI+DPdxo8P5Okc1LpGW1TY+5/sDDVQl2w0HF4yHXXCc9
	 FUGgn1oliYZlT/xscYtSYDXPCl8rz1VXaSNE3y1pfA3uFUWXMPrhzmWQ+LeF0tdQPGRGJ
	 6TCk3i3A6T/iYGtff30Ou8PPacjGiq99NZSe7/3dRaSub9BuE4y+GIZpF5zQc99W0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spsRFRay;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkOJVcF+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XII483Bi;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k4esuD3X;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D88606A32D;
	Fri, 18 Dec 2026 16:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=spsRFRay;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RkOJVcF+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XII483Bi;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=k4esuD3X
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CE2A91F840;
	Fri, 18 Dec 2026 16:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611923; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qlGF4QqVN3Du0U7dP58iSzkQnm9fg5ohCzUG3MJZmnA=;
	b=spsRFRayXETQ+1k7rrJO4nFo2OvYKVpVGhK7e+GOERPBN3O0nGUuA1s7qvvKOPlY2mYmed
	pGQOn9F6eSoJp7+SZacLrWsZRwxe15wqy+u3mmbNLXpzImxOMaNdTtpChRHV5hcbLGuAKH
	hx5biQbh8allhHsfT/9i77fHUplkoRc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611923;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qlGF4QqVN3Du0U7dP58iSzkQnm9fg5ohCzUG3MJZmnA=;
	b=RkOJVcF+9ULFhAt1B2VlYCvnRGEiYatkYcBaiAYQuvloGA1Zj59R+1wsbYDLBeqRDzWXZH
	wC/wqKUPFp2/nMDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=XII483Bi;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=k4esuD3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611922; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qlGF4QqVN3Du0U7dP58iSzkQnm9fg5ohCzUG3MJZmnA=;
	b=XII483Bi96dE9KYL4O8TsjKTFOlE7j4MInTr6WX6smhrVZsU7RMr7lBesZo1MfzQiQQZ1e
	jui+7xxy5bsopy2vrNJeDnzjbO3mULNTkNFV3dkn/hnvHyavwUlsR+B2iVFGntf0t2kw2Z
	B0jHugxbwiV9PB9N3KdreXqiGKa33fY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611922;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qlGF4QqVN3Du0U7dP58iSzkQnm9fg5ohCzUG3MJZmnA=;
	b=k4esuD3XQpw7qpO++PjYBgFj5oCkVKdJcvf6gAAfwa5fDm29MusBHdfDsInJ9M9/FfQqnk
	Zx1nYHRD1aP4esCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B34E2134F4;
	Fri, 18 Dec 2026 16:38:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oqcQKJJhJWt7AQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:38:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 423A719241B; Fri, 18 Dec 2026 17:38:42 +0100 (CET)
Date: Fri, 18 Dec 2026 17:38:42 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	jack@suse.cz, yi.zhang@huawei.com, brauner@kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 2/3] ext4: clear dirty folios in ext4_writepages() on
 shutdown
Message-ID: <6j6bddin43aumsqci5m5lm7inoqdigvz37xtc3q7terrvdn5m2@fiadtvgbkndb>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-3-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218102353.2641547-3-sunjunchao@bytedance.com>
X-Rspamd-Queue-Id: CE2A91F840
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,bytedance.com:email,suse.cz:dkim]
X-Spam-Level: 
X-Spam-Score: -9.21

On Fri 18-12-26 18:23:52, Julian Sun wrote:
> When an ext4 filesystem is shut down (EXT4_FLAGS_SHUTDOWN), read entry
> points already return -EIO, so pre-existing dirty folios can neither be
> written back nor read out for backup. Currently ext4_writepages()
> returns -EIO immediately without clearing dirty state, leaving those
> folios pinned and unreclaimable until all open file descriptors are
> closed and the inodes are evicted, which can trigger memory pressure or
> OOM for other workloads.
> 
> On forced shutdown, discard dirty folios in ext4_writepages() under
> s_writepages_rwsem before returning -EIO, clearing folio/buffer dirty
> state and delayed allocation reservations so the folios can be
> reclaimed cleanly. Handling this in ext4_writepages() rather than
> ext4_do_writepages() keeps the normal writeback path and the jbd2
> commit path (ext4_normal_submit_inode_data_buffers()) untouched.
> 
> EXT4_FLAGS_EMERGENCY_RO is intentionally left unchanged so users can
> still read and back up dirty pagecache without kswapd reclaiming it.
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
...
> +		/*
> +		 * Record -EIO before ending writeback so concurrent waiters
> +		 * see the error; cycle writeback state to clear xarray tags.
> +		 */
> +		mapping_set_error(mapping, -EIO);
> +		__folio_start_writeback(folio, false);
> +		folio_end_writeback(folio);
> +		folio_unlock(folio);

You shouldn't call folio_end_writeback() with the folio locked. That's
generally not expected and could deadlock or cause other unexpected
failures.

Otherwise the patch looks good.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
