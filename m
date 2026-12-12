Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797103694;
	b=NUkheHhGrzSToI3YHz9LIScT+AiEyFuXRWflPAqpBobv5iqpwgwvQwB2qVSXPSeyE19L
	 qr0HR0L//vxty6BEqSPAI8O9k+iIInjouVkUWBme7yqHBGJWHHx/4NCndN/R1IsCAZope
	 jQVWLqTopHFpVhWz8GTgwUyWZy8w1yN/cvQCEyfafOXJG9GGEdMq22f87Qm/ZidnOGgU3
	 ePie6HyMCLZJbgaTovU9O9TKWeBGNWFTxh0rioKbtKZHoTh/7XVRw5V0O/8+ZxcCVjWfZ
	 M1DXe2axllGgjTgeoRBAONyFfJZbK9N9d9Yewi8367yDVk8i7XvaUBTuye2tVMa7L5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103694;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byun+lmxsDtveicZOYigp+65wTP/GmLibACQxuRrRtI=;
	b=1F0M93RB3VUCJ4weYZFKPSgUhxtlcgMxFwzSeJjmK19hjBGEuomYyvyX5FIUB9NRgaZ8
	 4IoJ+tLLic41sG90lJPfMBiWVmFPQhpw77RhR4auqRuAoXByz1+vaqPayJjWqNPS1G2Mp
	 WIxKjfbjb+NS5A/U5Obd4OHYceCWHY1h/TIomfA/Ny1DFSPeAS8TZZbnh5CWuv+tfzqur
	 xLapkLJi2oGdbfjaoquXVXsn+pgTsIBSRey4oJYYbPskrE2N1s6oUk1XrY1+0VjVyzOI0
	 YWgpFdlKfg76PfehDG12VV2pzzQsYdpWYH8N0MUB3pWWd7ffjJsgnvOTzMMcL6T+WzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUVJef5V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FA5606A32D;
	Sat, 12 Dec 2026 19:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUVJef5V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797103694;
	b=BnlTAjJFE0ot2RW/Dsr0oa7nj4Ty+qW4WX7mbjkjj06f6i+6VcEOu12JbxlEdMB48dgj
	 WTwIACKJYPsPk/zzmmbkBkau2rnnmMogUtVtj41fCBOAAH0XB2KhyHnJxOzWAPudV4ERQ
	 ZaRcPybYttKyPSB7buUG7Y/SR0eloe0DS00CFl3/rO74ee4nmNtnSBHvyHRwcOQDGA8oz
	 W94BfE5iszGNFh2f6gNnBX6NiHyXTRIaVyXC3LgxIROQdyfGT2p+CYONZ8czqN9lLeb8c
	 hlD0QfnyNBSkyh4yt3+tMfNDkvV5Dbqb5usAhMs65Ue+Ln/8JEFwDSBt80fCmUmlqBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797103694;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byun+lmxsDtveicZOYigp+65wTP/GmLibACQxuRrRtI=;
	b=Jdamz51ezXB/YpYqgNiRPgWDH2fsA5cv59MwjxhL+fp3rm3ytmvo2Kiy6pbxgaTYlxQi
	 Lic0lOiXhnpALBxOGksNuuf5znu0v8ddK8wCADJIcM+JVri1w+T1KYWjP+lsk8Chenl1n
	 pAMAeuQwh2MBRBBFGtu/h8+ZFaXJnYDJAomHasRll6KGfoVO4aEqwbROaLGYKoIwh7e9n
	 8IYozSPOTlQ0Q1L0V98cbOHWwEODGYPJ+UuIlKKSlYmRG4JKicVtGqmc67NgW6USWWrn1
	 79arhP/+wXPRRSpO57BjTfyBerO2X7WHe3wBe63t8i+yLh43Gqhf9zyYAcUh69h+gUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 520601F01562;
	Sat, 12 Dec 2026 19:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103694;
	bh=byun+lmxsDtveicZOYigp+65wTP/GmLibACQxuRrRtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JUVJef5VQH2B+VptGrD+kFM8VrHmnRQoNjX84RvJzFIGcJAxJsgHiUOouW3yYsMKF
	 9GoWWhGwLbsSruy3Zg1qpW0yS59TA43/8Hf5hKC8gTwTiqomQIkueOT+/uZBVgAZ+4
	 edJbWuHPfWRwyCkANNSJidGXoWFFk5XEsRuAC4skyAyx+n0EBj+hfzZ6/2ahdQYw2b
	 zSnYXahIX+w0JUltbGgmxz57z3sDEBY3UrQUjZup3rcC5E0XlYm9zVQoNxb+KYPkY1
	 vaAfOUwtUsiZHgL6ir2yCA36Q/EWswRlXRShUt4Kt9KHTyxO0O31ThqfE2OxtbuAIK
	 qmxHzbXMY6I/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0EDE5302A;
	Sat, 12 Dec 2026 19:28:12 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Date: Sat, 12 Dec 2026 14:27:57 -0500
