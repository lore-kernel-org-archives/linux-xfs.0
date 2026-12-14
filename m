Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264466;
	b=UA87BIOj52Zv6HsuEhmtlMEzSrpopo8B2TcBBOQFFuEboGJa1QFJ1uRg3FxaqFCM9LIS
	 MRRmgKucdjD98BpBJbi/QE6y3hvxwYl70L0b8walijiZUJ6kBXYPGfq2jJNCyizwFkxxq
	 3DWbGbDHH0eHQU7xbxfpeSXXuyt3vt1lkMZ6e/581wZIf5ClDB3tSfjOL4wnXWnV1Dulu
	 C43syQfNCSJzHOCxMwc+wkA+J0Q3X+ZRqIFsC+vdA2u/SxUjgQBFwUVopY/jZaATO/lJj
	 I6LHip0a9pg34slQ9q+grBR6oAIIv55r3wi8bxIisHaQgXC0FIFLUmwc3PoAy/Cz9kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264466;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1FPLqqqrcOddwfxfUPOHJOS1pdsEyu+iak4KaVvQLFs=;
	b=a10Q1OTtSAr/Ib+fGPdqZj0TZRRzQGDlG9KIKB83WBepVaTVg9hhjmULjD3T7ipj2t/2
	 xFxXsu3rOigEC6sIQffv7zPKaAD8Mii3s4KC4UxW2k2kNVaKWskACJek+ZrcD9qDzcPUF
	 jn1oMj9e87fKHCuGRqUaiRjz5ObWZg61XKUfw9kg1DcxRNto8+Dfy5Std5FAm3mOct/EJ
	 Vz8yxVUmpz6EtMvzwVsfUJlSAt+vHmBM8ULG/2web3hZBkN/n9ERRRhNL82z9WGgEF2wo
	 Z7xqLNAcGY/GcgUxHfQnPhATfkZQ2AVsOBApeDSQ5dz3pYe9l2hMl7YyOfHuqvzsGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Wr9pXVeJ;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBA2606A682;
	Mon, 14 Dec 2026 16:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBA2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Wr9pXVeJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=1FPLqqqrcOddwfxfUPOHJOS1pdsEyu+iak4KaVvQLFs=; b=Wr9pXVeJMLIZnqMwDxUkg3sPww
	TtJZesmmaqk+QLqYYMEXL8fc9kHnievuWXkL1/KpNI0pOC6v5mLcOtTwKfc90O15YDPpHgF+Ys9Hv
	Xgeiay6mTdtYczE9KN738lGt+7MxI+ZHPb75xvXbYrsBb3LNSkH9G6nMuCpsc4KeafZNnEIWasNm3
	ZJ73O+10I4/RgQr0UiQ0dMipINDtDe9VPrmO9og9kLNCFHz38qz1LeMoQ3VFvi6NUQfaKS5ocrHgA
	lg+rrdWjm2/0hq+QHcaTcDJejfh/B/3oaahbnZ86uJBRGVLqdhxtW++mg5bTBXH9Wix7/7ZECPzBm
	BnuBGfRg==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8aU-0000000608P-31Lt;
	Mon, 14 Dec 2026 16:07:42 +0000
Date: Mon, 14 Dec 2026 16:07:42 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <ayAUTgW7CfRllsxI@casper.infradead.org>
References: <20261214091555.2661-1-mason@kernel.org>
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
In-Reply-To: <20261214091555.2661-1-mason@kernel.org>

On Mon, Dec 14, 2026 at 09:27:12AM -0500, Chris Mason wrote:
> @@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>  	 */
>  	if (!*locked) {
>  		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +			return -EINTR;
>  		must_unlock = true;
>  		*locked = 1;
>  	}

This is a perfectly good fix, but it was written this way because we
return a different errno from EINTR.  It would (I think) be more
idiomatic to do:

 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
		must_unlock = true;

> @@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>  	 */
>  	if (!*locked) {
>  		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +			return -EINTR;
>  		must_unlock = true;

(ditto)
