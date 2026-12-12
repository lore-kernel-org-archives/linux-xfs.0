Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797103694;
	b=j24IYBje1kUL3PbwI+SIXGCsvz99twoDLPotZS6tRRI/BPKmk1dA279zg5hCk7KyoUwR
	 VCQd62buxRRaf9T+NQTpCt8rvY4TZRU5j1CC1woRxJFMXy8SNLSjJCvpI7m3VSTeJoUua
	 A1mMiZu3WtxNb0PADWt79JTgtkHJUvVh92AdYGEynBWYQpr/D0lIgEPd+GIzt5qTHdn2k
	 agUxHVQfrfYC9Q7kxBpYF3PbnrsQDGMpBLpkCFJ6YkdG7OXW2Mz89i1t51z/gsQJt7Vx+
	 IKiDFQIF8O1QHIW/qJdfw/KxBJsEekDJ6ye5o7CsaECizqb/lbZuN3YtKFfFhkvk2YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103694;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7GMJsWDK3DBOM1wAnfGeZQtJBF32SSZOxU2t8BXxl0M=;
	b=iBrvacND4RW5v6jfcFlxH0/A4ieO+OQWbT4k6wkC/IbyCRkM75HnMLqL4gDN0bJ8uncv
	 tq5eDsO4eHO8nPHYWPstnZwTHLksS6niKfYwQV4mqCEDcjNNfMIabHpSfQ2/z1loMumAF
	 Kj46sMyChMyq+Emz8zxkEKf4z7/gBrtkyU9uLrUEVh5lkbIJBpeK+48JQi09KW9MjlAcH
	 59UFGC3vXlXhe+YiHyGP2UmfcxJPkT72GzfLXUOrZ4/x1SM28MdmNnF6ZSGwPjDsAZyIM
	 +ulh7D+UJBCGTjWEknbEvk4mychxuI9SdBk4iuM+Ebu+VeKp/gGegUD5pEoKaKnIn8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDyu0v5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B9C606A33A;
	Sat, 12 Dec 2026 19:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDyu0v5M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797103694;
	b=zCNDa9GWTd0m64NUWCEfw1tjw71nEO2oZWkZpz5hRvHBtpeBzGIKfUi/L37PaoGz1hCt
	 Uote/CCoVlrTNt1P4GZEZH/9w8ubzGt271OFKw+9vvr+hZjonMG//FuMWLTOxW4y3NUuz
	 drOO35+Vy2OZ825o5wn7ibFYel5Uh+d1bhTEjhHsiUVqvPus/3Lp7fpfCbMRTrW2qY28U
	 wN1uf7elkoEFQ8PJ9wiwwtI/I/d5FiPHjo3DCfAXa/u5nKc/dki0fQj9sLQCA4tGWq5hv
	 3XAqFo0OLk86GNZrfPBIax4XkQfBEeDQwSK83lZEBWFP75TrAp/8/LZU5eon/SH/c/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797103694;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7GMJsWDK3DBOM1wAnfGeZQtJBF32SSZOxU2t8BXxl0M=;
	b=gApvR2zrG3rRU0QhK/GL3EO1XTNVG6EWE3iY5fQJrCqQPxBVp26x6pmc5UFwekROd2+9
	 k1llYaS269rAbXUTkcl30Fg55KJTwyU5Jgpiqx7NSUonOzvpVGTmtjkUi4+3Jm1e350Qa
	 lBIb4oI7+dha3QyVB8hiAVvdzESjHa/hT4F5GCgOGWUa0bmr3+2WgENeJ5xT6cTw2TIf/
	 sGQPfa6nGIiyK7MrppHnsqx5OxtmyOGhg/d+JTUYm+gqhcxWSL3GV0zEz5VK862meVPtt
	 5KKR2XWuZEaEBZhMFxCaHMmy+fFGNZWyKektjTIq+dzylnnnEBzE78xnCFTBByBbang==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 800C11F01565;
	Sat, 12 Dec 2026 19:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103694;
	bh=7GMJsWDK3DBOM1wAnfGeZQtJBF32SSZOxU2t8BXxl0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SDyu0v5MYSIU50fUgwAA6p4Q++un44S8L2l80jjxlSp0xJ3H/MFymvyFL3RUXBrwx
	 2YAZgtobc3V1m5FkDi+XPKJD4a87SfPHMpt/mXy7Hy3sMHobFBIAMzs7XMBJbZKQNg
	 uICty9a8I9KRe8dHg0/ZhBHe0tBjkB5bw79QcY9wrgoEb20jnyWx7Nb1TrGHdPIaxu
	 4J4nDpHGZukFroKjs8EkCP+7xPoNg9NUtxWY1aLX3NhhB/xMbHixF52QgFFRTrVjnv
	 HWemm6JzQKaCK1JHrBIXcz5ZkapEpnSRF28GorFDmTFCEs58kx9pLhf6eM53t1werl
	 Xwax4Lwm2YD2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C9D65303F;
	Sat, 12 Dec 2026 19:28:13 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Date: Sat, 12 Dec 2026 14:27:58 -0500
