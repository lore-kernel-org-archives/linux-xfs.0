Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836616;
	b=nMsTTPbnFheRUlAGO1c9z/hXkj8+MAej+LeUOYKkma09rfsJKhOLF3M67ObX/cuGw0In
	 gkEVAAqo1rHdtFWSIvebPYCucv/z0ZnEUSOFVAF7lMO5CpUMn3gyCF5zjtOuc/tkuWark
	 IvcDDO06Nxp0DHAwcuoz6TgcpE0avN2hxpX9V/3tAPR4268KfCCfrqBaRJcINXL010txb
	 PgtwvhUuuq0VffKi8vH2Gko2Q4U2XaLcRw07TM2yYOPVucUIe5CbIZnPvWRmWEDcZjxEw
	 FYxa5Nx6D7JzgrKZEwa6WSdmVcuvHINm16UxyYO+3NDGk9fAkHbMDzfk1FAHf+JT6ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836616;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HufeLl9m6Ue6vjlyFNGGFwPJaQMpSuRf0PBw1KlxUOk=;
	b=AoA8VfuX1YRLcFUWEPnQ7ddi4+xYcaWbzpQu/zhb4619WavuJNBwAMKJrLTKtFrxhKKi
	 jifQU5SVyuB0z7zqjguQ+Hy5zcbaSCPw5W4vIXju1z0uL9uXaNK0PVfZ1Yl/cFUFKvryR
	 0tMM9twzE6ckQJHtlUaMwovWZZc0Axx8HjJjvgCA0sCuE27bTx93km8CCrAFxw9GM07d0
	 MvWCvtYY/bpL9rvfdCQVk9PUgg5HVCErBoY+s2MU5L3jkxZDYJ1MsSPGzoPqg9GJUI8Lk
	 dCfBxbJ94WGoc6yNCKRKzPNM5V6aMY52dqTGkJsoZWWTfe8GLOLqh1j2FOf/RicPhjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jznedOU1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3144260A6F69;
	Mon, 21 Dec 2026 07:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jznedOU1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836616;
	b=WtJFrPWzBrFZohhNlt0slGqYy7LUBz0MW1bYeFcXq5dvAjUZiicHVpCbvpDa5WLoU4Qq
	 mZN/SYYBFfvXcZsK3TKmmzA/nBFkD1gV51qAkxoL2SrttA1oiTTCPUwSJ4z6CE3wVnRWT
	 iYL1bNB/Db+v+k2MYDl0Q2aAwqyVACNJ4ih2WsuQL7+B1E9gf61GnYg6AMaqhAaRMfffo
	 aEHkpOvUJdXfBcXKflwELvcN0PfntL2sXQQJlwbaX5qi2XIXwiblk9y8/UNsKIooWMM6D
	 RJyyDsd3IaZxHjaAzASzO3wkr0VGj47roduJLravT8Jn9P3NHHeCZ8fQaeH+HP5KoFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HufeLl9m6Ue6vjlyFNGGFwPJaQMpSuRf0PBw1KlxUOk=;
	b=pCXNzaZ+Kc7VBVB1A7dB2ZbIWBc0uiYGT6KCqW9DO4jCMXbrdEUjEF7XqzU0KXYixrmk
	 wOnldMSx6ijVxdwJBvcCy0k8+GBlUrYkT3JUiKmey3HvAIwGKXDDpEUiTwsw+XmJj95Ve
	 r83cqSne9f244yB8zB2T7kOh6wweldqMMb5IclAztzuE4cNIXs00ngKd6NQESvZu3GDTq
	 J+RITmYZXBnp9Qqd6Gv4I2ylRL5fbCn2uGw24oODjim/LZsBq9a7A9HG8eyq4aPfAdtvy
	 E8wpqlBLt9GoJVsn5bcSEhXQk9U9GQG6u16u5WqigZ5gIkiyqgAVjpUBedp16MFL25Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C67241F01546;
	Mon, 21 Dec 2026 07:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836616;
	bh=HufeLl9m6Ue6vjlyFNGGFwPJaQMpSuRf0PBw1KlxUOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jznedOU1ucdCAl02iKPCUFYg6h4/y+kfkUKFCzvpVJfSC02Em8CfhMjGd6XD16pXk
	 JR26q6WvZj7RWLLuU9yGxpZpdnrCVdRk5vG4SNnD8iWmgwG/32cz/BYR0PhOzqI0pX
	 c+ZT1AQgN46JyupPSSVE6+/+7EnQVepAnU3ddxYUDXA75jR6AJPH4W6IpAFrO1qKgx
	 2mZXlUtrFbCTxifFENLdntmhlo1s8CeS0fqSQKKrNfyqJX3Qvu0GGN3WZjQ+2QZFuH
	 AKhNmdGUAeOnKuhXjNY8hjb/GM/+CzJ1CLl451OO5eyasay3fVCGHVcVIao+ZIPxsI
	 UPYG/PLF4kAyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 265C455FCD;
	Mon, 21 Dec 2026 07:03:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:37 +0100
