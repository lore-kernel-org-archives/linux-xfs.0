Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252932;
	b=ULGYVFWoJfcGFambxgr35m3Oh9OPrTqMWIUhFtvaZuui8Da3kvv9+WqRujXFTwJ56Ux1
	 cEuiImxA8SB1FY+H5SIrnPqpTEXTvK5JlHBF3Eb20B2hrprlQcpfSyPl5wLOrHbApQFzv
	 kZEXqFIQ/bXd+qOWuNMSlXQeygHB9O2xnj5gey8txlOIdvehpqStyLN3EfnXaFCacy7Bb
	 KUE3RLmQXLZVGUBLiIu99s6VEXVk/NqK7IdxW6CPFpU23TtxBkOA3i00RWN9HvrVlu7nK
	 DLHkracawELcshUmo4eU9+Hf/WcXnjGbsrWVLUBHA20sJjkPUB+19mf8jDV9rNUbz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252932;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=SIyt0RWW1VvhgSSSum74k7b9VATXfbK50+F6Zgzsf6M=;
	b=HNeZz+D79G9vmsWc34lhzKhq0nUo10hc2xQzR2mHwEleIPQxElG//6zMfHPNbYRKT2ba
	 SWw4AWozDx/7OPEvoA8OGVjgLJnHF751bbYgRd0xdtXPhg/GdzIByFFuBoE3VHZcnldHv
	 YVIBpSRfX0hvf4Tua7llg0GW9jfPK5wKpFmvxZXnwG9c1jYHuI/I42maTXTtyNz8dK65a
	 d/skYQOa89e2m0xWuCK+2EkZ9/hDASFJniry2TPY2qjvEjPkAjGe1WWzUWb2mw7nS9Cdw
	 Erbi5ryaDcab0pvb8WFFAiRcHBrnvTzfssHT8AJevU4ivyCqWVdttIid2PcbsaBHR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ChvsY+3p;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90715606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 12:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ChvsY+3p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797252930;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SIyt0RWW1VvhgSSSum74k7b9VATXfbK50+F6Zgzsf6M=;
	b=ChvsY+3pzN+dgIKh8zdRAnJyF8YGZ5eaMcVH178XvzXQVXgfTrhCZixkonfWLEABH1F2Qt
	Kors8Bd1x2WLPgdv02AkEttZYxCvZzOUPtVv8YPyxk4KsLxjNJaQBEpj8O50aJuLNlMPP6
	yNo3v+PSiqWxDrwyMgwMYFvJ+o/3sug=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-53-hJ5Q5iDBPVyMwTEcUY9ZXw-1; Mon,
 14 Dec 2026 12:55:26 +0000
X-MC-Unique: hJ5Q5iDBPVyMwTEcUY9ZXw-1
X-Mimecast-MFC-AGG-ID: hJ5Q5iDBPVyMwTEcUY9ZXw_1797252925
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 74C2719560B1;
	Mon, 14 Dec 2026 12:55:25 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 94A01180034C;
	Mon, 14 Dec 2026 12:55:24 +0000 (UTC)
Date: Mon, 14 Dec 2026 07:55:22 -0500
From: Brian Foster <bfoster@redhat.com>
To: Kunhai Dai <daikunhai@didiglobal.com>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	Dave Chinner <dchinner@redhat.com>
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Message-ID: <ax_nOjjlD6A5L52O@bfoster>
References: <20261214062341.30489-1-daikunhai@didiglobal.com>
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
In-Reply-To: <20261214062341.30489-1-daikunhai@didiglobal.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Mon, Dec 14, 2026 at 02:23:41PM +0800, Kunhai Dai wrote:
> A synchronous blockgc walk retries an entire allocation group if it
> cannot acquire the IOLOCK or MMAPLOCK of even one eligible inode.
> Under sustained contention, every pass can skip an inode. The caller
> then keeps retrying without checking for fatal signals.
> 
> On container hosts running overlayfs over XFS with project quotas,
> hundreds of buffered writers remained in this loop for days despite
> SIGKILL. Freeing quota did not help because the writers could not
> return from the scan to retry the write. They held overlayfs inode
> locks and blocked PID namespace teardown.
> 
> Let buffered write reclaim and synchronous XFS_IOC_FREE_EOFBLOCKS
> requests opt into killable walks. Check for a fatal signal before
> taking references to each batch, including after a killable retry
> delay. Preserve an earlier corruption error if a signal is pending.
> On EINTR, drop the per-AG reference and skip the buffered write retry.
> 
> Keep the synchronous walk for a read-only remount uninterruptible.
> It must finish cleaning up preallocations before the remount can
> proceed.
> 

This all seems reasonable to me, but is it worth preserving the existing
mode just for remount? It looks like remount can return error just as
well. I assume if that occurs there is either a problem or the user
specifically tried to kill the task for some reason (i.e. spinning,
etc.). Hm?

Brian

