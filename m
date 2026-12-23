Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798001720;
	b=GNfwuHZfy4nKsvJK3sze9YduazlIRKd1jpU7U4MYYLX4tMsuOyihURYMqgY6fHBMWJpN
	 R3SbaziNjHFgPmSdJZpEH5s9c04uBggrddg8RM0Sx1u3bavbuuriJ3rAVj1D8rSSj0fBo
	 m4GLlrRex52t1HNWOz0OPoiLVwR+0uj0jg4pDxjzid+RZ+AGoB4Z+SPdF0UyHbbIlP275
	 gyIPnGuI1t9FymO4YIH6l53uoRCWBeUc6gO7e9THlYNhEcBqvmJfauzd0x0hHKCLMdQ5Y
	 QqxW4QjM848QdYU3RhN83dd0beh/UFrjcV38dI13H7kcnrNQ3MQCGSNa3dsxEwv4GVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001720;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JWHLgDgdQXUAE5g5gGzoTvrDaI5wuCq78nB/6s02570=;
	b=A+ZiTtZNvdAfZvxmv2yBgYzd835PK9+D2D5aSSksn1pDkggVr2/cepk1DMoq9H+kMO9K
	 h6G2SXRHxNspa+Hz0dkkwcFIZjixIOAddMJitjy4nV0D2bvnY1e6NdcNjjsfJ6O4t7qzm
	 7vEEF+Anm+GCSf9dLVhpaX0VwSjdkZLfi5ETcdeA9ALklphJAHKmpAu2ThmHZli+09WF+
	 gCVwrMNbG6KhEWZeZFXDZMTBfI21ceMfHt0numicAseuRARH+yzhpNdWSlom82AxBjmgM
	 auRRel2kB3tyltN8X8Jp2MYreYU4JoBrLWKDpkrIRtcuM7sGyO4S3a9MisNoyRy/43w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0tyCbEk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35278606A31A;
	Wed, 23 Dec 2026 04:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0tyCbEk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798001720;
	b=PU1F2R1uLf0ne09ZqXa3C7q6C+Mg54x6UdkF2VWSWNjynX5c9bx1uf0sHF8NVDrRvCbS
	 HQkDclZXuu4jV8iH+Hg2sXBqGF3y2plNmIb37+5c/P63JnqxanaxJhdQtwYcpKFytGHJ2
	 leA2JlrbYmfGc1fd0pH6kzYkdLTZipPMA5hAYO3dWh0HqzBHbKVqez3l0SFdyhOfJQ2lN
	 NpbpTXj2iLl3/u9PRzP/b4jGVG/JAqjSC1Xl4cxmxxE7pikkg/eIu6gThTPLVai2rfX9T
	 u2poZbmV0TdmxD44xNmqa+K3BNu/NUMVgGjfsvjWt5buKn2lg7yZxDpu+HePcLCS18Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798001720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=JWHLgDgdQXUAE5g5gGzoTvrDaI5wuCq78nB/6s02570=;
	b=bB5sD2PA97kSM1aIh3r360Q3scekwU6MLZHGIWuL3FeQuRLK+rtfw6Rsc/0JguyCyNoc
	 e4cC4sIZiAYmBcDc8pfbnEcwmLUCA9nLqt1HrzPJaIKgs/foVQDc+ACx7bB3dtVcPMUIz
	 BUd9xah5/5Q22MBCFbwPAHQK2OW+vwGG0XAcnF05VLeCvm3pfi+KeaTyhmwEJdQvdRJ6l
	 SCfnPTrYQ4ToSq4XbINIOQCv3MLPdhyDQ3tn54kLrL5CveQchLlCayP2gCdtJKii49tOu
	 AyUneJAAJloRnajdQGFVBOAc+cvwXR4DC9floRfivxqmND6z/+VjxruecC9xOfB56qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 350731F000D9;
	Wed, 23 Dec 2026 04:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001720;
	bh=JWHLgDgdQXUAE5g5gGzoTvrDaI5wuCq78nB/6s02570=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=l0tyCbEkyQa6j06PLMYL2tenuxuXvH6SRNjRJBd1OEro3p06Lv22tJP95BXrvnC3I
	 4lurqF96LQXyVeMZ0k1jlp5akExcuqvmQS1DJW9U82+STG5AJl8f+D4z43e/xtYVqE
	 UJdTijt0JnizGNumIFx8Dd7j3xk/cQJz/37K0eY3IE2aMidWqGxHIaQtU7zNK9Av+1
	 +H06gZb9/RzW6zRkO/lmlyVn7/egWS23FyskE47Jl86/aY8S02RE88IwksyAh3JTT/
	 /GCyjLYaOE0g51DFZ2IUD3wBtP2rsNF/xT/M5Y4qKllXKa2v9YB8tpfnHkLBVKI4K1
	 wtiE+YWNugMFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A34156DD6;
	Wed, 23 Dec 2026 04:55:18 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 13:55:19 +0900
