Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514506;
	b=JweG/OAHPRHfkklg0kkJlxx4ycpy+7ouUsTHeFrsG9yACKusSbVh+VcvciWFi7/7L+cU
	 /dW6c/cBYO0hesxwZjzmQEsZR9Uc8i5/IXABu3hNsPHhXgiGr1rL1Qw02kRoxa/kV6iYq
	 5RUK4xxFjqwJbxA+peblffXym/iH4q9k+ChtHlXRGE3kHIqrd8ltR/AGtgh6goS1fFaOg
	 tKpRKMFzKwVZJ7IjRv/0b2VFgjgTWW7383f6qAEkdHXVJ5ci1cRjrMoVtHPslXokYm5tI
	 6TbK2XfGgAucLIRLmn+07fpyIxvv6/a3IYPKu7Xnbc71HosM0k6KKgt0PhVfuQd6zLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514506;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7XxsQ4gMhYn4KExwRJ9SaWZe69Sqm0pCb64pp/S7gnk=;
	b=2VDIQGZO+jQWl40arViJ+aJFauMm/Hdg2H5w8etRrlswMM7weP2LXQ2zPG0kZKUrW88B
	 wkbz2UcDt9eIx0Coz7POaX2oo1entykgjX7H2P56HsVb3dp8AdNn+5z4TXZkDvoimtAIh
	 ocHd3QJ3PqtQmBlFxdEm5DL/a/dIOycpogF1J1I5jfUrywRzZvutULNuM4+dodVvYAD/z
	 dzhTlKcQs+ILkfyzA01DuxeOi6zJfFRInraA3cY1W1SwnavdlepYdv+baSVHYiwfEenu+
	 DXrh10n6pqq/PYOWqCpBJwEi977jWR8bnFmfK3vjAKX2/6MD++Gad/JqO0kb/HN/SEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjfcuTfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7691606A32D;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjfcuTfp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514505;
	b=2kOG0P8tAAcK/NfO6A2yhTAyt3soX4fAj61GvpSjx74BWvYAwRXUo2q97S9oaWtaDgaV
	 zZmsnLVB5gjC+C6WDQezn9+fsNdeZrESlxgaeK8DpL5QA6FvPH8YbEOqXPAmfnTc2wm6J
	 kBybQHGYrmHU+XptkN7iLijF0kdQBxzGEozL0tk9nAOQQ3MXyfETqnzGZl1xdyiOPLmpK
	 QVCsBGvNlTwcbmCzmOEejkFXwI1IYnFVSOGHwqTE01qdNrlP2hV33p5Tjl7J7QJ63iUsw
	 1jQU7lTMo9uPS4gYS9BbddwgUt0Bl70YyNwCsDOTbZnCXnVjyWs6d/vV3BGwlZiCcdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514505;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7XxsQ4gMhYn4KExwRJ9SaWZe69Sqm0pCb64pp/S7gnk=;
	b=UGcDhEGoEEbaHMU50mrDCdIItdrksQ60ze5pZRyfaTkPbun94JlwPS/6Lefh3UUNKxcp
	 HvGX4m7zLyDPeUqyW/IoIZMFcXlcuOer7DXFW7hLT9OTG83HDPxBP+Y0wGmer+BU2SOc8
	 ZBn7cWKCb787EBCJvvM24ebpRFwIhq8hw1VQSvgk7Mo0jDOIDIlaziaSIp5u9/16avRn1
	 hdRTEUfCUtocX6Kd4w/nOZBbznNpHgUBHSiyhb7H6ZPn1Ci9ITrnK/pUhozMeltHkibV5
	 7IhJJC8ccNMM9gcSEzrSStlG4j5DlCu8td9OAqhwx4cmG012/mkHR9lvOhOMhWrtx9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2103D1F00936;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514505;
	bh=7XxsQ4gMhYn4KExwRJ9SaWZe69Sqm0pCb64pp/S7gnk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JjfcuTfpOHgrgFSehHtrCfVtXoRZlza9qq4OXJX7uG6fynMyqIB8e1xs6qQON82oO
	 Uc39kmVE8K625MhHvVodqk6hXpXQDYNJnW0RmMjA/J3hQPwB4pB7Yu1NSyyQ4tYkJa
	 GSs1hzYPsp4Ohf3CIVv4awyCJkcQloVDV3BSYNGMbzHJyfJfw5x2WiPXvNpnJ8l9u7
	 bZnsBqLgG/3JDzGOSxxMfA8322s965IvF771NgUR7FWUVbASj4iQYAVxY+In7HkDHk
	 6Cum6i+k8and1DFB3J0sq+1r07TgVuSLh1W92rhpvo2sGb3pD11CZuk7aWokRX4LVF
	 c/nyT/m3GNJnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A35CF54CCA;
	Thu, 17 Dec 2026 13:35:04 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Subject: [PATCH v6 0/4] iomap: don't stop zeroing for a fatal signal unless
 requested
Date: Thu, 17 Dec 2026 08:34:54 -0500
Message-Id: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMS2qEQBAA0Ks0tbZCV/XfVe4xZKF2GXujoNJMG
 Lz7QDYRMQd47wWbrEU2aNULVqllK8sMrfKNgmHq5m/BkqFVwJo9EUfsLcpztyhl3lfMMficRhv
 ZeWgUTGXbl/Xnt6sErXr8JyshYR5M7HqTMkn4nJd1n2SYlo8sFb4aBZX/BtbhOjBqdGSo653rj
 Oa7wZyHdB0MEiZ2QXw2Q5TxbrCngfg6WNSoYz865hC09XeDOw/2OjjUGG3gHK1LlPJ1OI7jDY4
 9Cs6mAQAA
