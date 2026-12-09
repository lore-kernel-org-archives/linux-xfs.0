Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801645;
	b=Y0Oow3ZYDr/CkjlYF3jH5x2NTwvVbKAf+hN6xaPa2ROMrk286h6wWIB5rzXpBdoTc5Ae
	 +OC4tXwyWG5WJo2XnEsGr0M0b6LyB9/az/hJUIC4OHW2W3MFJeAzmK+NmbgzI/YELdbFj
	 FXCfsxvl+2IXuOt8hzKIYbSyX+ZXnlA2vRPHUkAwrHYwmwyfwb0HqSU8MgF5QicQPEJWQ
	 jDWAcBNJ5HEz6SddIBUqrOqgZOqjwPMXSs2TgbZ/5gIZ5sfHYP4VGKcLoHthYPb7GZ7Qv
	 UEiVBdW7Jlm0bLny9vuDZo5Y6efymJqwTEOGlhoLGQE9RRu90ttu+p8A75eZ3hEFVNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801645;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=/nDeGzBAkja1oztGq0eaQLleuhromOwv9dDtrvFyvyw=;
	b=hyFo6b+Khf/owWGBoRTfvZZkrURM3ytQw9wEY6vSONvPvHX94KjGQZU9X/NiuuHXUxj0
	 +fXdvPRfza/R6JFihPrmF9v13PxoLjde10i4dWvF3UoQAGv+8sY7fVrntH0Ux38DZhTCy
	 XclsmvrDBD0isVc4q0LQVqvbBEhGRQ8l5d8JgeBfVcb9NT8ay29AHhXw98XQFai7PWxJ1
	 KIpJT+9qq0tfTZ9rWAPJuKP//tWe2jgBzIKpXmwTgsSOCdoeGylNokuSNmoFKf+4OYy9b
	 BA1bw+vM9JLqZvpNhf50zFwT2FQcQoil1y/0abvM/HlIsex4BkUfWGqrML5bEZRxH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9+Iptpd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E069606A31D;
	Wed,  9 Dec 2026 07:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E069606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9+Iptpd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=/nDeGzBAkja1oztGq0eaQLleuhromOwv9dDtrvFyvyw=; b=h9+Iptpdv3VJZy97Ht4pvhJDiu
	lRgv0RhL3gaUJ2/gUP5H9X3gEii2CU0+G9I2JiToqf8u3czd4P6uojyM6SrjP2PbFDP43LJGp/nvQ
	jW4UkuJPvpOLvjjHiPmly14cIyIIyRjFyd+outLnT0kAyQilxtmxIwlvIazuN1C7hiy24j/tZIQSL
	igGjM/iOeQ0z17o4/JWZ7+HS5FX3rPBW2uDY+FVQMvy7IIMvDOZ9dAsxfxn7MkOgzV16ja1lg8hKS
	kRhpud/SejxCCBi4SVGCjjq18cYWFTof6dqiBifsmTuZJf9nQ92o4IyMH6BoDd4vs0Fuxp+0BPgjJ
	NB3wwELg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCBe-0000000B5Mv-3zuB;
	Wed, 09 Dec 2026 07:34:02 +0000
Date: Tue, 8 Dec 2026 23:34:02 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	hch@infradead.org, cem@kernel.org, djwong@kernel.org,
	hemanth.selam@gmail.com, shinsj4653@gmail.com,
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
Message-ID: <axkEahrHPF1ywBus@infradead.org>
References: <179674634279.5596.6057552254007214678@gmail.com>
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
In-Reply-To: <179674634279.5596.6057552254007214678@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 09, 2026 at 12:12:22AM +0800, Zheng Shuhao wrote:
> Hi,
> 
> syzbot reported a slab-use-after-free read in
> xfs_defer_item_unpause() while online repair was rebuilding a bmap
> btree:
> 
>   BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
>   Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327
> 
> Each new btree reservation stores an autoreap pointer to a deferred
> pending item. If deferred work fails while staging the new btree,
> `xrep_newbt_free()` can reach its `junkit` cleanup path after the
> pending items have been canceled and freed. Calling
> `xfs_alloc_commit_autoreap()` there can then unpause a stale pointer.
> 
> The cleanup path is followed by transaction teardown, which cancels any
> remaining deferred items. Remove the superfluous
> `xfs_alloc_commit_autoreap()` call from the `junkit` path.
> Keep the original `xfs_alloc_commit_autoreap()` implementation
> unchanged for its other callers.
> 
> Testing:
> [...]
This doesn't really go into the commit log, but I guess Carlos can
just drop it when applying.

Otherwise looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

