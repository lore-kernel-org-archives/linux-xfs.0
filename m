Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603719;
	b=1bZ59uSh1t9RgPJRCnVVGS/fFm9VCFB3K89aYERKMdqVF+Vka5zaSnctRR2FXm+AMMYK
	 JNXF+aE0s/4grbYn3k4UCWNe2tyt+fFAXZw9F4ZyzM+s2tom/lclBJTAaCzRnrBPUuASl
	 FEHw+hzwgewNQwDTM+2jBvVmd+lDa6supoF6FhQzYubaXo0930wfG7YD5YcL+kjsY5sOj
	 gfg4XGbgJw6zuhD0K9jazSIKsRaTSzG3EX+9OEREExJZAN5gbs4QS6F7k+kb4xiNrtdCW
	 14dk6DT/rLV7QEq6Lz6dooRS5pjsD2KmpptHseJL7RTiHxGhLCe64/oC5j33pN7646g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=vDxnfhWq84J1QRwqxs1HgUQ4DVnB/ivrqCzEksfnwdo=;
	b=wzRFZ0zIIFcDYqg23gr6ODzOg6zIjCq14UNkUSKKJNGbmN7PUi0Z2dMS4i4JIE0nNGtM
	 wjrXIX69Ip/VV9RY9zdJE+/i2DR8flIxjh7/ZHvB/+TTX2nCBa9QkKzQ+MIsIj0EteE4f
	 BVa5QQtNqdx6pYCtbpRU+PQS8Ev8/u71IKMyeE6Kb/An+Fk7TftLl6dEeVo0TjLJm+wuC
	 gV1A4kt7CQNQg0p1gpTcFM7+1pypBeRjw/qTRpK+hCuqmijZoGO6Vdxw1zk7KLEvINIqN
	 GfO4TVR0FBfzouyf53eCx3kfWDCnoE5ZoQdVEWBRWuk0RI4p8wQhZUvqRKJKf4P9GjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht7lDe3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D69606A32D;
	Fri, 18 Dec 2026 14:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht7lDe3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849A91F000DB;
	Fri, 18 Dec 2026 14:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603719;
	bh=vDxnfhWq84J1QRwqxs1HgUQ4DVnB/ivrqCzEksfnwdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ht7lDe3BBS9i98KQdB2JXV0zupb+RfLB4XOFdKG+9LsPsKWITvb7xyESjn8NOlfaw
	 cHHlglxzUqc+/tWezUUv1mTmLuSvoCvURdwyZwey6YdUvc6BM5q8VlmJTUrfJSRPVg
	 d4PTlC90bWurvr8PAefjRI1rPQKLXfKlEQdyOcwYqApu5NcDUgEJS6E7Ud3u7Z3mQh
	 +xNb1zOODoCx2655VPosIz6fi3B4cVWlsudxuQwOp4hZHz7wUTtfVkss06js5gD0t4
	 vORPKpVddxLysfzCvl3jvIAoDCtq5hz/49x5VDm4WFfA3uCoUoBGs5JA7Jz14gAROv
	 0lzNzuOCJ2JdQ==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: always initialize ioends in the core iomap code v3
Date: Fri, 18 Dec 2026 15:21:49 +0100
Message-ID: <20261218-referat-sogleich-panne-dbbf90dc60b6@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061820.783762-1-hch@lst.de>
References: <20261216061820.783762-1-hch@lst.de>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=1347; i=brauner@kernel.org; h=from:subject:message-id; bh=c9A5Pkt866Gb+XKHK36wTQmNKgtL4/nYTSblZPaEpXo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJUGA2j5imfi/O/9OzFeMXb0balx3Y+J5x21ok kcTbQYpqr6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVBgAAKCRCOsFbVPuyx LZPaEACkLsKsmKu6dR7zBhSfrmYxRgBfClcPatfmi4C/wX4/N8OCY4fK6a0lBvwi/g6gXkq1k5X 6E4hMfTrh4CGC0dmeXZzE3BcEAy134NAV7/xf6G30lpy8jCLP09sjIIwJzkTqkB0mb7txj0qn1Q Ozxs+ffi3NCTdv4PBjo4lq+d3QvakVH/j0qEWYS8rlnTIT7yOuhv/XeGghpFHoEy8/F1vM3U2Sn JMrw1S7U8WsRDT31B7rtOLIwtF+gChHXdkDU6gYqj0NsqwXVYsHQtt+TEWQQlBgYA4k5kEkeU6N Ws98XOl+GIGKy/UakAAvziGZZkWi2p3v9dTSDELtdIW9O9KZoxLzVlKcR2LSUtSlMV5TLaCru/l Om4GXA4MXhKVeXISBoFR5nxoLu1Ih2lfiN/YXC5a+NWzYMbudwTzTzJ9pClLOCu+/QBwEBxbLOy LUkHUOYzN+t4ReA1UOxsOE9hdp2JESpWYe9RvvRqOr2m08oYThR3fIo6UUBlxLzJ1427F0PokVf OZ09lH1AjXVxvpJrQdCvgpA9U7dptIJwTcR6ti4NR428VUBO5wHRQvekUbk4QCAMLmAD4KwPXqT o2R1Rc1FAgCP5C/EpN69LWnxUVwVL7zXqiJiisqdGO182MBKvipaL7voUJzpARGxC4qzkbNonr/ UcVe/SdZD+
 4LdzQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 07:18:12 +0100, Christoph Hellwig wrote:
> this series moves initialization of optional ioends from file systems
> code (currently only XFS) into the core iomap code.  This prepares
> for supporting file data checksums in iomap which will be implemented
> in XFS soon, but I think it also generally improves the architecture
> by having a more clear layering.
> 
> Changes since v2:
>  - trivial rebase to vfs iomap-7.5
> 
> [...]

Applied to the vfs-7.5.iomap branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.iomap branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.iomap

[1/2] iomap: factor out a iomap_read_submit helper
      https://git.kernel.org/vfs/vfs/c/5e1aea63edd0
[2/2] iomap: move optional ioend initialization to the core
      https://git.kernel.org/vfs/vfs/c/726cf0ed8574
