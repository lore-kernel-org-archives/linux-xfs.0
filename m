Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992013;
	b=lKoaPdSgMNBfvFx3DKanRtm6LFSZYtE1IaXWcYcSSDo1tY3T5ElKDdhgI/flLZJYa8Z5
	 El6Ji2A32fFJDGwIyWmFl6PXrfbanfTJsiS4AmROdl5Lwd11pNEeJig75faJST1z5K1+0
	 d6kyO9AE1Sg5vn35OTOwmmHsEjqbh3pOcV5ZB/4NbmDkMGNOlBOaAI7FYc5eCewa5r5+I
	 7dYPo+s+5qUjEQfLrCYwFLPFsYRjm5acpvnbaGUQmbxOSDr5PDhdYBdRSb+M1bJZOBIqH
	 D8JV3GD5qJeaEM3E9swPWJyIAnT0ZUCLKtloFuld5f1vk9u0hV5u7dy9u3CEnLbzYfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992013;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lvcy9q7IMQ1z480OOJKS8M9Sqon5xugNTL9Qrr/3UC8=;
	b=hA+OGJqR0gqG31cPfUj2TeacTixoWOwYziyauKoEaqMB6twq3TpAKEa4lMj8+/qBU2dg
	 8D+K+4XMs5ai1FQLe8ugpbfQDF3vghVsTKh6OshI+OZ3Xj0gHVwVPjJyPCHZewS/o/eau
	 tCi8YRKH+wv29COv0RF76bUNYE0M95jeIUMVMz6qrde2myIAQn6tKzr0OP0eLnQ0ui765
	 FcPG3R9DhE9oKOaVVlHlvT4hZ5kYOO3a+/RgbtjJcDVjUJ7HEYVDWcqS2fPRvLjIUZLnB
	 nH6yv7ah1xnmUh0MpItYBWE+FZc5j7TrXAA+gYplQmIg5bziH+0YVfL0on8St8V/Dvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbvK+NeM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36CB606A31A;
	Fri, 11 Dec 2026 12:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbvK+NeM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796992013;
	b=p1UIeCfqgl8vAfOFPaejTyNQYp/9D8mEzksS6UnwCj6QECgbWquQl2rXPr4gPZmKgTKJ
	 OG0lYC79ubpTFx3UF5cRbA3Gojjt2O+d2rmDMK4q6gfE86mtdJ55GvHYikqmH3Gc4/kHD
	 14MfAo7sy7xcvwryzLLsT1OQAOR9GaAd1w/EYn7S3DvQTbn3Dpc1/K5uU8Wc01B9RPdr+
	 TNCP215LKrMo75AjdDKqnVx9WqXx0V+1nfvEj5NzFOpcjOc3NXbH8vjEzPISpSjETIr/U
	 abPN3m7JEe6vyhIL2Ic7arDR5+r5iCy8og6rnYLFWtuGy2arUaGUxgVVOSvv9Ih9D5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992013;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lvcy9q7IMQ1z480OOJKS8M9Sqon5xugNTL9Qrr/3UC8=;
	b=g1d5FH0NqbPpnr7Xd0oiQegrnfULAHFA+2Rh9RYRH4wHJAHccZgQYbI3fjLhnn01pt7l
	 qDhyLnulnKIEb/dWkMHFnMNHBsVlH4fFmlo5gLa8T9m3yBt2zFYELfhFLUOVdwq6fAxJ8
	 +AkoY11ESKn0IrIVZ/Od/CV6VQGKvru3WVcZlZFm4cvUxnlzuupDYeN1JtHzWwZl4P/9c
	 G+INVZAJv6qBi+lagvRyBhLtdBI0H0sRjeXBJ3hxo6vgj0Yv4dqPokFQyh+4CvACZ3Te9
	 JSZ50w433St9NmcQFuAx3DzvPk4VsLECai0Ai3rUJ2rrJKz8VrzNmxMoqsG7rRHa0JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF85A1F0093B;
	Fri, 11 Dec 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992013;
	bh=Lvcy9q7IMQ1z480OOJKS8M9Sqon5xugNTL9Qrr/3UC8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kbvK+NeMde3gZWntfwM/CsdDpnMuH+wMtjDu0/xmUhlh5jFedsy88xBH/881iWZgn
	 DZTawjIqGBO0ei86n+y76OLU/o0mBs2NENmnd8sOYLqMglTbpC2ekvMcxUJu2GwFkK
	 PifSDFvzSZMc2rya8HTu7zynIi9MVZG3YjALWwR2765PLtHWrny/qRi7rkUXWnWTAG
	 THF1JuTZudFvll+/3ogLSlNyPV5HoSI5DBbK0wPA+YmOgS2tDIawlrpfLzKF7Xm/ZA
	 InbcCuqsiIeJhlpDaTHEYxjxg4QC0NHWrTjuEPj3oUKuIeES4FSVYMHw9wlxfgVXAx
	 HDYb8BsbHZPMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F980527DD;
	Fri, 11 Dec 2026 12:26:51 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Date: Fri, 11 Dec 2026 07:26:51 -0500
