Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054177;
	b=JRdIt+Ri1UlZ5/j+B/Fdo3qKBKYWYMP2FK5fGnWy5vP7WbNCiqC6aOQzb5AViD8prDp3
	 wmHomvDh4j0cEx2xFsFjM8tKZ/baPYfQxXhGh1kJ1yd58NS8iCxbiAUmV4ahN2TtTv7Cx
	 VdlF6Skf6RsvJODKibMCnyHVDk3lFaO9agfFV4tePiPbbVWOWROyhxFS9aFKuP+nGAjpK
	 s7VJUlwQR/zRgDF1OKmFOUv98hRhtkQgDAxLBxtfpq1g9rxiI7cedtvSTMs9VZQvkTf75
	 oTFuZl2aUENfPiKBJ9Qt3izM96ycgb+DX4GWlOhNzj5gDL1rmtWO0N6/4VUfRtis/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4QhJ+X0l9qqRZugDjpR26puMfVLit0atqdyTMtW3Arc=;
	b=Yh2M5oT+qyluaBEDG1tu05HBZKciZUbTpVzboGiHJpjgiK+txgXqpz6LN3526VzzOKt9
	 VC5A7qTw8nFSFyD2NV6t2EtI6ZZBH9H+Cgn9ApwMhuEpv/tILyNBB2lIiqCUpeX1Nf116
	 Q3c2dh5JyaDgt+UuNV4lp5snoOlzrrgsGsvDeitOy9Ec7qMlRpy0Dv6zURpdFmsZVcYHF
	 rm35x9gSN3Vp9tOYf6MOUSoTnTBeFfbbg8D3Fu7WhnKz+8JPOlAizYWOEZYcixmHHY1dJ
	 o6+vlAaKBk+DdQjO4bG+WdqGfGrvImLXGhP+34v0VT1y8ZsQQaVeLICzTYxMWUQ8OnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AiOOus/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECFB606A31A;
	Sat, 12 Dec 2026 05:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiOOus/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E84F1F01562;
	Sat, 12 Dec 2026 05:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797054176;
	bh=4QhJ+X0l9qqRZugDjpR26puMfVLit0atqdyTMtW3Arc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AiOOus/d941lYz+2OKglVZ6QqWv9HIyx0v6xPiBId7rX8ep5BehBNjQULm5PWe6I/
	 7itrs60Tx0ZN/au4/FM7JAyxepWkFnTafzi5+2J4meH/t05EyHmz2JBL/MPMBkATAZ
	 6gnyXZwgLQdqADgYs/TDLMYU5kbO3DASLgmF7NN6IWEwAQfaKbKxNgxv/dJJY86bOy
	 Y4d++bfrVFpG8xyH9Bv9vXVQ20ae9fp/77ujNxBpvcmKFJlMWH+MxJGKP2auvlZAPL
	 hROvDgRStlfkLmibPUxGkFGELPhmynppqb606tqMatN65LZc/Klxc+0LaSvqsuouma
	 t1LRM0j6Y57xQ==
Date: Fri, 11 Dec 2026 21:42:55 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: fsverity@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle tree
Message-ID: <20261212054255.GA15794@sol>
References: <20261209231745.53819-1-ebiggers@kernel.org>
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
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>

On Wed, Dec 09, 2026 at 03:17:45PM -0800, Eric Biggers wrote:
> FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
> relying on deny_write_access() to keep the file from changing.
> 
> However, that doesn't exclude operations that take i_rwsem without
> needing a writable fd.  Some of these are available to the file owner
> (or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
> file) and interfere with enabling verity:
> 
> - On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
>   indirect block mapping.  Yet, enabling verity still completes.  The
>   next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
>   remount the filesystem read-only or panic.
> 
> - On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
>   that has no blocks allocated yet.  That flips its compression or
>   pinning state while the Merkle tree is being written.
> 
> Also, ext4 and f2fs write the Merkle tree using buffered writes to the
> pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
> EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.
> 
> Fix this by holding i_rwsem from ->begin_enable_verity() through
> ->end_enable_verity().
> 
> Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
> btrfs, read the file data using filemap_read() instead of
> __kernel_read().  Note: a side effect is that these internal reads no
> longer generate fsnotify access events or count towards I/O stats.
> 
> This reverses the original decision not to hold i_rwsem during the
> build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
> wait -- possibly long enough to trigger hung task warnings on very large
> files.  That risk is accepted: correctness requires the lock, and
> enabling verity is rare and normally done on files not otherwise in use.
> 
> A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
> EBUSY, but rather waits on the lock (killably) then fails with EEXIST
> (or continues on, if the first call failed).  This breaks xfstest
> generic/572, which tests the EBUSY case and will need to be updated; it
> isn't known to break any real users.  The now-unreachable EBUSY checks
> in the filesystems will be removed by later commits.
> 
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This applies to v7.4-rc6.  It is targeting fsverity#for-current

Applied to https://git.kernel.org/pub/scm/fs/fsverity/linux.git/log/?h=for-current

- Eric
