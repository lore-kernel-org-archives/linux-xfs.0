Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836605;
	b=M+N415yPjqvG6Knwk1ECD+bDOn1Rxr44HoppMrgSarHOLowYnUyA+nAHgSzDMrqINsOq
	 f0RLu0AOhLfXZGc18LsUkzs2FLzRMA830F44vFrfnBVPKiOcbrHYauI4yFOkRJHFH9dhj
	 bXDqHyKtORJHQbhTgNUU+GfLU9/nucI8nZF6SjnTKLGua2MaN8b3S/k5X0NwBOZn4oCFi
	 PLSAac50Ttepkm+1gfQ4qg5abt19wKk2Uhuc1fhjd8jwXZS6ltZdSwZQPMq0kwukYaI1A
	 1MPlQuaYDvIB+FfpU6etx/RQfSRvhFdP0dmUm4UXaXvU+fzWhE21q6ivJYIAC7o3RoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836605;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Pon160DgAteVAl+evSIvAxwnG1N31enPEFnqXCTfFUY=;
	b=DkfXsIAhGgGcOXyK7efJB0MpdR+yh2uDSxuvzHrj/jg0pnFdFbMth19aR0Z+0uiBQ8sp
	 3vRUULTJoS/J6/cRJQqyJxYaZWCib6PA62/wOhiJHA+G/pmNoZh5I7rqSp9eInpe0sb5Y
	 UL2pRIUX4hGl1JFh6PGzboYflwLYTOVZprJ51S1Q/zY6HzNJExddPPfmUrHbm0WQRLNKM
	 +pN1qnIJxFKrEixUuifxgNJYq1VzfN0fECutKRw2zFczzGPWWbGtX/AiTUFc1gqfpLJ0P
	 0vEXokAFK91ucO1t8gsha2vVUBvTqNgumCqVQ77IgxZ8bZbmnxxXwdCUhWlLEtXZyaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp+Y1PFc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A322606A33B;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xp+Y1PFc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836605;
	b=pVMr3PwtVZjiQxtOpL8EW19oz214ycfJ4u4dN1mp/Ho/g/mDUunzK2iXRgy14hic0WW4
	 WJxCYt6046eBR1OCAxnSNiWrMqcfEI4V5rRpJ6pQzDMwKKXRXgDX3HzwH/elAZxqYAXI4
	 9t6eMHFQWSsPEMY9VzkXzstTzYyEAwF0eXUk4QZhx0TM5J2SgwGuMbPOSy+lZXzkyZTYo
	 KcmT1q5a80jUdSybd4+Vv4lUf2Y/MJ1S27r+7YGKqWGIjr7Y+gG7ck8P/ZTfT70qzcaZm
	 v/nNj0TSRbhbWNMpYmi9YoPwRLaDGKrcPVST0a5jhCkggJQcTqIp/zW50AZgtQIWsRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836605;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Pon160DgAteVAl+evSIvAxwnG1N31enPEFnqXCTfFUY=;
	b=R6wtsyoPsiPSdxbXspYRZUsrTu885o0ohWp0O05mRmJM62tqGs8ng8de+PbPS6mYpQ23
	 Phy/7LmTLQr8gZtH2TsJW2utxPCyHBl6kT2ErXPc8pxkdrnsxcPJ4+uNwD+nna6QWQ0nb
	 9higaWAcibF4mnlWi6wdm0NPW3di4P9EyryW7HfdyrEAbDAW+YzT8+0l2mTBCHJzgUues
	 n3kjXD0OkaWYISvpeRUj/CIlXWNuhsRKC3xXHpu/9w+nFA7x7Ks4MiozHERmImRXlPLWo
	 tWHyHDqgq5m27PezPMvfQPdTkU5xpVvFhfYmiGuqNp8YXQDYdwYeRtXjLRTKf2bAgqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC0601F000D9;
	Mon, 21 Dec 2026 07:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836605;
	bh=Pon160DgAteVAl+evSIvAxwnG1N31enPEFnqXCTfFUY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Xp+Y1PFcITcnEYO9SnIa9pccjEHhv48DcdLeKtQw2zzT1Boh17JgFlnoDzL02k5z+
	 IX2+XS2lrF7VClBGNATsdzRxn2DLSGVuEXvLhk2xqHI5NnY/kJF+/eJ29FgJ0tDAV5
	 Mv8YjLvWCN3MkYfAxwR8RBQ/k6EaPusCsvdztOIS6MZ7Ud+0ywESS06lj3CW38lxgD
	 yB4hD03buTpvoSTMk/WAZzIsxhIi7fSl88UBceeYOP9WG8u0FNxcJvKV2Zji2u92vK
	 VUw+IGuWAkf4XbtmLbqjC60GzXtbPDfbAifZa4LCIAkpFIbP0Pq/oUfse7cV8nvBqk
	 d6ejwlPgNiZQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DDA355F70;
	Mon, 21 Dec 2026 07:03:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v11 00/20] ntfs: delayed allocation accounting and stale
 data fixes