Subject: [PATCH v2] fs/dax: do not replace existing shared DAX entry on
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
Message-Id: <20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNXQuCMBiF/0rsukXOtOwqiwoK7Qv6RGK5V11k1
 rbMEv97ajcHHjjnOTmSIDhI1G/kSEDKJU/uJZBmA/kRvYeAOSsZkTYxNaJpmNEMy4gKYFgAZTg
 lmPYYNfSupVsMUDl8CAh4VktP3p/l63IFX1WmqhFxqRLxqV9Treqhke04ljkjDtXDzftoqwnZk
 L27y5ad91C5xjY7rA/n+WqhB093+lVibA9iym+tsE4/iZFXFMUPH8YkatEAAAA=
X-Change-ID: 20261211-dax-shared-read-v2-a8da537939de
To: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Shiyang Ruan <ruansy.fnst@fujitsu.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ramon Nogueira <ramon@echophase.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992010; l=4637;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=qgV1TCD7MBRuhk5Fy9NkUxEiAT3/YY9y0yG/tccRIuw=;
 b=auEiEej3739wIu1PV1fnlgIWN3SpawbsoYsIXfMVSfJKU1kkBlxTs+IHtbn71D5RTtbRKplJt
 hsX07Gp0FlsClih15O9b2S2S7zoEaBPGYUX+vshATioqjjcXJ6VkVEm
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

Fixes: c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is shared")
Cc: stable@vger.kernel.org # v6.2+
Signed-off-by: Ramon Nogueira <ramon@echophase.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
Changes in v2:
- No code changes; resend uncorrupted via b4 (v1 was line-wrapped by Gmail's REST API).
- Pick up Reviewed-by from Jan Kara.
- Add Alistair Popple and Alison Schofield to recipients.
- Link to v1: https://patch.msgid.link/CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com
---
 fs/dax.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef..de3931788 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1078,11 +1078,12 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
@@ -1094,7 +1095,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 
 	xas_reset(xas);
 	xas_lock_irq(xas);
-	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
+	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
 		void *old;
 
 		dax_disassociate_entry(entry, mapping, false);
@@ -1102,12 +1103,13 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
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
+		 * on a read fault, we leave it alone.  This means that if we
+		 * are trying to insert a PTE and the existing entry is a PMD,
+		 * we will just leave the PMD in the tree and dirty it if
+		 * necessary.
 		 */
 		old = dax_lock_entry(xas, new_entry);
 		WARN_ON_ONCE(old != xa_mk_value(xa_to_value(entry) |
@@ -1120,7 +1122,7 @@ static void *dax_insert_entry(struct xa_state *xas, struct vm_fault *vmf,
 	if (dirty)
 		xas_set_mark(xas, PAGECACHE_TAG_DIRTY);
 
-	if (write && shared)
+	if (cow)
 		xas_set_mark(xas, PAGECACHE_TAG_TOWRITE);
 
 	xas_unlock_irq(xas);

---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261211-dax-shared-read-v2-a8da537939de

Best regards,
--  
Ramon Nogueira <ramon@echophase.com>


