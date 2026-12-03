Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332746;
	b=Xrnn2O5KPmLTYjaMhAt6b/nF1fD1/cfufhOIo3BBWirNr1TfcfuIIrCzt7qsaHUPnBRn
	 u7XfPM1pjfwrckAvBGII0hPffgsBwZViF6VAYmvRkObXwh2Li7xrO/uZjCw+LCKY8FN4D
	 GRq7ldSlLDZGE5dC5dGggccGqRiEHleeBFQEMv7bG2i72kzPy2utnfFrGe7b+DUuvkwzP
	 kWd5u7pbX3WtMPZ666FitSCp3HLnBR3kP1iNSDeWUxpjuJlxQ3NeGOTksJT2uXd24jDoK
	 d+lUp3+f381sQjW4DYPBUzIS2vtKKUKYMah4jomojSsDcRZoayVRYZgq82T+K1Lu14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332746;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+raFUljLor/1U+96Y4pR3M+2Unlx53XQlEG9W4nfXok=;
	b=nmQSVICaOjWXDkFY2nx8kEv8EkmE+1+E04ZrAZ+dYG7OWC+YANtt0u51BwwNuGyHRMHL
	 W+Pfv8uOZGd4uphrKiOVPKcj97/9JO06Xghh40gQOnDnb7MpALZTaj8uFz9o7UFYQ1lWM
	 snagmvyS4SvPhhkPY9hC81gwj/DnQJqLocG/3fvp6/oO8iR2o0DQ0wDFSEpdLi8dkYt19
	 sgdyMGvAhMGnVMC1rMAi1kXdqxpW055iAW85kHLNTql4HNCuPRMotlDmjuRYIXp4hXBJu
	 Aeawq7VD93PLNjegLOv+J3m4bWv/HnKOqcPHUwsKZKjcUyC1lUepO1TBXdxdv0NSPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbMERuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B45606A322
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 21:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIbMERuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397FA1F000C2;
	Thu,  3 Dec 2026 21:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332746;
	bh=+raFUljLor/1U+96Y4pR3M+2Unlx53XQlEG9W4nfXok=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DIbMERuzdJ0wty9FEEwgfvFvwtJrArKYU6d/vWmYC/9MReQDgbFyGK6rP+VDyLHk3
	 maNdDxsMuaY/luVBAvO/KnRv9ZdUA/MM4Yass9gmwPDnLXbyC1+pPBrtJlVfBwKEqq
	 rT/jNszVwdlwyIIfU3uZJy5xsMt77hSaq5zwH1O7LChBbV/xlUIDgtSzbc6samn5n3
	 h7v5i5SEejGox/WnvQSevikD6GNKlw2ltrIeO3oBXK+vvbf0sH9EphFXoh+GZZPwWU
	 murFMvDoQHXhCFlIpItf0pLcAX/yArdUWqOHn7y07K24vRHpw2/kQ4hYb3Ld797bWx
	 x+HgLuEX0un5g==
Date: Fri, 4 Dec 2026 08:18:58 +1100
From: Dave Chinner <dgc@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH] xfs: validate intended file sizes in recovered exchange
 intents
Message-ID: <axHcwriGOgyQNNxO@dread>
References: <179611520882.292090.10012268204235409105@skku.edu>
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
In-Reply-To: <179611520882.292090.10012268204235409105@skku.edu>

On Fri, Dec 04, 2026 at 01:40:21AM +0900, Kyuwon Cho wrote:
> Recovery validates that the intended file sizes in an XMI log item are
> nonnegative, but it does not check them against the exchange offsets. A
> corrupted item can therefore describe an exchange starting inside both
> files while setting both intended sizes to zero.
> 
> Recovery applies those sizes after exchanging the mappings, leaving
> mapped blocks beyond EOF.  A later size change encounters the resulting
> folio and warns:
> 
>   WARNING: fs/iomap/buffered-io.c:1710 at iomap_zero_range
>   RIP: iomap_zero_range (fs/iomap/buffered-io.c:1710)
>   Call Trace:
>    xfs_zero_range (fs/xfs/xfs_iomap.c:2393)
>    xfs_vn_setattr_size (fs/xfs/xfs_iops.c:1011)
>    xfs_vn_setattr (fs/xfs/xfs_iops.c:1171)
>    notify_change (fs/attr.c:556)
>    do_truncate (fs/open.c:68)
> 
> When an intent sets file sizes, reject it unless each exchange start
> offset is at or before the corresponding intended EOF block.
> 
> Fixes: b71ae66863e4 ("xfs: actually recover intended file sizes in xfs_xmi_item_recover_intent")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.  The reproducer creates and logs an
> exchange intent on a fresh XFS image, shuts the filesystem down after
> the log write, changes both intended sizes in the XMI item to zero and
> repairs the log checksums, then mounts the image to replay the item.
> Recovery leaves mappings beyond EOF, and a later truncate warns in
> iomap_zero_range().  With the patch recovery rejects the malformed
> intent and the warning does not occur.

Please have your test generator write a new fstest for this issue
and submit it. Just submitting a fix is only half the job, because
we still have no way to verify that the regression is fixed.

IMO, any sort of 'llm-guided test generator' should be outputting
fstests format tests and getting ti merged upstream for every issue
that they find. This allows the failure and the fix to be verified
by both upstream (devs) and downstream (distros) with minimal extra
effort. It should be trivial to get an LLM to automatically create a
fstests test for the issue...

> Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
> against the XFS for-next tree at 1ebd141a13ae.
> 
>  fs/xfs/xfs_exchmaps_item.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/xfs/xfs_exchmaps_item.c b/fs/xfs/xfs_exchmaps_item.c
> index 23381cb264c4..5b39085d5371 100644
> --- a/fs/xfs/xfs_exchmaps_item.c
> +++ b/fs/xfs/xfs_exchmaps_item.c
> @@ -352,6 +352,10 @@ xfs_xmi_validate(
>  			return false;
>  		if ((int64_t)xlf->xmi_isize2 < 0)
>  			return false;
> +		if (xlf->xmi_startoff1 > XFS_B_TO_FSBT(mp, xlf->xmi_isize1))
> +			return false;
> +		if (xlf->xmi_startoff2 > XFS_B_TO_FSBT(mp, xlf->xmi_isize2))
> +			return false;
>  	}

Fix looks fine, though.

Reviewed-by: Dave Chinner <dchinner@redhat.com>

-Dave.
-- 
Dave Chinner
dgc@kernel.org