Subject: [PATCH v4 1/2] fs/dax: downgrade PMD entry on PTE CoW write fault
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
Message-Id: <20261212-dax-shared-read-v2-v4-1-3de41170dc3a@echophase.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797103692; l=11068;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=suKY59fLoZA1RxekNpuVz8FCOKbN8WJfYgF2hikar1Y=;
 b=NRiypcu8GOM1ZvJh/mVoqmtvzabCTTdgnXxtBJuFByGtKHCIErTX78IApvq34PGBCXlZwSWEs
 Q86JRMAG+RUAcdL75XZbTAHS9kVDR2bCiEFtFxv8Jh7SOtDoGBs0ozK
X-Developer-Key: i=ramon@echophase.com; a=ed25519;
 pk=tmzoYO1G402Qps9rZlcG4vaSDp0y0tqBrj+iSsGq93s=
X-Endpoint-Received: by B4 Relay for ramon@echophase.com/20261211 with
 auth_id=1837
X-Original-From: Ramon Nogueira <ramon@echophase.com>
Reply-To: ramon@echophase.com
Content-Transfer-Encoding: 7bit

From: Ramon Nogueira <ramon@echophase.com>

Commit e5d6df73302c ("fsdax: replace mmap entry in case of CoW") taught
dax_insert_entry() to replace an existing XArray entry on a CoW write
fault. However, grab_mapping_entry(&xas, mapping, 0) only downgrades PMD
zero and empty entries; a real PMD entry (multi-index order PMD_ORDER
spanning PG_PMD_NR indices) is returned intact.

When a PTE CoW write fault hits an existing PMD entry (for example after
dax_iomap_pmd_fault() falls back to PTEs, or through a non-PMD-aligned
VMA), dax_insert_entry() calls dax_lock_entry(xas, new_entry) with an
order-0 xas and an order-0 new_entry without first removing the
multi-index PMD entry via xas_store(xas, NULL). In xas_store(), this
overwrites the canonical slot of the multi-index PMD entry while leaving
its sibling slots pointing at it, so all PG_PMD_NR indices in the PMD
range resolve to the order-0 CoW entry:

- mapping->nrpages remains inflated by PG_PMD_NR - 1, triggering
  BUG_ON(inode->i_data.nrpages) in clear_inode() on eviction/unmount.
- Waiters sleeping on the PMD waitqueue hash key are missed when the
  replaced entry (now lacking DAX_PMD) is unlocked at a non-zero offset.
- Subsequent read faults on other pages in the same PMD range load the
  stale CoW entry via its sibling pointer instead of their own PFN.
  Previously, because dax_insert_entry() replaced entries on shared read
  faults too, reading another page triggered WARN_ON_ONCE(folio_ref_count)
  in dax_folio_put() or SIGBUS depending on the CoW offset. Once shared
  read faults stop replacing existing entries (in the next patch), any
  read of another page in the PMD fails with VM_FAULT_SIGBUS because
  dax_fault_iter() increments the wrong folio's refcount and
  vmf_insert_page_mkwrite() rejects the unreferenced target page.

Note that the shared read-fault variant of the same PMD-to-PTE overwrite,
introduced by commit c6f0b395b211 ("fsdax,xfs: set the shared flag when
file extent is shared"), remains until the following patch.

Add dax_downgrade_pmd_entry() and call it from dax_fault_iter() before
dax_insert_entry() when a PTE CoW write fault encounters a real PMD
entry:

- Hold dax_read_lock() and verify dax_alive(dax_dev) across the
  downgrade's unmap, flush (if marked PAGECACHE_TAG_DIRTY or
  PAGECACHE_TAG_TOWRITE), and dax_disassociate_entry() calls, serializing
  the downgrade itself against concurrent kill_dax() and memunmap_pages().
- Split the locked PMD entry in place down to order-0 using
  xas_try_split() + xas_try_split_min_order(), keeping every split slot
  locked with the original DAX_PMD entry until the shift-0 leaf slot for
  xas->xa_index exists. xas_try_split() is used rather than
  xas_split_alloc()/xas_split() because xas_split_alloc() cannot split
  orders >= 2 * XA_CHUNK_SHIFT (such as arm64 64K-page PMDs of order 13
  when XA_CHUNK_SHIFT is 6) and allocates leaf nodes for all chunks in
  the PMD range rather than only the path to xas->xa_index.
  If GFP_NOWAIT allocation hits -ENOMEM, all indices in the PMD range
  remain locked while xas_nomem() allocates a node; on fatal OOM,
  xas_store() restores the original order-PMD_ORDER locked entry with
  zero allocations.
