Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719662;
	b=KR+7SpWOMHmPBTZg7ILKId7TyRZhDVp6GZEWw6RjWpgm0VboLKFcyD2vUj+82v2PEhkf
	 fk5O6qVJoVICYE1HIi3KSwAHoqa+wzFYfJWtw0DhJR+Pn1b2xa9IqjnwRIFLN4irUdA04
	 334fJwgONTVocTZb5aqXzFsSfFqWS3iiQd2dEIT/lR/9dFu8PLEkvop3PCLJEHpe9fbY7
	 H5kGuSkX6Wu5tTQ48qAGlayvV1wzv4RQEsy2xyo13zlOMa0+EAlLMmtuh+N1DwK+2LUu/
	 awHs/MWxFos+wl4jA3a8FCh+Q26ZsWmCvpEuYIUjOo6pzypfI6JLpgx7YsMpCMluXag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719662;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=xTQreS0N2zyCW1O7/NAmJBW6sORFNAu9ukrpXzmHQSU=;
	b=Ra5jRJ67AFLbMSuP0htbUErBVgFmbPyw6RIIMuoHbIGtngAszNpXvQDxPMru27qnE8jd
	 5NlKumoaVnVpsKBqSwcW/PTdFN7s9N7Wsh4KUhMapjOU0q5dc9N5loCm5Rcbd3KFqyqU8
	 lc4OHWmL5+fcCLTGhB8kjQQJQ9fXrZjidTjBnexAH4CpPyACJR58cdKXsLZ9LI3zrsdlQ
	 LJGxGC086LMrJUoWXykRLbYoBPFXcWirRgi1BxiEChnt4VSB5Yv0Ek/fMom+ysOGGrIT8
	 5jsvLhN9ZHBjYlixwvfcdqThLQcT1kjoH/T705sZyjejKRr+HnaQM2p5KpnE8sA1q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j4GY3e9m;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1B3606A31D;
	Tue,  8 Dec 2026 08:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j4GY3e9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=xTQreS0N2zyCW1O7/NAmJBW6sORFNAu9ukrpXzmHQSU=; b=j4GY3e9mlC0yCq2a5hwRlnv1pc
	BPYw66pCluH4e6gX7YHET5h0qfRg9/zSiUSxJCvzfEg8xQpP0W+Bon2b7bBA/4uhV4lNaDkE9m1xV
	4QvxmnQHNkqzHbK/ZXK3XTHWtRzx2ASCJVN+I6XtjkmVsOsY/DWPiS02n5oK/twGMmIHYqI0qL0jB
	+6Q2XP+q6hMF7XxywwJYhPzs0Qz0uKXmnAkhbuepT1pj2KhG3kC07ffzDK/tfNFx0Y53/0ANmXq1y
	eTg5dxptq3NZ/ptgFoWBW7plfHchz3j+vJwXBdsj76/XAnIb0nSC9wHuJ4lxE3PUJ/TzMS2jwI8dK
	xXn1be/A==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqrJ-00000008YRN-0cqr;
	Tue, 08 Dec 2026 08:47:37 +0000
Date: Tue, 8 Dec 2026 00:47:37 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC v2 1/2] iomap: add iomap_zero_range_nosigcheck()
Message-ID: <axfEKRMagZ08nsW9@infradead.org>
References: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
 <20261207-b4-ext4-eintr-v2-1-5131ab55a302@northecho.dev>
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
In-Reply-To: <20261207-b4-ext4-eintr-v2-1-5131ab55a302@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 07, 2026 at 10:12:29PM -0500, Christopher Lusk via B4 Relay wrote:
> From: Christopher Lusk <clusk@northecho.dev>
> 
> iomap_write_begin() fails with -EINTR when a fatal signal is pending,
> and that includes the writes iomap_zero_range() makes. A filesystem that
> zeroes the tail of the EOF block after a truncate has recorded the new
> size can't undo the size change at that point, so a pending fatal signal
> shouldn't make the zeroing fail with -EINTR. The rest of the truncate
> can still fail for other reasons, as before.

If we end up with this, please pass a flags argument with a well-named
flag instead of hard to follow booleans on the lower levels and then
wrapper functions.

