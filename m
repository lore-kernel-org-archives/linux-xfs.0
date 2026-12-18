Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619123;
	b=D6tZ4mb0DsWBb0h7hQ1FOQu7DrAJqjlwuoKGnxSjRlqx5wWy6OTJ7boIuFXeBOaiXvPq
	 wO62TQeqYSkBohHnU6sGIWG3aJq4bFNLb0XmYoa94aNcvTmpm2RQsz3/NzoAsJYV6XnOZ
	 4RO5WZxPEnCjLWMdaM5d5qCmoiNbu5m0AV0j7vD4gk+tv/pgjv3UnGHsEfF7w4FmXEKPj
	 TXxaTZh1ZLDgGy7oUF3rAve2Myqw6CfRbclYznA04Y5FYEEBjSTJNgrnhb2+vyLt0AHi8
	 SooeByQt0IeSZ4Ic0QBGh7Ccav5vBjdH/i/+vZLpg74V96HCU5k5ZmgLyhln4arm3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xQ76l4vX36rie0iFigYiVGsk6rbGXL/wJiWCEJCRV5M=;
	b=suG4QCfb73Uyyv/ym1ND9POiJ0nlqyEXAf0Jt6dRKAn4KUKTkt4mjoQ83uyKmYFb7TQU
	 IaoEmDawQ4YX+Ri2o2c5adep8VuwpuOCxkoHbaQyBbn7xwhsfaQSqdDh6SVrGkAy1tiP1
	 xPEwiVNliexFhChwzZuZwlCxsDiaEwjaWg5CNg83p98V0xB++HQp599gqmORQAEcV/JiW
	 EJtE6E6IbfutdyoaT6VeeuT8nIYDJ5qy5jCXSJM36Z9zI7/q7vHd4JZGqrt9ov/lEJtUn
	 x7jJ3QPbESohCcFY45aqWhPujb4AoKMOyjztLal2aiWDG0K+em1SZ6R8sEqtZ5u2WYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRPZBp9E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21705606A6A5;
	Fri, 18 Dec 2026 18:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRPZBp9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A300D1F000D9;
	Fri, 18 Dec 2026 18:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619122;
	bh=xQ76l4vX36rie0iFigYiVGsk6rbGXL/wJiWCEJCRV5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XRPZBp9E2HiK0BEiATNN1GHnOJYeniAo2vCpOIPr3K2hwE6hLMjNGDHnvTzYVYPzX
	 PE1hbMBHLbbc0gNz39XiddbcTqJ3Srz9oAx8S6a/MYiN5bGoUrspoOk6nipxXRGQSd
	 zW873wFjYzgXY9EILgFC87FdglbNeLIeqqH92q5gNek82WTb4thvaGRq9KX1lesIIr
	 V6I7sxCdYLEFBCdCAGJBYWG6sPgrvrvAaItVTHGIb6uakBwWC3cnqdRyjx/zZnEWOs
	 QH+G7sI5i54nlrj9ZGMzSjGmpTHnMIkrRSwGeYqg/Igh6dhwme87K+68a/wqwOW11H
	 Nh41rEi+22S5w==
Message-ID: <sashiko-outbox-278407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nfsd: grant timestamp delegations only where writes
 honor FMODE_NOCMTIME
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>, "Amir
 Goldstein" <amir73il@gmail.com>, NeilBrown <neil@brown.name>, "Olga
 Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom
 Talpey" <tom@talpey.com>, "Trond Myklebust" <trondmy@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andreas Dilger" <adilger.kernel@dilger.ca>, "Baokun
 Li" <libaokun@linux.alibaba.com>, "Jan Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261217-delegts-gate-v1-1-3de69649d638@kernel.org>
References: <20261217-delegts-gate-v1-1-3de69649d638@kernel.org>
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
Date: Fri, 18 Dec 2026 18:38:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: ext4_truncate_failed_write() bypasses FMODE_NOCMTIME on
  extending writes
- [Medium] tmpfs: EXPORT_OP_HONOR_NOCMTIME bypassed by shmem_fallocate()
  hole punch
- [Medium] xfs: EXPORT_OP_HONOR_NOCMTIME bypassed by pNFS layout
  map/commit updates
--

commit 7ea145a185cc27b5f8034aa914b85e791982add4
Author: Jeff Layton <jlayton@kernel.org>

nfsd: grant timestamp delegations only where writes honor FMODE_NOCMTIME

