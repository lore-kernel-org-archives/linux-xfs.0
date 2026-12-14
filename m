Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254261;
	b=TN0IL9djvGUbED/XuD2zO0YCySrdoY5Tp+yCVksEo6gxwKBFMFzSlSMc33uKM/P8n4Un
	 HakNpjTRav0n2RuZflSsHUIw3QGzRAZkFSwh8mexjAfeDWby1AGTm+pCv8UZKta80V3Dm
	 k2I6vcwT0S+WZ0wkvd9ChivxYUuYWZOaybm+CcwwmwCjYXm3365wfL8+2OZKQP4WpsRBe
	 T3sx1KpZPVyA9JNLI2VzZvlwkXxMTu9+CIUWRqxx1pmocnSMQPqJRhZNUqOODU6xXML4F
	 ys7D7wIuEJUSjPMQJtz7OcThgucutKnwJc2PCj3ens9r8nf2K8ZS+dg0X+YqCURGvzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254261;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sBpsb4pw2e0GZUl8wnJDD0adZGqEDaNE4DDAoO12B7o=;
	b=gfR63y1LhtGqw6k7svKU66IE8cRyVH7MF8JfDHnbgiJr9Ad4XU+qsLPBxwYsoyU4AN2w
	 N226VXCsOIHIg8TueIahNzRW86hlLBQq9jL/um3nU2tF7ltTdL2222kFfjRjMikb5rkNw
	 iUl0rEFCnzj/2GMYbFV7Z3eBJEHFzdxSjnb96pxlnvBMxCZKbEZ21uUp1q/jsGgf9kiCH
	 +KhNQZhJj91wPon91rX6tS/fwSBtuxNo3mYqLczbdSdZ9ae1YO+/ljZWL+R8teLJndkbU
	 L8I0Jq0iQJDkIi8Asq+GjuSS5CBmnquP/qcuPj25WTlvkOk4XFKcY0xegsD2i5HcLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a9Jyb/d/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1BD606A68E;
	Mon, 14 Dec 2026 13:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Jyb/d/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97B81F01565;
	Mon, 14 Dec 2026 13:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254261;
	bh=sBpsb4pw2e0GZUl8wnJDD0adZGqEDaNE4DDAoO12B7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a9Jyb/d/gkMxjtapIz/4P3Xu9s7Hh2vyxLH0umtjfPckuLvlDJMyWNpZOyZZo4JQx
	 KLV3lMydY9Pcf6tzwcgy/Og0i+LA2yMZcMTyUW/+dUDt9tOze1QzRBqk3c4pkOXLDV
	 tQpxNZNCarn9ocovfopn1jDJWaZLaJzSiGCAMfEIzNTClNl+WcREjs74A/T8+3K4JL
	 0UyBeB72L9Gu4eANhz3coYV27KTGMfnVhUfkz0hmEURFBd1in/+rpYDoudDQviQj9Y
	 Bk/c/kvZ4eO1f6VGxLHrxJbJYk17zvkRvH0zDS3pVBtgXXo8amd8CmyUMmSwp9B+Iq
	 z1AL8NBX2HsWA==
Date: Mon, 14 Dec 2026 14:17:35 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	hch@infradead.org, djwong@kernel.org, hemanth.selam@gmail.com,
	shinsj4653@gmail.com,
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 RESEND] xfs: fix slab-use-after-free in
 xrep_newbt_free()
Message-ID: <ax_sb3Jbvx6vjlpa@cronus.toxiclabs.cc>
References: <179725308284.18692.16181336781417994929@gmail.com>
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
In-Reply-To: <179725308284.18692.16181336781417994929@gmail.com>

On Mon, Dec 14, 2026 at 08:58:02PM +0800, Zheng Shuhao wrote:
> Hi,

For the next patches, don't write the commit message as if you were
writing an email. This goes into the commit log.

I'll get rid of this during commit, so no need to re-send. This is just
for the next patches

> 
> A failed deferred operation can shut down the filesystem and free
> deferred items referenced by autoreaps. During repair unwind,
> xrep_newbt_free() can then call xfs_alloc_commit_autoreap() on a stale
> pointer from the junkit cleanup path, causing a slab-use-after-free.
> 
> Transaction teardown cancels any remaining deferred items, so remove the
> autoreap commit from the junkit cleanup path.
> 
> Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
> Suggested-by: Christoph Hellwig <hch@infradead.org>
> Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
> Cc: stable@vger.kernel.org
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
> 
> ---
> v4:
> - Resend the same fix with the missing context line restored; the
>   previous v4 email contained a malformed hunk and did not apply.
> 
>  fs/xfs/scrub/newbt.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
> index 584076b2a6eed..d7de07296edfa 100644
> --- a/fs/xfs/scrub/newbt.c
> +++ b/fs/xfs/scrub/newbt.c
> @@ -514,12 +514,11 @@ xrep_newbt_free(
>  
>  junkit:
>  	/*
>  	 * If we still have reservations attached to @newbt, cleanup must have
> -	 * failed and the filesystem is about to go down.  Clean up the incore
> -	 * reservations and try to commit to freeing the space we used.
> +	 * failed and the filesystem is about to go down.  Clean up the incore
> +	 * reservations; transaction teardown cancels any remaining items.
>  	 */
>  	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
> -		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
>  		list_del(&resv->list);
>  		xfs_perag_put(resv->pag);
>  		kfree(resv);
> -- 
> 2.43.0