Date: Mon, 21 Dec 2026 08:03:17 +0100
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43SzU7DMAwA4FeZeibg/DeceA/EIYkdVjTaqSnV0
 LR3JxkHqk4VO9qxP9lWzk2msaPcPO/OzUhzl7uhLwHnD7sm7n3/TqzDkmgECMO5ECwo1k8pM6S
 DPxyGyFJ3osx08A4VOSu1bErzcaTrQ+l9ffuN81f4oDhVrVYEn4mF0fdxX1MVfbrKPZ2mWrDv8
 jSM39fZZl6hf6eYOQMGVpgEGEmBfDmOwzT0j5/U1ClmsWTUJiMKk6RTsQWgeMvIBSNhk5GFaa1
 CqbxJPNGaUX+MAL7JqMKQRjTJWuDGrxm9ZLaX0oXhEUuZxSQirhmzZNpNxhTGAaIE1zrL+Zqx9
 zG2TgNWGUzaQ7pZql0wfPs2bWEUJxEi2gDOrRl3H+PqUq3zShmjUNzchsPS0dv/D+oHRIxaWPI
 2tEvocrn8AGL69f5xAwAA
X-Change-ID: 20261122-b4-ntfs-delalloc-fixes-5ba9d4e97353
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8270;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=AE+o3jnqIUuK091AZtykWe9uHafX6jPeMAWeV4uFwfo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN82aXziZb3XFl6WLo6hefPb14I2dNy5KghzqCzTfyX
 bl3PO7pKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwEQSixh+Mop6zXP68Geec8uL
 FZlF9z8a3pvrxpUqXWH3sJaR93b7N4b/+fsXPOTRuZN8+3PeQZZrf+Ze50/QmDZD1ckpcebhAq1
 LPAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

ntfs does not give back its delayed allocation reservations
(vol->dirty_clusters) on several paths. Under a write, truncate and
punch-hole stress test on a 128 MiB volume, the free space that statfs()
reports falls from 79 MB to zero in 80 seconds, and writes then fail
with ENOSPC while $Bitmap is correct. Buffered writes, write faults,
direct I/O and fallocate() into holes can also show old disk contents.

What each patch does:

   1  iomap: pass each run of clean blocks to ->punch() in one call, so
      ntfs can release a cluster smaller than a folio
   2  iomap: add iomap_dirty_folio_range(), used by patch 10
   3  release the reservations that truncate cuts off
   4  do not consume reservations when fallocate(), direct I/O or
      page_mkwrite() fills a hole
   5  keep the reservations when a cluster allocation fails
   6  release the reservations of an evicted inode or removed stream
   7  do not turn a delalloc run into real clusters when it is split
   8  punch out the clusters a failed buffered write did not use
   9  keep zeroing a new cluster's edges when writeback allocates it
  10  zero the rest of a new cluster after a short copy
  11  read, do not zero, blocks whose cluster a write fault or
      writeback allocated during the copy
  12  do not subtract allocated delalloc clusters from st_blocks twice
  13  zero a write fault's new cluster before the runlist shows it
  14  at writeback, allocate only the clusters of dirty folios, and zero
      a cluster that still has clean folios
  15  keep the allocation of a named stream on the stream inode, and
      do not take st_blocks of a file from its other attributes
  16  write through the page cache when direct I/O hits a hole
  17  zero a partly initialized cluster before a write raises
      initialized_size over it
  18  check and reserve free clusters in one step, so that two writes
      cannot both reserve the same free clusters
  19  zero at writeback the clusters that a failed write or a failed
      writeback left incomplete
  20  zero the clusters fallocate() adds before the runlist shows them

For XFS and ext4, patch 1 only means fewer ->punch() calls, and
patch 2 changes nothing. All patches are Cc stable, patches 1 and 2
because patches 8 and 10 need them. Patches 7, 15 and 17 do not depend
on the others.

The series applies to ntfs-next 2b1076d0909:

  git fetch https://github.com/xerrni/linux.git ntfs-delalloc-fixes-v11

The bugs have reproducers in linux-ntfs that fail on ntfs-next and pass
with this series, run in QEMU with KASAN, lockdep and UBSAN, clusters
from 512 B to 64 KiB and ntfsck after every case. Two cases of patch 19
have none: a copy of zero bytes into a new cluster, and writeback
that runs while ->iomap_begin() zeroes one. I found those by reading
the code.

1162 of 1203 checks pass, against 979 of 1241 on ntfs-next 2b1076d0909
(a failing test can print several failures, so the totals differ). One
of the failures is a fault injection test whose error did not reach
the cluster allocator in that run. The others fail on ntfs-next too
and are fixed by the compressed write fixes [1] and Zhan Xusheng's
page_mkwrite patch [2].