This commit adds EXPORT_OP_HONOR_NOCMTIME so NFSD only grants timestamp
delegations on filesystems whose writes respect FMODE_NOCMTIME, and enables
the flag for ext4, xfs, and tmpfs.

[ ... ]

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..4a5ef30d0a10f 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -1774,6 +1774,7 @@ static const struct export_operations ext4_export_o=
ps =3D {
>  	.fh_to_parent =3D ext4_fh_to_parent,
>  	.get_parent =3D ext4_get_parent,
>  	.commit_metadata =3D ext4_nfs_commit_metadata,
> +	.flags =3D EXPORT_OP_HONOR_NOCMTIME,
>  };
> =20
>  enum {

[Severity: Medium]
Can ext4_truncate_failed_write() still stamp server timestamps during an
extending write under FMODE_NOCMTIME?

In ext4_da_write_begin() and ext4_write_begin(), a transient -ENOSPC or
-EAGAIN calls ext4_truncate_failed_write() before retrying, so even a write
that succeeds can hit this path.

ext4_truncate_failed_write() calls ext4_truncate(), which unconditionally
stamps server mtime and ctime without checking FMODE_NOCMTIME or changing
i_size.  Local observers would see timestamps jump forward and roll back wh=
en
the delegation is returned.

[ ... ]

> diff --git a/fs/xfs/xfs_export.c b/fs/xfs/xfs_export.c
> index 9dd6dd8c27c88..127729bb1c21d 100644
> --- a/fs/xfs/xfs_export.c
> +++ b/fs/xfs/xfs_export.c
> @@ -243,6 +243,7 @@ const struct export_operations xfs_export_operations =
=3D {
>  	.fh_to_parent		=3D xfs_fs_fh_to_parent,
>  	.get_parent		=3D xfs_fs_get_parent,
>  	.commit_metadata	=3D xfs_fs_nfs_commit_metadata,
> +	.flags			=3D EXPORT_OP_HONOR_NOCMTIME,
>  #ifdef CONFIG_EXPORTFS_BLOCK_OPS
>  	.block_ops		=3D &xfs_export_block_ops,
>  #endif

[Severity: Medium]
Do pNFS block and SCSI layout operations on XFS bypass FMODE_NOCMTIME?

NFSD allows a client holding a timestamp delegation to write through an
IOMODE_RW pNFS layout, and nfsd4_layoutcommit() marks the delegation written
via nfsd4_file_mark_deleg_written().  Neither xfs_fs_map_blocks() nor
xfs_fs_commit_blocks() receives a struct file or checks FMODE_NOCMTIME.

During LAYOUTGET, xfs_fs_map_blocks() -> xfs_fs_map_update_inode() stamps
mtime and ctime via xfs_trans_ichgtime() when allocating blocks for a hole.
During LAYOUTCOMMIT, xfs_fs_commit_blocks() unconditionally stamps atime,
mtime, and ctime even when update_isize is false.

Server timestamps will therefore advance during pNFS writes and roll back
when the delegation is returned.

[ ... ]

> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843c..021f200b674f1 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -4718,6 +4718,7 @@ static const struct export_operations shmem_export_=
ops =3D {
>  	.get_parent     =3D shmem_get_parent,
>  	.encode_fh      =3D shmem_encode_fh,
>  	.fh_to_dentry	=3D shmem_fh_to_dentry,
> +	.flags		=3D EXPORT_OP_HONOR_NOCMTIME,
>  };
> =20
>  enum shmem_param {

[Severity: Medium]
Does shmem_fallocate() bypass FMODE_NOCMTIME when punching holes?

When an NFSv4.2 client holding a timestamp delegation sends DEALLOCATE,
nfsd4_deallocate() invokes shmem_fallocate() with FALLOC_FL_PUNCH_HOLE |
FALLOC_FL_KEEP_SIZE through the delegation's FMODE_NOCMTIME file without
breaking the delegation.

shmem_fallocate() calls shmem_truncate_range() before jumping to
file_modified(file), and shmem_truncate_range() unconditionally stamps mtime
and ctime and bumps i_version without changing i_size.  This moves the file=
's
timestamps to the server's clock until the delegation is returned.

Calling shmem_undo_range() directly in shmem_fallocate() and letting the
existing file_modified(file) handle the timestamps would honor
FMODE_NOCMTIME.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-delegts-ga=
te-v1-1-3de69649d638@kernel.org?part=3D1
