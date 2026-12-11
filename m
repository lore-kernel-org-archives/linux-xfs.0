Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976910;
	b=snkLcKcnv8srGGOQ3McDxSesTslJALNuhSKmx5d4n/tgMvcHOcrNPL2Y+VcVQQyM3+L4
	 gjnVoei184hixMG3/i0tSp5lxvTNJGhtISE9mlzzaX9GW6QLZCVyZYHmPPKG8viXefEjB
	 eTbH5YXZ25aotAi74l/JvURNz8oEAmkv32TH7XuljOhIqs0Q0h4BxAJWVWfV6qj4bmBXb
	 waExAJJqjxvINEnMqh3kUdckDEgtKCCWeUGsMlwdNYwXcAa5pxEtW8GAaflzEBg18L3B9
	 +ZalMmcJ3Nm5U2FEvdZV103yREgpgUGor/7qcq3OhCdLOWNnWFhkvstFRrGM1RkuGMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976910;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-SRS-Rewrite;
	bh=tupjrFvjMZkDdxNRVltH8lqS+YJmrV58C266gwT57tE=;
	b=Ia8C1xJcbY9K5Zl/BRo42kkmmhY/qZJUpm6bHq2eOCKZSsE5LRxI1yvTxBfHA70jETCA
	 QRTyVXdeAaZs+wQKponeORFtJ+H9+RJh7cznugI3Wv+95nvl5RMtZzpz8MP8OkAy42aIk
	 MdNECgM4NGDiWuAABiYcHPKr2+zHZ3qUetNYftA1d5DDhd2oJJPGiTvstIyRrP1ATeW+F
	 mDmV+ZX198HLN4SE6eqXlJI4idBBO+e9bJr7JEfmGTJrSWO+u28Y60624FP0PjWk5KZAl
	 CNKT3oNdtVfWtKFo2ay2P0XPSMyb81IToiQLPqA2wtgjZ+tM4E4VatmZSys0R+Df8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iD8h0EFq;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1343B606A325;
	Fri, 11 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1343B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iD8h0EFq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=tupjrFvjMZkDdxNRVltH8lqS+YJmrV58C266gwT57tE=; b=iD8h0EFqjXL8CBJ9Sqgp8Lzwt7
	O+dfZhr+WyZoEjsBwh2fUr4o1qMMzllp0Ys5rgc6BOHK04/HBcZXCg7PsjkIU1QxIUiqQOvRfMGpR
	0GDKNqtL3/jzHRNcqIGpH30cX9vjHZ8hR6xM9ERYQqJRo0tWEX2d/KCfapBmQoKUqHFdI1VL+DoMk
	3dzDb3SNq2v4kEufiHVTkFTZ4A/tF9HsJiWk5zjfXDG6Q6xBp3/zbukJ0SOJskjBLR5dqPbU0mRrA
	FVmxVpSqz34ytqYaj07fwef7ddOEmVql6+Y/ipXv7t83VIQkxcJo9mBRNesXZq2ho0PhkMfy9NCOI
	R8Zq3QZA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvmX-0000000029k-12Gl;
	Fri, 11 Dec 2026 08:15:09 +0000
Date: Fri, 11 Dec 2026 00:15:09 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Qu Wenruo <wqu@suse.com>
Cc: Christoph Hellwig <hch@infradead.org>, linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
Message-ID: <axuxDX4gIIGV7qpI@infradead.org>
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
 <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 11, 2026 at 06:41:42PM +1030, Qu Wenruo wrote:
> 
> 
> 在 2026/12/11 18:37, Christoph Hellwig 写道:
> > On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
> > > - Always bounce direct reads for inodes with data csum
> > >    Unlike the XFS lazy bounce, we can not afford a false alert to
> > >    persistently increase the error counter.
> > 
> > So don't increment those counters or print the messages if you know
> > this is an unbounce read?
> 
> That includes the buffered read.

I mean a speculatively unbounce read.  Easy enough to flag.

