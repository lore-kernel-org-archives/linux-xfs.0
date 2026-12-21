Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835785;
	b=bIp9/p2zar27zsi83ZLUxHRDHBHgJm20HbVcMElcXL0Lwsxmf4hDTPvIJ18mkefTjB/g
	 lDK9U6fVALYG0dfxJpnDGLKHZlhgLcewxf8zkChl4qIWsy9zJb6ef3gncBSRVgpRh0jNO
	 Naylh0kLiFJivu2aIVcOp/QUJju2iWpc+BmBnbIsPklG0wnSlaw+NVggsoKCCX5xT55si
	 V5qXaO/kAuODwLBqIZgDWUXQgbDbinN4GoMuyn3Y2DUYOr1pxDk33lMTDjjzcGx63as5w
	 PNtTfsnu4zWgQ8xEOgXYmODdMU1qg9VfgWepvUyaBGrF2JpRuiZO/oywj594QJ+STIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835785;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=pBxVg5/kcqlFqMteesi0+JlNn+ZOaHGA6NqJ9OboXOw=;
	b=t6nS0DUlyGh7njmLM4lmWgVOFPgZIkSAVYcWm5sys2JgsQaZWbLVFTnukykYyWVg3D6H
	 9W9aA5KKRCuTz87VJIfG90hciFWdjeg7vmXp66SiWncsN9kLYYvCQovdoS35/VqUuKvx/
	 NaLLiQnRIvZDsE7ma+Qd+dpj1BLjou8lVgG67nQhd6phajCijczAkyRwKi7lp07RMsn06
	 /dcRcNJBkQBc1P/4svHxCQwr8eNLILaUO9Anr/PFI86ivPv9jwzaKxxO+siD01zK7ICVj
	 qZHgAlE5uxWvTLzHxwLNYSDeiMc6e1QqJy10ACQ8lHDsyNl2pLTanyLf0rdgvGu1nXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IjcSCL6X;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61112606A31A;
	Mon, 21 Dec 2026 06:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IjcSCL6X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=pBxVg5/kcqlFqMteesi0+JlNn+ZOaHGA6NqJ9OboXOw=; b=IjcSCL6X5abO1vAUitgiDRwYDt
	UELVQtYmCSxiHs4zpTBQ80dNROmjcgtsfaQg5Tl/07CEviHLTCe8K7vCsjq62yybT9LUTkK3vNroC
	5UEtPM02lniUpqUPp5g48MhZf/JRGqVFe7YBjvgOceialuiWD30NOv3lh/Ux2NtvV0hM0wbFa+IAG
	Ygzr2wF0qmcJdowN9BiX//pkgmZoyPA4ajNZCovfv+HbwxQ/fEFSuOHC89zm3JYNWJz1KK+81CaZu
	/D/uD2RUfE0NNKmD6qLn+QGLhradV8g2a7LDxeBqtotTF40vA7RP1B9e0mxIOJBmYmg9moZp46a89
	6hI8pw3g==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXDK-00000007Ik8-3aQs;
	Mon, 21 Dec 2026 06:49:42 +0000
Date: Sun, 20 Dec 2026 22:49:42 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	agruenba@redhat.com, tytso@mit.edu, adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com,
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org,
	yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
	yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
Message-ID: <ayjMBh8kQxruweoW@infradead.org>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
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

Should we do this for all iomap users and have a clearly documented
helper for that? (or even better do it implicitly, but I can't think
of a good place for that)

> dirty and calls ifs_free() otherwise. One side effect is that a dirty
> folio without an ifs can therefore no longer be split, though this is
> also consistent with the traditional buffer_head path, so it should not
> be much of a problem.

This is a bit annoying.  Where in the MM is this encoded?  Can we come
up with a way to not prevent this?

