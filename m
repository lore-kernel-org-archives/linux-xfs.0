Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841234;
	b=uLESKkepd8Z12beh9M/hH45FIWVe95N3RbDwsy/t1syVIERWe0sedIArRltW2T/aHNfA
	 BVFlB31DEeCIOgd8lfrPVsbVy8gJkvTLoySCheIcl947B8foVbS/e3fPg8hcItxLm6AmD
	 3IHqv05p/DNP4d+vd80nHdPHw/wOXvnis9oNMty44L017ANN+fT6NO4KeUG/EfvzymRyR
	 yO0kjdk0BU23ocwujzVkkPrvU/Xh2WHehq8YftboQeh7n8ZJu7sDN7VC/B0bc8TfIkp2t
	 T9vPg5SjzCKG0Co8S4KUlsCtEeH5N1zldhAXulJQ1T1VhiBWJnCsh+cvHcZOLcen3Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841234;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=diINZHaoDqykFoFm0e7Bd1OzJynjE0Hmh0F2wMT2ojg=;
	b=oHA62h8XoIkSJRkQ/xigFEsgZPAeh4riwFJx5DWgRkX8HPiohPeTnpvlKDCr64jFy898
	 Zr2sgpowQcUr6R8ZmkSd2db3GdjiG9o4gRTXxbmruEoWsuX4wu6w8AvY+qBojnn5fsgu3
	 4ctgqfquq8weYll2QwGPnhn0T3Az+ckpBQiEyfVLMuI/iXkZ+eSkg/9RhPNZCUm8InTga
	 aqPTmFaPWXlwtZ+df8WS8/gFit9u/JbSojHappM0IDH88M0TirNe+zceT0xCtAVA54xCe
	 hUh4UsRHfGplahaxbuAuyd618snmBwA0pJYmji6xx/R4n/4TM8X0VnqNgG0kFGcoDjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdyimPOk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E108F606A31A;
	Mon, 21 Dec 2026 08:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdyimPOk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841233;
	b=v2ypiibg3YN07CULQS3NAQKj82NgvEVQxLEPZ6emku9tcGwU/GLQs4w2VF6yK67nbEL9
	 vll/Zo0P75M0sBkSYgrPsggOv3lOpb5jTDJYGQiGJHnnXjbicXM4xE3wk79EHzd8To+sb
	 /Ug68t9SnFCLlu72AhNRqbPkhQ9O2INMNE9mB/Wg22MiZ5nq0pwemXG7TsxAe32LkJfdP
	 s+/5tsdpl+iv2PuoowGy5G93YRxBNhshJl/jo6PlPLGPOHhLVFLQLNucacvtZvATpQwPR
	 /k5SheNg6QUFJjDAkn4IuCMcG+JZTbcPC2yWP4kqMWEjH1j6HibIIxptNyxgNmBUnqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841233;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=diINZHaoDqykFoFm0e7Bd1OzJynjE0Hmh0F2wMT2ojg=;
	b=YElwMG+YCyiDgcRsqD00W39eNFkfHvkYLoB5XaxRDmsWFRVKDygwjV3eJB7aTj4erXm2
	 WyLWoyaFq+u5OgjVnWiNr19LWpyuTHFPJfljM0mylLUdY6L5YOK8UbPlM8wZxoYZtM7Qc
	 GWC9zU9LDpfIARasGL+QPUB7TNUkLb8AUUFL0XUd6Ff6uN1sm76eb42pW+YVWmdy9vTvT
	 R4NQV8g2PMydEUXkPMHpY7XrOGOMh2B2DKF31sUKr+8wmcurQjmcbFAzrkKZyn3TNd3VU
	 BD5Icn4qFQoP9cGjbDxDSx3rMlBw6IG26IJSbNnKLu6D0YnSF071m6oWTshYNkoUj+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 192BD1F000E7;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841233;
	bh=diINZHaoDqykFoFm0e7Bd1OzJynjE0Hmh0F2wMT2ojg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XdyimPOkQMArOtA65un5qm3E4ERvMjNMkAzNc/zZBXf2FuEzItQnF14JamLzXYpO6
	 Wr1+F1C/PRz5Axcb7QBS8KFf40TfGWpZSTMY9jbBzAxQv38rReQ+dyqSBwEZq67U1+
	 MGhUgQN8fSFkr8jSWCVlpJFB1jJ96ZnTWWflHCRKTTlmckms0bZzedf/WphVYYsZB4
	 PfZgP+It4m3mnJjb9vg3+cD9g+WrpdZAFRqpNUPvvGiuATeSrEKum1SX0itjzDgiIv
	 Gk184/ipSBdeNHi5VPd0g1I6UhphW8lCkJo9mFNwC9eAQL2UTDkPAWDi1L5Ncg5kCf
	 T2htQlgVlAqlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 896AC560A3;
	Mon, 21 Dec 2026 08:20:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v12 00/21] ntfs: delayed allocation accounting and stale
 data fixes
