Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941450;
	b=cm58VJOwVEvn82YjsdMe9RopeFa+wnAhZ6FiJUwpnQZmH99tqsZutHpN14JZRNm0/EeQ
	 +2sWF5/IZNasczU0pDOBuR3YDRD94R9W6TUw+QWoamSirtXdeWL6PconZW6B4Czpoe87k
	 66xG7QS5ZTpzZjB1QknUu/xBBeJJRne4PKy8JCg3ik956yk9YFM54BVO0UF+yNNfalwwZ
	 2fY8bTBoRyOvcgt1CSuV1YuFZJ5OFCoXw3R5RbIXKC8H/4j4W2SEsae6tl5Um1RQTXMO1
	 eEwyxlu5v9jcLcCVaBl4yklNgwM+omQyU+k1txe1TmFwHztZ4qBcKjlK0W87mZRz5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qb/3ECZLdVs2LDO+ZPBaft48YXO0uD9Nhq03lSbVfKw=;
	b=Q5H6j84C0sgse8GdXWMQaMZGyWZ0i3bl7kGpLWMYRgi87eO/w/eqJmu3bKx3ENQF6Mph
	 G4r5Bfb5sN2HT4YgQqQqkQeZoUyVLjVrOD3X7S1CF/ysyim50tawek/YbZQivl9hiOCCI
	 fglZDWkgmYoB2QRyeTRkDvCrD92TvIunEl82X1dB9hD2UlaOk78Z1iOrvS+uq0nMxSm/7
	 ziOr249r4sEu76Gix2NXoAuPK4u3kjU462riKgD08xKpb04v94ofqk4e1nSnkMUWw3Vjg
	 UARxGOnpk1hYrsNQkfppEDxnWw0YZYUThZL9yZO/I/jcxPT05yxLFZF/Yuvw3pzOv3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hovr+y06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659D4606A31D;
	Thu, 10 Dec 2026 22:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hovr+y06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFD81F00A12;
	Thu, 10 Dec 2026 22:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941450;
	bh=qb/3ECZLdVs2LDO+ZPBaft48YXO0uD9Nhq03lSbVfKw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hovr+y069gC1QoAtuPtyRrkwwwIqhpLe/lYrORkVgcBY3U6dDoCmMANPJkg7zxfLH
	 VzutQ99u7uTanB5J8ryK8y1NBw+PXpoe3xA0uFPj6P705P9NJVMfEO48bgIALk20A7
	 72GTL0OcfzNjtdLW/cw64xL64XFAH6tBDGVmkUH9kWcZhgFQXzxpg9lFGELvCAhF/p
	 GBtRhdXMTcF+epy+tWnueUxFA+1RJ1+AEo1glyFOYwJN3LGGnxzDo5wMutnvQRyWSv
	 R4/Q+fN5FSORkK5e+IpbIe/pFwc42sQOyNt540yFp+NDFNKQL/lUCqQi1hBdPk6npW
	 AMG+AEWkwQ3iQ==
Date: Thu, 10 Dec 2026 23:24:04 +0100
From: Christian Brauner <brauner@kernel.org>
To: Naohiro Aota <Naohiro.Aota@wdc.com>, 
	Alexei Starovoitov <alexei.starovoitov@gmail.com>, Christoph Hellwig <hch@lst.de>
Cc: viro@zeniv.linux.org.uk, cem@kernel.org, djwong@kernel.org, 
	dgc@kernel.org, jack@suse.cz, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dlemoal@kernel.org, Hans Holmberg <hans.holmberg@wdc.com>, 
	Anuj Gupta <anuj20.g@samsung.com>, Kanchan Joshi <joshi.k@samsung.com>
Subject: Re: [PATCH 0/6] xfs: BPF data placement policy for zoned file systems
Message-ID: <20261210-punsch-rachsucht-einrad-efa033172d4e@brauner>
References: <20261201043452.3866039-1-naohiro.aota@wdc.com>
 <DN94O5A0VHG4.20DQ0YGD1VAAA@gmail.com>
 <20261201091528.GA27736@lst.de>
 <DNCJC6S59TD6.1BZ9YS02I339A@gmail.com>
 <DNG0WZRXUVY8.1UOSXEN8JZ059@wdc.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNG0WZRXUVY8.1UOSXEN8JZ059@wdc.com>

On Wed, Dec 09, 2026 at 04:28:58PM +0900, Naohiro Aota wrote:
> Thanks for the patch. Setting the hint with a kfunc is simpler than
> returning a placement struct from an op, and more in line with how BPF
> does things. It also needs no new struct_ops and no filesystem-specific
> code. That looks like the better way to set the result.

Agreed. A kfunc that does what fcntl(F_SET_RW_HINT) does is fine.

> It works fine for a single policy, but it is monolithic. A system is
> often shared, e.g. a database on one project and HDFS on another, and
> each comes with its own policy, written and loaded independently. Or
> users run applications on separate filesystems, and each user installs
> and removes a policy for their application as it starts and stops. With
> a single lsm/file_open program, something has to merge them into one big
> program.

What? Multiple lsm/file_open programs can be attached at the same
time through their own bpf_link. So multiple users attache teir own
program with their own map. The program checks whether the file is one of
its own by whatever appropriate identifier they needand only then sets the
hint. When the party goes away it drops its link and the program and
its map go with it. No dispatcher, no shared prog array, no shared map.

I very much agree with Christoph's objection to a shared map with an implicit
ABI.

>  - A policy is attached to a directory through a bpf_link, like
>    struct_ops can now be attached to a cgroup, and applies to the
>    sub-tree below it; attaching to the root covers the whole filesystem.
>    A project ID could be a target as well.
> 
>  - At open, the program attached to the file's project ID or to the
>    nearest directory above it runs.
> 
> Does that sound like a reasonable direction? And any thoughts from the
> VFS side on attaching to a directory or a filesystem like this?

Yeah, no. There's no subtree concept in the VFS and that's on purpose.

fanotify only has inode, mount and filesystem marks for the same
reasons. Renames move files between subtrees, hardlinks put the same
inode below multiple directories, bind mounts make the same directory
reachable in multiple places, and finding the nearest directory with a
policy attached means walking ->d_parent on every open. This is a
nightmare and I don't want to expose these details. This is very very
hairy stuff with great potential for complete clusterfuckiness.

-- 
