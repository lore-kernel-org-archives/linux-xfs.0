Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404930;
	b=FClAzgKYBrxPkOVqy9K0kpMGbniH/a1MLbzLQgZ1dWCQgh3+X3nuWV1yElPV2khqJ3B2
	 UM9UPdwehyiNWI+ud/EnH02rFCYdQUnXq1cF6vTE7kwS2TbK0YGr8gE91OahnyRLlXDIt
	 Emch1GXbf2BBPrdflj0JtRMwN+3WULGK9Vo9rOfrLTRiIdevsWIasPAPqpWAZxeGBH0ck
	 Oxl5nQXgmcLKGYSci67p9B+b8ZCMIAQ0ZeYuGYxRNRceKWY7DagbS5kQPsioErQEDP6Qt
	 6XeG46GSr53qfgZPNKN65xRVjOF9RZy+BO43jA33RYRrXt4VrjoZ8S6UWnRrZgbv0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404930;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FtWGtq74II3wBEjZNS7bZ2QW9Jmls51tcFUBkOKeuNs=;
	b=FaQzLTM30tM/JnelSRsby5PSvWhqYSPMhWuLc12SdbJzK0e7t8qWlwRW0nfWLG/J5Ncl
	 5yX2KdHMpqWBUBf+Hkv3flbC5b9r7nLU1YuAdtJw28eeuJRtc6Th5N8hAcpcaKMdFVffg
	 on76BznrUU2h+n/WByWu/ANe/RabsS8Zg+HVMi4tFKPG34Nuic0rYLv05YDBHCJrQIdp9
	 8X2z1OA2RhzPG2ZJLquiRWsB315iuMh0jl8UsET3WFbhNecvHv77hryLM/iTgF14ltVh3
	 h2AHDPSwT6R31IlpbnE1FirvpUcvWabOEWQjNtSCyJY/+k0boBWG/4MzYdduG2HpI6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pfgl8BpN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VNI6Gksd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A970606A325
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 20:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A970606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pfgl8BpN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VNI6Gksd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798404929;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FtWGtq74II3wBEjZNS7bZ2QW9Jmls51tcFUBkOKeuNs=;
	b=Pfgl8BpNP5VNIvWE6Kd3Vji+sC3N7JVKtkQUjPciaDuAac1nd7gWW1Hic/60v8SMCQjaEn
	lrZx/iWNm5I/bF8VCeGa2+qHk6COPbrkQF13SdH+f3wSnBWM5WvrPjy6TcoufmtXVBWDDn
	mr62kOV4Oj7ARwE2eMZGw+m1w/U1wPo=
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com
 [209.85.160.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-CdZoFcClM86c1Aa-d5DS2A-1; Sun, 27 Dec 2026 20:55:27 +0000
X-MC-Unique: CdZoFcClM86c1Aa-d5DS2A-1
X-Mimecast-MFC-AGG-ID: CdZoFcClM86c1Aa-d5DS2A_1798404927
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4a68926c8c4so3911798fac.0
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 12:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798404926; x=1799009726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtWGtq74II3wBEjZNS7bZ2QW9Jmls51tcFUBkOKeuNs=;
        b=VNI6Gksdi/293C6womYpL0R2u0coXYdWZswoI87TzZqLXYkTGxwPoqHWMIXyNCLs1O
         AXXmvkO12BX9Va9nXCyZu5tKDrKcYBB82yGM6GCo/hIT8uWuUEXm+PeRI+oDTb1k6Yi1
         yGosPlG57ljbeaDFXM3h5uhn1ErYJzRWSAOseZ+EU1PjorlMBjCUaZwQ7Ms8YUxpt3BJ
         BllZozjZiGq7Td1wefPg1jmmTemUK+TtBjmXwwB65/4JS2WWpL8Yt02F5O3efeHTk9FG
         bLMzc7Lz/2E4Cqfyf0Uf0g9HnhrXVoBJ5oPU6nxi6FCm7iR7ilJ+QlfQJwFj7DZ8cY3K
         RuHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404926; x=1799009726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FtWGtq74II3wBEjZNS7bZ2QW9Jmls51tcFUBkOKeuNs=;
        b=D5SPIE9cONfipz3bVLYzIZtFH2DcST8MEpeW6MUdpWjHu6w1rlRqQKmyMK2hKO13m5
         kFl05BiH3CZfXJz8+9kWlVyYCJ4nOI3cLFHrvJdgmky+3hyYdxMXVMyrV27fuz1rlMO4
         Q9KX+MH+OmGsJxfm5sQYNvSft9rZWBnVJocM7p624jJtV3nMZJQamWlq68GvO1w+Ll3g
         e7bfh0UQlBQEGWUDlrm1a6kqXiEQYGfwtGyfn1kRvWyy7wnfb8M78UNJBjAJIRa/+Zt7
         +T7bM7QCbgyjQyOY4JfCK0L08jVRnu45zPXqUMnSkYkbS5qlOzOM8oo1iTkPwhGOS/wf
         qCpg==
X-Gm-Message-State: AB4q+uF8TzkFo5VnlSzFjl7ohmU4kt07jS8VfvUNZZ1KyWAbWPFpKQgq
	gul/TWizZ+h6zSb3D8LOc9MsK6iNfpeCmUP6XMaK/hd92KLJ1HKWYcdsJVSMlg7RlirBfGz2GlN
	Ia9FM5R+AUhL90P9vnKOzPnoqHvUZ0JjYZ6MhnJYZCTCKXBRpJUH0WyGT1NNR42yujPziRQPxEU
	Ng+d08kYS/Fl0YntxVP5gwLFjJm89MPkh2tmSAEomo2sMZ9fo=
X-Gm-Gg: AZFdTZe7L+uiYnnvxF/T6uPTN7s0pBTFWWFWUEw8/Cv/+CUGBuKE4vuwIWZtvhPvJBd
	IQiEU08FjYPhNNMOhnF66NG/+zOSiAgSx+3E6w8S4yT4CUbElm7d6FrZ62MZjcET5TZY77ZCZZW
	xLzfmTOoLwkZcW5h3wzwyBQ+sOTqS3fniEcN/HrMUIYkcUI8yq17xs+LyAIOmgCsJflp8W8sj3m
	zUoRwGuC/LqLCm/jgTdibDxewd5byV0nrgA1ioXuG5ulYPjKf03Svw92HCq+NsYL3sW8iwAWcbf
	5LD8eJaYEKJbeYg8D3bcDycSVbHBpThzTLKUl5oWBvowAJzZBMd/YMU3bxYLDNqOp7R4gwJe6Pv
	JRr1XXoSJEatm2ChByn4ApLDG47D++lSmBWkhguPXkdGUq+6JLOEKzuYGte9KLJuF4zD9HPfJBa
	JlA0BSTsG5k1vdgM2g8gZgZlCf
X-Received: by 2002:a05:687c:419a:20b0:524:fe86:c1e0 with SMTP id 586e51a60fabf-524fe86c229mr4968398fac.50.1798404926550;
        Sun, 27 Dec 2026 12:55:26 -0800 (PST)
X-Received: by 2002:a05:687c:419a:20b0:524:fe86:c1e0 with SMTP id 586e51a60fabf-524fe86c229mr4968388fac.50.1798404926074;
        Sun, 27 Dec 2026 12:55:26 -0800 (PST)
Received: from big24.tailafb26a.ts.net (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b31a3c9acsm13487767fac.3.2026.12.27.12.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:55:25 -0800 (PST)
From: Eric Sandeen <sandeen@redhat.com>
To: linux-xfs@vger.kernel.org
Cc: cem@kernel.org,
	hch@lst.de,
	dgc@kernel.org,
	Eric Sandeen <sandeen@redhat.com>
Subject: [PATCH 1/2] xfs: move LSN checks out from under CRC checks
Date: Sun, 27 Dec 2026 14:48:11 -0600
Message-ID: <20261227205522.1136213-2-sandeen@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227205522.1136213-1-sandeen@redhat.com>
References: <20261227205522.1136213-1-sandeen@redhat.com>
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

Today, xfs_log_check_lsn happens together with CRC checks, in
xfs_btree_{ag,fs}block_verify_crc() - which means that a failed LSN
check will report EFSBADCRC, which is not accurate.

Move the LSN checks in with the other header checks, which will lead
instead to an EFSCORRUPTED return on failure, which is much more
accurate.

Signed-off-by: Eric Sandeen <sandeen@redhat.com>
---
 fs/xfs/libxfs/xfs_btree.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index e03b83b1d9b2..6e7a98363dc1 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -420,14 +420,10 @@ bool
 xfs_btree_fsblock_verify_crc(
 	struct xfs_buf		*bp)
 {
-	struct xfs_btree_block	*block = XFS_BUF_TO_BLOCK(bp);
 	struct xfs_mount	*mp = bp->b_mount;
 
-	if (xfs_has_crc(mp)) {
-		if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.l.bb_lsn)))
-			return false;
+	if (xfs_has_crc(mp))
 		return xfs_buf_verify_cksum(bp, XFS_BTREE_LBLOCK_CRC_OFF);
-	}
 
 	return true;
 }
