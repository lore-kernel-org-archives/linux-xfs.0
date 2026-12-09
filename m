Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784856;
	b=neWsnQKRqsQO8bDgOp3MQ4fkrNUazXrgRPvc9NLBDEBCk7tlwSr9arxF/PbwOdyj//YP
	 uAGQStAWoG3QSW5+6uus1DLEDhePnEscNYHYDlGNjIYq2eLwjGjPlw7Eyc4pzRIA3/A5o
	 7NQjZwpkxnjotIs4lLx158IfwkkZm1mu2Q3VhN8QaRdA+JP4Q3bVgOJh0daomQvoDIJqv
	 EOt1rfa5HZVBxReRMgbQjl51SphomL+5tW668a43+Wgnt1H7J2qKT2g0rgKJ/tN1/FMKW
	 qiMFrIQnSSLVaa5fpqXsGP11vLLqA+Zwkpa0eLp663dLmuKjGMRR+ev06UZeQZrK3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784856;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=oKDu6Vo4YAtr2Wwv7YVpuvGWuq2k7I4BljlaoccEd/0=;
	b=3Tgyk+8Iv6pkkv53IpK9X3rvSDR3Q+JwBj6e2OLob1QPhv+LdtjI+kYcfr+ZjLGZ0oVO
	 Spl+3YPpgkhaJyoDTTTxJWIbIXBsNT4dtk8tnhS6KqEo0fOW68LwHTvbdchCrTXLgvh/9
	 wO4T88vdseTrn5kvLoertwJ6DHIFUoZON4ppAsEHiB1qgCQYOC/hys4TYyTe5gJken1ts
	 Wwqr4iKE4S3IRWg5FYTmuoJNAfnSgLFubqv7NyHxHw3eAzoW4jGSV1RQtsw5J0N5LCjBu
	 qPRBV5xpLy5ATRMQmZw/I7mb3RZFoTxbSkFPtk+V6duw3r2NrORHhy3b3ycUmCEg5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lsSBihfJ;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0B3606A320;
	Wed,  9 Dec 2026 02:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lsSBihfJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=oKDu6Vo4YAtr2Wwv7YVpuvGWuq2k7I4BljlaoccEd/0=;
	b=lsSBihfJKds3TRhUTqV4DRyIVIyqew/l/nMPFIJkldxQ+K1Ahxxmz9+opFkEwU
	gGdCaHnliw/xsE1mg0ciJ0A7IKZMoFY7JZX7GwxwdnG8K+3dMsRBSqnt36quhjbR
	GyadQ2xshm8Gp3MU5Ba0svf/3S0vfjDrio41USkmV2s78=
Received: from [IPV6:2409:8900:1a97:b353:811f:ee8:12a9:71f0] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3362awhhrLR0YKw--.61794S2;
	Wed, 09 Dec 2026 10:53:17 +0800 (CST)
Message-ID: <d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com>
Date: Wed, 9 Dec 2026 10:53:14 +0800
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 04/17] ntfs: do not consume delalloc reservations when
 filling holes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-4-10746df5a0fa@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-4-10746df5a0fa@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3362awhhrLR0YKw--.61794S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWDJFWxWryUWw17ZF1fZwb_yoW5ZF4DpF
	ZIkw1fXws8GrnrJwsIgw1xZFyrua1rKrWUWw18Xw1rZFZxX3WSgryDKr9Yvr4IkrWrJa1U
	Xryj9347uas8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5nYwUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6h24g2sYwp2FKwAA3O



在 2026/12/9 03:02, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_attr_map_cluster() always calls ntfs_cluster_alloc() with
> is_dealloc set, which makes the allocator skip the dirty_clusters check
> and subtract the allocated clusters from vol->dirty_clusters. That
> is right for writeback converting an LCN_DELALLOC run, whose clusters
> were reserved by the buffered write, but ntfs_attr_map_cluster() also
> fills plain holes for fallocate(), direct I/O and page_mkwrite(), which
> never reserved anything. Those allocations release reservations that
> belong to dirty data of other files, and can use clusters that
> are promised to that data, so writeback of the delayed data can later
> run out of space although every earlier check succeeded.
> 
> Reproducer: write 1 MiB to file A without syncing (statfs() free space
> drops by 256 clusters), then fallocate() 1 MiB on file B: free space
> does not drop at all.
> 
> Only treat the allocation as consuming a reservation when the run being
> filled is a delalloc run. Filling a hole now fails with ENOSPC when
> the remaining free clusters are all reserved for delayed data,
> so a write fault into a hole of an mmap()ed file gets SIGBUS in that
> case, as on other filesystems with delayed allocation.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
>   fs/ntfs/attrib.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 3f19fd2ec76..31ee8114588 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5557,8 +5557,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
>   		}
>   	}
>   
> +	/*
> +	 * Only a delayed-allocation run holds a reservation in
> +	 * vol->dirty_clusters for the allocator to consume.  Holes filled by
> +	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
> +	 * the reservations of other writers alone.
> +	 */
>   	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
> -			false, true, true);
> +			false, true, lcn == LCN_DELALLOC);

Hi Ernest,
    There is still a race on the reservation side that might be worth
addressing in a follow-up.
    ntfs_write_simple_iomap_begin_non_resident() checks the available
space with ntfs_available_clusters_count(), then adds the reservation
with ntfs_hold_dirty_clusters() later. Two writers to different inodes
can both pass the check before either updates dirty_clusters, so they
can reserve more space than is available.

    Could we combine the check and reservation under lcnbmp_lock, with
  the reservation released if runlist allocation or merging fails?
    Also, ntfs_cluster_alloc() reads free_clusters before taking that
lock.That read would need to move under the lock as well. We should keep
the query-only helper for callers that already hold lcnbmp_lock,though,
  to avoid taking the lock recursively.

Thanks,
Baolin.

>   	if (IS_ERR(rlc)) {
>   		err = PTR_ERR(rlc);
>   		goto out;
> 

