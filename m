Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465214;
	b=kpLVvvRUZtnCsgwxXRPx+JkObhWHBKMO3CMGkF5es2ahemuWyVD5qPet4bFjyw05m2IN
	 XJh01XORaD01Uz3ighel1LemFoxwonqfk0Rq8Q9pbZpi0L6ePUc8Vmk5AXWYXebSX3tXX
	 NrAJeuS9Jgw68iWbkJP5hm2Teg7XsVAkx8nvqwVsUNh29jPDPPoWdYYSAg5VqI/ChVnvm
	 xDDV6OFQFw5Kq8lhpNYYSUwJXfpvT34CsXmFQooDUBaz5W15xxuTGbkRMSoj3T6bxohad
	 c90KKeVzvZHXC1pmTrMag8n/K49ZWFWQO0sx55vo0pF2rgks3Gi0CcgBPLgaGMecTQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=be2cYY1kcz4lTb32EB8lEH9cPT3LeL8YKYLRbuILN5k=;
	b=ipm4wL0hfmb0AFCgFpb29W1hoeFjkFz8v4kJLHGfcscLgbVQ15STJp2Q7ZfAaymqLohF
	 RpqOG6JlL2SgIZuuV38X6r7+7g3yucpQHAv0jrR/xTqvBAo1+M9rcMx90ma/qpeUxVHK8
	 f7pbJPdJpWIFqX8ZSsBe0T5eAADbs61lggESLnexj5QDTYKkuWt90pE9Fma0sjqPoEVPd
	 0V/loW5fRk5Pv02GF8uqihM0VJh0suuhbZ3xVGwkN7XKxiTtquhZKfj8A4aQHrnIRlCYF
	 +pIHeUuH1LUUF+XABtxSZ/sQM9+M9BoJQU/i7Gi60cE2geYISg2myefguywIsqLegBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC2jq7DT;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5A6606A337
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 10:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5A6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DC2jq7DT
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cddc597d062so1059436a12.3
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 02:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796465214; x=1797070014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=be2cYY1kcz4lTb32EB8lEH9cPT3LeL8YKYLRbuILN5k=;
        b=DC2jq7DThNXu5fqIJ+s6jgL6Ket/L+Sh/84cw6JdrAG61dikrDoc0L6uAIFXoGEhsl
         hKeiIAVtIlMT1XYD0pDx5nOy7psMkwPGv8VA7YDrRTYieOxA8NDTB75J3cpqkWtO8l4N
         nK7mg878W4Z5eD6ydKMmKx6ZwN7UE5KRw9eKzGU2wGoExIbjNfEOb0I27WuKFFA28I9g
         YcS2Prp/9AN2gAupHNLAiInOTqCPL7Qx1k9nCUK390SeBYJg+HaDPSHiVEczhovc58fx
         5Yz+DLfNsncsPGD/ZkAOcwCmQY1C1uk3HZNebA5ss10rNQaSSUZpfJ85OgLEHhzVJZ2t
         NDog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465214; x=1797070014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be2cYY1kcz4lTb32EB8lEH9cPT3LeL8YKYLRbuILN5k=;
        b=KoJRwNq2kjWFaauKvvkODO9YVWqK6q3whFCkjLy9Rhvni22ENy2L8LXdt9JHILgKJ/
         BOBfLlUwVBh9VJDiPjxbxXOP6zrtzpa/16FWvDpci4QJNjwPt+rNgWf1s+s1nhUrADoL
         rYYyE5ZzaztnXgdWfppOArdgl12HAYrhaHFT0PFs9cEhMuKUMRgmaBwSz0F8WYaW0TWn
         4t1AmUQ/2bQEtJrIifsyXdplGMjPuiPDcqnxFVNfB6uPuHSmAX2tOYSMcd+Xz0+z4EOY
         Go7xeOuyAJ1oGOVOJm6BjnriLE/cqka+QB4cjwv8/z5DAE5Rk1aii/bE/Oo78voZNGsf
         wJvQ==
