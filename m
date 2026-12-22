Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925066;
	b=uEsABeVgG5mLUAO+x4bXAP7WaL3/5ie1I38YudkO5PsAnwJ/fiB+3cB9oYq+odZmO6v/
	 bJMX4+bwZ9PTXDYpOVNq6Ht+dCXIMDD2mjifxeU9pMT6R4S2B3t2aHIbqNsihGa/YQ6WO
	 doDxgRyCQCdkel8iJup5whxwK1Ebo0pHJsjO35unNoeQIY0RuUORsybZqanDBwvkfQQR3
	 gF5Kc4vQm6IyayVv62CvGvhhDP646+3TpiRJ3qvzR1QmKs+S1wzbOeM1+SqiCRIPdY+Ec
	 RR2yAA271HOgLxZrDIID0h55vGJ8ZwjxD9mEmRhu3E6/H8NFNLdmE+9fvGQSOEz8JQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925066;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=da1Ed3j05rtAkwQu8lFEXxtkBYvfxI3g6aN7uBNRXGw=;
	b=VKr8bvLGFFZRXLdGNUNXuRhO2bMNFQ4V1NPmLLPV7d7EWOpQFMUZnR553/7lr+3ZrTn6
	 sLMMsju1v6/gznpcXtkBtYBGGMt6dquusM1wf1OcLLgNW6eW+O/cXdTNe73sjE2/GWIdZ
	 FS2UZAadZ4ZM+tYofjRgU/4EZb3QMk7cRlL3n13a92DxF3yAAt5OYd4y7psgJ8gHZGRLv
	 yTu6XrsCd43l/yLYxltQTEjCOuS3wbnkntFmvojlur0YbDLN+GLFplYLaEKYKtq+bgvc7
	 xSm1+UMmM2dEq6vvhV5hmTv82JadXfOZ6c2D85wNUJo+v9MgVWEQJZ190t7aYiiKIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2X1PGwhg;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DDE606A333
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 07:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2X1PGwhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=da1Ed3j05rtAkwQu8lFEXxtkBYvfxI3g6aN7uBNRXGw=; b=2X1PGwhgHP5yfNlH4hBbpiAwH+
	nPBg8xg08R861UXVu25sIiY7Og78pqLdlnhY84b+tUCvf82br33XUnzf/ptYnSmcRoXTfS9aph8Rj
	NbrNiUkgAkZZfkKODlkYKjFIkToV0tTCWn+6HUkoFKdHfnhh775R+oHvnyU+1S68YUvsQg/MnlZQF
	E51QYYVs04QORmjrRf7jGEkG5EY8zam/do5aWNsoNYnXFIstsjKgBZzAuyQjRMHi6JuKovjxtT9Hk
	09PNeVzST+1mko15nag2M1d32YtQ7Swtg+n2W5rFrTApGj5khUW7eho50a3T/3t/rhiBvOUge8mwC
	1LBkJxIQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuRN-00000009xp2-47Ix;
	Tue, 22 Dec 2026 07:37:45 +0000
Date: Mon, 21 Dec 2026 23:37:45 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Christoph Hellwig <hch@infradead.org>, linux-xfs@vger.kernel.org,
	Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: Re: [PATCH] xfs_db: fix rdump of remote xattr values
Message-ID: <ayooyZr2iV4MCpv3@infradead.org>
References: <20261218140217.1182904-1-moha.bekh.pro@gmail.com>
 <ayjC2KJZ7yMZ7MfQ@infradead.org>
 <CA+TGQ+qow8q3Lv68pRrvapieyKXk4wgg7C_Oeq_qnfrtAkAAdw@mail.gmail.com>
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
In-Reply-To: <CA+TGQ+qow8q3Lv68pRrvapieyKXk4wgg7C_Oeq_qnfrtAkAAdw@mail.gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 21, 2026 at 12:50:06PM +0100, Mohamed Bekheira wrote:
> On Mon, Dec 21, 2026, Christoph Hellwig wrote:
> > Can you wire this up for xfstests, please?
> 
> Sure.  xfs/633 already rdumps ATTR.FMT_EXTENTS_REMOTE3K, but it only
> compares stat output and file data md5sums, never xattrs, which is why
> this went unnoticed.  I'll extend it (or add a new test) to compare
> xattr names and values before and after rdump, and send it to fstests.

Yes, fixing an existing test is even better!

> > I'm a bit worried as we might be called with a locked buffer here, which
> > will deadlock if use_xfs_buf_lock is set.
> 
> I looked into this.  The callback does run with the attr leaf buffer
> held by xattr_walk(), and libxfs_attr_get() reads that same leaf again.
> But rdump passes the empty transaction from libxfs_trans_alloc_empty(),
> and the leaf buffer is joined to it, so the second read is satisfied by
> xfs_trans_buf_item_match() and only bumps bli_recur; b_lock is not
> touched.  With tp == NULL, __cache_lookup() notices that the same thread
> already holds the lock and takes the recursive path (warning + b_recur)
> instead of blocking.
> 
> To check, I forced LIBXFS_USEBUFLOCK in xfs_db: with the patch, rdump
> completes with correct values and no new warnings.  With xattr_walk()
> hacked to pass tp == NULL, it also completes and prints two "recursive
> buffer locking" warnings for the leaf block, but does not hang.
> 
> So it doesn't deadlock today, but it does depend on that recursion, so
> I agree a comment is warranted.  For v2 I'd add something like:

The recursion is actually an inherent feature of the trans_buf
interface, so we should be fine.

> /*
> * xattr_walk() holds the attr leaf buffer while calling us, and
> * libxfs_attr_get() reads it again.  That is fine as long as the
> * walk runs in a transaction (rdump uses an empty one), which turns
> * the second read into a recursive buffer reference.
> */
> 
> Alternatively xattr_walk() could hand the remote value location to the
> callback, so rdump could call libxfs_attr_rmtval_get() directly without
> a second lookup, but that touches the repair/pptr.c callers too.  Happy
> to do either; Darrick, any preference?

That does sound somewhat useful.  It would simplify attrlist_print.
The best way to do it would probably a flag to request xattr_walk to
retrieve the value.  IT would be a no-op for non-remote attributes and
otherwise request the actual attr_get.

