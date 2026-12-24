Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798114266;
	b=eajwwNmjDYkhx8Ey+/cQvEcegK6FAMQ00QY1U9M1Uy+suo2JRkLdycmjJLYxl7bV3vGZ
	 Mo5xiL9edUOKRPOPtBtmvVfHE4XBikVbnQc+NXEg61T8O8OUh1cqYzapR8sqw81gbntNZ
	 b7VtvjlV+WMBGZe454JhGSb1cZWDXtWVWunnPg0yjdZGnhMdMq1ncbhyuv+v2evlokrLB
	 neKOGbfRdAS5FJuh27Sf9IA/itxwfB9XDXUDZSvOZJOxfGGJhjpIiao4tJuRIBoD5ornD
	 RglMYyaf/WlNU9yZm8W6vyamnPIFn9gCeaoIRS+8itZWhxkkkndCtOptjcHP0CsiM6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114266;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gKSG71uMAqQPYqY+BEpMM0aCJ9hJm7V3aLjbmKERTXo=;
	b=ApvOsTfur0tmFwkZ7S6udcLlvti3go4MKjvN1DfBddYSXCRFxnzLhkzxkWskxU1VDwbj
	 WqbAcoWVInZSgOHgK05Bh3/YRTvY7KTFRIHI7cggCMMb18TVzyeokrRqvQ19A0CRFebbS
	 Ni7jBWVhRzgllAmq1Mz0pr2YOM7qj11zhtiJE6yPOKpTreKGmnvDP/EGMPqdx9PBZrdnJ
	 OQUPpZ5JFRwgJkVy7IG1pTS4XdGA+YwWrSBN4YffyzqwPFsKVyDFjsTVJGf15E4ya6pCe
	 QqI/SDkXTH7DLEzaKzUl8yhbGgwQLTtV7LZDmgfcmsYdC4eqDHhCVzNWzIqWtFxle0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1+jT2CJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02326606A338;
	Thu, 24 Dec 2026 12:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1+jT2CJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798114265;
	b=JZQPZvpGoB+Wm3Ow3RYOUG88qmWy27wd110xGUj1yeBdYrD1BdsQNQrTXx474ZWTGX4r
	 dAUmCe7ls/Sc62ii+mf/Qmvn1VOrVPuwuR8xxE27HY9oAO4p48lg4zo0rOGjgeMQZAwqq
	 1JSBDmb84SYa+eX4IsNr0tkKt4wb5GwdJ/gyanKdnEwR7SYLKAyGq+qJ41RxbDp2nugIl
	 4xYbncYgG4cM7gctHi22abagjcsVkzwEK34St5ZR1mS8G8qZlZdy8yY7LTn5Y9x0L3NA1
	 f4wILK4XomDJuME/pUbG7RZRf1Ri1Iw+H+/oNoOCY3J1rBKBtnxKFvDu7F0xvujBByg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gKSG71uMAqQPYqY+BEpMM0aCJ9hJm7V3aLjbmKERTXo=;
	b=xzW1BzigS1OOzZLgv1F2xqSVkxnCzaRWYtkJoRvG3k+6GjjTaHzLjOy+DU4B1OA4Yhqv
	 RlHqXzwqp0jhMHFkRZbJk0NrWNJoyej8VKLVte+ow7ixfSsguRTJdOo838p/prdGRi3y7
	 ezRs7WO7JVVEbosMKyRzk8ehSGUpTMvzkdboCkBWFWsA+HmMxAWFmz7JdcVYOd/zNSbJt
	 aJwomhbQeGpUW6XqJRcaO4C4R8dNiV4ZLNdhA8OpENjRbWnERSiVPZj1skRysptbPeS9N
	 PzRdZQc9z+B7PoM4H0BVhN1TTMO5Ur0icoBMc/Xl1TCSvwNHNV2DwlZuCl0PP+JUUCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3110E1F000D9;
	Thu, 24 Dec 2026 12:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114265;
	bh=gKSG71uMAqQPYqY+BEpMM0aCJ9hJm7V3aLjbmKERTXo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1+jT2CJuAFnkRAw387OnxKMgzFRbQjAcDS2CBe5Z/+Cy3Q0UVpq1PDfjDLan4pyS
	 Q/o47JcJzpunRVfX9LUSAFQA3iu+wMs9UHPegAeI40Ydm5efInxUUWzcK8mpVmCgsW
	 iwVAt5W2R2aKMXISuAzkL/mu46fnI9MQpTEkIrGPRM0372Sb/wiM3YO5Mr4jioRYiL
	 UDXHskzSd86Di8wd1QwKa/dVNA52Dc0Bk/dZ3PkgEbNXSHz/WDQT2WzxBQTliuSjK6
	 2s54hUNDgybyN8FNJeSx3462rCBxYqm2f4+vmPhmQjGSrDLWDziI5RhYs5XJJrin6N
	 dM/k1vSmdq6kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC4585751F;
	Thu, 24 Dec 2026 12:11:04 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 21:11:04 +0900