Subject: [PATCH v11 20/20] ntfs: zero the clusters fallocate() adds before
 the runlist shows them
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-20-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=78ECYHAOHcAof0AbK7CSqO6UV9DNN8vK08x+5oeKf8I=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN85brpyQtnP0txGve3vTYHb8n3epqcVr4V2ED0zEDy
 esfrdo2dJSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiuk8ZGaa9uD7p2dYSBTWL
 te8DczT2PApfrpDHE1NUeSzy2xIb9T5Ghvk3jx3wuqJWc6Dnr7xSv5GXiu6O0tczTEw5yr+t6na
 8yQMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_fallocate() fills the holes below initialized_size with
ntfs_attr_map_cluster(). That puts the new clusters into the runlist,
and ntfs_attr_fallocate() zeroes them on disk only afterwards. When
ntfs_dio_zero_range() fails, fallocate() returns the error, but
the clusters stay mapped, so reads of the former hole return what
the clusters held before, data of deleted files.

Pass zero_new to ntfs_attr_map_cluster(), as write faults do. It zeroes
the clusters before it merges them into the runlist, and frees them when
the zeroing fails, so the range stays a hole. The zeroing now runs under
mrec_lock and the runlist lock, so fill a large hole in steps of at most
16 MiB, the limit writeback uses for one mapping.

Reproducer: fill the free space with a file of a marker pattern and
delete that file, punch a hole of 896 KiB into a 1 MiB file, and make
the device fail writes (dm-flakey) while fallocate() fills the hole.
fallocate() fails with EIO, and then all 917504 bytes of the hole read
as the marker with 4 KiB and 64 KiB clusters, and 506368 of them with
512-byte clusters. With this patch the range reads as zeroes.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 10066880300..805039339ca 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6304,6 +6304,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
 	s64 lcn, alloc_cnt;
 	s64 rl_lcn, rl_length, rl_vcn;
+	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
 	int err = 0;
 	struct runlist_element *rl;
 	bool balloc;
@@ -6382,7 +6383,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 
 	/*
 	 * we have to allocate clusters for holes and delayed within initialized_size,
-	 * and zero out the clusters only for the holes.
+	 * and zero out the clusters only for the holes.  They are zeroed
+	 * before the runlist shows them, with the runlist locked, so a large
+	 * hole is filled in steps.
 	 */
 	vcn = vcn_start;
 	while (vcn < vcn_uninit) {
@@ -6414,22 +6417,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false,
-							    false);
+							    min(try_alloc_cnt, zero_max),
+							    &balloc, false, false, true);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
 					goto out;
 
-				if (balloc) {
-					err = ntfs_dio_zero_range(VFS_I(ni),
-								  lcn << vol->cluster_size_bits,
-								  alloc_cnt <<
-								  vol->cluster_size_bits);
-					if (err)
-						goto out;
-				}
-
 				if (fatal_signal_pending(current))
 					goto signal_out;
 

-- 
2.56.1