Subject: [PATCH v4 2/2] fs/dax: do not replace existing shared DAX entry on
 read faults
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
Message-Id: <20261212-dax-shared-read-v2-v4-2-3de41170dc3a@echophase.com>
References: <20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com>
In-Reply-To: <20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com>
To: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, 
 Goldwyn Rodrigues <rgoldwyn@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Shiyang Ruan <ruansy.fnst@fujitsu.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 linux-fsdevel@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ramon Nogueira <ramon@echophase.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797103692; l=5804;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=QUbKCJZ1xwrYebxKvo3T4dBprcQeevdSz492GRccAeQ=;
 b=Yc1bxS/EIS76DvfwM5xezC9uHyrqBQj/a48Jyt/1FWZLrqbGcQ4n6Emv0RU+4ToI6nFAVcSTa
 Dbl0da6hMrHAv4BDRnY2iE87qD5Lksof08uUeKYOyO30GU5XvSIBQQT
X-Developer-Key: i=ramon@echophase.com; a=ed25519;
 pk=tmzoYO1G402Qps9rZlcG4vaSDp0y0tqBrj+iSsGq93s=
X-Endpoint-Received: by B4 Relay for ramon@echophase.com/20261211 with
 auth_id=1837
X-Original-From: Ramon Nogueira <ramon@echophase.com>
Reply-To: ramon@echophase.com
Content-Transfer-Encoding: 7bit

From: Ramon Nogueira <ramon@echophase.com>

Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
shared") replaced the write-only cow check in dax_insert_entry() with
shared = iter->iomap.flags & IOMAP_F_SHARED so that
dax_associate_entry() receives shared=true on read faults of shared
extents as well as CoW write faults.

However, unmap_mapping_pages() and XArray entry replacement were also
switched from cow to shared. As a result, whenever a filesystem sets
IOMAP_F_SHARED on DAX read faults (such as XFS on reflinked extents via
xfs_read_iomap_begin()), every read fault on an already-populated entry
zaps all mappings of this file for that range and replaces the XArray
entry with an identical one.

Two processes (or distinct VMAs) reading the same page of a reflinked
DAX file then ping-pong: each read fault unmaps the other VMA's PTE,
causing repeated page faults, XArray entry lock contention, and TLB
shootdowns. Furthermore, a PTE read fault hitting an existing shared PMD
entry unmaps and overwrites the PMD entry with a PTE-flagged entry.

Keep shared for dax_associate_entry(), and restore cow = write && shared
to gate unmap_mapping_pages(), entry replacement of existing real
entries, and PAGECACHE_TAG_TOWRITE. First read faults on empty or zero
entries still enter the insertion branch and pass shared=true to
dax_associate_entry(), while subsequent read faults leave the existing
PTE or PMD entry and other mappings intact.

