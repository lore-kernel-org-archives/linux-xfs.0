Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400215;
	b=Ee9u2zqXR9oj1AmHJigLZbVJ/61WMDa4YqW/pVDlIL4mp6RQ+JuaoNtoC3OqPZ4pyv80
	 OTBqDHd3dTz3iKzLDkJOXi/e3GJ/h99Pi9KbfIOpBUc77RIYjYM6sGbmt2taRRDiIRJek
	 ibCZRvXvuoLhUjicE2REogjzAt29BZjjgqvXXoN4vTBUFcFNhNpWRSMYpOJFktTFRN2CE
	 2xPszGKuEHAQcBUDbouoTn7438m+jFjdOJmCOstrXA+TVJ9AWCuRw+RUUQDzWuCf4DFSC
	 yInfsbh7hJRNlFhgY8YXYf0fU/ZYjoaYqtdOa6zHWOqAz9NGTOMLfSoYQiPTPZjYOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iU2Go/z/wphACAJCezziqEsHYQyMoDn2APvDLV6MPJo=;
	b=4wciK5Cp5aKzp1eozkobmY49ogoTK475yu8JEOtrXBnd30Ys9tVxJCnRxQzNBa0n8cpz
	 wXg0dOK/hFN5WO/FjkcseDCBJAz3k/pyXztcQ33w1pqLbAl1EmxpHiZZhv824Spzd6CcE
	 KTvdX0ABSm4GCBn4AM1tmc5cvlMZZkYZeMKyQ4cueOQ9ZpktZlm6Aho4hnjvrNWTyJndw
	 MBhQrvJ6C4YzM5htgAoNTPHBIgNz33hxClwikcE6UKVQJdvLIAcFyL85ouprTviYf0DhX
	 KrHvhlV3e0693O7pJWsrnQkreQjcBqtgWfglg+XGhn4f+xAotfpaxPRLij+19wfzNmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhRomW83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E1C606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 05:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhRomW83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3A681F00936;
	Wed, 16 Dec 2026 05:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400214;
	bh=iU2Go/z/wphACAJCezziqEsHYQyMoDn2APvDLV6MPJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PhRomW83kSL0IftikGRQO6AO0mD+9znr1Q7z9t6x5416/sWJVT7oVKWWk19JWrg52
	 M3tzOdBWczTZV8P3RQ356Yl6Hne/AkICyy6RJ+imGFF9zqqRfmGYZc88Umo9TwfhpS
	 exR9ZCEuPYbYrHTNyeRcwhjr9UaMfsCbBJ4NgJRphZjl/qk3mEUBshXXl1nFa2K7ex
	 DTixk6hwhAbgq3PJiFXj+n13KwwV+hg4FW635BRy32sLtz86U+ImV2d2IxsLOKiOoY
	 aDGilNYc9CQAvVuKQNR44R6E+244S1pbQZHg6vwtDZii+P3rAaag0F+wXpb/Nvbeyl
	 /d7eoGOvwa6lA==
Date: Wed, 16 Dec 2026 16:50:06 +1100
From: Dave Chinner <dgc@kernel.org>
To: Patrick Boettcher <p@yai.se>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	=?iso-8859-1?B?Suly9G1l?= Bertorelle <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <ayImjmQbNGW_TE0R@dread>
References: <20261215231734.1290225-1-p@yai.se>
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
In-Reply-To: <20261215231734.1290225-1-p@yai.se>

On Wed, Dec 16, 2026 at 12:17:34AM +0100, Patrick Boettcher wrote:
> xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
> transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
> cache miss, xfs_qm_dqget_inode() drops the ILOCK around
> xfs_qm_dqread().  In that window another thread can take the ILOCK and
> join the same inode to its own transaction.

Well, that's the general bug that needs to be addressed. Joining the
same inode to two different transactions at the same time will never
end well.

This needs to be addressed regardless of the cause - likely we need
debug guards in xfs_trans_ijoin() that catches this situation, so
that we know when it occurs during dev/test cycles....

As to the propsoed fix:

> diff --git a/fs/xfs/xfs_trans.c b/fs/xfs/xfs_trans.c
> index 973e82e1e..57b900601 100644
> --- a/fs/xfs/xfs_trans.c
> +++ b/fs/xfs/xfs_trans.c
> @@ -1092,8 +1092,13 @@ retry:
>  		return error;
>  
>  	xfs_ilock(ip, XFS_ILOCK_EXCL);
> -	xfs_trans_ijoin(tp, ip, 0);
>  
> +	/*
> +	 * Attach the dquots before joining the inode to the transaction: on a
> +	 * dquot cache miss xfs_qm_dqget_inode() drops the ILOCK while it reads
> +	 * the dquot, and another thread can then join the inode to its own
> +	 * transaction, which moves the inode log item off our t_items list.
> +	 */
>  	error = xfs_qm_dqattach_locked(ip, false);
>  	if (error) {
>  		/* Caller should have allocated the dquots! */
> @@ -1101,6 +1106,8 @@ retry:
>  		goto out_cancel;
>  	}
>  
> +	xfs_trans_ijoin(tp, ip, 0);

This addresses only one of four identical occurrences of this issue
in xfs_trans.c. The same pattern occurs in these functions:

	xfs_trans_alloc_inode()
	xfs_trans_alloc_ichange()
	xfs_trans_alloc_dir() (twice because two inodes)

The same pattern also occurs in xrep_tempfile_remove_metadir(), and
I suspect xrep_tempfile_adjust_directory_tree() is buggy because it
doesn't attach dquots before calling xfs_trans_mod_dquot_byino()
(i.e. should follow the same pattern but doesn't).

When you find a bug like this, please do at least a cursory search
for similar instances of the same buggy pattern...

-Dave.
-- 
Dave Chinner
dgc@kernel.org
