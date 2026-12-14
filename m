Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233962;
	b=JrH4egz5jbAzVZDJwdYwCIPUhMwChocYfSgxbOIq003g+8SmZtUrxvSzO/sTAcjZ0Y5l
	 R0OEsKA7IDkzZBmjw37Mac4vdv/t2olOiBDfxjac4zCw3wC0sZj/MD8zbkvCmZItlFQv9
	 F/+iqwBZENjS90SJHVL6NKAjzN+lCPQKXEBQgItQwDRMJ7nG5o5H6NbFnYgah6xlL5F5k
	 oBoYrBaUa+dy4HUUlYUknkMmoTcW7021dr9E0iZkE3qJ4/XhNrzyy+6TcpiDSlqtg1cKO
	 O8ARi/phssMmK2tZClawfCxqqNf91BnkjxQ2mC+avz9Kp1c+pV68IEWghKo5PDzV6NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233962;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=0XHcLkVX20DyYrN1PY0M7VvynH8ncLHO2ULjwk/WkKc=;
	b=WPjlboPE0rNcw7Q33DiNazLI5rJb77z6l6AmxJjla4czHDnuF8fd2aBfY0KgSu2qn0j3
	 d1m7Dl2PRynn6DpP4AsTYk+yCImDZxkx5OMDAH8OChEgNX3IbfilQobKJc8Rk8h064jO0
	 ALLMVHz9dXGOHusLo3KFU9qJU5L8Ro5BI59928AvVJbP43HUISZvYvFT75WLXeQAQnEU6
	 h20szWYvzoOm7jf8So9p+3dejvttQH65fffFFSc7Sm2RGpPGTtn/MyrrZ81uic1pNJwB/
	 7xMaU6mpu/U2XhFblJM4e54wVz7B1u9HbMHbC9aT1Brg3bEqZp7LsQV/gkP0U2mGBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="j/VyIksa";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1637A606A336;
	Mon, 14 Dec 2026 07:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1637A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/VyIksa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0XHcLkVX20DyYrN1PY0M7VvynH8ncLHO2ULjwk/WkKc=; b=j/VyIksanSmtELiTeVvssJhb1a
	P2Ye+t5EYjudpiIQe15oTYFzSPq4za3ZKmktvepSkouCd07SynpqSFWciO8tJWjqLohDIs5+o97x2
	smpqe9CtNV3oLUSekOkyiRg7eA5mQswo5j/L8BbBDovRStGB1qeVjbbwsrURlYEvlLuHiBr6qZ4oW
	mPWqhuqBS3FhReTClTpsD24/SkwNRTAdJGq01AKKv8orCVUq4He1mQK/U6vY6josZPw9r+CwTmPbP
	VpVuHiYnP14yt/k0olTJ1CdkSUyV8GLJwCxwinrxgMmGmK0COXP3kKbztGozGPB69jhphNf5ao2de
	wmADRnzQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0eT-00000006Wf9-0Izb;
	Mon, 14 Dec 2026 07:39:17 +0000
Date: Sun, 13 Dec 2026 23:39:17 -0800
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
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Message-ID: <ax-dJcuiyVYcDcsm@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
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
In-Reply-To: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 12, 2026 at 08:58:05AM -0500, Christopher Lusk via B4 Relay wrote:
> +	/*
> +	 * Zeroing is often one step of a truncate or hole punch that can't
> +	 * back out, so only stop it if the caller asked for that.
> +	 */
> +	if (fatal_signal_pending(current) &&
> +	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))

Let's simplify the check by always passing IOMAP_KILLABLE or write and
unshare so that you can drop the IOMAP_ZERO special casing.

