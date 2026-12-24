Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798114266;
	b=fl8/y25UgeR39FhXVQQ0C3JVv4pjEuhV4/ZTOdUA3FnU07v1j490X7xHVf4CI40XzeNG
	 caKpvqna3A9UreMqMGU7Ge/g6/xEq0Ue2EG55+m41mWkwFd1TWw/PlR1QshjdZzr64f7i
	 u4bbGdn1L1q3nQ4hRQDEdjW4+swwepUI2Oj5os6sthwwwQjBYhuxfiajRBklOBHD5v/H3
	 1kW1wa+op72EC1ZSWP7whmlsQMubDjFAK21FWRfZNU9/riNGQLpQQJuCotDC5kQb0bChy
	 nX6yB6374f05hb5VKYunxUe97yM3mz71cjFbICQU8MR0rOrJoTJb+dqQMtgPwqR792Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114266;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4w0PUqFwWmcAGeLPMI/mYSCo2Y6l2GG9Bt9aA2iIxT4=;
	b=GY8BO73vseER9sQiriMTF7oQuoUnTJvTm5b61Fc3Pwv6pv/B/NThGEMhK69GbqUrE+k3
	 4Xk40ImZ7bpQ1falH55iLTwvjGa0kKOBciZTx2pN4gYRhSlrWPhcRr7gqeOuQVa5pXqix
	 lFUWRspbdAcParmE8eXa//sKheTmjk635U0VRyPNnzjSNXdlXjXsNoqckoiZ6RujxHv6I
	 Bb2En97DtzbW16zE2c2FTDcyviZyeLi/2Y/nWPnUeCdIVgHcGN4gYIVdGciS8ZEyKxG/J
	 kfwizA5SzrIXaPJZiEZYMyBH+pClJUlAILIOQl/JJK3OFTDYM1W+/MGwyGI1HjEY6PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuejnpcT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4E2606A684
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 12:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuejnpcT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798114266;
	b=m0ZfZmoT1AJuY/0IgJ4r3UzkPSJKVKEP4tjElAngFxohLPaTE+viV9m2NCFDH3L2shoD
	 wGop3o9u6HzCXC0zaoSfNEKndGN1KgMlySxQCCZR5b79hhjeYom1WN89nVH0paM0rlsRa
	 329Xn7EvpxmG2oAkTAZ0CcuhTLmk0zrp4W/taIRcQgDQ54/9cjRuKUv+Jqay/MH+cg/+w
	 EqRaMlzI4c3pZeuQDXfU8q7nvdjUromTpTL2pP5rzYU8y0PgIKi76t0PLyfgm3N074fhh
	 SaWubs17VHdcYw26eZtcCQlvuLXJCZ5foWjPM342ATJ58Jt3XydgT2UV8vmNWhgWlOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4w0PUqFwWmcAGeLPMI/mYSCo2Y6l2GG9Bt9aA2iIxT4=;
	b=YPRKJKwyFpPIauyfJ3/uZTaK58WnTUd6i6RF5p+N5KQ6oUimYEMbXZib9n6z7kmmPm7X
	 JbXSVJVN7+4OK82GXtMDX8ZMP3za34PxNddls8MMJE6VkZ3IaCCtOZJ1e1qib6d7rcdEy
	 yhB8qzo5Mhw/7+hscJ2EqdyUWq3FjUEJSuVGWEojetbq0hfcJkDuf5B4CBfNhASYeUor8
	 9E1MBIf0pggnshtPzHWImJErZWsjwojzts5AkcX6Hta/adL02CYEsvuFQd0cJ3rVxHO1z
	 5lCx1tbDMR4rWqmoj9lgdrD6777c2uf0Ln9aYykU71SEJhxoOBLtCXpo06XVnzSs5+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 713261F000DB;
	Thu, 24 Dec 2026 12:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114266;
	bh=4w0PUqFwWmcAGeLPMI/mYSCo2Y6l2GG9Bt9aA2iIxT4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VuejnpcTBQYu9V6SifoPPOyIpzCjNGJ+KBE+Np5sybLC9n5I2U4WyjO98jEWjlSb3
	 xvflt+rnxTgJU9+FSZ5lBNeqnKohEHX4WLmZr82MLupp8Ca+rj7sOl9XLT3pXIouw9
	 QVj8Wr32hjbaJjr2xgUL89Mud4Xxab4E9FWObA3l/dy7M6AB8gfd3UXZtipOQr3525
	 xkKB8rvNKXWo8BpJQeeBThlFD05SuZLJY8KcVLvRcDYO4bhayQCq5V2289GdUitpJl
	 3cuzSjsbd3SLbqqT+zvstOAqfTYM5/ZmTmYB7TObAw2hAH+aEYwJ/oOdZW9SUEBjG0
	 f0p9zAYZm+2KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED02657526;
	Thu, 24 Dec 2026 12:11:04 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 21:11:05 +0900
