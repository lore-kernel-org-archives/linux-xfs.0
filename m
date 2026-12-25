Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212572;
	b=2EHKb1Jur4rra00vWOJRasH36Q4kf1VpL3KUrFmO554T7CZetBzFKWYmDa8Cw/IvSLM1
	 YVbYQllvXgoYCWpoQ9mDfC6UvMog2JIgsGJbP1uvfGpYsQK1h7tXkmMCuUuq4s/lLpNWl
	 KW3paeT/iAPN7kOUj88StdjHRHn59JguvV0qVOwu7bFprptsfnFJLQFc4HBOGSADpCaw8
	 hox6Vz3dEHEWbQrgPQxAP9LbMEpOTiYyFuxVIotQioH0kMkMxsrDq3LBojcwA8RdN6kzb
	 t1hTj8HOrVgZkmngzVBfPSnVL9H56jOZVBrXUgzyzwX4dPcciAFBQMxDPaFhf+ufeHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AZQLUi5IN1dUFwCcn7GuLjecb6vc10JMRW9t6RZcpic=;
	b=GxxLZqg8e/e7r79VvB5Xthy4dxFqcYpaMlt2mBrELUmJMITUiayofW5x5Mj/kktlGUTn
	 MQCnREI/+hQR6VtnDLExPUqHv/HyR44BBJZygfXbFSHD/tYKjab+MiPNlZvCRMWEGzUMJ
	 AMaFmqghVg41Jm5RV/kvOxKCRrJBiizdcevm+TD/Px7ZwnC8wd6QEjPxzPDg7FZZgMY3s
	 ARRYVQNdxeSE8pTMuWoiv9azNb1AWhwD0w8zht/IteEmN6IIiCptIBvMCuWBnTZrSGusX
	 +XUxpwj0Wwium+m1fTZDq6Jqvd+2uCw/BIiyfKWl56lQvgLlw6HvsHJOXC+rLoeh+XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8E1ecfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45631606A31A;
	Fri, 25 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8E1ecfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897721F000D9;
	Fri, 25 Dec 2026 15:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212571;
	bh=AZQLUi5IN1dUFwCcn7GuLjecb6vc10JMRW9t6RZcpic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l8E1ecfAPZQd4/wftpg2IrxlKhCdXYV0xjiYP6cCw3fe4nduA94IppmpBZudYIR0c
	 zbooxCnxkdgt5xS88y8ihXc2zdY//Ulclmn6HdtPBFUu+fd9cuJ6M5x9XttLWd2ewL
	 DySeCyxFYWhLMy/PXUi+apnroaFcvZ8Uar272zNgkfbXugmXWsC5plkeQdxj8PTayX
	 3fu8StGV4UftZ3VVB22vjnbxyZ6BMbaLZgrNlcmSq2yXg0kqPzCUiPVd2PrT5sXe75
	 vgtTI4IJompbOAmrPKzStPXKGch/qtFq9p9l9GpKMYqxbNrUu/lSLG2J005tNDmNLR
	 C+jNwHeptmskA==
Date: Fri, 25 Dec 2026 16:29:27 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] xfs: prevent realtime flag changes while zoned writes
 are in flight
Message-ID: <ay6L1zmhtbFMbH_y@cronus.toxiclabs.cc>
References: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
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
In-Reply-To: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>

On Thu, Dec 24, 2026 at 11:00:06AM +0800, Ruofan Zhu wrote:
> xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
> the realtime flag can be changed.  Zoned writes drop their delalloc
> extents on submission and zoned direct writes only record the real
> extent on completion, so xfs_inode_has_filedata() can be false and
> userspace can clear FS_XFLAG_REALTIME while a zoned write is still in
> flight.  The zoned ioend then completes through
> xfs_end_ioend_write_zoned() on an inode that is no longer realtime, or
> takes the non-zoned completion path and loses the write and the open
> zone reference.

If you are going to spam the list with dozen versions of the same patch
please save the maintainers some work and add a changelog to each patch.
I don't want to go through 5 different versions of the same patch just
to understand why you did send all 5 of them in a short period of time.

> 
> Do not wait for writeback or direct I/O while holding the inode lock
> and MMAPLOCK: doing so can deadlock with zoned GC, which needs those
> locks to free zones, or with direct I/O completion invalidating
> dirty page cache.  Instead, in xfs_ioctl_setattr_xflags() reject the
> realtime flag change under XFS_ILOCK_EXCL while the mapping still has
> pages under writeback or the inode still has direct I/O in flight.
> New writes and page faults cannot start while the VFS inode lock and
> MMAPLOCK are held.  Once the I/O finishes, the real extent is recorded
> or will make the existing filedata check reject the change.
> 
> Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
> Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  fs/xfs/xfs_ioctl.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36d..59427e0 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -562,6 +562,18 @@ xfs_ioctl_setattr_xflags(
>  		if (xfs_inode_has_filedata(ip))
>  			return -EINVAL;
>  
> +		/*
> +		 * Zoned direct I/O submits writes before recording the real
> +		 * extent, and zoned buffered writeback drops the delalloc
> +		 * extent before submitting the bio.  Refuse the realtime flag
> +		 * change while either kind of zoned write is still in flight.
> +		 */
> +		if (xfs_is_zoned_inode(ip) &&
> +		    (!inode_dio_finished(VFS_I(ip)) ||
> +		     mapping_tagged(VFS_I(ip)->i_mapping,
> +				    PAGECACHE_TAG_WRITEBACK)))
> +			return -EINVAL;
> +
>  		/*
>  		 * If S_DAX is enabled on this file, we can only switch the
>  		 * device if both support fsdax, and the zoned code does not.
> -- 
> 2.50.1 (Apple Git-155)
> 
