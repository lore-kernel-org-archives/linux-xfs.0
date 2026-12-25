Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183395;
	b=VnPXSltVPgeyJdakAvxcDWjTcdi/7n3oSInRLOrwgFXaWCto+IYH6nDZl3IBzKNJ15YF
	 AbjN8V2Ul7u1oNIsYfZTd1VzIj9FtbN48ZPRlCtNCiw3I7YbyO1folqETQwH6kvipXd99
	 ULFcx58KakMOHFT9erpxkay/aeomQcN2Rgy6N0xq+zyB97zYa5En0C+Ts0//z9rvKnG8+
	 XcnnHzds0MgP2sRrC4Xkv+8h/Cq2i0VHC4Ud4lh6TtNoKJXfLGJmr9ImWwacimI75FG2i
	 9jTcZf+MlcHwOf+1dR9qhxcb++qGPT4bOaUFvfXx/GIVBXR4Pc5BkxbyCjOLKknYa2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zoh2Wc3Cw7v7i0mqEc+4Wvq6GwUoGa2MKxB2hCBLvm4=;
	b=rqMURSL4V7Fxg8u2ANICn89biRCKTsW3RWXC2A0gJR5e4klzALAGpVpR04NwCByM/t+q
	 2fxAOrhjW2KYyYoHwzFh+tGR+6WwVuaKGfwLrbl+Aou1c4y6H2oPmlj3MgHCsjp6krWJE
	 UEzBJA/MsJwQjey8m0Ys7JhQMQZj1GldqpZ+k3SjmYgTJ+WRQhBZHHITVXVc1uDktDZ7O
	 +l1D0TOp/CLceCLKrm3y68U6bD1zBiB1K9kKWG7Xq02+ZtWbypi86Yp3wBOhPsX8aGDb0
	 URDf2YZZujPvlbWAentHJfZ29XUz5QcJHioP1+4Sk785aOZTaV69W9Rhc2OL81yhMpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iceJdimj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E520D606A33B;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iceJdimj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183394;
	b=REWNfbaS5dcYtDV2vjuW51FDtDZeu6y/KZFsl2yqHboRrL60TltYQZBGSoULaqX7kkKZ
	 JQhnAGmda2+YYbWLI50g6cRTl/7Aj9U5uAishkHJ7hD2ZahmCX9b3xx5nyYwF4GPKxwoS
	 V/5MFsTlZrJ2Yryl+vZLtrRo+YMf8mEx0A52MVnvffPxPhmnSeAjyavRc2N5YBWCaP6Gn
	 6yfSVdYapNp1pALwT9ZEIeFKNMY+u9j0lm+2A/t5gEjrwZn3uO3Nu31OGNoFVCifQxZhp
	 q+ObwVATXblFbsj2cJ+rkfkhqQdxgiR7u7uZqT/95/MDyvuVzY/9zlIh7t66dqsWBYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zoh2Wc3Cw7v7i0mqEc+4Wvq6GwUoGa2MKxB2hCBLvm4=;
	b=T0RF5FyYCBQZswOgdI5gLYrCMg5s8GhDp9FKd/8zSFMchdnhRDiQmMYubdsLj0j6mKaQ
	 tVAvPK89h39hqGgj+BNkQBj8wd4pxyn9PyB4TMCaYXx2C8bs1TTW/u9MnHEP6TkOCaffA
	 e3pi2jW4oXLbJ4X7fcCElUh0/w48G3UJOwQVGYyYWiUqRv+PHjb7HjtmbSeh5BOTNq0au
	 FBeHstxMSF7MVmyrJiO1lIUjKfIrnLA0msxKjFcGWZpsJdG/kHkFfd2wFXZG7oFkwhuCJ
	 PnGBkYN+zrVq6+Lj8hvU+FHAM72K7gcwcaDGtQF2cDBFM/TJ5/coM4aghXO4TEfMV3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 476E41F000DA;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183394;
	bh=zoh2Wc3Cw7v7i0mqEc+4Wvq6GwUoGa2MKxB2hCBLvm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iceJdimjapdCH/872/oCQZFJ5FK+zDicj13kKmaHezTVbsfegrqZ5bhC0M2Q9o5ub
	 7cqZ2pWySIZJSAE7nIQ4bgBlquzUzP420dmhtqaEOwCpMmu6iYzPtTSXpQci0WyN5u
	 3ch8ao3KWuiyz7h49a9ji9SUuH8cqLvYvmviNBi/MKQ5BzRL+IS7lzBdQ/gKIPu6eF
	 c68lYA5XbXnK5kwwhc/5oYnEbSIP26BmKgtqa/AZQItg0lkYvfkKLfELYeq/IOxbuQ
	 k8GMce4Cbwd82h9YG0oUpCMLTmmbZtcQQuAv5G27Wkd1Ae7vH8Hyzlo6Ymb18ruoX6
	 bE3NutFit7o3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDCE6578B8;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:15 +0900
Subject: [PATCH 05/10] xfs: read all blocks of an unaligned log read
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-5-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=922;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=zjw3wYLJeo56+j9Z4A5mZSGSHEAOWF0LoYPFp/nlH00=;
 b=7opb/DSedurhtUJDjgaE8O8fOMmcJcxs24zmBvoUq72WYjbiBSV5KjnYeIUmwIKrys35b9Bkj
 hDyDzt+bSdIDQYlsuRyV0LPjhEkrltOTUZ7ZnfRKVQB3yrKyoIQk1Ge
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

xlog_do_io() rounds the start of a read down to a log sector, but does
not make the read longer by as much. The last blocks are then missing.
If a crash tears the first log sector of a record, recovery drops the
good record before it, too, and fsynced changes are lost.

Read these blocks, too.

Cc: <stable@vger.kernel.org>
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_recover.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index df7d543f13..c77d524dfc 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -133,6 +133,7 @@ xlog_do_io(
 		return -EFSCORRUPTED;
 	}
 
+	nbblks += blk_no & (log->l_sectBBsize - 1);
 	blk_no = round_down(blk_no, log->l_sectBBsize);
 	nbblks = round_up(nbblks, log->l_sectBBsize);
 	ASSERT(nbblks > 0);

-- 
2.43.0


