Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892509;
	b=DS131YIRtJjQeColM+agHM43m3Ti6sSmpYgGNVc1+ZKYgAsjDesKHLgylJ7ZNng9XHYt
	 9z/CuQkNSzrXZ/Q4BwVCSL+iBfOlJtXUIKjxIq2JNUG/YU+wgEn5W3pJ3njXWZYE4/RWM
	 wSeqy5xRcH2CcJoZg66j6KGqbA1Q/ZhirD2LnQY+x4jmGWYElpa89MpkQtLz4WJlhhavl
	 hrQTP7kliCnkBBn6vmkuZutdy+Ew3Tli2jCap26nh3YW6+p9RjfOfW8pVL5VLPHhv/ybz
	 j5aGabhidEoCXmz+CGssY3za+VZJDWwB98tA8xYvjHm/J1VHMdaVn59kagOsyZucPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892509;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zi4L8EdL+P96PS2X/vbzz0au6JR6GmrnYr1HnaJVGJE=;
	b=UTXObwp+zzVr06naCh+Q0cvAfmumIfHiTH5NrSUgjWzzzHHuxNG0VhwhqAufp6hpw0+n
	 9hFeNwh+N2wc0YRcNHWeEAwTJZAwiY2WX80zuO96YbTrvOjDIqpniAxij7it4WU2PK1K1
	 XpJgn7y2Nacj2ZDYmEYTdJ5hh2JS2J2HwjfpJNKS8ZbnwvHpUbKFRXTlya1u1KhZiLjcr
	 vgzoppAeQXyNlDjTebiDbtV4/iKqtOT2xWdtbiiEqDbKKARD/5gSAxRYv5F1GIr0aUc1s
	 ES9Ipbxyz9rwkbsFDMFLaJCSOr591+N0fGHAt5pmSON6ZYVPzG8UL82THvqQxXK2V+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cxXXA/4C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92869606A31A;
	Thu, 10 Dec 2026 08:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxXXA/4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C2D1F00A04;
	Thu, 10 Dec 2026 08:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892509;
	bh=Zi4L8EdL+P96PS2X/vbzz0au6JR6GmrnYr1HnaJVGJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cxXXA/4Cva31O+Sv6Buusm8xB1ayiSpzHpk8MfT/PhiMthajWrnGebqyTEYgrshj1
	 2mVJMR5UF4IZPM1AYQNK1+JzUP7jorOB9JI7Ws6yVt2KWRdRaWRvHeKzKMA970N+YS
	 mmR9EfjrKkk+2SP9HkWDAx+UQ3iSF9wCz0IDKFGrn4p7CPl8xCQseIYxyDkevPOdbS
	 5E5hOv2qIlCUTgHkuA1eY1t6/p7W7RQsk7rbK7eJ4PQa391EDPeSwsCYctPa4Oq/C3
	 nF5yZkm0KcphPqpvGoNf+C+bkoMxOslpTONbY7sajhwkI7xPWm+OdNdvHEfQpYU1ZU
	 ev4MxctRijZAg==
Date: Thu, 10 Dec 2026 09:48:24 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle tree
Message-ID: <axpkaHudiurPq2SM@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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

On 2026-12-09 15:17:45, Eric Biggers wrote:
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

I solved this by using fsverity_is_building() (from my series) guard
in direct IO read path (fall back to buffered IO in
ext4_dio_read_iter(), similar for other fs).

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

The EBUSY could be done by fsverity_is_building() before taking the
lock. This way only very unlucky concurrent enable will block and
after obtaining the lock returns with EEXISTS.

> 
> Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
> Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

Looks good to me
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

-- 
- Andrey