Subject: [PATCH 1/2] xfs: set the incore file sizes when recovering a
 mapping exchange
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
Message-Id: <20261224-xfs-exchmaps-recovery-sizes-v1-1-6a888d5dd4c2@samsung.com>
References: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
In-Reply-To: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798114263; l=2937;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=eQf+WAeD0RahphgzpwjiwueFB9lQeCl8892GiS+4BMc=;
 b=x1pQ+WieUD4zqk6mLlBtxwu3l3LeNBkL18DQYwMJQ70Zi7VmZN1wxhBcAX37lr0ShO8MMMVYN
 +2efH2YEP5oDXRCEoHDyT2cCzWUSP3B3pVwDScia0LZA8WJDxFfExWu
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

When log recovery finishes an exchange that sets the file sizes, it only
updates the ondisk sizes. Inactivation then uses the stale incore size
to trim the file that grew. This frees exchanged data, even after an
XFS_EXCHANGE_RANGE_DSYNC exchange that returned success.

Set the incore sizes too, as the ioctl and online repair do.

Cc: stable@vger.kernel.org # v6.10
Fixes: 966ceafc7a43 ("xfs: create deferred log items for file mapping exchanges")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested by shutting down right after a DSYNC exchange and by killing the
VM. The file that grew lost data on the base and none with the patch.

Setting the sizes before the exchange finishes is safe. Recovery keeps
the inodes on the VFS LRU, and if it fails, it shuts the log down before
they are evicted. An injected -ENOSPC from xfs_trans_alloc() lost no
data.

With this patch alone, the mount still fails if the logged intent starts
beyond the new EOF of the file that shrinks. Patch 2 fixes that.

The old comment said that IRECOVERY prevents the trimming. It is only
set on unlinked inodes, so I corrected the comment.
---
 fs/xfs/xfs_exchmaps_item.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_exchmaps_item.c b/fs/xfs/xfs_exchmaps_item.c
index 5b39085d53..7d37ce501b 100644
--- a/fs/xfs/xfs_exchmaps_item.c
+++ b/fs/xfs/xfs_exchmaps_item.c
@@ -379,11 +379,10 @@ xfs_xmi_item_recover_intent(
 	int				error;
 
 	/*
-	 * Grab both inodes and set IRECOVERY to prevent trimming of post-eof
-	 * mappings and freeing of unlinked inodes until we're totally done
-	 * processing files.  The ondisk format of this new log item contains
-	 * file handle information, which is why recovery for other items do
-	 * not check the inode generation number.
+	 * Grab both inodes and set IRECOVERY to prevent freeing of unlinked
+	 * inodes until we're totally done processing files. The ondisk format
+	 * of this new log item contains file handle information, which is why
+	 * recovery for other items do not check the inode generation number.
 	 */
 	error = xlog_recover_iget_handle(mp, xlf->xmi_inode1, xlf->xmi_igen1,
 			&ip1);
@@ -418,10 +417,17 @@ xfs_xmi_item_recover_intent(
 	*ipp2 = ip2;
 	xmi = xfs_exchmaps_init_intent(req);
 
-	/* Restore intended file sizes from recovered logged item */
+	/*
+	 * Restore intended file sizes from recovered logged item. The exchange
+	 * only updates the ondisk sizes. Set the incore sizes here, or
+	 * inactivation after recovery will free the mappings beyond the old
+	 * EOF.
+	 */
 	if (req->flags & XFS_EXCHMAPS_SET_SIZES) {
 		xmi->xmi_isize1 = xlf->xmi_isize1;
 		xmi->xmi_isize2 = xlf->xmi_isize2;
+		i_size_write(VFS_I(ip1), xmi->xmi_isize1);
+		i_size_write(VFS_I(ip2), xmi->xmi_isize2);
 	}
 
 	xfs_defer_add_item(dfp, &xmi->xmi_list);

-- 
2.43.0


