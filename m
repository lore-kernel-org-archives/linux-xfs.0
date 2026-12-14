Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232114;
	b=jMqhMnuHezBq5axQSC7uoW8hcRn+jltDYbaE0zFPcbdIYB5MTzIpYJzJQxq6a1Wl1qTZ
	 CL2zOg5SKKmdiUDxFB/9yNxh1VIuYYaiGb7Ylla8nfHuFPr8Su0y1vIv3B3K0x7GCNogE
	 +3VtW1v8hlBzVyPk6kajPQ9i1eQ9uIsjiPlM3k/lpRQDd2i8JdGn6gXTsmeXIdq9gfctl
	 wQUTVmSSwNVYsLTkGctIao0rmHfHKyi8+x6cjdNsVBbG4bN4UyxSvvuNKFV1FOGAaV/6Q
	 ZALQsvRMrLOKUGdwPD6HQHu/stIAZZ/oqFpuF6NX6/CpLXWUJiErdRuic/zlXekSAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232114;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=C3qokyjmRc5BOzPndeg7qdW8rsLmU7Nw8hGYE3B8xdQ=;
	b=Kwkz4w12BMdyPfhkML7eWQUP2UxOi5w9gSAXLk3RlLW6WzOegTTi/17eM1pYnTFK3t4z
	 axA7H1kjOx8xxdC6bx5mNvlRHkJBxvuNdwkjGc65GIWWUd9xaCB/C8OTvu1Virec01/B5
	 ZFeJ66lHKhY8QO8qORjg6fweFrJCZcgpJV+q9sy2NdOTd/TbqXejZk2YHZjH2ofA7LrhS
	 br4O9ad46o0BYECpniE+cE16UPb+IS49JLz5OKjuBgB1vbVpG1aQA0He3tIlqxSH9Ery0
	 AXjRvd11xbJKSJag207xDP9LLaEqzSxwyJthX+NRmrc79au8f6ZIwteiwP0gmjnvR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7397E606A31D;
	Mon, 14 Dec 2026 07:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7397E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DD0FB68BEB; Mon, 14 Dec 2026 08:08:29 +0100 (CET)
Date: Mon, 14 Dec 2026 08:08:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: flush device caches in syncfs to avoid data loss
Message-ID: <20261214070829.GA8167@lst.de>
References: <20261211-b4-xfs-syncfs-flush-v1-1-39928fd6a012@bacik.io>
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
In-Reply-To: <20261211-b4-xfs-syncfs-flush-v1-1-39928fd6a012@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 11:21:17AM -0500, Josef Bacik wrote:
> xfs_fs_sync_fs() only forces the log, which flushes nothing if there's
> nothing to write to it.  That's the case for an in-place overwrite whose
> timestamp update has already been committed, by an fsync() of another file
> for example.  syncfs() then writes the data, but leaves it in the disk
> cache, so a power failure can lose it.
> 
> Fix by flushing the data and RT devices after the log force.  Always do
> that, because xfs_log_force() doesn't say if it has flushed them, but not
> on a frozen file system.  The freeze has already done it, and if
> device-mapper has suspended the device, sync() would block.

Ouch.  Pretty rare case, but a really nasty bug.

> +/* Flush the write caches of the devices that can hold file data. */
> +static int
> +xfs_flush_data_devices(
> +	struct xfs_mount	*mp)
> +{
> +	int			error;
> +
> +	error = blkdev_issue_flush(mp->m_ddev_targp->bt_bdev);
> +	if (error)
> +		return error;
> +	if (mp->m_rtdev_targp && mp->m_rtdev_targp != mp->m_ddev_targp)
> +		return blkdev_issue_flush(mp->m_rtdev_targp->bt_bdev);
> +	return 0;
> +}

This could do a parallel flush like xlog_flush_async (probably by
moving and reusing that code).  If you're not up to that, we could
do that later, though.

>  STATIC int
>  xfs_fs_sync_fs(
>  	struct super_block	*sb,
> @@ -875,6 +890,19 @@ xfs_fs_sync_fs(
>  	if (error)
>  		return error;
>  
> +	/*
> +	 * The log force only flushes the device caches if it has something to
> +	 * write, and writing back an in-place overwrite doesn't dirty the log.
> +	 *
> +	 * Skip this once the filesystem is frozen.  The freeze has flushed
> +	 * everything, and the devices may have been suspended since.
> +	 */
> +	if (sb->s_writers.frozen != SB_FREEZE_COMPLETE) {
> +		error = xfs_flush_data_devices(mp);
> +		if (error)
> +			return error;
> +	}

The call to xfs_log_force above usually flushes the caches if it pushes
anything out, and we really should avoid flushing it again for that
(common) case.  This basically requires adding the same log_flushed
output argument to xfs_log_force that xfs_log_force_lsn already has.

Something like this untested patch would add the infrastructure for
that.  We might be enable to also eliminate it for some of the wait
cases, but without spending a lot of quality time with the code
I'm not sure about that..

diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
index 74b324f915a1..9b96f09e8cba 100644
--- a/fs/xfs/xfs_log.c
+++ b/fs/xfs/xfs_log.c
@@ -2881,9 +2881,10 @@ xlog_force_and_check_iclog(
  *		not in the active nor dirty state.
  */
 int
-xfs_log_force(
+_xfs_log_force(
 	struct xfs_mount	*mp,
-	uint			flags)
+	uint			flags,
+	bool			*log_flushed)
 {
 	struct xlog		*log = mp->m_log;
 	struct xlog_in_core	*iclog;
@@ -2919,7 +2920,8 @@ xfs_log_force(
 
 			if (xlog_force_and_check_iclog(log, iclog, &completed))
 				goto out_error;
-
+			if (*log_flushed)
+				*log_flushed = true;
 			if (completed)
 				goto out_unlock;
 		} else {
diff --git a/fs/xfs/xfs_log.h b/fs/xfs/xfs_log.h
index f715695e8fcb..a39a85bab122 100644
--- a/fs/xfs/xfs_log.h
+++ b/fs/xfs/xfs_log.h
@@ -96,7 +96,11 @@ struct xfs_item_ops;
 struct xfs_trans;
 struct xlog;
 
-int	  xfs_log_force(struct xfs_mount *mp, uint flags);
+int	  _xfs_log_force(struct xfs_mount *mp, uint flags, bool *log_flushed);
+static inline int xfs_log_force(struct xfs_mount *mp, uint flags)
+{
+	return _xfs_log_force(mp, flags, NULL);
+}
 int	  xfs_log_force_seq(struct xfs_mount *mp, xfs_csn_t seq, uint flags,
 		int *log_forced);
 int	  xfs_log_mount(struct xfs_mount	*mp,