Subject: [PATCH] xfs: skip the left rmap neighbor search when there is none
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
Message-Id: <20261223-xfs-rmap-noleft-v1-1-deab5ce6313f@samsung.com>
X-B4-Tracking: v=1; b=H4sIADZUK2sC/x3MQQqAIBBA0avErBuwkSK6SrSQHGugVDQiCO+et
 HyL/1/InIQzTM0LiW/JEnxF1zaw7sZvjGKrgRQNHZHGx2VMp4now8HuQj06a7Qlq3oFtYqJnTz
 /cV5K+QBM+P9BYQAAAA==
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Eric Sandeen <sandeen@redhat.com>, 
 Jianyun Gao <jianyungao89@gmail.com>, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798001718; l=11909;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=xjZgGBAxNrhl8f1mOFEDRhuqreLw2Ohl/dsV9Zz8iEc=;
 b=l+fvm6iQ9rQQTAZxaVdbArPK/A0Dq7Ieub8wXfy2W2KDtJSDS0D6xWCvEJlSxqkiaiklboH7G
 X1t8ZExVd+2C0QO1fN0PvLXvfEdJgqjEJGVgSVF5Ercfiu+iFBSW08w
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Cloning a fragmented file spends a quarter of its CPU time searching the
rmapbt for a left neighbor to merge with. The extent map already shows
whether there is one.

When filling a hole, skip the search if there is none. Do this only for
files created with the current in-core inode. For an inode read from
disk, repair may have zapped the data fork and left its rmap records
behind.

Median FICLONE time in ms. The source has 1000 written 4KiB extents with
holes between them. 32 vCPU guest, memory-backed null_blk:

                                       before    after
  1 clone                                9.24     7.02
  1 clone, 1000 others exist            19.54    14.85
  100 clones at once                   599.30   468.63
  1 clone into a file read from disk     9.51     9.44

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
I looked at this because VMs and sandboxes are often started from clones
of one image, many at the same time.

Delalloc conversion still does the search.