Subject: [PATCH 2/2] xfs: accept exchange intents that start beyond the new
 EOF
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
Message-Id: <20261224-xfs-exchmaps-recovery-sizes-v1-2-6a888d5dd4c2@samsung.com>
References: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
In-Reply-To: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798114263; l=3672;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=JnD7bAVGRAgJKj9cU5miMbRohOsolfoQeil+8ZoG2+I=;
 b=B3IgHFRDVhRkcouCNdrpF3bWCMPh5V4KUXtfFrAzCJgxhzVoh4AaD5busUqH1W46Sf4Wv8vNd
 Nxc9EToLmCjCoriXVNw8Oi+4AadiGc68j9DS3fBgqnGM00vjsQz058X
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Each step of an exchange that sets the file sizes logs an intent for the
rest of the range. If the rest starts beyond the new EOF of either file,
log recovery rejects the intent as corrupt and the mount fails.

Compare the intended sizes with the ondisk sizes instead. This does not
check how the sizes are divided between the files. So a corrupt intent
that sets one size to 0 can still pass, and extending that file can then
trigger the iomap_zero_range() warning.

Fixes: 8cd2a31c7f12 ("xfs: validate intended file sizes in recovered exchange intents")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
The regression is only in the v7.5 merge window, no release has it.

To reproduce, exchange a 100 byte file with a 156 MiB file that has
every second block written, fsync a third file while the exchange runs,
and shut down without flushing the log. The mount fails in 3 of 3 runs
on the base. With both patches it succeeds in 3 of 3, and both files
have the exchanged contents.

The start offsets would allow recovery to check how the sizes are
divided too. I left that out, because it needs special cases for intents
that have only post-op work left, and for logs of kernels without commit
7dfb218c829c ("xfs: fix exchange-range-to-eof file size exchange").

The fstest that Kyuwon Cho posted for 8cd2a31c7f12 (xfs/611 there)
corrupts the intent. It passes with and without this patch with the
default mkfs options, 1 KiB blocks and a realtime device.
---
 fs/xfs/xfs_exchmaps_item.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_exchmaps_item.c b/fs/xfs/xfs_exchmaps_item.c
index 7d37ce501b..47c9a54473 100644
--- a/fs/xfs/xfs_exchmaps_item.c
+++ b/fs/xfs/xfs_exchmaps_item.c
@@ -352,15 +352,41 @@ xfs_xmi_validate(
 			return false;
 		if ((int64_t)xlf->xmi_isize2 < 0)
 			return false;
-		if (xlf->xmi_startoff1 > XFS_B_TO_FSBT(mp, xlf->xmi_isize1))
-			return false;
-		if (xlf->xmi_startoff2 > XFS_B_TO_FSBT(mp, xlf->xmi_isize2))
-			return false;
 	}
 
 	return true;
 }
 
+/*
+ * The file that shrinks keeps its size until the last step. So its size is at
+ * most the sum of the new sizes. The file that grows is extended at most to the
+ * end of the last exchanged mapping, so it then ends at or before the start
+ * offset in the intent.
+ */
+static inline bool
+xfs_xmi_validate_sizes(
+	struct xfs_mount		*mp,
+	const struct xfs_xmi_log_format	*xlf,
+	const struct xfs_inode		*ip1,
+	const struct xfs_inode		*ip2)
+{
+	uint64_t			size1 = ip1->i_disk_size;
+	uint64_t			size2 = ip2->i_disk_size;
+	uint64_t			sizes = size1 + size2;
+	uint64_t			isizes;
+
+	isizes = xlf->xmi_isize1 + xlf->xmi_isize2;
+
+	/* The sums are equal if nothing was extended yet. */
+	if (sizes <= isizes)
+		return sizes == isizes;
+
+	return (size1 <= xlf->xmi_isize1 && size2 <= isizes &&
+		XFS_B_TO_FSB(mp, size1) <= xlf->xmi_startoff1) ||
+	       (size2 <= xlf->xmi_isize2 && size1 <= isizes &&
+		XFS_B_TO_FSB(mp, size2) <= xlf->xmi_startoff2);
+}
+
 /*
  * Use the recovered log state to create a new request, estimate resource
  * requirements, and create a new incore intent state.
@@ -400,6 +426,14 @@ xfs_xmi_item_recover_intent(
 		goto err_rele1;
 	}
 
+	if ((xlf->xmi_flags & XFS_EXCHMAPS_SET_SIZES) &&
+	    !xfs_xmi_validate_sizes(mp, xlf, ip1, ip2)) {
+		XFS_CORRUPTION_ERROR(__func__, XFS_ERRLEVEL_LOW, mp, xlf,
+				sizeof(*xlf));
+		error = -EFSCORRUPTED;
+		goto err_rele2;
+	}
+
 	req->ip1 = ip1;
 	req->ip2 = ip2;
 	req->startoff1 = xlf->xmi_startoff1;

-- 
2.43.0


