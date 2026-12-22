Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901392;
	b=DuKilcjhrr7nUPMiaJBTWPgzTwFQkYFj1ABqtn4bGI5U6fCcleU+GphW7Oy4eCI91eow
	 KhwKUH7pboFtH/IIP0DNX0oGyoNVw31vCCmrwPieNATIMTRtphjKC0Dg6humy+/HJvWtD
	 A37Z4lEiKnClbkx8cra/R0yrsmKw5hUY+jIyNTp9Hj4/emOBNM7Fw6RWTTNwnqyG4yZQg
	 dLdxmHJcWwAbCTtecP2gjedIexQF66s2dvtSgy2lBaoDifEfIqf6OJUt2pxKXwSFa/Z1O
	 QeO9az55yKDn3BnaLRX3c2DNot8O5V7k3B9ZaCkRW2mxeL+FgYtZjhEISybZirIPAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=49uHJOwSL6QvxrT37oaVrZZ+PbmE8OqU8WBx3BFpul0=;
	b=u5Jir9N6SwbsxwZo3GCE5L9Y9JBMkMwNIYX5McPl+mtlU0hh1GTbMIPLUsuWQ5BRJ2r2
	 MuKomjvIJn7XJ2FmC7VvynE7AbFDFsYz+W/0aQZqslhNmHFUFAPhX5iSmgKvjJjIC/fYw
	 yDK7K4W88s8QPB+8Eq5B521Uh1asaL1ze0HGkUT3+yZ2GqvnpWmJKh0quCQjU8REz0Ihm
	 ODRlB6Tvlg/Xyhz3q0djra4yu8gtGRZtWdkmLK4T02QjiDujZPa8o3eNLhEyHCderM7YP
	 GIgdJYDPPwcZ+I/vaLj/aJ/cER576wFUnsrlJuaI4HPqYQAGEqqvKA0gZbEh/BI13yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdMK5dQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2383A606A684;
	Tue, 22 Dec 2026 01:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdMK5dQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC871F000DA;
	Tue, 22 Dec 2026 01:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901391;
	bh=49uHJOwSL6QvxrT37oaVrZZ+PbmE8OqU8WBx3BFpul0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ihdMK5dQIwDs8GobkqYn6l+U3nKBJHXJFUc4F7hfAAtfzvW+KdWcXJmS/JfREI++y
	 lq3Dd9Nt13zZU7zmYcpfKJYNLB5BbVQSWd8iXyfxWIQzaHU8iwEJsx7MGuHfU57OAI
	 PVraNUXGEJafkGQDKNr7nq5ynePLDwqj43Zh6bNraoW6xUyQD0plpk637XXIcf7DPD
	 22oCs7wq4SxQ0JlT460kiLZNNe2p760He8EJpUYDNO7gNBXlKJysF0ECXQOCbro1j7
	 AmmobOJi5i4JkuTMDkobYGeY22DchWtPYTVUvLzbKIRq/g0cKJUJJmQpqg6kAwea8v
	 1Ulg5zOC2KvEA==
Message-ID: <sashiko-outbox-283590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 20/22] ntfs: zero delalloc clusters that a failure
 left partly filled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-20-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-20-6c1c5ef47a43@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 01:03:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: sticky NI_DelallocPartial forces sync zeroout on
  writeback
- [Medium] ntfs: NI_DelallocZeroing forces sync zeroout on unrelated
  writeback
--

commit 3d60f53d4de493b86a580182b82d8efabbc5fb0e
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero delalloc clusters that a failure left partly filled