X-Forwarded-Encrypted: i=1; AL+hErEQl1iL4dAI8RN1E2x3/b8OZhSWpKpQiNx2F1xzgrj9YFzW0hFEXLKgKtUUpE5s4TarQpwHe0lWazQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9osNo6sq7wPVqIeMMg+49Y+qAsmqRyAstGaWvo1Fmrg4wNoLVS
	cAVU+hiLNbXUm2S1WYBDzSuiy4HFXljPZBifXlCtKbaD+j2h4XTfwdd7
X-Gm-Gg: AZFdTZcxWdIJuoDkpRM+NOK11X8xYe5abFu8OWctvtbqnfVxsLMmlEx7izGiy9tFCT3
	BhAb9Pj/3+PazqjxE8y0pKjKaTeh2y6kXlFoxDfx/RJIEMWyb7Oc6N0qSY0LWvtCCGFpNCV4Czi
	nu7C66Tc+wGtuWrOIaBd+B2VSNsmuw52BqnEMDjGl6hvg7MVwzhJe2HRqRScIEt9p9vA5Uh9CmV
	PeNiDnnuU6OYcoFYGeDS2DIcPbS+5x8UpXcTC8UeDOxbJSeaYJ/4Ig6jwqqqnsWP7bYxEQPBh/z
	4G1YLnkO2o4kbhgbaRHOtznGKCybGZ23enHySnBxbQ/jRhscl9E9/oA8C5VyP5fM4DygAsngpU4
	SXc7U3KytJZ9Q8YCip3XiDenZoAySVa3nGeip19ZTj0eannPQqrIGZDQt6BDsCo5W99/XQIP0db
	hWIrQ2eBoTGWRLUQySp7A5U3wBb+7vUhPfV2Z8AT92fe4WU029affcHj+b1IeidPgzl/2+plMcO
	ZSbq8SyHZFw3CiCRyKWSbk5oljITSaD+XmMg9C42ikueZU7CbQxbe/1i7Lg87Gx3t29k11HDsyx
	CO+5s65RaqRJXC1+SMA7JAmt3gWTeZUh+vi51jhbiQ==
X-Received: by 2002:a05:6a21:8cc1:b0:3e2:ea7:618 with SMTP id adf61e73a8af0-41561745001mr4489394637.18.1796465213365;
        Sat, 05 Dec 2026 02:06:53 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2656666a12.26.2026.12.05.02.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:06:51 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>,
	Eric Sandeen <sandeen@redhat.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] xfs: exclude unlogged remote blocks from attr set log reservation
Date: Sat,  5 Dec 2026 18:06:43 +0800
Message-ID: <20261205100643.3353410-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In XFS, small local extended attributes fit inside a btree leaf block
and are written to the journal.  Large values live in separate remote
blocks written synchronously to disk without being logged, unless
experimental log-assisted xattrs are enabled.

When checking the minimum journal size at mount time,
xfs_log_calc_max_attrsetm_res() counts only the maximum local attribute
size and omits remote blocks.  At runtime, xfs_attr_set_resv()
reserves journal space for every block in args->total:

	.tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
		    M_RES(mp)->tr_attrsetrt.tr_logres * args->total,

xfs_attr_calc_size() calculates args->total for disk space allocation.
For a remote attribute it counts both metadata btree blocks and the
remote value blocks themselves.  Using all of args->total here charges
per-block metadata log space against every unlogged remote value block.

On a 1KB block V5 filesystem with a minimum journal of 1,176 blocks
(1,204,224 bytes), a 64KB attribute adds 68 remote blocks to args->total.
Across XFS_ATTRSET_LOG_COUNT (i.e. 3) transactions with log header
overhead, xfs_log_reserve() asks for 1,228,800 bytes, exceeding
log->l_logsize and making xlog_grant_head_wait() sleep forever.

