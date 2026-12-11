Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978104;
	b=EchE+bAWpUzBzx0EZJze3hbPZJPkVbHhlTQCQDDesGWROZzkNg2rRFuuvNZa7jo9Hr/e
	 894isEyB39JvwmTZ51+55rppRToq98cM2wTTsZNtL429shkzqGEgT4E4c4om2SNaIJt+8
	 JP12v2Z8RgSjb28qtStmsGM/JWxi9ERVFHi1eD5CvV8DzD5xVUrk5+ZCuEnzaIbetPEN3
	 AUXPdIX+hDO2rOoM1o5B/IIDe0ZFcOMGvf7vD1hioZDHb8hQjTPPIYdGcf5V6vQQnZ19Q
	 s1YBujyHuB5dQBdFG4o7XmTyU1xOOSsinzAfBrQ7490K3l3GDN90RIEgJs4FArRT5lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978104;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hjfQ11LI1pWXRzRuUIng6xKXOTeYtes5H00NnJrCVE=;
	b=FdOxa01we9rISxVDaAMCwyiW3QHehRYvlVL+wEr0CuChX1OSZJqefafYi1UvQ2PCe6dY
	 0iuE+y5n+KhMouobO1UD+rs1wi21tCNtq91Q/m39TGrLFe/LLRo6mAKXIRNQsIWlfBUUo
	 FZ41rMumj2FCGzGbYGIcm0lz3TgEMrQLRa0Xa7J5Z8HLFPi0wBuO1q4mann2kkBx6YIDO
	 4WtE79MpgUzvDm1tTdyEPrxCifE8BN9V4a2xTkrUEtisPwomyDbrshOIDxs10mN+p/wcK
	 e26iMZ8nCmb5712Ngn97XPLfWmqSzAG5QJ9Bs0fw4c3vgnnaUhCso27N14/R5EsngRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb479HuR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541EE607EB47;
	Fri, 11 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb479HuR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978104;
	b=GPcpWOHmCPPYSAWlkGiQBC2Ew8IeOlr+cFSSV4fAqqs2raHMs1czw+IHf2K3TRbRzCQS
	 mevGcXAbPTpDqmKjmp/ntWeXfP/oR6ZKqhQIwFR76uo0Ysy/YWlbWL3Sin7iUjWMd7DY5
	 4kNom5LLH4mfpA9+RSgoTYAQPXIhu69w+UP/zfs/orpb4RPW+kT+q/toIr/6H2izAmF6X
	 a3RW0mkN9JUuRGMvi/Gybjqm0rN0zuq35s6CtkhJDY490o25XQbYhQzC77wwhVrC25jb0
	 70QzRHQLczX641W2U2hTO6czGMbbYYE5M9UqZLhzIyjRTlj2muA6RGujHsp/GVLrxGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978104;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hjfQ11LI1pWXRzRuUIng6xKXOTeYtes5H00NnJrCVE=;
	b=xwmRhy1Izget1PKCkuBiFNfTIijUDoswxRdo5bb9ZbwfMYP5nQ2b509VH8lFIkI4JJML
	 aM+W12xVqVfitP4SvNDiG9+uHtFmCSCnVkHS7w+Il9YUZvBUNVDahnb+H6DOYS2GnLTWV
	 UHGarfRHPTd2K6Yb23/ZFIhokR3b5/xp+mknH4Gf7mgjId9cGGVuxzZ/54diHFVRYnIy9
	 LA+zR+25iWSkp23LCcs299DJNWOE3sLauaO/F7NftHkPl4/sA3ypiuSn8689pG3OXMlyL
	 neEO875C7Dwwu16O32VpjL969JKbq68/J0XzbdwJXqBiyRXPhtd1iaPddTfTmwecY5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2028E1F0092B;
	Fri, 11 Dec 2026 08:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978104;
	bh=5hjfQ11LI1pWXRzRuUIng6xKXOTeYtes5H00NnJrCVE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bb479HuR+7xbuyIbzytfSeODKPOMU0CG5CL4HVVzNfW1q/G2evENx4jauMGVnDDQc
	 Edi7WG2J5mER9A6Fif9rn+GgWWDxobqN50oOHOBTK7A9NY2yh+nzrbB6rUS/C+iCcZ
	 a70yZgZJYl2O4FCf0N3IX8+bLfVG5McOqghqKQswLSREF87vbCv7dmewCM1C+koGRz
	 3BvdwxvAEyPvR/KlRKi1RkohDCoYr/VinZHMZgeIBvHLkbZj19Hoooff/EQdVI3rMO
	 vzQYfb8PfL5uUNt2qsFuuZ12SrfSqnvwrfI9XKSWtqf4UQH5omirMe5g1M0iTpCFWm
	 BHZaMIYD7xvcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D3DD52711;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:35:00 +0100
Subject: [PATCH v8 11/18] ntfs: revalidate a buffered write's mapping after
 its clusters were allocated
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6530;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FEWsiAJi3jpRE7/qxTENK84lzv/3lpxTfGRbB3+H87k=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprat9p3zXMO595Ki9KdrNPWajied80ftCjHNXH7VhN
 9Y0OcjTUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIkUT2D4n/hZ9Fjxcq3pwcmz
 JilGiOU9WXDrdzeTG9ve0mecOsZfbjL8T67X35Bh75ytZ6i7d7/hFoukU6aMtQEXPL4EqfEZLWx
 mAgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write turns a hole into an LCN_DELALLOC run
