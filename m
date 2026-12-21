Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836611;
	b=IiLmxFhlLZp07KYdrGzaUnY49nDA5V5Gft+CGDnb84PHESnV3VsaFNoA6zhdzYTN/hW9
	 zZyi2jYe/VGsYDrL1g9uZKVgtEk/W6x6PvrdUax8Xwr1eguxYme7RoV2+BY6oKicQpkrr
	 8XxlheOXxbtBFZ/ETJH2iv8HRtMeB+5OFNTgDxxCydSDdQmc17c0gRqy+xoMWBF93YTZK
	 1m1A2c0qONgDJQgCmvbWVaElswRpPfU4iWIt/I59tpe6t5O3qW2Bo/tz+E4kHZ0qGd6vU
	 zN9OC/zL+M2pNEyaYxMJOlrcVL92a1RHYxt8XOnwlMeUkCExdyBBypn/4BH/UfMr3ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	b=rX6YEZzwjcw3t5kstszM2PUP3UakaqiVmo0MymlKJgikddv914YaOVPasddLhpqYKreJ
	 kh1pcpW2yEPnO2A5A/dT01ngpEjwgBNki8WkyyMbtYAeGu5F8G0oOACXCjTam6bsHtNf3
	 wFIoXOlJpnHl/egjp7ryN+gtGX8kmSpmstR6vXY5z1YH9Phur/BhfiVjclWwf0+xq+aC5
	 VCX7S/SMRJvpKz30B+sgWWFrj6VdM8A3WGnUidf+EU3KKW8vRas2eh6e+7fndxCNpmTHa
	 91xRvhNykfW5ncRs7B8wc5xwzDoUEOgG3Fr/igFwbtQYHUs/R2iQ2STKKcFf8hj3yYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzxd3gF+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A83606A698;
	Mon, 21 Dec 2026 07:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qzxd3gF+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836611;
	b=ONPaxRfNMWje2c/C0Z6OAvA7W2W4W/MCv55B2wY8e/8yOB0vs9hE7U0PDR17VBoiYmsH
	 ZEOwzqDERsI3eXDWd2DW7Bgyx047aLM4P4CLuir8fEbZFrHelcLPZ6WdlMf0qcZ88RhWw
	 6tQvRsJwel5LAT39LIEsONe1a0VuryYOVJXRnyZFTpJRs6cK/lD70BC+cEZJ1DRJeByaX
	 QfXB+sP/7FoCOBZEmC2bR1GJP21jIbSIwV0KckCol244cXb7iwLTWyryDkxDmOCCUiGg0
	 WYxkl/D5koTD23626dTtGuIU3zIrVrNzHwyt8+eLLlRcAm/XRZW45Wg/BSoC5u+OggA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836611;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	b=A/hJ0X0A46OQ/NMfResZ3DQX/Hi+QOV5fh7U8c9qGIoSoBKZka58BcKe92aDEEuYwMR6
	 dkEI3AfGV8cwmTv8CzYoc+Ias8icC0yjZolxDms9ZyjQKWRr71jok3HW/Oqs7dfyFQJLI
	 xrhNE7lMDOqU81AcpnaY5zkT0dYXkndkZGNkwRMzu8FFTcKpJYSkagyZzU63JV9EGG/pe
	 NwGlAXPBQlmpBlGGzeHLFXvOJo3GW86VQUMPJfXzQbxoR74Mt3KcS/uFT9+Oay5bEw4aX
	 EfFb3GhzAeFjaQRSggbE6aqasudL9cPYOi/RsgN3kgLdiZC5rQt0GSP96WRzMhobQNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7352A1F00AFC;
	Mon, 21 Dec 2026 07:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836611;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qzxd3gF+8zec0jhbKdIg3R03cl+1HIFziCEnDSx28bkD0UYfveugy3bqotK6nqEfB
	 +b6xUQIlaaqbiyWvBYGyBkluOs0lgdogEbN0s9C5c3f7nqJ+s3SWndYt2YRY0Phctk
	 OgI9aSNVXisjDFD/XF++ndxs9JKd6ZlrrLOMnu9hBTCKBogUqbJV+WOJrfqdwdiSGj
	 n7AP5pXwaT8ai6AN1iRPRS/sRvTuTg499tJRQL3T1m/J8SqV3O169bAghbsIy8PwTu
	 7kLfe0EmBDuwgyFpDpK/wqk7FAzDbplS4nZLTMB5NCtl8WLuo5+US87fHS9aTDY5ka
	 WqXODgEUXqhNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E791255FB9;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:32 +0100