Note for stable backports: this patch depends on the preceding patch
("fs/dax: downgrade PMD entry on PTE CoW write fault"), because without
it a 4K CoW write into a PMD-mapped range leaves a stale order-0 entry
across the PMD's sibling slots, causing subsequent reads of other pages
in that PMD to fail with SIGBUS once read faults stop overwriting the
entry. Do not backport this patch alone to <= 6.14 without an adapted
backport of the preceding patch.

Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is shared")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.14
Signed-off-by: Ramon Nogueira <ramon@echophase.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
Changes in v4:
- Update stable tag to note dependency on Patch 1 for <= 6.14 backports;
  no code changes since v3.

Changes in v3:
- Comment wording only since v2 ("on a read fault" -> "on a non-CoW
  fault", per Sashiko review); Jan Kara's Reviewed-by retained.
- Note dependency on Patch 1 for stable backports.
---
 fs/dax.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 954828311376..2ee47832a4aa 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1197,8 +1197,8 @@ static bool dax_fault_is_synchronous(const struct iomap_iter *iter,
  * By this point grab_mapping_entry() (and dax_downgrade_pmd_entry() for PTE
  * CoW faults) has ensured that we have a locked entry of the appropriate size
  * so we don't have to worry about downgrading PMDs to PTEs.  If we happen to
- * be trying to insert a PTE and there is a PMD already in the tree, we will
- * skip the insertion and just dirty the PMD as appropriate.
+ * be trying to insert a PTE on a non-CoW fault and there is a PMD already in
+ * the tree, we will skip the insertion and just dirty the PMD as appropriate.
  */
 static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 		const struct iomap_iter *iter, void *entry, unsigned long pfn,
@@ -1209,11 +1209,12 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	bool write = iter->flags & IOMAP_WRITE;
 	bool dirty = write && !dax_fault_is_synchronous(iter, vmf->vma);
 	bool shared = iter->iomap.flags & IOMAP_F_SHARED;
+	bool cow = write && shared;
 
 	if (dirty)
 		__mark_inode_dirty(mapping->host, I_DIRTY_PAGES);
 
-	if (shared || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
+	if (cow || (dax_is_zero_entry(entry) && !(flags & DAX_ZERO_PAGE))) {
 		unsigned long index = xas->xa_index;
 		/* we are replacing a zero page with block mapping */
 		if (dax_is_pmd_entry(entry))
@@ -1225,7 +1226,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 
 	xas_reset(xas);
 	xas_lock_irq(xas);
-	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
+	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
 		void *old;
 
 		dax_disassociate_entry(entry, mapping, false);
@@ -1233,12 +1234,13 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 					vmf->address, shared);
 
 		/*
-		 * Only swap our new entry into the page cache if the current
-		 * entry is a zero page or an empty entry.  If a normal PTE or
-		 * PMD entry is already in the cache, we leave it alone.  This
-		 * means that if we are trying to insert a PTE and the
-		 * existing entry is a PMD, we will just leave the PMD in the
-		 * tree and dirty it if necessary.
+		 * Only swap our new entry into the page cache on a CoW write
+		 * fault, or if the current entry is a zero page or an empty
+		 * entry.  If a normal PTE or PMD entry is already in the cache
+		 * on a non-CoW fault, we leave it alone.  This means that if
+		 * we are trying to insert a PTE and the existing entry is a
+		 * PMD, we will just leave the PMD in the tree and dirty it if
+		 * necessary.
 		 */
 		old = dax_lock_entry(xas, new_entry);
 		WARN_ON_ONCE(old != xa_mk_value(xa_to_value(entry) |
@@ -1251,7 +1253,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	if (dirty)
 		xas_set_mark(xas, PAGECACHE_TAG_DIRTY);
 
-	if (write && shared)
+	if (cow)
 		xas_set_mark(xas, PAGECACHE_TAG_TOWRITE);
 
 	xas_unlock_irq(xas);

-- 
Git-157)