This commit adds NI_DelallocPartial and NI_DelallocZeroing flags to force
writeback to zero newly allocated delalloc clusters on disk after a failure
or while edge clusters are being zeroed.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 473f17d086cf5..f1b21fdc905e5 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -682,6 +686,24 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
>  			iomap->length =3D rl_length - vcn_ofs;
>  		else
>  			iomap->length =3D length;
> +		if (lcn <=3D LCN_HOLE) {
> +			loff_t end =3D offset + length;
> +
> +			zero_first =3D vcn_ofs ||
> +				(vol->cluster_size > iomap->length &&
> +				 end < ni->initialized_size);
> +			zero_last =3D max_clu_count > 1 &&
> +				(iomap->length & vol->cluster_size_mask) &&
> +				end < ni->initialized_size;
> +			/*
> +			 * Zeroing dirties a cluster larger than a page folio
> +			 * by folio, and can fail in between.
> +			 */
> +			zeroing =3D (zero_first || zero_last) &&
> +				vol->cluster_size > PAGE_SIZE;
> +			if (zeroing)
> +				NInoSetDelallocZeroing(ni);
> +		}
>  		/* before writeback can see the new delalloc clusters */
>  		ntfs_set_uncopied(ni, offset, offset + iomap->length);
>  		up_write(&ni->runlist.lock);

[Severity: Medium]
Can setting an inode-wide NI_DelallocZeroing flag force concurrent writeback
to synchronously zero unrelated delalloc extents and stall the writer?

On volumes with cluster_size > PAGE_SIZE, any normal partial hole write sets
NI_DelallocZeroing while holding mapping->invalidate_lock and inode_lock,
then drops runlist.lock and mrec_lock before calling ntfs_zero_new_cluster(=
).

CPU0 (writer)                   CPU1 (writeback)
ntfs_write_iomap_begin_non_resident()
  filemap_invalidate_lock()
  ...
  NInoSetDelallocZeroing(ni)
  up_write(&ni->runlist.lock)
  mutex_unlock(&mrec_lock)
                                ntfs_write_da_iomap_begin_non_resident()
                                  mutex_lock(&mrec_lock)
                                  down_write(&ni->runlist.lock)
                                  zero_new =3D true
                                  ntfs_attr_map_cluster()
                                    blkdev_issue_zeroout()  <-- sync zeroout
  ntfs_zero_new_cluster()
    ...
      ntfs_read_iomap_begin_non_resident()
        down_write(&ni->runlist.lock)  <-- stalls holding invalidate_lock

Concurrent writeback of unrelated, already-dirty delalloc runs up to 16 MiB
then runs a synchronous blkdev_issue_zeroout() right before overwriting the=
m.
Meanwhile, ntfs_zero_new_cluster() waits on runlist.lock for that zeroout,
keeping NI_DelallocZeroing and invalidate_lock held across the I/O.

Would tracking the specific cluster range being zeroed avoid forcing zeroou=
ts
on unrelated writeback extents?

[ ... ]

> @@ -831,12 +853,24 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  					     &zero_new) - offset;
>  		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
>  						      vol->cluster_size - 1);
> +		/*
> +		 * After ntfs_uncopied_limit(): a write that leaves a cluster
> +		 * partial sets this before it clears the uncopied range.
> +		 */
> +		if (NInoDelallocZeroing(ni) || NInoDelallocPartial(ni))
> +			zero_new =3D true;
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
>  			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
>  					    NTFS_IOMAP_FLAGS_DIO) && !dio_append,
>  			zero_new);
> +	/*
> +	 * iomap leaves the folio clean, while the cluster stays delalloc: a
> +	 * later write to one block of it does not bring the others back.
> +	 */
> +	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
> +		NInoSetDelallocPartial(ni);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);
>  	if (err)

[Severity: Medium]
Can NI_DelallocPartial stay set indefinitely and force synchronous zeroouts
on every subsequent writeback allocation?

NInoClearDelallocPartial() is only called on new hole writes when
ni->i_dealloc_clusters is zero, and writeback never clears it.  After a
transient writeback error, continuous buffered writes overlapping writeback
keep i_dealloc_clusters non-zero so the flag never clears.

While set, every writeback allocation up to 16 MiB runs a synchronous
blkdev_issue_zeroout() in ntfs_attr_map_cluster() under mrec_lock and
runlist.lock right before writeback overwrites those blocks, doubling disk
writes and stalling concurrent readers and writers.

Also, unlike ntfs_uncopied_limit(), this path does not check
vol->cluster_size > i_blocksize(inode), so volumes where a cluster is a
single block pay this zeroout penalty too.  Could writeback clear the flag
when i_dealloc_clusters reaches zero, and skip it for single-block clusters?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D20
