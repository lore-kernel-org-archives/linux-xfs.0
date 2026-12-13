Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797163447;
	b=pWPQz3annng1KhghEwYuh4+FSqG3J7FKr5RT/9CYCrWJarsSguOMMo/NAT2lOldj6Fyr
	 TF4hQeVFgLzYl49pPQVQlYWkFptHip+gI2L21l0SfRLaoYUti9ry/h2tFRVltQD4tAQf+
	 1pqgdRzwb2LsDXG3E307iprgZzvhWM+9sypmrsVMaliPHU8sWJA42TBq4kqnOsZgAYefd
	 WKce77Rdi1mtQc63wB4jvJRe0y6V4sKzUyGoyg5PLohsfYEXMW2bDnho6URIiP/pgRW75
	 1/6r5MAq6fAJMS1/7noG0T+D/+Cl/EfmlhQBT/q+sZIhmy0ta9BlniZYapiEdHSn6qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163447;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ODtWYhnIE/6s4ugdsuQPp6bcnX1WyiVdBEQb2fnwoNg=;
	b=Qn7AOy+m7ZKbdTtDKa+GrBRE4k6dxTa+q9JvOUjNj/lUDgHqIBpbwPJaC98DUYPcGAgO
	 0T9cTWd9uljFnrzRTMqM+QowV0/46MfZNlULGXAmNeULqFyXS7LtIlVnbtjRK0ON9qKJp
	 Qn7o57bS0zpfqUHophajXffzK9r6jCr529YsRNbDhebRsinGERQ8Rgof64h456pZeYkm/
	 gswveogiq9CEZtMv3dpUmWDXLQg4Czv5jk3z9PplZMBCd8IknqRMBTbKF6CmG2wFXncez
	 QVPQs9yARbYTKOjju2QTY1lLJMiPwnkV3NJGPrFjTZ3E0x0LXZiGnKapDYDFXpoMcxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2kbwnLX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73531606A68D;
	Sun, 13 Dec 2026 12:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2kbwnLX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797163447;
	b=0K5IpfGAlLNv5AZMDAkisae97qZYrZkMAV3Wma7V7S613h4xRIqjD+lSyPFrgKwpkvTI
	 YbvonhM7wjnsBol9sJt3GENc1oTZQMyXlF/lLAqutblbRXw7oTT0p1+HfQsUBxq5VdGk/
	 5wbq5fAp6lJd/pwAX6qVE2MBL00x7TrqLk6kz80UWtmZ4mcHB91y8ka+CadkECGwWW7+6
	 hrF0y97ecfujL1NtcdyHaW6YEiXQ3n9IcOE6cgD/RJW2DWD00uiNz4Z65alF94KYwlmc6
	 WInJJIV4Z6Aw8CGsAmRWQ/wVmy2bNSLLpieceaQQfNGVQEhYqKijpzNIPHG+rnhkqaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797163447;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ODtWYhnIE/6s4ugdsuQPp6bcnX1WyiVdBEQb2fnwoNg=;
	b=2V762A43W0kG5wQlNncUU1SfSqdqvBGVJbzgV6bUTLckNOg2hJLvTiScWCpBRAuKGLqJ
	 UbgFBWi6ovm5l6SWC1wClDbvzFT7rZzo4cfZuTwrhr5XsRZROjgEsCMAyCzlWgtRLiI0i
	 Iew3TW+vNyDt7St9pO5jW6iOnzSnAnUMvZm0/bRU94zHw/jORJ6nXY93RUFFji3eazPrZ
	 HtX0LtQ2JpZ9hZIITRE843Ix/M5h1tMVGxe7h+2MnEfhJgGpqBKKvFdwT8llYJOvJGWho
	 sLU960rEpQppL8K/jKoWWF48nucv80T/N/A9laVdqVd7EefyD1ZADrwNZtE8E0RfN+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA7ED1F01565;
	Sun, 13 Dec 2026 12:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163447;
	bh=ODtWYhnIE/6s4ugdsuQPp6bcnX1WyiVdBEQb2fnwoNg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i2kbwnLXr5anrxpeRvCNUvoovKLGUWOw+Xspk0eIbNUmSD3ZCtmQRgxK1v+0MeCjm
	 tUP0N0szpBi3Gt2KUvyXsDMwiOB76CMmDXGp7lyp/oQEYgkNrT/1fsXh4/4XzB0NyJ
	 +ZgvStEyA1kcO8QC6udrzpbEzNy2pdDkawbNqqztgw0zWqdYlUjRNkrWg4guJftJ1g
	 gUlOkM8FfzrzgFyNCcby4SoaUUR18+QvVYyA7KEKvzLV/JWtIl1/8xvrAExSGQgN1S
	 th4W65kjaffMvAA6ELwF4mMQ5KHsXoW+HUBBQvRKQfvXLc2xN3YcttsRJc7J0eVVDC
	 bYrIjp0IBaPkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79F6C53481;
	Sun, 13 Dec 2026 12:04:05 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Date: Sun, 13 Dec 2026 07:04:06 -0500
Subject: [PATCH v5 3/3] fs/dax: do not replace existing shared DAX entry on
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
Message-Id: <20261213-dax-shared-read-v2-v5-3-07b735608522@echophase.com>
References: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
In-Reply-To: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797163444; l=6021;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=anlWQr8UXX8ePs2/vY473UvHtRLhzNhkpg5ooUwmKP0=;
 b=1Snb4mqSin6ivll5z8S704zNLVW2sRxxmRNJGq4R5zmvxsK46g+qELd6j6tL3je1QMcYKIsaB
 apFMDyXO8evD/z0DmQdGE2pxKifv/mlyUoyeqVyBsLvwmei7NJlIqsD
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

Note for stable backports: this patch depends on the two preceding
patches ("fs/dax: downgrade PMD entry on PTE CoW write fault" and
"fs/dax: revert CoW entry on fault failure"), because without them
either a 4K CoW write into a PMD-mapped range or a failed CoW write
fault can leave a stale entry in mapping->i_pages, causing subsequent
shared reads to fail with SIGBUS once read faults stop overwriting
existing entries. Do not backport this patch alone to <= 6.14 without
adapted backports of the preceding patches.

Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is shared")
Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.14
Signed-off-by: Ramon Nogueira <ramon@echophase.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
Changes in v5:
- Update stable backport note to reference both preceding patches; no
  functional changes since v2, Jan Kara's Reviewed-by retained.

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
index a7c4ab097ede..b83e838b388a 100644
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