Tested with the fstests groups clone, rmap, fsr, swapext and fiexchange,
with and without XFS_DEBUG, and shutdown, recoveryloop, log and
online_repair with XFS_DEBUG. Only generic/794 fails, also without the
patch. It syncs only the block that it appends, and XFS does not write
out the zeroed old EOF block with it.
---
 fs/xfs/libxfs/xfs_bmap.c | 19 +++++++++++--------
 fs/xfs/libxfs/xfs_rmap.c | 46 ++++++++++++++++++++++++++++++++--------------
 fs/xfs/libxfs/xfs_rmap.h |  4 +++-
 fs/xfs/scrub/trace.h     |  1 +
 fs/xfs/xfs_inode.c       |  1 +
 fs/xfs/xfs_inode.h       |  8 ++++++++
 fs/xfs/xfs_rmap_item.c   |  2 ++
 fs/xfs/xfs_trace.h       |  1 +
 8 files changed, 59 insertions(+), 23 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index f2627ec2dd2..749d6644ddd 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -1934,7 +1934,7 @@ xfs_bmap_add_extent_delay_real(
 
 	/* add reverse mapping unless caller opted out */
 	if (!(bma->flags & XFS_BMAPI_NORMAP))
-		xfs_rmap_map_extent(bma->tp, bma->ip, whichfork, new);
+		xfs_rmap_map_extent(bma->tp, bma->ip, whichfork, new, false);
 
 	/* convert to a btree if necessary */
 	if (xfs_bmap_needs_btree(bma->ip, whichfork)) {
@@ -2525,6 +2525,7 @@ xfs_bmap_add_extent_hole_real(
 	int			rval=0;	/* return value (logging flags) */
 	uint32_t		state = xfs_bmap_fork_to_state(whichfork);
 	struct xfs_bmbt_irec	old;
+	bool			left_adj;
 
 	ASSERT(!isnullstartblock(new->br_startblock));
 	ASSERT(!cur || !(cur->bc_flags & XFS_BTREE_BMBT_WASDEL));
@@ -2552,14 +2553,16 @@ xfs_bmap_add_extent_hole_real(
 
 	/*
 	 * We're inserting a real allocation between "left" and "right".
-	 * Set the contiguity flags.  Don't let extents get too large.
+	 * Set the contiguity flags.  Don't let extents get too large. Rmap
+	 * records can be longer, so left_adj does not depend on the length.
 	 */
-	if ((state & BMAP_LEFT_VALID) && !(state & BMAP_LEFT_DELAY) &&
+	left_adj = (state & BMAP_LEFT_VALID) && !(state & BMAP_LEFT_DELAY) &&
 	    left.br_startoff + left.br_blockcount == new->br_startoff &&
 	    left.br_startblock + left.br_blockcount == new->br_startblock &&
 	    left.br_state == new->br_state &&
-	    left.br_blockcount + new->br_blockcount <= XFS_MAX_BMBT_EXTLEN &&
-	    xfs_bmap_same_rtgroup(ip, whichfork, &left, new))
+	    xfs_bmap_same_rtgroup(ip, whichfork, &left, new);
+	if (left_adj &&
+	    left.br_blockcount + new->br_blockcount <= XFS_MAX_BMBT_EXTLEN)
 		state |= BMAP_LEFT_CONTIG;
 
 	if ((state & BMAP_RIGHT_VALID) && !(state & BMAP_RIGHT_DELAY) &&
@@ -2711,7 +2714,7 @@ xfs_bmap_add_extent_hole_real(
 
 	/* add reverse mapping unless caller opted out */
 	if (!(flags & XFS_BMAPI_NORMAP))
-		xfs_rmap_map_extent(tp, ip, whichfork, new);
+		xfs_rmap_map_extent(tp, ip, whichfork, new, !left_adj);
 
 	/* convert to a btree if necessary */
 	if (xfs_bmap_needs_btree(ip, whichfork)) {
@@ -5534,7 +5537,7 @@ xfs_bmse_merge(
 	xfs_rmap_unmap_extent(tp, ip, whichfork, got);
 	memcpy(&new, got, sizeof(new));
 	new.br_startoff = left->br_startoff + left->br_blockcount;
-	xfs_rmap_map_extent(tp, ip, whichfork, &new);
+	xfs_rmap_map_extent(tp, ip, whichfork, &new, false);
 	return 0;
 }
 
@@ -5578,7 +5581,7 @@ xfs_bmap_shift_update_extent(
 
 	/* update reverse mapping */
 	xfs_rmap_unmap_extent(tp, ip, whichfork, &prev);
-	xfs_rmap_map_extent(tp, ip, whichfork, got);
+	xfs_rmap_map_extent(tp, ip, whichfork, got, false);
 	return 0;
 }
 
diff --git a/fs/xfs/libxfs/xfs_rmap.c b/fs/xfs/libxfs/xfs_rmap.c
index ecd81b24c77..26026d79d84 100644
--- a/fs/xfs/libxfs/xfs_rmap.c
+++ b/fs/xfs/libxfs/xfs_rmap.c
@@ -2305,13 +2305,14 @@ xfs_rmap_map_shared(
 	xfs_agblock_t			bno,
 	xfs_extlen_t			len,
 	bool				unwritten,
-	const struct xfs_owner_info	*oinfo)
+	const struct xfs_owner_info	*oinfo,
+	bool				noleft)
 {
 	struct xfs_mount		*mp = cur->bc_mp;
 	struct xfs_rmap_irec		ltrec;
 	struct xfs_rmap_irec		gtrec;
 	int				have_gt;
-	int				have_lt;
+	int				have_lt = 0;
 	int				error = 0;
 	int				i;
 	uint64_t			owner;
@@ -2324,13 +2325,15 @@ xfs_rmap_map_shared(
 	trace_xfs_rmap_map(cur, bno, len, unwritten, oinfo);
 
 	/* Is there a left record that abuts our range? */
-	error = xfs_rmap_find_left_neighbor(cur, bno, owner, offset, flags,
-			&ltrec, &have_lt);
-	if (error)
-		goto out_error;
-	if (have_lt &&
-	    !xfs_rmap_is_mergeable(&ltrec, owner, flags))
-		have_lt = 0;
+	if (!noleft) {
+		error = xfs_rmap_find_left_neighbor(cur, bno, owner, offset,
+				flags, &ltrec, &have_lt);
+		if (error)
+			goto out_error;
+		if (have_lt &&
+		    !xfs_rmap_is_mergeable(&ltrec, owner, flags))
+			have_lt = 0;
+	}
 
 	/* Is there a right record that abuts our range? */
 	error = xfs_rmap_lookup_eq(cur, bno + len, len, owner, offset + len,
@@ -2470,7 +2473,7 @@ xfs_rmap_map_raw(
 	return xfs_rmap_map_shared(cur, rmap->rm_startblock,
 			rmap->rm_blockcount,
 			rmap->rm_flags & XFS_RMAP_UNWRITTEN,
-			&oinfo);
+			&oinfo, false);
 }
 
 struct xfs_rmap_query_range_info {
@@ -2544,7 +2547,9 @@ __xfs_rmap_finish_intent(
 	case XFS_RMAP_MAP:
 		return xfs_rmap_map(rcur, bno, len, unwritten, oinfo);
 	case XFS_RMAP_MAP_SHARED:
-		return xfs_rmap_map_shared(rcur, bno, len, unwritten, oinfo);
+	case XFS_RMAP_MAP_NOLEFT:
+		return xfs_rmap_map_shared(rcur, bno, len, unwritten, oinfo,
+				op == XFS_RMAP_MAP_NOLEFT);
 	case XFS_RMAP_FREE:
 	case XFS_RMAP_UNMAP:
 		return xfs_rmap_unmap(rcur, bno, len, unwritten, oinfo);
@@ -2702,7 +2707,8 @@ xfs_rmap_map_extent(
 	struct xfs_trans	*tp,
 	struct xfs_inode	*ip,
 	int			whichfork,
-	struct xfs_bmbt_irec	*PREV)
+	struct xfs_bmbt_irec	*PREV,
+	bool			noleft)
 {
 	enum xfs_rmap_intent_type type = XFS_RMAP_MAP;
 	bool			isrt = xfs_ifork_is_realtime(ip, whichfork);
@@ -2710,8 +2716,20 @@ xfs_rmap_map_extent(
 	if (!xfs_rmap_update_is_needed(tp->t_mountp, whichfork))
 		return;
 
-	if (whichfork != XFS_ATTR_FORK && xfs_is_reflink_inode(ip))
-		type = XFS_RMAP_MAP_SHARED;
+	/*
+	 * If no left neighbor in the extent map continues this mapping, the
+	 * rmapbt has none either when this update runs: the ILOCK of a reflink
+	 * file is held until then, and no transaction maps or unmaps blocks
+	 * directly after queueing a deferred map. Trust this only for files
+	 * created with this in-core inode. For an inode read from disk, repair
+	 * may have zapped the data fork and left its rmap records behind.
+	 */
+	if (whichfork != XFS_ATTR_FORK && xfs_is_reflink_inode(ip)) {
+		if (noleft && xfs_iflags_test(ip, XFS_ICREATED))
+			type = XFS_RMAP_MAP_NOLEFT;
+		else
+			type = XFS_RMAP_MAP_SHARED;
+	}
 
 	__xfs_rmap_add(tp, type, I_INO(ip), isrt, whichfork, PREV);
 }
diff --git a/fs/xfs/libxfs/xfs_rmap.h b/fs/xfs/libxfs/xfs_rmap.h
index 4afa33575ce..d4963c4fa4e 100644
--- a/fs/xfs/libxfs/xfs_rmap.h
+++ b/fs/xfs/libxfs/xfs_rmap.h
@@ -154,6 +154,7 @@ int xfs_rmap_query_all(struct xfs_btree_cur *cur, xfs_rmap_query_range_fn fn,
 enum xfs_rmap_intent_type {
 	XFS_RMAP_MAP,
 	XFS_RMAP_MAP_SHARED,
+	XFS_RMAP_MAP_NOLEFT,	/* MAP_SHARED without a left neighbor */
 	XFS_RMAP_UNMAP,
 	XFS_RMAP_UNMAP_SHARED,
 	XFS_RMAP_CONVERT,
@@ -165,6 +166,7 @@ enum xfs_rmap_intent_type {
 #define XFS_RMAP_INTENT_STRINGS \
 	{ XFS_RMAP_MAP,			"map" }, \
 	{ XFS_RMAP_MAP_SHARED,		"map_shared" }, \
+	{ XFS_RMAP_MAP_NOLEFT,		"map_noleft" }, \
 	{ XFS_RMAP_UNMAP,		"unmap" }, \
 	{ XFS_RMAP_UNMAP_SHARED,	"unmap_shared" }, \
 	{ XFS_RMAP_CONVERT,		"cvt" }, \
@@ -184,7 +186,7 @@ struct xfs_rmap_intent {
 
 /* functions for updating the rmapbt based on bmbt map/unmap operations */
 void xfs_rmap_map_extent(struct xfs_trans *tp, struct xfs_inode *ip,
-		int whichfork, struct xfs_bmbt_irec *imap);
+		int whichfork, struct xfs_bmbt_irec *imap, bool noleft);
 void xfs_rmap_unmap_extent(struct xfs_trans *tp, struct xfs_inode *ip,
 		int whichfork, struct xfs_bmbt_irec *imap);
 void xfs_rmap_convert_extent(struct xfs_mount *mp, struct xfs_trans *tp,
diff --git a/fs/xfs/scrub/trace.h b/fs/xfs/scrub/trace.h
index 6b14b149b60..7c290e4f0dc 100644
--- a/fs/xfs/scrub/trace.h
+++ b/fs/xfs/scrub/trace.h
@@ -139,6 +139,7 @@ TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTREFCBT);
 
 TRACE_DEFINE_ENUM(XFS_RMAP_MAP);
 TRACE_DEFINE_ENUM(XFS_RMAP_MAP_SHARED);
+TRACE_DEFINE_ENUM(XFS_RMAP_MAP_NOLEFT);
 TRACE_DEFINE_ENUM(XFS_RMAP_UNMAP);
 TRACE_DEFINE_ENUM(XFS_RMAP_UNMAP_SHARED);
 TRACE_DEFINE_ENUM(XFS_RMAP_CONVERT);
diff --git a/fs/xfs/xfs_inode.c b/fs/xfs/xfs_inode.c
index 0584ad11f92..0e30b6d5535 100644
--- a/fs/xfs/xfs_inode.c
+++ b/fs/xfs/xfs_inode.c
@@ -605,6 +605,7 @@ xfs_icreate(
 	ASSERT(ip != NULL);
 	xfs_trans_ijoin(tp, ip, 0);
 	xfs_inode_init(tp, args, ip);
+	xfs_iflags_set(ip, XFS_ICREATED);
 
 	/* now that we have an i_mode we can setup the inode structure */
 	xfs_setup_inode(ip);
diff --git a/fs/xfs/xfs_inode.h b/fs/xfs/xfs_inode.h
index b16eee99b56..58ae644abe7 100644
--- a/fs/xfs/xfs_inode.h
+++ b/fs/xfs/xfs_inode.h
@@ -428,6 +428,14 @@ static inline bool xfs_inode_can_sw_atomic_write(const struct xfs_inode *ip)
  */
 #define XFS_IREMAPPING		(1U << 15)
 
+/*
+ * The file was created with this in-core inode, not read from disk. Its rmap
+ * records match its in-core extent maps when no deferred update is pending,
+ * unless repair had zapped the data fork of an earlier file with this inode
+ * number. Recycling the inode keeps the maps and this flag.
+ */
+#define XFS_ICREATED		(1U << 16)
+
 /* All inode state flags related to inode reclaim. */
 #define XFS_ALL_IRECLAIM_FLAGS	(XFS_IRECLAIMABLE | \
 				 XFS_IRECLAIM | \
diff --git a/fs/xfs/xfs_rmap_item.c b/fs/xfs/xfs_rmap_item.c
index be2d5d6fe86..f0a2896d5bc 100644
--- a/fs/xfs/xfs_rmap_item.c
+++ b/fs/xfs/xfs_rmap_item.c
@@ -303,6 +303,8 @@ xfs_rmap_update_log_item(
 		map->me_flags |= XFS_RMAP_EXTENT_MAP;
 		break;
 	case XFS_RMAP_MAP_SHARED:
+	case XFS_RMAP_MAP_NOLEFT:
+		/* Recovery always searches, so NOLEFT is not logged. */
 		map->me_flags |= XFS_RMAP_EXTENT_MAP_SHARED;
 		break;
 	case XFS_RMAP_UNMAP:
diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 2508b2872d3..880fc17a2b7 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -3401,6 +3401,7 @@ DEFINE_EVENT(xfs_rmapbt_class, name, \
 
 TRACE_DEFINE_ENUM(XFS_RMAP_MAP);
 TRACE_DEFINE_ENUM(XFS_RMAP_MAP_SHARED);
+TRACE_DEFINE_ENUM(XFS_RMAP_MAP_NOLEFT);
 TRACE_DEFINE_ENUM(XFS_RMAP_UNMAP);
 TRACE_DEFINE_ENUM(XFS_RMAP_UNMAP_SHARED);
 TRACE_DEFINE_ENUM(XFS_RMAP_CONVERT);

---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261223-xfs-rmap-noleft-38fda3d2d050

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