Two series and a patch overlap with this one. Zhan's v8 [2] changes
the same iomap_zero_range() call in __ntfs_extend_initialized_size()
as patch 17, and patch 9 of [1] removes ntfs_rl_punch_hole(), which
patch 7 here changes and patch 8 calls. Baolin Liu's large folio v2 [3]
changes the cluster accounting of patches 5 and 18. I will rebase on
whichever lands first.

  tests:                    https://github.com/xerrni/linux-ntfs
  ntfs-next:                https://github.com/xerrni/linux-ntfs/actions/runs/50703764381
  ntfs-next + this series:  https://github.com/xerrni/linux-ntfs/actions/runs/50703761374

[1] https://lore.kernel.org/all/20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me/
[2] https://lore.kernel.org/all/20261214080449.2666374-1-zhanxusheng1024@gmail.com/
[3] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/

---
Changes in v11:
- Rebased onto ntfs-next 2b1076d0909. Patch 7 no longer changes
  the insert range code: ntfs_rl_insert_hole() in ntfs-next already
  leaves the LCN of a delalloc run alone.
- Patch 15: also stop other attributes, such as a large $EA,
  from setting st_blocks of the file.
- Patch 18: do not take the lock to release zero clusters.
- Patch 19 is new. After writeback failed to allocate a cluster, or
  a short write could not zero the rest of one, later small writes
  into that cluster could make old disk contents readable.
- Patch 20 is the fallocate() patch I sent separately on top of v10,
  unchanged. Baolin Liu asked to have it in the series.
- Patch 13: only the commit message changed.
- The other patches are unchanged.
- Link to v10: https://patch.msgid.link/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me

Changes in v10:
- Rebased onto ntfs-next b327e561ac1e, with no conflicts.
- Patch 10: when zeroing the edge of a new cluster fails
  in ->iomap_begin(), drop only the folios of that cluster, and only
  when the failure is below the initialized size. v9 dropped the folios
  of the whole mapping. Writeback could have allocated another cluster
  of the mapping by then, and the dropped dirty folios were the only
  copy of that cluster's zeroes.
- Patch 16: return -ENOTBLK at a hole without checking IOMAP_NOWAIT
  again. A NOWAIT write has already returned -EAGAIN there (Baolin Liu).
- Patch 18: one helper, ntfs_take_reserved_clusters(), instead of two
  nearly identical ones (Baolin Liu). It never lets dirty_clusters
  go below zero.
- The other patches are unchanged.
- fallocate() also maps new clusters before it zeroes them (Baolin Liu).
  A separate patch on top of this series will fix that.
- Link to v9: https://patch.msgid.link/20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me

---
Ernest Borowski (20):
      iomap: punch out a run of clean blocks in one call
      iomap: add a helper to mark a range of a folio dirty
      ntfs: release delalloc reservations cut off by truncate
      ntfs: do not consume delalloc reservations when filling holes
      ntfs: keep delalloc reservations when a cluster allocation fails
      ntfs: release the delalloc reservations of an evicted inode
      ntfs: do not shift the cluster number of a delalloc run on split
      ntfs: punch out the delalloc reservation of a failed buffered write
      ntfs: zero new delalloc clusters even when writeback allocates them
      ntfs: zero the rest of a new cluster after a short buffered write
      ntfs: revalidate a buffered write's mapping after its clusters were allocated
      ntfs: do not subtract allocated delalloc clusters twice
      ntfs: zero a write fault's new cluster before the runlist shows it
      ntfs: allocate delalloc clusters at writeback only for dirty folios
      ntfs: keep the allocation of a named stream on the stream inode
      ntfs: write through the page cache when direct I/O hits a hole
      ntfs: zero a partly initialized cluster before raising initialized_size
      ntfs: check and reserve free clusters in one step
      ntfs: zero delalloc clusters that a failure left partly filled
      ntfs: zero the clusters fallocate() adds before the runlist shows them

 fs/iomap/buffered-io.c |  97 ++++--
 fs/ntfs/aops.c         |  12 +-
 fs/ntfs/attrib.c       | 262 +++++++++++++--
 fs/ntfs/attrib.h       |   6 +-
 fs/ntfs/file.c         |  94 ++++--
 fs/ntfs/inode.c        |  28 +-
 fs/ntfs/inode.h        |  18 +
 fs/ntfs/iomap.c        | 871 ++++++++++++++++++++++++++++++++++++++++---------
 fs/ntfs/iomap.h        |  15 +
 fs/ntfs/lcnalloc.c     |  45 ++-
 fs/ntfs/mft.c          |   7 +-
 fs/ntfs/runlist.c      |  10 +-
 fs/ntfs/super.c        |  48 ++-
 fs/ntfs/volume.h       |  30 +-
 include/linux/iomap.h  |   1 +
 15 files changed, 1260 insertions(+), 284 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261122-b4-ntfs-delalloc-fixes-5ba9d4e97353

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


