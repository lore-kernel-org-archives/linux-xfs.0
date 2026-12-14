Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233910;
	b=UdlPGoz2gjiLHTWu8JmAcMenba+hJB3cJgLgq8iv9oJmyGLJHgdu/17FvhxBrmlZNFCh
	 Xb7+g3SA7PJpV9zA8CMdx+hBPsAfIXBkxAJzYnpMzJiN3eumu8P0w8jmMVFMwqMW6t7sP
	 3asIEIh4plbrVoCQPF3cwC2l6wjO20qxpz0+5tnChLFmbfT19u8wVHpHYQOkU7KtKDZB4
	 7F6BzCNRmU+d06DJlw2DrPTbqBR+cyIIhZO7d1vvzgB3IXqQkDGlK3f9FbKXdnO6a1X6x
	 bUmZ8EL9FSQwgdAUrtLBqEBluHqcWzS8ZfssKP24+NYyc4EVSsNQ5b1H6HhiVK7JUzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233910;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=r8FzoYSnIOGjqKEz9LnXco3AxK8+/8tFsfyHiz24eNs=;
	b=em7Jh5ah8BtjTL/AnNmiEV/EM7itKiWfmO2kQXdFkCNLK32oBFo0u7NPp1eUqYZzOZVc
	 NqG3108toOYAaW8iVoeDA51qYvMXoDTQlc4kukt8SdJsG+RlThfd6P3ZAXhwjK669MQzH
	 e3658rAgPbIZehHOF8UUn/AtnpsLNOG5T6wdpCAW/FSnCAZ7fmuNCDqFk7Ruh0iI76Hkk
	 HyK28/Ly/s0+v7un6JBbX1svdShZ9H2ZT1onmj3TQ8ywFobYVxsXfB7a4rqxVLDfSq7Zq
	 7JoCLhPpufWEgfV8GEzeZPhmBhh4al9080wWU6uQZfeRA6ZMu7LuXeNam2iYhCG727g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8egGy9x;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0F3606A31D;
	Mon, 14 Dec 2026 07:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8egGy9x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=r8FzoYSnIOGjqKEz9LnXco3AxK8+/8tFsfyHiz24eNs=; b=x8egGy9x98p6+Q8FZdXenrsBYU
	3CA46oLEkyJBSB/NH+Ua6bNxWFthH3pbrbotCjz99AkuySVKujpijx0pju3nLgFY1hB9hY8yxMKzT
	uOUSF9L+KVfrD2AkbnGitKTuZFA7ZMZrTZYXm1WPixNRTCauEU/grUvaYcAONyOzp7MN1MmKqsVEp
	k3ER5gJ7u1ywfEqoa7g4mEx2ItJ/jgtu6D2zmByR2ASHPyCYBuMd9Jy7Ja9nxiPT1MOJdZy9vJ3/J
	FcvhODaAHN83YEbrnFngNKd3seDeYE7cQOWRC1Cz5C1qakv4CDpvG1Jfn6YhevL95E/oQ3zSfLEgT
	wpe7uHvQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0dR-00000006WcL-2fNV;
	Mon, 14 Dec 2026 07:38:13 +0000
Date: Sun, 13 Dec 2026 23:38:13 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	gfs2@lists.linux.dev, ntfs3@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev
Subject: Re: [PATCH RFC v4 1/3] iomap: add iomap_zero_range_killable()
Message-ID: <ax-c5cVS47CHB1_8@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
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
In-Reply-To: <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 12, 2026 at 08:58:03AM -0500, Christopher Lusk via B4 Relay wrote:
> -int
> -iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
> -		iomap_iter_next_fn next,
> -		const struct iomap_write_ops *write_ops, void *private)
> +static int
> +__iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
> +		iomap_iter_next_fn next, const struct iomap_write_ops *write_ops,
> +		void *private, unsigned int flags)

Please just make this the new signture of __iomap_zero_range instead
of adding wrappers.  And resplit the patches a bit - the initial
patch just adds the flags argument, and then later we make the killing
opt-in.  Also please add a WARN_ON_ONCE that checks for the allowed
flags: initially none, then later the killable one.