Subject: [PATCH v11 15/20] ntfs: keep the allocation of a named stream on
 the stream inode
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-15-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4731;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=DIo+eDV42OEjxbLl1OLOFU+X5Q6mp0KHVlPGAl92knY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8xYfQqQyHCOr9+kqzduQkyCbXNVVU3Vc4HmAa5+75
 P+rhss6SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMBE1UUaGZ1WrnK+wC8tMn3Hi
 /aP805f9KvfmvdxTFfJdV2v1IYetrxn+mW4Rbi+02M2p7Gi24sZhI+c4mbLc52eWzJLY6rb58uO
 bjAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A named stream has an inode of its own, and
ntfs_read_locked_attr_inode() sets its i_blocks from the stream's
allocated (or compressed) size, while the base inode's i_blocks
describes the unnamed data stream. Once the stream's runlist changes,
though, ntfs_attr_update_meta(), ntfs_non_resident_attr_shrink() and
the rollback in ntfs_non_resident_attr_expand() store the stream's size
in the i_blocks of the base inode. st_blocks of the stream then stays
at what it was when the inode was read, and st_blocks of the file shows
the size of its stream, until the inodes are read again.

Reproducer: write 1 MiB into the named stream of an empty file and
fsync it. stat of the stream reports 0 blocks and stat of the file 2048,
and the other way round after a remount.

The same functions run for the other attributes of a file. Setting
an extended attribute that is too large for the MFT record makes stat
report the size of the $EA attribute as st_blocks of the file.

Set i_blocks on the stream inode for named streams. On the base inode, set
it only from the unnamed data stream or, for a directory, from its index
allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 46 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 7451757e47b..10066880300 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3771,6 +3771,26 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
 	return err;
 }
 
+/*
+ * Set i_blocks from the allocation of the attribute @ni.  A named stream
+ * reports its own allocation, like ntfs_read_locked_attr_inode() sets it.
+ * The unnamed data stream and the directory index report on @base_ni; what
+ * other attributes ($EA, $ATTRIBUTE_LIST, $BITMAP) use is not part of it.
+ */
+static void ntfs_attr_update_i_blocks(struct ntfs_inode *ni,
+				      struct ntfs_inode *base_ni)
+{
+	struct inode *vi = VFS_I(ntfs_inode_is_named_stream(ni) ? ni : base_ni);
+
+	if (ni->type != AT_DATA && ni->type != AT_INDEX_ALLOCATION)
+		return;
+
+	if (NInoSparse(ni) || NInoCompressed(ni))
+		vi->i_blocks = ni->itype.compressed.size >> 9;
+	else
+		vi->i_blocks = ni->allocated_size >> 9;
+}
+
 /*
  * If we are in the first extent, then set/clean sparse bit,
  * update allocated and compressed size.
@@ -3889,10 +3909,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
 		a->data.non_resident.compressed_size = cpu_to_le64(new_compr_size);
 	}
 
-	if (NInoSparse(ni) || NInoCompressed(ni))
-		VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-	else
-		VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+	ntfs_attr_update_i_blocks(ni, base_ni);
 	/*
 	 * Set FILE_NAME dirty flag, to update sparse bit and
 	 * allocated size in the index.
@@ -4738,14 +4755,21 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		/* Prepare to mapping pairs update. */
 		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
 
+		/*
+		 * compressed.size can lag behind the clusters a write fault
+		 * allocated without a mapping pairs update; leave i_blocks
+		 * alone then, until ntfs_attr_update_meta() recounts it.
+		 */
 		if (NInoSparse(ni) || NInoCompressed(ni)) {
 			if (nr_freed_clusters) {
 				ni->itype.compressed.size -=
-					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
-				VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
+					ntfs_cluster_to_bytes(vol,
+							      nr_freed_clusters);
+				ntfs_attr_update_i_blocks(ni, base_ni);
 			}
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		} else {
+			ntfs_attr_update_i_blocks(ni, base_ni);
+		}
 
 		/* Write mapping pairs for new runlist. */
 		err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
@@ -5115,11 +5139,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
 			ntfs_error(sb, "Failed to restore old mapping pairs");
 
-		if (NInoSparse(ni) || NInoCompressed(ni)) {
+		if (NInoSparse(ni) || NInoCompressed(ni))
 			ni->itype.compressed.size =  org_compressed_size;
-			VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		ntfs_attr_update_i_blocks(ni, base_ni);
 	}
 	if (!runlist_locked)
 		up_write(&ni->runlist.lock);

-- 
2.56.1


