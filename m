Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183394;
	b=SULJHQb1QNzRFpKrgco61MhCfV699qq5juOIJpUnY4dqxz2Ge5leiiF5/vs/IAmFrOsH
	 oiLDZsFWypxGlR92ICuMpCinWjZtEIrd3yKrKX/BuMKprlOhSnK5ovmLtr+uffUjoDf+R
	 0yU6KNCkp1sF02c/WYlW0FgXukfb3/wdJukBTFesoU4JY8RNOS46T9kHz1fjiiHGwDEXH
	 Ol3MGePPyJWrTcoiYgX2SlkK8p0P0oTb0hcN8m7G/AjWSrxmvb5YgcXyUAFWaKfgARIak
	 LDe1g0pwpv64NobUtgpDIKHQC1DeDHlrxj3F4B1OWsF81IpQZHlNWQEVCmvoz09TqmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwXNNixjNkrtBoGds5TxXX4Vu8PCEsxkzcVN3rufDEY=;
	b=A1NffxNdgvr/1h78o6G/WC5NLN05UHx8YyMjUWnwVmTnHF/wkbVQL5aHwYq/iussM/R5
	 zI5d7bIRttsNG0/BYZagO9htMtwBgL2SxcVPsasXO3L64mV2YOwqlkmaLIlB9jT89yi0g
	 qiBNFMu66+X3Dny2NYlbGrOxUpc4FI9I8jtIJe++sAWQ0DYJwN6sGNczlP5nXBPax1pYN
	 J5YPoE92KtFe3DEdCsxb6qTpIBi9cydmZGRoU1nbwjqzgO1q70UcDfrm/9100iJlVK/ZE
	 XTWWc9xavI5N2JqRg6eIcwFbJHdOkiQ/uxYOBrofQ5zSjkADUwmMS2RMCa0Lnb4loSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqN84tNJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1627606A31A;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqN84tNJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183393;
	b=e4Dqm27a/hVTEYxfn4qa1r/aGfO+Wzxpqn+xEJrgMzbdavpLBNOc+xuTQFpaByQNWNU1
	 /lRfB3tj1yCJEc+omx1xa5i/TYVBxy9wcPJ405fdXLBS6492BSoPgie/iLiXUd8nHFUpG
	 q8v2FuZP4oI1tnHl41+/K0xybuMYuPGt3Aqhz285nlbwz5tzjJK12xfa36/hpkFwdMiBQ
	 Ou/vBlX4rqFszvz7AVtX2TuNzzaRoqruJR55m26ELf5TS44A66QhqefS8piDSLynFwPNE
	 Uc1OWsK8G4cyT63IudjyUrbu/BHbVWn3YhY53cwYbR1Fd1h6/F7+xxd7YPB2EduzFQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183393;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwXNNixjNkrtBoGds5TxXX4Vu8PCEsxkzcVN3rufDEY=;
	b=OfQaHx4x7MWz9k8GFgqoXfgEcQybxsai/h8WCikEj4lr77XkMPFgtPWMB0iUiTP5q1xU
	 76oRqTFfP3H5yqQRxjI9Fw9fz6KzuQy67MS9nEPxX5wn7Nm8m+Lx3dgP/Dumvuwdavi4p
	 Oci9D2lcP9ubeCuF4b924Wn0iMpD+uvB04z7GEA0JIlc1EzM0MmFKyDDBQpp2mMWfdUrG
	 JKATcUIJ+BKx90cb4YSvcjXbTjfpOW16snjaQzmHuhnhFC8bIK/XuZZ5dbxbOFEUhswMM
	 zjTtGOHR794INY9IBMvLYjq1C0YF0zQfrznxsJBD0N6177SHRy/klEFUajg9V/MhuyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E8EE1F000DA;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183393;
	bh=uwXNNixjNkrtBoGds5TxXX4Vu8PCEsxkzcVN3rufDEY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GqN84tNJS+lZcaFCaLMwQAWnZgzCyuVieh/+WBUckfONwWhbQDHk0kiEcR0Ov6F5H
	 1Cc7TQRLHhmdchzHcl1ggCB86il8ZOGY/v/SZInFfx/d4Z6SgWoXD8Hhz0RHq07DLe
	 EccEvkNHfiPP1t9JsnTB84k2is2BZTcwvDYGmWKk1PRviriLmCfiy6IOCoRf919yN1
	 7Xc+qz59X8XlQTt/x7whNVbkzZlwsIXOoA9I8zt5uTuvF5JMQrQJRGmD8Homx53DDB
	 Pb5ul13QI79DKSXwY4DGllnS06aIEySoGZNk0gDH7aqXP7DRF7ygfwXiz3kPY9ua7H
	 S5qlCICSdxwFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B15B5578AA;
	Fri, 25 Dec 2026 07:23:12 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:11 +0900
Subject: [PATCH 01/10] xfs: never replay a log record that is newer than
 the head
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-1-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=1109;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=6jagJgGpXQf8v6oi8ZRLB0q6OfmaE4lmmt4zXx3mEN4=;
 b=jZoz9S7pVUmeRTgBzjhbIG3zc09/s7X4M2sTJzhYymmjKlMdbHntl3GJPuvh9N/4nfXe5SRMc
 itAv+i90oTHC2L8BRZoHYGkElXno98+pF6qlRbR/izgJ1DWcPsl77AQ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

If a crash loses a log write, the records after it stay past the head,
and can cover the tail of the last good record. If recovery reads them,
it replays changes without the ones that they depend on. That corrupts
metadata.

Fail the mount instead.

Cc: <stable@vger.kernel.org>
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_recover.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index b370346302..ea4292dfb6 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -2926,6 +2926,12 @@ xlog_recover_process(
 		return 0;
 	}
 
+	/* Never replay a record that is newer than the head. */
+	if (XFS_IS_CORRUPT(log->l_mp, XFS_LSN_CMP(be64_to_cpu(rhead->h_lsn),
+			   xlog_assign_lsn(log->l_curr_cycle,
+					   log->l_curr_block)) >= 0))
+		return -EFSCORRUPTED;
+
 	/*
 	 * We're in the normal recovery path. Issue a warning if and only if the
 	 * CRC in the header is non-zero. This is an advisory warning and the

-- 
2.43.0