X-Change-ID: 20261128-b4-ext4-eintr-d876d9f48256
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=4901;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=+2rgQR01b8EWNpnZ87WCmzwcO56XTfIt+c5A1F2Lslc=;
 b=/Y3gHOwlpIfz7MCi4HlT/FjXHzBQCQ3QhK4fNsj2YP7X3CQHM8aAh6FbGGlwMqPniv0CH0VCM
 OFqDAzPZFHqAmQwxKW5CR3h5z5+t5LS9EJj30iw4QobymIbYaAhG0PR
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev

With buffered_iomap, a SIGKILLed ext4 truncate can get -EINTR from
iomap zeroing after the new size is recorded, and ext4 reports it as a
filesystem error.

iomap_zero_range() now takes a flags argument, and iomap_write_begin()
stops for a fatal signal only when IOMAP_KILLABLE is set. Buffered
writes and unshares always set it. Three zeroing callers pass it,
because the user controls how much they zero: ntfs3's
ntfs_extend_initialized_size() and punch head, and ntfs's
__ntfs_extend_initialized_size(). All other zeroing, including XFS,
becomes unkillable.

Michal Hocko, ntfs/ntfs3 maintainers: is opting in those three callers
enough?

linux-next (next-20261216) has three more iomap_zero_range() callers
that need the new argument: two behind ntfs_zero_range_unkillable(),
which can then drop its worker, and one in exfat_finish_dio_gap(). I'd
pass 0 in all three. exfat maintainers: that zeroing runs after the
direct write has completed, over a range the user controls. Should it
stay unkillable?

Patches 1 and 3 conflict with Zhan Xusheng's "ntfs: zero up to a page
that a shared mapping makes writable" (v9) at one iomap_zero_range()
call; keep both changes.

Testing (KVM, ext4 dev aceadbccd428):
- ext4 buffered_iomap: generic/816 fails 10/10 without the series and
  passes 10/10 with it; killed truncates and punch leave e2fsck clean,
  also under KASAN.
- ntfs3: a killed punch that zeroes 640 MiB exits 3-7 ms after the
  kill (v4: 152-160 ms). The killed write and mmap results match v4.
- xfs: killed truncate, punch and zero range complete, xfs_repair
  clean.
- xfstests truncate lists and quick group (ext4 buffered_iomap, xfs):
  same results as without the series.

The patches and tests were drafted with LLM assistance; I reviewed,
tested and edited them.

---
Changes in v6:
- Patch 4: add "unless requested" to the subject (Christoph Hellwig).
- Add Reviewed-by tags; drop RFC.
- Link to v5: https://lore.kernel.org/r/20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev

Changes in v5:
- iomap_zero_range() takes a flags argument, with a WARN_ON_ONCE() for
  flags it doesn't allow; iomap_zero_range_killable() is gone
  (Christoph Hellwig).
- Writes and unshares set IOMAP_KILLABLE, so the check tests only that
  flag (Christoph Hellwig).
- ntfs3: the punch head passes IOMAP_KILLABLE (Sashiko).
- Link to v4: https://lore.kernel.org/r/20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev

Changes in v4:
- Add iomap_zero_range_killable() for ntfs3 and ntfs (Sashiko,
  Christoph Hellwig).
- Split into three patches; shorter commit messages.
- Link to v3: https://lore.kernel.org/r/20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev

Changes in v3:
- Drop iomap_zero_range_nosigcheck() and the ext4 patch: zeroing no
  longer stops at iomap_write_begin()'s fatal signal check, and writes
  and unshares keep it (Christoph Hellwig, Zhang Yi). Now a single
  iomap patch.
- An fstests reproducer, posted separately.
- Link to v2: https://lore.kernel.org/r/20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev

Changes in v2:
- Add iomap_zero_range_nosigcheck() and use it for ext4's EOF zeroing
  after a truncate-down has committed, instead of hiding the error in
  __ext4_std_error() (Sashiko review); a truncate-up or same-size
  truncate that gets the -EINTR now returns it without reporting it. Now
  a two-patch series with new recipients.
- v1 described the interrupted path as truncate-up; a truncate in any
  direction whose EOF isn't block-aligned is affected.
- Link to v1: https://lore.kernel.org/r/20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev

---
Christopher Lusk (4):
      iomap: add a flags argument to iomap_zero_range()
      iomap: add IOMAP_KILLABLE
      ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing from the initialized size
      iomap: don't stop zeroing for a fatal signal unless requested

 Documentation/filesystems/iomap/design.rst     |  6 ++++++
 Documentation/filesystems/iomap/operations.rst | 10 +++++-----
 fs/ext4/inode.c                                |  2 +-
 fs/gfs2/bmap.c                                 |  2 +-
 fs/iomap/buffered-io.c                         | 16 ++++++++++------
 fs/iomap/trace.h                               |  3 ++-
 fs/ntfs/file.c                                 |  4 ++--
 fs/ntfs/inode.c                                |  3 ++-
 fs/ntfs/iomap.c                                |  2 +-
 fs/ntfs3/file.c                                |  8 +++++---
 fs/xfs/xfs_iomap.c                             |  2 +-
 include/linux/iomap.h                          |  4 +++-
 12 files changed, 39 insertions(+), 23 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261128-b4-ext4-eintr-d876d9f48256

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>


