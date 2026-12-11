Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974744;
	b=jlo6hFlJzaq3aJklWQ1mLrTp2uc7IrgcfQzV/4VaTvlyq1t+puRxrATBA4+C4uOGlDSn
	 H4dFiNz2jjRGv/apwp38F8pn2efEPBAYzIVx+RaVRRYYj6zCJZY70/ABM54OFlPrjYRPi
	 81PMrOcBiJZ762TIVuSChSHFVDVUIotmbktAECfZNhXz3/thspUVEtP/0WRtvHm7MYf1J
	 +7sSocfpsFOh225cU9RIsuRuuEpmfHv+GJDxxw8DU+fjkvhIJv3lhrpUxkx2bXXIFbidE
	 IcTLnmobRg3SVi0p87CozO9tLo0vcnG/H35sN4nGTPLC3k891ll8kqmVko/1QL5Q0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974744;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=J3HEBCBi3G4TUt+ePOFUlGwPCtptvzFvGobbXKaNa7g=;
	b=tgvLsJnetbipObtCaG9irmGx09Efsh7+nU9GI8wka8QcNAJW1FxBcNjhbPvlIkp6HRFq
	 EOo1ITUN90gnB6TYXN57MmiiLr1qFMaJ8VBcTL/e8XJYGZgjJDJjaekiPFu2ZsyKNictG
	 YoYRro0xSDZz0l+T7XKrracNzVGzCPzSGqcNHY2LFM5BwwDqY8TGKLPxyYCAG4LccBmlZ
	 C1IclSZNEsCzhNipWNBQ9/myMshOesqwwhcTLV7X1Ete0c1rbzFpKS3J3FvrNanVaa1Om
	 K2/Wv9QdnriMU029hbUdL4iO182MVuoS+clyGOV5od3FBDbK6cBYqg8CtmcC5ks7H4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yoWzooy;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809A7606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yoWzooy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=J3HEBCBi3G4TUt+ePOFUlGwPCtptvzFvGobbXKaNa7g=; b=1yoWzooycJa8eIojSGIwkXlSJv
	aRy6yCaMsWw7iFmUdsGKQ4OsL0zzeYP1S9hAxAagZcqF/SmQ3xIAt49GJlj3KxrsGEvhDWOdD3/kn
	HT6prSJxPo5t7ZhHsWoxG8dZpbasKY4QhhUagjsSzua+7dVqTQ/+j+GaBbLsIfMdRUyOuJcQ2uhH+
	Y/7o96WREt1MiCEuOCZa/lzrk1fQpSOIdrI1wigvFB76nvcrnz7raO2L/awwY1CQBBtswWV6s1zuZ
	zkbfUbq0HkBhVxJItjJJCGRpqUQwjK0Kl3ZFV8G2G4QpWS7TvX+FHxSPMwlvcTn8BabtD7Y56XUe3
	aDB9C0tg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvDb-0000000HYxs-4A0z;
	Fri, 11 Dec 2026 07:39:03 +0000
Date: Thu, 10 Dec 2026 23:39:03 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stewart Smith <trawets@amazon.com>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org, djwong@kernel.org,
	dgc@kernel.org
Subject: Re: [RFC PATCH 2/5] xfs: add helpers to grow the data fork into
 unused attr fork space
Message-ID: <axuoly0xLkZ_qnKO@infradead.org>
References: <20261209035241.272946-1-trawets@amazon.com>
 <20261209035241.272946-3-trawets@amazon.com>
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
In-Reply-To: <20261209035241.272946-3-trawets@amazon.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Adding helpers without users is not really good for review, so please
fold those into the first patches actually using the helpers.

>  - xfs_inode_data_fork_maxsize() returns the largest data fork size the
>    inode can have while the attr fork keeps its current contents plus 32
>    bytes of slack, and no less than the attr fork that
>    xfs_inode_max_forkoff() leaves.  It only allows a move when the attr
>    fork is in local format, or in extents format with no extents, and the
>    data fork is in local or extents format, and only on V5 filesystems.
>    Otherwise it returns the current data fork size.

Why the limitation to v5 file systems?  attr2 was added long before
v5, so this feels odd.  Also the commit messages would benefit
from moving from the usual LLM explain in verbose words what the patch
does to why you do it, and what the the really interesting
considerations are.

