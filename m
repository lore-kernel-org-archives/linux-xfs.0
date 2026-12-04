Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381765;
	b=BBPiz1fiNoSx32XGnKe48pRE1+/DwsNe9zIbWkO/WXwSotSThlWsgXFEaJv2166V6+ov
	 KbUjZqI9ZTv2cdrrrSgC2x87gLH+KDi5qEjdhSbfRirEedmfydme1/NC/pgF5rb5wFTcC
	 s/mUWqblw7+OBSaER1H0Uj6nFIIfcPYyfsuC5uom2WZLkYQh2ZrC9sNUzHFaGAxBPLUjE
	 KlKb1uDoohztTQ4FXNrGjwZSIxNW2ovVeXwUnjseD81VfVL3CKEjIsCezOYhtFh6JwiIM
	 o/+Y/wxBKHnpE7vOTwSlLT7PIyjwZJZ62bWo7oxbck7ul2Oysm+XdItUWrwmgMrkdnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381765;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7QtjC9JAIMfKNt/vr35jK6oq0EuatVyncPvwS6shav4=;
	b=44sE2L6YVGeR3ttzSB+90k7M5VB4b2/XLLhWUlGJsdmmxA2mpRR95IqeNzl/zObDoe6T
	 meE1fZ+1oiBddvfBRBcEyOG3daiTur6fKFevNs8FDYm2Z/ZyCm77Ylg8EPg7IYfE/XuH6
	 lCXs31Xl2M1tLL4TmffiM+ho55ZY64C9zmbKxjz27UAwIhdLhwgJanD9pHrdcivjgTxWJ
	 1i2Bf2kaKTlKHEysTUN9aeeflJ4sjf/+B4lUoDvPoUk/UtbTL1cVOW6m5GuvGw4THg4SQ
	 2HKhNSwgw9M3z3vQJo+w3gMK6X1HUM/NCdePb+JVOBKs+S/HS2JTxa5gmu7GBRB6asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF5DnmBx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E27606A681
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 10:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF5DnmBx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC751F000CE;
	Fri,  4 Dec 2026 10:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381765;
	bh=7QtjC9JAIMfKNt/vr35jK6oq0EuatVyncPvwS6shav4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KF5DnmBxhIFntPqVPXEy7DEOuT+YEI4L86iZQ/1b7vlVsJZKGuuDQHMW8y7vXNtSv
	 2+K0M2hVFGtrtTXuR7g6mCFxWNPAgfMFgc5F+7lgymbQPdag0YIABewLxqATZRFRmA
	 M9asWqidOxFIIMpdfbDp/VF2pPFzYDxk2nv9lZcoHETvl/HGIJ0qcVTqRtdRlG4+6e
	 XdczaJFPsyiR8Xb6t3X7GBnV3QbNdTq0IZCTZO2DZg7Kma2HUdw7cFn58EJluFCMV5
	 gBkTHScCsyzPU0Sa63mXBX8Qc53FgYk3KseakbFk9ECKtaRgrDNw9/Rv+zAMVgtXj3
	 jr0DIZ/506xiQ==
Date: Fri, 4 Dec 2026 11:56:00 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Dave Chinner <dchinner@redhat.com>, linux-xfs@vger.kernel.org,
	Dave Chinner <dgc@kernel.org>
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
Message-ID: <axKcQOJal4TQsLTC@cronus.toxiclabs.cc>
References: <179633801253.494204.1100990545060336375@skku.edu>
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
In-Reply-To: <179633801253.494204.1100990545060336375@skku.edu>

On Fri, Dec 04, 2026 at 02:01:58PM +0900, Kyuwon Cho wrote:
> xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
> returns without a valid record header to pass to xlog_set_state(). This
> leaves the in-core log state incomplete. Since grant heads started
> tracking byte counts, the stale AIL head can make returned log space
> underflow and cause later reservations to hang.
> 
> Linux mkfs.xfs writes an unmount record containing the filesystem UUID
> to every new log. A totally zeroed log is an ancient IRIX format, and
> there is no valid record header from which to reconstruct the current
> log state. Warn clearly and reject it with -EFSCORRUPTED.
> 
> Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
> Suggested-by: Dave Chinner <dgc@kernel.org>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Follow Dave Chinner's suggestion and reject a totally zeroed log as
>   corrupt instead of initializing the AIL head without a valid record.
> - Rebase onto the XFS for-next branch.
> 
> v1: https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.

Paraphrasing what Dave already told you:

We shouldn't be requesting the reproducer. You should be sending it to
xfstests without requiring a request.

> 
>  fs/xfs/xfs_log_recover.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index 457617979668..32a6a6983a47 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c
> @@ -518,11 +518,8 @@ xlog_find_head(
>  
>  		/* Is the whole lot zeroed? */
>  		if (!first_blk) {
> -			/* Linux XFS shouldn't generate totally zeroed logs -
> -			 * mkfs etc write a dummy unmount record to a fresh
> -			 * log so we can store the uuid in there
> -			 */
> -			xfs_warn(log->l_mp, "totally zeroed log");
> +			xfs_warn(log->l_mp, "totally zeroed log is corrupt");

			The string change is unnecessary.

> +			return -EFSCORRUPTED;
>  		}
>  
>  		return 0;

Other than the unnecessary string change, this looks fine.

Once you get a test case for this in xfstests, feel free to add:

Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

> -- 
> 2.43.0
> 