- Under the final i_pages lock section, disassociate the old PMD folio,
  install a locked order-0 DAX_EMPTY entry at xas->xa_index, clear all
  other split slots in the PMD range, update mapping->nrpages, and wake
  all PMD waiters.

Doing the split in place avoids aborting a live CoW iomap on the normal
or allocation-retry path (fatal OOM or a dead DAX device still fails the
fault like every other dax_fault_iter() error), and avoids dropping
i_pages.xa_lock with the PMD range empty (which would let waiting PMD
faults re-install a PMD and livelock).

Note for stable backports: this patch uses xas_try_split() (introduced
in v6.15) and needs adjustments for <= 6.14.

Fixes: e5d6df73302c ("fsdax: replace mmap entry in case of CoW")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.14
Reported-by: Alison Schofield <alison.schofield@intel.com>
Closes: https://lore.kernel.org/all/axyBOB8STos-bqxS@aschofie-mobl2.lan/
Signed-off-by: Ramon Nogueira <ramon@echophase.com>
---
 fs/dax.c | 152 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 146 insertions(+), 6 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..954828311376 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -675,7 +675,9 @@ void dax_unlock_mapping_entry(struct address_space *mapping, pgoff_t index,
  *
  * The exception to this downgrade path is for PMD entries that have
  * real storage backing them.  We will leave these real PMD entries in
- * the tree, and PTE writes will simply dirty the entire PMD entry.
+ * the tree for non-CoW faults, and non-CoW PTE writes will simply dirty
+ * the entire PMD entry.  PTE CoW write faults downgrade real PMD entries
+ * via dax_downgrade_pmd_entry().
  *
  * Note: Unlike filemap_fault() we don't honor FAULT_FLAG_RETRY flags. For
  * persistent memory the benefit is doubtful. We can add that later if we can
@@ -771,6 +773,135 @@ static void *grab_mapping_entry(struct xa_state *xas,
 	return xa_mk_internal(VM_FAULT_FALLBACK);
 }
 
+/*
+ * Downgrade an existing locked real PMD entry to a locked order-0 DAX_EMPTY
+ * entry at xas->xa_index before inserting a PTE CoW entry, so xas_store()
+ * does not overwrite a multi-index PMD entry with an order-0 entry while
+ * leaving sibling slots and mapping->nrpages stale.  grab_mapping_entry(xas,
+ * mapping, 0) already downgrades zero and empty PMD entries, so *@entryp
+ * always refers to a real PFN.
+ *
+ * Split the entry in place with xas_try_split() while keeping all split
+ * slots locked with the original DAX_PMD entry until the shift-0 leaf slot
+ * for xas->xa_index exists.  That way neither an -ENOMEM retry in
+ * xas_nomem() nor fatal OOM ever drops the entry lock while a CoW iomap is
+ * active, and the order-0 DAX_EMPTY entry is installed under the same
+ * i_pages lock section that wakes PMD waiters so concurrent PMD faults hit
+ * dax_is_conflict() instead of livelocking.
+ *
+ * On success, updates *@entryp to the locked order-0 DAX_EMPTY entry and
+ * returns 0.  On failure (-ENOMEM or -ENXIO), leaves *@entryp as the
+ * original locked PMD entry.
+ */
+static int dax_downgrade_pmd_entry(struct xa_state *xas,
+				   struct address_space *mapping,
+				   struct dax_device *dax_dev, void **entryp)
+{
+	void *entry = *entryp;
+	void *locked = xa_mk_value(xa_to_value(entry) | DAX_LOCKED);
+	unsigned long index = xas->xa_index;
+	unsigned long pmd_start = index & ~PG_PMD_COLOUR;
+	unsigned long pmd_end = index | PG_PMD_COLOUR;
+	gfp_t gfp = mapping_gfp_mask(mapping) & ~__GFP_HIGHMEM;
+	XA_STATE(split_xas, &mapping->i_pages, index);
+	XA_STATE(clear_xas, &mapping->i_pages, pmd_start);
+	void *new_entry, *tmp;
+	int id;
+
+	id = dax_read_lock();
+	if (!dax_alive(dax_dev)) {
+		dax_read_unlock(id);
+		return -ENXIO;
+	}
+
+	unmap_mapping_pages(mapping, pmd_start, PG_PMD_NR, false);
+
+	xas_reset(xas);
+	xas_lock_irq(xas);
+	xas_load(xas);	/* Walk the xa_state */
+	if (xas_get_mark(xas, PAGECACHE_TAG_DIRTY) ||
+	    xas_get_mark(xas, PAGECACHE_TAG_TOWRITE)) {
+		xas_unlock_irq(xas);
+		dax_flush(dax_dev,
+			  page_address(pfn_to_page(dax_to_pfn(entry))),
+			  PMD_SIZE);
+		xas_reset(xas);
+		xas_lock_irq(xas);
+		xas_load(xas);	/* Walk the xa_state */
+		xas_clear_mark(xas, PAGECACHE_TAG_DIRTY);
+		xas_clear_mark(xas, PAGECACHE_TAG_TOWRITE);
+	}
+
+	for (;;) {
+		unsigned int cur_order;
+
+		xas_set_order(&split_xas, index, 0);
+		xas_load(&split_xas);
+		cur_order = xas_get_order(&split_xas);
+
+		while (cur_order > 0) {
+			unsigned int split_order =
+				xas_try_split_min_order(cur_order);
+
+			xas_set_order(&split_xas, index, split_order);
+			xas_try_split(&split_xas, locked, cur_order);
+			if (xas_error(&split_xas))
+				break;
+			cur_order = split_order;
+		}
+
+		if (!xas_error(&split_xas))
+			break;
+
+		xas_unlock_irq(xas);
+		if (!xas_nomem(&split_xas, gfp)) {
+			int err = xas_error(&split_xas);
+
+			/*
+			 * Fatal OOM: restore the original locked PMD entry
+			 * (requires no allocations; frees any split subnodes).
+			 */
+			WARN_ON_ONCE(err != -ENOMEM);
+			xas_set_order(&split_xas, pmd_start, PMD_ORDER);
+			xas_lock_irq(xas);
+			xas_store(&split_xas, locked);
+			WARN_ON_ONCE(xas_error(&split_xas));
+			xas_unlock_irq(xas);
+			xas_reset(xas);
+			dax_read_unlock(id);
+			return err;
+		}
+		xas_lock_irq(xas);
+	}
+
+	/*
+	 * index now sits in a shift-0 leaf slot, so installing DAX_EMPTY and
+	 * clearing the remaining split slots in [pmd_start, pmd_end] cannot
+	 * allocate or fail.
+	 */
+	dax_disassociate_entry(entry, mapping, false);
+
+	new_entry = dax_make_entry(0, DAX_EMPTY);
+	xas_reset(xas);
+	dax_lock_entry(xas, new_entry);
+
+	xas_for_each(&clear_xas, tmp, pmd_end) {
+		if (clear_xas.xa_index == index)
+			continue;
+		xas_store(&clear_xas, NULL);
+	}
+
+	mapping->nrpages -= PG_PMD_NR - 1;
+	dax_wake_entry(xas, entry, WAKE_ALL);
+	xas_unlock_irq(xas);
+	xas_destroy(&split_xas);
+	xas_reset(xas);
+	dax_read_unlock(id);
+
+	*entryp = new_entry;
+	return 0;
+}
+
 /**
  * dax_layout_busy_page_range - find first pinned page in @mapping
  * @mapping: address space to scan for a pinned page
@@ -1063,11 +1194,11 @@ static bool dax_fault_is_synchronous(const struct iomap_iter *iter,
 }
 
 /*
- * By this point grab_mapping_entry() has ensured that we have a locked entry
- * of the appropriate size so we don't have to worry about downgrading PMDs to
- * PTEs.  If we happen to be trying to insert a PTE and there is a PMD
- * already in the tree, we will skip the insertion and just dirty the PMD as
- * appropriate.
+ * By this point grab_mapping_entry() (and dax_downgrade_pmd_entry() for PTE
+ * CoW faults) has ensured that we have a locked entry of the appropriate size
+ * so we don't have to worry about downgrading PMDs to PTEs.  If we happen to
+ * be trying to insert a PTE and there is a PMD already in the tree, we will
+ * skip the insertion and just dirty the PMD as appropriate.
  */
 static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 		const struct iomap_iter *iter, void *entry, unsigned long pfn,
@@ -1868,6 +1999,15 @@ static vm_fault_t dax_fault_iter(struct vm_fault *vmf,
 	if (err)
 		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 
+	if (!pmd && write && (iomap->flags & IOMAP_F_SHARED) &&
+	    dax_is_pmd_entry(*entry)) {
+		err = dax_downgrade_pmd_entry(xas,
+					      vmf->vma->vm_file->f_mapping,
+					      iomap->dax_dev, entry);
+		if (err)
+			return dax_fault_return(err);
+	}
+
 	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
 
 	if (write && iomap->flags & IOMAP_F_SHARED) {

-- 
Git-157)