vfs_setxattr() holds the target inode's i_rwsem exclusively and freeze
protection before entering XFS.  On a directory, the sleeping task
blocks lookups (such as lookup_open()) and updates, prevents freeze and
unmount, and triggers a hung-task report.

Triggering this requires a small-block XFS filesystem with a
minimum-sized journal (CAP_SYS_ADMIN to mount an image, or unprivileged
setxattr() once such a filesystem is mounted).

Subtract xfs_attr3_rmt_blocks() from the block count in
xfs_attr_set_resv() for remote attributes when XFS_DA_OP_LOGGED is not
set, leaving args->total unchanged for disk block allocation.  Mark
xfs_attr_leaf_newentsize()'s args parameter const so xfs_attr_set_resv()
can check whether the attribute fits locally.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/lkml/CANypQFYgKv3Gs-sR1bO7W241rknGqx1byaP+sXQNiKMjQ6s=Sw@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/xfs/libxfs/xfs_attr.c      | 11 +++++++++--
 fs/xfs/libxfs/xfs_attr_leaf.c |  4 ++--
 fs/xfs/libxfs/xfs_attr_leaf.h |  2 +-
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_attr.c b/fs/xfs/libxfs/xfs_attr.c
index c4bb59633ce8..ef51158a1948 100644
--- a/fs/xfs/libxfs/xfs_attr.c
+++ b/fs/xfs/libxfs/xfs_attr.c
@@ -332,12 +332,19 @@ xfs_attr_set_resv(
 	const struct xfs_da_args	*args)
 {
 	struct xfs_mount		*mp = args->dp->i_mount;
+	unsigned int			nblks = args->total;
 	struct xfs_trans_res		ret = {
-		.tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
-			    M_RES(mp)->tr_attrsetrt.tr_logres * args->total,
 		.tr_logcount		= XFS_ATTRSET_LOG_COUNT,
 		.tr_logflags		= XFS_TRANS_PERM_LOG_RES,
 	};
+	int				local;
+
+	xfs_attr_leaf_newentsize(args, &local);
+	if (!local && !(args->op_flags & XFS_DA_OP_LOGGED))
+		nblks -= xfs_attr3_rmt_blocks(mp, args->valuelen);
+
+	ret.tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
+			M_RES(mp)->tr_attrsetrt.tr_logres * nblks;
 
 	return ret;
 }
diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..a0ef5c557ef2 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -2920,8 +2920,8 @@ xfs_attr_leaf_entsize(xfs_attr_leafblock_t *leaf, int index)
  */
 int
 xfs_attr_leaf_newentsize(
-	struct xfs_da_args	*args,
-	int			*local)
+	const struct xfs_da_args	*args,
+	int				*local)
 {
 	int			size;
 
diff --git a/fs/xfs/libxfs/xfs_attr_leaf.h b/fs/xfs/libxfs/xfs_attr_leaf.h
index 72639efe6ac3..b74fcf3a3041 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.h
+++ b/fs/xfs/libxfs/xfs_attr_leaf.h
@@ -100,7 +100,7 @@ void	xfs_attr3_leaf_unbalance(struct xfs_da_state *state,
 xfs_dahash_t	xfs_attr_leaf_lasthash(struct xfs_buf *bp, int *count);
 int	xfs_attr_leaf_order(struct xfs_buf *leaf1_bp,
 				   struct xfs_buf *leaf2_bp);
-int	xfs_attr_leaf_newentsize(struct xfs_da_args *args, int *local);
+int	xfs_attr_leaf_newentsize(const struct xfs_da_args *args, int *local);
 int	xfs_attr3_leaf_read(struct xfs_trans *tp, struct xfs_inode *dp,
 			xfs_ino_t owner, xfs_dablk_t bno, struct xfs_buf **bpp);
 void	xfs_attr3_leaf_hdr_from_disk(struct xfs_da_geometry *geo,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

