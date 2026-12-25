Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183394;
	b=tXWIq75lkzExhhQfKilPpqo441FTTQ6CFa2V15OLoDpOI2KrTMjoGqd6xW8hJpUowPlr
	 iJ6LMvgNj9anZ+5s9L7kdflH8iRqRa5a8gOkVjeYoeYq38f4vfTsAQg1wRpUX9wa1PnAT
	 8wZh8UMKHYrxo/OFZA3FJQ98WvaAnhDj9Y4YDlKlzPkZDZ7TCD1UkTuEbCml8uzotelMw
	 4GKHDTs5SHMdmP++6kFTjH/MW3Eel9rOcTMGqsIhJ3K+kGXl4GsdXhzEg5bV/XTLdj02y
	 Wt0oo6onIIV4Tz3wtUREfNRuvSgQm3egZPFSnS7t6+qCll7Q+H/gOJS3INT83DrBgxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GekgsdNRVA6LVZGQWwCz8MN3Ihlm7H/HrRiJ8hy+2oQ=;
	b=a1L8jd7taFhamyJV1Nb23DyCbimf8qfMkXp4dUDKapumN23bo77qKMrMM9zdtgSBWUZj
	 7sB0Ut+iPErm0jzXnwl3xxtCQ80lrYdOU+03ZOJAW7Gwae2z3ptGWy3l8UmFRFahWXa4G
	 XvEo12NfaIfwzcMYazZmQBU0nr8eQUA+XSUzPqDNL2W+MBGXtAbFOd9MCmHgtZ4JwVeyM
	 G8Vjzrjpvdid6PvIFo7jlF2rgXUn6Q9018sRaKEjC0PtD9f7pfTJzxIogbe1jOtxh2JsR
	 dRTWme0wv9TKczvIMwSVX+RiLhKDNAvWmqNzq8cojpP2K+d9PkaxktqRy8LNx1BsIag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/QLW65A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F5E606A324;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/QLW65A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183394;
	b=gjQGeZk1fjqh5kXplkZTlWJvnc3RCo30hAWa0ogWTZuyJTZLvkoiazAeJijmXo32vyxm
	 E3Ugb4ntPXQG6ZJF+0ZwdOOzjhgFRZOsPDo4PyiVMvx48yM1TW+941sRgKH5gKh46D/hz
	 6WoBF2w1WpubbCYSMWjAVo2x0uPyWt1JiV7jZC/YOaAXTqVhGFd9RRkQgy4AAPmUR9D3s
	 AcdcFbZvdUh1MZa6HN4m+/qH5h2oPPRL6v2nHfpR8gx6VI1wrhEeYSyww8CciaCO9A7BI
	 WAisw1Ewp4k1+tdBRItv/oEpU3T1luovergA7B4OiBWjbLXXEdIdvjZ2jsY3XOyDjGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GekgsdNRVA6LVZGQWwCz8MN3Ihlm7H/HrRiJ8hy+2oQ=;
	b=iRt/hXrsw3VhomygNuBtpVSxsmsc9y71p6ypnNxOepdGPxp/WKANCmr8fweC1gl3eBgv
	 Yqws+j/g/Znpy+ID9w7ONBF8cCyxeiyb0KGylxnbONc1NNaJ7hxKuvQAM8rVfZwYDEnvl
	 YJk6BTHfrHfoUlPZ1XZN0YO77vS8f7WZ0rXTbcJVEYClOT9w+Um/6lV/rrob812TGIMGf
	 X+2bycVvVHKe1A0V3bHFd6mTx/nY151sZpgMpttfjB2RJf5CIANSLQAqB2gKQ2b4ZvW58
	 KzWAkSfvvOiDJk93kj4mzOo5tj2CNvV/lmjh1/ZFZcjdeWXiOZR4GSAopH+bYX5cH0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F7211F000DB;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183394;
	bh=GekgsdNRVA6LVZGQWwCz8MN3Ihlm7H/HrRiJ8hy+2oQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z/QLW65ACOapm0CBLyCb/4n/4FVFGF+bwwNLVXYxUCHkVXI4Osra2I7vE9pxAKFe7
	 hXGTqV53zBvL5xFCT4aFJk5DBvDU0AfHayY5aA2xoBW9YVBxJyd8mWK0NeP1SoUslo
	 kQUuDaXhcWJmpy/KP6h0C9yMc9KFnu+KXvTZO+Aul80nhikVaOSxkA1MOai7apOoHE
	 zbsohpTEBEPDuDmfN9/PZdc88iO8WJ/LtnKRgI7K6WupTvryCSU2/EfCPEdh0y2oBz
	 yWPD+LkepjmHv9BadK/W5lhsBKMcwbnO00fkpK33jS+Ixw1EOhlDQKyO13/lByKHor
	 iMglpxZPu8GNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F20A4578AC;
	Fri, 25 Dec 2026 07:23:12 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:12 +0900
Subject: [PATCH 02/10] xfs: fail the mount if the tail of a dirty log is at
 its head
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-2-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Brian Foster <bfoster@redhat.com>, 
 Ravi Singh <ravising@redhat.com>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, 
 eadavis@qq.com, alhouseenyousef@gmail.com, 
 syzbot+b7dfbed0c6c2b5e9fd34@syzkaller.appspotmail.com, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=1714;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=ZPHe1mTX3a/8wmt3E8oBNmIxj/X+JLP1PLCrF4Jxduw=;
 b=E2QjHb9W1FDr18mmTjayROJSAyEhqAO1sLU7yD4Wts6uoj+MPnxv6E2TJ2N2tPu1pGK8n4/Yc
 jOfadOWkd//DAMbi65srWg+pZl6E/2I2ooHIWjUbg1TBLKJwcS1uCGK
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Recovery can find the tail of a dirty log at its head, for example if
the log is full. It then takes the log as empty. On a read-only device,
the mount succeeds without the changes in the log. With a corrupt tail
LSN, this can happen on any device.

Fail the mount instead.

Cc: <stable@vger.kernel.org> # v4.5
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_recover.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index ea4292dfb6..ad7c8a0f4e 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -959,6 +959,13 @@ xlog_verify_tail(
 	if (*tail_blk != tmp_tail)
 		*tail_blk = tmp_tail;
 
+	/* A dirty log is not empty. */
+	if (XFS_IS_CORRUPT(log->l_mp, orig_tail == head_blk ||
+				      *tail_blk == head_blk)) {
+		error = -EFSCORRUPTED;
+		goto out;
+	}
+
 	/*
 	 * Run a CRC check from the tail to the head. We can't just check
 	 * MAX_ICLOGS records past the tail because the tail may point to stale
@@ -1085,17 +1092,9 @@ xlog_verify_head(
 		 * Reset the head block to the starting block of the first bad
 		 * log record and set the tail block based on the last good
 		 * record.
-		 *
-		 * Bail out if the updated head/tail match as this indicates
-		 * possible corruption outside of the acceptable
-		 * (XLOG_MAX_ICLOGS) range. This is a job for xfs_repair...
 		 */
 		*head_blk = first_bad;
 		*tail_blk = BLOCK_LSN(be64_to_cpu((*rhead)->h_tail_lsn));
-		if (*head_blk == *tail_blk) {
-			ASSERT(0);
-			return 0;
-		}
 	}
 	if (error)
 		return error;

-- 
2.43.0