> Fixes: dc06f398f000 ("xfs: run an eofblocks scan on ENOSPC/EDQUOT")
> Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>
> ---
> Tested on v7.4-rc6 under User-Mode Linux (ARCH=um), with and without
> this patch. In both kernels, a test-only change made
> xfs_inode_free_eofblocks() return -EAGAIN for the test task on every
> pass after xfs_icwalk_match() succeeded.
> 
> The test created a file with speculative preallocation on XFS mounted
> with allocsize=1m. A child issued XFS_IOC_FREE_EOFBLOCKS with
> XFS_EOF_FLAGS_SYNC. The parent sent SIGKILL two seconds later.
> 
> Without the patch, the child was still retrying 11 seconds into the
> test. With the patch, xfs_icwalk_ag() returned -EINTR and waitpid()
> confirmed that SIGKILL terminated the child.
> 
> Both kernels passed generic/224, xfs/014, xfs/420, xfs/421 and xfs/440.
> Remounting read-only and then read-write succeeded on both kernels.
> 
> Codex assisted with the signal and error paths and the commit message.
> 
>  fs/xfs/xfs_file.c   | 11 ++++++++---
>  fs/xfs/xfs_icache.c | 18 +++++++++++++++---
>  fs/xfs/xfs_icache.h |  3 +++
>  fs/xfs/xfs_ioctl.c  |  3 ++-
>  4 files changed, 28 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f7e474161c22..ed3aac8b9a33 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -1073,7 +1073,10 @@ xfs_file_buffered_write(
>  	 */
>  	if (ret == -EDQUOT && !cleared_space) {
>  		xfs_iunlock(ip, iolock);
> -		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
> +		ret = xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC |
> +				XFS_ICWALK_FLAG_KILLABLE);
> +		if (ret == -EINTR)
> +			return ret;
>  		cleared_space = true;
>  		goto write_retry;
>  	} else if (ret == -ENOSPC && !cleared_space) {
> @@ -1083,8 +1086,10 @@ xfs_file_buffered_write(
>  		xfs_flush_inodes(ip->i_mount);
>  
>  		xfs_iunlock(ip, iolock);
> -		icw.icw_flags = XFS_ICWALK_FLAG_SYNC;
> -		xfs_blockgc_free_space(ip->i_mount, &icw);
> +		icw.icw_flags = XFS_ICWALK_FLAG_SYNC | XFS_ICWALK_FLAG_KILLABLE;
> +		ret = xfs_blockgc_free_space(ip->i_mount, &icw);
> +		if (ret == -EINTR)
> +			return ret;
>  		goto write_retry;
>  	}
>  
> diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
> index de8be344e987..531b8b0ffde0 100644
> --- a/fs/xfs/xfs_icache.c
> +++ b/fs/xfs/xfs_icache.c
> @@ -66,7 +66,8 @@ static int xfs_icwalk_ag(struct xfs_perag *pag,
>  
>  #define XFS_ICWALK_PRIVATE_FLAGS	(XFS_ICWALK_FLAG_SCAN_LIMIT | \
>  					 XFS_ICWALK_FLAG_RECLAIM_SICK | \
> -					 XFS_ICWALK_FLAG_UNION)
> +					 XFS_ICWALK_FLAG_UNION | \
> +					 XFS_ICWALK_FLAG_KILLABLE)
>  
>  /* Marks for the perag xarray */
>  #define XFS_PERAG_RECLAIM_MARK	XA_MARK_0
> @@ -1752,9 +1753,11 @@ xfs_icwalk_ag(
>  	uint32_t		first_index;
>  	int			last_error = 0;
>  	int			skipped;
> +	bool			killable;
>  	bool			done;
>  	int			nr_found;
>  
> +	killable = icw && (icw->icw_flags & XFS_ICWALK_FLAG_KILLABLE);
>  restart:
>  	done = false;
>  	skipped = 0;
> @@ -1768,6 +1771,12 @@ xfs_icwalk_ag(
>  		int		error = 0;
>  		int		i;
>  
> +		if (killable && fatal_signal_pending(current)) {
> +			if (last_error == -EFSCORRUPTED)
> +				return last_error;
> +			return -EINTR;
> +		}
> +
>  		rcu_read_lock();
>  
>  		nr_found = radix_tree_gang_lookup_tag(&pag->pag_ici_root,
> @@ -1844,7 +1853,10 @@ xfs_icwalk_ag(
>  	}
>  
>  	if (skipped) {
> -		delay(1);
> +		if (killable)
> +			schedule_timeout_killable(1);
> +		else
> +			delay(1);
>  		goto restart;
>  	}
>  	return last_error;
> @@ -1865,7 +1877,7 @@ xfs_icwalk(
>  		error = xfs_icwalk_ag(pag, goal, icw);
>  		if (error) {
>  			last_error = error;
> -			if (error == -EFSCORRUPTED) {
> +			if (error == -EFSCORRUPTED || error == -EINTR) {
>  				xfs_perag_rele(pag);
>  				break;
>  			}
> diff --git a/fs/xfs/xfs_icache.h b/fs/xfs/xfs_icache.h
> index 905944dafbe5..20b7b6836602 100644
> --- a/fs/xfs/xfs_icache.h
> +++ b/fs/xfs/xfs_icache.h
> @@ -31,6 +31,9 @@ struct xfs_icwalk {
>  					 XFS_ICWALK_FLAG_PRID | \
>  					 XFS_ICWALK_FLAG_MINFILESIZE)
>  
> +/* Internal flag for walks that can stop on a fatal signal. */
> +#define XFS_ICWALK_FLAG_KILLABLE		BIT(25)
> +
>  /*
>   * Flags for xfs_iget()
>   */
> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf95..b360b4ac8e45 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -1169,7 +1169,8 @@ xfs_fs_eofblocks_from_user(
>  
>  	dst->icw_flags = 0;
>  	if (src->eof_flags & XFS_EOF_FLAGS_SYNC)
> -		dst->icw_flags |= XFS_ICWALK_FLAG_SYNC;
> +		dst->icw_flags |= XFS_ICWALK_FLAG_SYNC |
> +				  XFS_ICWALK_FLAG_KILLABLE;
>  	if (src->eof_flags & XFS_EOF_FLAGS_UID)
>  		dst->icw_flags |= XFS_ICWALK_FLAG_UID;
>  	if (src->eof_flags & XFS_EOF_FLAGS_GID)
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> 

