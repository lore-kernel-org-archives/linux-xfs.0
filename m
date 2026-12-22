Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900136;
	b=nmRnO7TmClVubvquhgtb1D2id2OKLK9lrLMRILBveTWXlK3K331c//3V8E6IjjMjPvR6
	 JgO8p96FwleZb6Xtmf8SlJNToBXitgN3dzfGbZxbLSBN4aaBuRZ9NeuoxNkVZZ4hI6FZR
	 dD2acMTAjA0rTyOy+xeJmdKFzQkiT7q/ZJvBNAAd1rYihkk8BIMx6mwnBE3b4kIK+1tHL
	 vt4g6TameP3RJ2jUDQxsrfmu1fi82CBqKt9+xR/7W2C0WuAm1mV1nM4uO69awW39AUteT
	 49VixDAs7kLoGKfSsJ834yOgQ5XqU1QjcWyBAiA8btN9zxNC/W2fNcatV0Y9HDyNxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Agtnfa4o+sernZ969I7kI84U6DeC+ebyMVy1XIA+3c=;
	b=Un1ChdW2ogys9oHMNjr3Emw6LsynVQPwjl3OGSmCJItobej4LzUAvL4k5Wv+1MxA/oIP
	 ien3mAKA1W6g8xCAdwo/vjojxRU2q3DehtJksucYwyUCcvUXqWLPy4/RZuLt4hcaJyURJ
	 +X8NE2/HBanolqyBx61Q0JpTXBC3uMKr14YVMf9Iygmj58OsvKHhPUZV9iOghWCvZFMWV
	 S44SRRdQDM0a5x38/hlQcDj2HJw1z1jZrwS1kRijAHN7mSC1lFTqW011vnexZlIZwKIPx
	 0aXWnXYQgnZ/AlcV/K0/bnlfOTaDtBztIAee6vHZQFcxt7EHt00ReHXi4E3tP5WHEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPvHuKV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A308D606A31A;
	Tue, 22 Dec 2026 00:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPvHuKV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 537731F000D9;
	Tue, 22 Dec 2026 00:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900136;
	bh=9Agtnfa4o+sernZ969I7kI84U6DeC+ebyMVy1XIA+3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aPvHuKV6GVyoAQHT2KgfGz2twCGA5SvZBUkV+iMNlhLIygY0O6SFmm1vtnDFYpiN+
	 3xIqNU6J67NGHF4jfo/TzuKrIhpateooXmiqYwTCnnby0K4w3ZiMjSswXr28ruc+TX
	 iDAYmNTU338J+mN2i3jfe43owEIcH/5Cm3r3CLSF4/zvqU3zkDqTZyrHpYBwGdmtdH
	 Zct43a6dlFF64cwOsSCRhAoEXlI7PYFtIebr1X15URFFGv0dnS7N+02dPP9039NkOV
	 doemwTnshE3S4nSltx++YHcS+10vcd8euDCm1DTZi7Vwxk/VcxH+lhXC7dKUgEqxzo
	 fsKgAkYDDsg/g==
Message-ID: <sashiko-outbox-283560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 13/22] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-13-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-13-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:42:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock during zeroout
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite() faults
--

commit bcc118e6154efb6eaae4425c91588eb5f0fb2f51
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This patch adds a zero_new parameter to ntfs_attr_map_cluster() and zeroes
newly allocated clusters with ntfs_dio_zero_range() before merging them
into the runlist when a page_mkwrite() fault does not cover whole clusters.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 33ee49eb10714..73f0790beb4ba 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5746,6 +5746,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
64 vcn_start, s64 *lcn_start,
>  	WARN_ON(rlc->vcn !=3D vcn);
>  	lcn =3D rlc->lcn;
>  	clu_count =3D rlc->length;
> +	/*
> +	 * Zero the clusters before the runlist shows them: from then on
> +	 * readers map them, and they must not see what the clusters held
> +	 * before.
> +	 */
> +	if (zero_new) {
> +		err =3D ntfs_dio_zero_range(VFS_I(ni),
> +					  ntfs_cluster_to_bytes(vol, lcn),
> +					  ntfs_cluster_to_bytes(vol, clu_count));

[Severity: Medium]
Can ntfs_dio_zero_range() stall concurrent operations on the same inode
while mrec_lock and ni->runlist.lock are held?

ntfs_dio_zero_range() issues a synchronous blkdev_issue_zeroout() while
mrec_ni->mrec_lock and write-locked ni->runlist.lock are held.  Concurrent
readers in ntfs_read_iomap_begin_non_resident(), writes, and MFT writeback
on the same inode now block until zeroing completes.

Previously both locks were dropped before zeroing.  Since rlc is already
allocated in the volume bitmap and not yet merged into ni->runlist, could
the locks be released around the zeroout?

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 693c275f6d3d4..95806b76316e0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -649,10 +649,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
> =20
>  	update_mp =3D ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLA=
GS_MKWRITE) ||
>  			NInoAttr(ni) || ni->mft_no < FILE_first_user;
> +	/*
> +	 * A write fault into a hole dirties only the faulting folio: the rest
> +	 * of a cluster that the folio does not cover has to be zeroed on disk
> +	 * before other readers can map the cluster.
> +	 */
> +	zero_new =3D ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		   (offset | length) & vol->cluster_size_mask;

[Severity: Medium]
Does checking (offset | length) & vol->cluster_size_mask trigger
unnecessary synchronous zeroout on unaligned-EOF write faults?

In iomap_page_mkwrite(), folio_mkwrite_check_truncate() clamps length to
offset_in_folio(folio, i_size) on an EOF folio.  When i_size is not
cluster-aligned, zero_new becomes true even when vol->cluster_size <=3D
PAGE_SIZE and the locked faulting folio already covers the allocation.

Previously, NTFS_IOMAP_FLAGS_MKWRITE skipped disk zeroing when vcn_ofs =3D=
=3D 0
and offset + length >=3D ni->initialized_size, since bytes beyond
ni->initialized_size are mapped as IOMAP_UNWRITTEN.  Now every unaligned
EOF hole fault issues a synchronous zeroout before writeback writes again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D13