in ->iomap_begin() and copies into the page cache afterwards, with only
the inode lock held. A write fault or writeback does not take that lock
and can allocate the clusters in the meantime. If the folio the write
has not reached yet is then written back and reclaimed,
__iomap_write_begin() still sees IOMAP_DELALLOC and zeroes the parts
of the block that the write does not cover instead of reading them, and
data that a write through a shared mapping put there is lost.

Reproducer: block the copy of a write into a hole on a userfaultfd page
before its second page, store a byte through a shared mapping next
to where the write ends, sync_file_range() the file and drop the page
with POSIX_FADV_DONTNEED, then let the copy go on. The byte reads back
as zero.

Give the delalloc mapping of a buffered write a validity cookie.
ntfs_attr_map_cluster() bumps a per-inode count whenever it allocates
clusters, and ->iomap_valid() calls the mapping stale when the count
moved and its clusters are no longer all delalloc. ->iomap_end() then
releases what was not copied, as for a short write, and the rest
of the write is mapped again.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c |  2 ++
 fs/ntfs/inode.c  |  1 +
 fs/ntfs/inode.h  |  3 +++
 fs/ntfs/iomap.c  | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6078e9d59d1..b2dd988df69 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5726,6 +5726,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
+	/* Delalloc mappings of buffered writes in flight go stale. */
+	WRITE_ONCE(ni->alloc_seq, ni->alloc_seq + 1);
 
 	if (!update_mp) {
 		u64 free = atomic64_read(&vol->free_clusters) * 100;
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6da51d5e69a..b1e3879a261 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -557,6 +557,7 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	ni->target = NULL;
 	ni->linuxflags = 0;
 	ni->i_dealloc_clusters = 0;
+	ni->alloc_seq = 0;
 }
 
 /*
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe4..9ccaf556823 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -94,6 +94,8 @@ enum ntfs_inode_mutex_lock_class {
  *   record. For fake inodes, the real (base) inode to which the attribute
  *   belongs.
  * @i_dealloc_clusters: delayed allocated clusters.
+ * @alloc_seq: bumped under the runlist lock whenever clusters are allocated
+ *   for a hole or delalloc run; a buffered write's ->iomap_valid() uses it.
  * @target: symlink buffer.
  * @linuxflags: Linux-specific file attributes loaded from the $LINUXFLAGS EA.
  */
@@ -144,6 +146,7 @@ struct ntfs_inode {
 		struct ntfs_inode *base_ntfs_ino;
 	} ext;
 	unsigned int i_dealloc_clusters;
+	unsigned int alloc_seq;
 	__le32 reparse_tag;
 	__le32 reparse_flags;
 	char *target;
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 294241594ba..3d5a71416fc 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, loff_t pos,
 	folio_put(folio);
 }
 
+/* Never 0: a mapping with no cookie is not checked. */
+static u64 ntfs_alloc_cookie(struct ntfs_inode *ni)
+{
+	return (u64)READ_ONCE(ni->alloc_seq) + 1;
+}
+
+/*
+ * A buffered write maps a hole or delalloc run as delalloc and copies into
+ * the page cache afterwards, without the locks a write fault or writeback
+ * takes to allocate the clusters.  If one of them allocates them meanwhile
+ * and the folio is written back and reclaimed, __iomap_write_begin() would
+ * zero the parts of a block that the write does not cover instead of
+ * reading what a write through a mapping put there.  Every allocation
+ * bumps ni->alloc_seq; when it moved since the mapping was made, the
+ * mapping is still good only if its clusters are all still delalloc.
+ * A stale mapping ends like a short write (->iomap_end() releases what was
+ * not copied) and the rest of the write is mapped again.
+ */
+static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	struct ntfs_volume *vol = ni->vol;
+	struct runlist_element *rl;
+	s64 vcn, end;
+	bool valid = true;
+
+	if (!iomap->validity_cookie ||
+	    iomap->validity_cookie == ntfs_alloc_cookie(ni))
+		return true;
+
+	vcn = ntfs_bytes_to_cluster(vol, iomap->offset);
+	end = ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->length,
+						  vol->cluster_size));
+	down_read(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	if (IS_ERR(rl))
+		valid = false;
+	for (; valid && vcn < end; rl++) {
+		if (!rl->length || rl->lcn != LCN_DELALLOC)
+			valid = false;
+		vcn = rl->vcn + rl->length;
+	}
+	up_read(&ni->runlist.lock);
+	return valid;
+}
+
 const struct iomap_write_ops ntfs_iomap_folio_ops = {
 	.put_folio = ntfs_iomap_put_folio,
+	.iomap_valid = ntfs_iomap_valid,
 };
 
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
@@ -228,10 +275,17 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 	iomap->offset = offset;
 
 	if (lcn <= LCN_DELALLOC) {
-		if (lcn == LCN_DELALLOC)
+		if (lcn == LCN_DELALLOC) {
 			iomap->type = IOMAP_DELALLOC;
-		else
+			/*
+			 * iomap_zero_range() writes through this mapping with
+			 * ntfs_iomap_folio_ops: have ntfs_iomap_valid() catch
+			 * writeback allocating the run meanwhile.
+			 */
+			iomap->validity_cookie = ntfs_alloc_cookie(ni);
+		} else {
 			iomap->type = IOMAP_HOLE;
+		}
 		iomap->addr = IOMAP_NULL_ADDR;
 	} else {
 		if (need_unwritten && offset >= ni->initialized_size)
@@ -473,6 +527,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			ni->runlist.count = new_rl_count;
 			ni->i_dealloc_clusters += max_clu_count;
 		}
+		iomap->validity_cookie = ntfs_alloc_cookie(ni);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 

-- 
2.56.1