Date: Mon, 21 Dec 2026 09:20:26 +0100
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43SwW7cIBAG4FeJfC7JMAxgeup7RDkAM2Rdbe3Id
 lepon33wuZQyyurOQLDp39G89EtMg+ydN8fPrpZLsMyTGM9aPz20OVTHF9FDVwvOgR0WiOqRGp
 cy6JYzvF8nrIqw7ssyqYYmCR4Y01XP7/Ncnuof59fPs/L7/RT8tq0VpHiIirNccyndtXQp5s8y
 vvaCk7Dsk7zn1u2i27Qf1NctAIFHl0BzkJgfrzN0zqNj7+kaykuuGXokMHKFBMo9wCS7xmzYQw
 cMqYyvSc2FF3RRfYM/WMQ9CFDlRHL7Ir3oF3cM3bLHDdlK6Mz1zLPBTPvGbdl+kPGVSYAs4HQB
 6/1nvFfY3xLA54cFxuh3DXVbxh9PJu+MqQFU2afIIQ9E77GhNZUHyKRc8R4NxsNW8ce7x+0BWT
 OFr1En/o7aLPIiMeBdNvkRJ5KQoul0Ba6Xq9/Af4B2NC6AwAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4729;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=fvBZhahm1ECFnSs+ap5FTFbS/fTs/j34eLnelypwLJ8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh95bl93ME5bR3F/CNfPuzzKbz9vuvP2XlL3TSSRV+
 pa6ycfNHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhI0FZGhsUK6865/uPftOia
 yJ/na/XWtG6xY8uUtXN4Y++Z8F2C9THD/0g9AXX9iLWxXmff6H4/lbWexaz90gP1OvNIh6gvt0K
 CeAE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

ntfs does not give back its delayed allocation reservations
(vol->dirty_clusters) on several paths. Under a stress test on a 128 MiB
volume, the free space that statfs() reports falls from 79 MB to zero
in 80 seconds, and writes fail with ENOSPC while $Bitmap is correct.
Buffered writes, write faults, direct I/O and fallocate() into holes can
also show old disk contents.

  1-2                    iomap: let ->punch() take a run of blocks in one
                         call, and add iomap_dirty_folio_range()
  3-8, 12, 15, 18, 19    reservations, delalloc runs and st_blocks
  9-11, 13, 14, 16, 17,
  20, 21                 old disk contents

Patches 1 and 2 are Cc stable because patches 8 and 10 need them.
For XFS and ext4, patch 1 only means fewer ->punch() calls. Patches 7,
15 and 17 do not depend on the others.

The series applies to ntfs-next 2b1076d0909:

  git fetch https://github.com/xerrni/linux.git ntfs-delalloc-fixes-v12

In QEMU with KASAN, lockdep and UBSAN, 1180 of 1236 checks
of the linux-ntfs tests [4] pass [5]. The other failures also happen
without this series. The compressed write fixes [1], the page_mkwrite
patch [2] and the readdir fix in [6] address them.

Patch 17 overlaps with Zhan Xusheng's page_mkwrite patch [2], patches 7
and 8 with patch 9 of my compressed write fixes [1], and patches 5 and
18 with Baolin Liu's large folio v2 [3]. I will rebase on whichever
lands first.

[1] https://lore.kernel.org/all/20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me/
[2] https://lore.kernel.org/all/20261214080449.2666374-1-zhanxusheng1024@gmail.com/
[3] https://lore.kernel.org/all/20261214072818.1026045-1-baolin.liu@linux.dev/
[4] https://github.com/xerrni/linux-ntfs
[5] https://github.com/xerrni/linux-ntfs/actions/runs/50755672156
[6] https://lore.kernel.org/all/20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me/

---
Changes in v12:
- New patch 19: count the delalloc clusters in all MFT records
  of a file, not only in the last one. st_blocks was too low.
- Patch 20 (was 19): also remember that a cluster can be incomplete when
  dropping the delalloc clusters of a failed write fails.
- Patch 14: do not overflow loff_t in the last page below 8 EiB.
- The other patches are unchanged.
- Link to v11: https://patch.msgid.link/20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me

---
Ernest Borowski (21):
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
      ntfs: count the delalloc clusters of every attribute extent
      ntfs: zero delalloc clusters that a failure left partly filled
      ntfs: zero the clusters fallocate() adds before the runlist shows them

 fs/iomap/buffered-io.c |  97 ++++--
 fs/ntfs/aops.c         |  12 +-
 fs/ntfs/attrib.c       | 268 +++++++++++++--
 fs/ntfs/attrib.h       |   6 +-
 fs/ntfs/file.c         |  94 ++++--
 fs/ntfs/inode.c        |  28 +-
 fs/ntfs/inode.h        |  18 +
 fs/ntfs/iomap.c        | 872 ++++++++++++++++++++++++++++++++++++++++---------
 fs/ntfs/iomap.h        |  15 +
 fs/ntfs/lcnalloc.c     |  45 ++-
 fs/ntfs/mft.c          |   7 +-
 fs/ntfs/runlist.c      |  22 +-
 fs/ntfs/super.c        |  48 ++-
 fs/ntfs/volume.h       |  30 +-
 include/linux/iomap.h  |   1 +
 15 files changed, 1272 insertions(+), 291 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261122-b4-ntfs-delalloc-fixes-5ba9d4e97353

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


