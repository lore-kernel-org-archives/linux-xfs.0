Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094670;
	b=zfd2BcoDK9RHchl5K1wS3/K4Ul/496q/ILemZx2sebf3hDPypd82Sl5v6OEEgj6ByVfR
	 QPes3qYO0U0A4+xk1IN/VADdRiGRP3GEDz1gu+S31VAIBz+XijDhYuy6rN7MDFSW34eQj
	 8O4viy2R8Jwd2xkGESzTBEG/t0AanYV4gVuqVLEdYZHDM9uzFw6tCL0WVAhieNzhuKDOk
	 wSvg04jPSAsHNmzOv5kuMic9BvyDTfwIMcU8fH6G7ZxhUItwxBmX5YaKxZqIa8cGeNMRm
	 Nfic/2ayiT/3Sz0Cq4mKFvRhGz+xoSR3MDZGgl87ViZXvXvRV/pFPGd7RUg2C+awaww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094670;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L61NbqpPm2h0o/54dMAXRltQgnlvfj0tris6K3wqrH0=;
	b=0o/3/EE1sWop0bmon3Bzz62vII5iQaA+0AtJIECifntcKxvIbFydNDRxvejEMnnCe30b
	 hN7823OVEz5PZZGqSrkwj9/XwSQvZoCOuDkX6McZ+OeCxTPYV7bU5zlbM8l7VX8dqN2ae
	 V82JKgoIGHKZiRZsJQkMEzhHKYp2KTARFTGr58lq0/K8EvpYXQ4YrFGAkkMe/VYP7UtQP
	 Nih+ZzaIga+djpUK7kvDvCz1P20POwdAZDtmJDjPboMRSmwe/jDEgWnThGV3mEvFDkG/d
	 J0jFqnIMwCZd1FOrZBwWOEqzpQ+5k+B8XMlATHNVo8AnhJP1vNOTj17r+w4yV3PG8Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hepoa1Bf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1D5606A325;
	Sat, 12 Dec 2026 16:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hepoa1Bf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797094670;
	b=NrwaYtW5zIw2qWtTDGhv2t+QSk5pJU7af/O0Lhygfrdfjgr/yTWoQAK9ad77nTlBAH/+
	 YTAI3CWrhQSZ6xbg1hgJKuZlknhnK4TZWNzm4yv4tgBzPRapH5LC57vD6SNH4MnT6b4bj
	 YHnrCqdKM/gutqxECbdWnlKnRGD3vurYshQmYxUxLCaOvW9FO/e3tUzY0x5wRVTgCiuAP
	 koy+gQ2qGulWVM3TCVwTFRd3kyKCbYjfnUHlhHe44DvqX9CNTkOkP7mNjgsjzGgBHIIPl
	 yrXlENPnPGE4qM5KqfffMDdv7elDT9y6gFdTQmhQH+vxZiO31II9dKVc6NuLL7uxh0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797094670;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L61NbqpPm2h0o/54dMAXRltQgnlvfj0tris6K3wqrH0=;
	b=ImmhLsiBnZUeiM5s+FGUHtnYPYsAWurBsvqrFUIUjUEU1lK7WTAl3DjKYksb6ZXL3Gdp
	 rCLlqHxb8t0ObAzqZI4f5R4yZbjvVKKWUsrilAbzzHcKiUnlNvpOiPvCo2gxxsaN7MflF
	 jscJdgVas62y9ZeOfaKdxcNOfsgvJnFb4oq2HcZNzoZgJuw9WInr/bhS1kzzuTC3naxo/
	 yzNJbokc4QElrsxN/CQM3tNtCZXDXsknT8gknN2vC4Lcxe15sr5XVUlZoapxFWl9kzsb6
	 XxoB1JXw3JlRN+BT/pozPQ4fn60qciJ47tk/tG/GBGM47IgU9tf84ZQvK0C0sDFRhCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D92361F01564;
	Sat, 12 Dec 2026 16:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094670;
	bh=L61NbqpPm2h0o/54dMAXRltQgnlvfj0tris6K3wqrH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hepoa1BfZZRc5ISdPmhhbTVseQpNlNBT/QLbsw/D7sfbXmkxs6iaAAONRMzrA/Hpb
	 nU1VSGZooPOKv6+26AC8I6YwMl5SilTpmK7A4pMrJOTiaBKFiLqLE0fC2NCCj4mSIC
	 FodhFdO+BMGXiI6lF0lbg3ennWFbm+oAxPEPbgGIEKemSt/rPxPTmM2FjOQ4sy6K5V
	 r13JDmdT+L60zI21WzY0pEGPvkzspd6XifLFUpmhqVdRmgJrw8GYK81NYgPWSofGk4
	 EbgH0k3R5QtiNmKt+LaFRNca91gXjgyD/vMM5PmSoQCLGC9xnjejEiPhLeiDrYpzW/
	 /5Oy5HDX/btaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63D8752FAC;
	Sat, 12 Dec 2026 16:57:49 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Date: Sat, 12 Dec 2026 11:57:49 -0500
Subject: [PATCH v3 2/2] fs/dax: do not replace existing shared DAX entry on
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
Message-Id: <20261212-dax-shared-read-v2-v3-2-16e3fcd7d492@echophase.com>
References: <20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com>
In-Reply-To: <20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com>
To: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>, 
 Ritesh Harjani <riteshh@linux.ibm.com>, 
 Goldwyn Rodrigues <rgoldwyn@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Shiyang Ruan <ruansy.fnst@fujitsu.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ramon Nogueira <ramon@echophase.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797094668; l=5537;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=o/3L8/qmSSsXIdcHiQEGX9NR/OXmUY1GPL2MEU3SgdA=;
 b=OO8WmgjLOOwpYedjXwvZeBkrrlnnYQls0loqo8g+d5JK2Jljl6+BUjuj8cHmvdm3dX3SSfiZB
 E8vkKA/Y6VwDzAyU0Ghg3fkt/TYZVcHzCezpPId6xsVdm3CZG+sd/ZW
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
entry.

Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is shared")
Cc: stable@vger.kernel.org # v6.2+
Signed-off-by: Ramon Nogueira <ramon@echophase.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
Changes in v3:
- Comment wording only since v2 ("on a read fault" -> "on a non-CoW
  fault", per Sashiko review); Jan Kara's Reviewed-by retained.
- Note dependency on Patch 1 for stable backports.
---
 fs/dax.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index caac1b238f5b..28672742a9e3 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1127,8 +1127,8 @@ static bool dax_fault_is_synchronous(const struct iomap_iter *iter,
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
@@ -1139,11 +1139,12 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
@@ -1155,7 +1156,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 
 	xas_reset(xas);
 	xas_lock_irq(xas);
-	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
+	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
 		void *old;
 
 		dax_disassociate_entry(entry, mapping, false);
@@ -1163,12 +1164,13 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
@@ -1181,7 +1183,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	if (dirty)
 		xas_set_mark(xas, PAGECACHE_TAG_DIRTY);
 
-	if (write && shared)
+	if (cow)
 		xas_set_mark(xas, PAGECACHE_TAG_TOWRITE);
 
 	xas_unlock_irq(xas);

-- 
Git-157)