@@ -458,14 +454,10 @@ bool
 xfs_btree_agblock_verify_crc(
 	struct xfs_buf		*bp)
 {
-	struct xfs_btree_block  *block = XFS_BUF_TO_BLOCK(bp);
 	struct xfs_mount	*mp = bp->b_mount;
 
-	if (xfs_has_crc(mp)) {
-		if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.s.bb_lsn)))
-			return false;
+	if (xfs_has_crc(mp))
 		return xfs_buf_verify_cksum(bp, XFS_BTREE_SBLOCK_CRC_OFF);
-	}
 
 	return true;
 }
@@ -4831,6 +4823,9 @@ xfs_btree_fsblock_v5hdr_verify(
 	if (owner != XFS_RMAP_OWN_UNKNOWN &&
 	    be64_to_cpu(block->bb_u.l.bb_owner) != owner)
 		return __this_address;
+	/* NB: in-memory blocks have 0 for LSN, which will pass */
+	if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.s.bb_lsn)))
+		return __this_address;
 	return NULL;
 }
 
@@ -4913,6 +4908,9 @@ xfs_btree_agblock_v5hdr_verify(
 		return __this_address;
 	if (pag && be32_to_cpu(block->bb_u.s.bb_owner) != pag_agno(pag))
 		return __this_address;
+	/* NB: in-memory blocks have 0 for LSN, which will pass */
+	if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.s.bb_lsn)))
+		return __this_address;
 	return NULL;
 }
 
-- 
2.56.1

