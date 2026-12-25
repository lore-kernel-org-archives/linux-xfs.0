Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183394;
	b=gKsOIDEpoBQ8rcgSYee4+JkxnezkwG0XF9lqkYVvxVQDn/3IBHDtBAnYydN6yxwEj/XX
	 NLxGL6HGweM1EnLuPivfzLzqxPWTffl8S9jbFhNhylEFrYuCKPtc7/SmKb0J7cMjYCUmP
	 rFmuM6xpom8y5E91qf2wzaG669cTk1iS1uknkoxfZocNnSXHIKPDFRiRf4PDtsj7W9NKc
	 AlWOPvJCSXFw0RtsTSLwd2Cm77Fs4puDzqZ1eCeRxBOmgXycLiOdRiWSu/QW98uzrp7rz
	 cQneGyN+2IX+edkStwRTwEGnESJ+XB8vOqEI8YMmE9EWnPtCYH4vbOjujIJ7YeY15Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C72gE790Jv7l0nPxyFVPf+iDSuUKgVj6I79reimwJGQ=;
	b=vNkYRdD4WAmDhdOd+bd85I85U8M7qlHYBA0Taisw3EEmxHN0/tRVL9jhJICTLwVXKaup
	 my+AV2a9b8kJAD2x+nzwM3WF8WDLJqmhy1f2grefZ6ieBRkaFD7UGjk7DaWcfKQkwTcNc
	 PCYq1ENDNOtpkR7vlulbxe96MsbT1reRtzQu2fObd3rNceBiSE0f1GJq6JFgbpwjZJAO1
	 CrW574vmqOrnh32dGrlirdr0T+962nyfU9puhfV4yub6c/WxVP+4z3vIEOox3nnvUfILW
	 r4T/mKEruyKMdf8YL1DGsrO+rQC49bCKCf3z7w4ZAVe0j2vJQtlcMcucjaQUJK7W8rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKU4nNNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C5A606A326;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKU4nNNa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183394;
	b=PunfRCC4EyNjJgclt/9FhzepsN0uO+9i4d8jfsJJ5bq4Bmp551uuj8hPizZndZIwIpW7
	 +KbiH0gG7yS/bJPGjcrTewdtvpqu/X7SaEhfmXNFjfFGFNWec2k/iCZbheeF5JirjwqEs
	 wuCsXt/djXP/g0Q54YWz3NbHfPHSNri77+8jQkweLbu/zRiIlQdnuK9IBEeORDGV/nxvI
	 KgL5xnqsnjhjQ8PsXUTGcPsMvx0o7jAkOW/pRD3UD24gI6FycO56l8do6m8trr0lSviAX
	 c7SKy5Ke4tymrWfsmK4kUMT1+vQiysyQBwxcwrLhCa1XVKvi4IAATxxGTyOL2ozQZAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C72gE790Jv7l0nPxyFVPf+iDSuUKgVj6I79reimwJGQ=;
	b=veZHg7tb9jfG+ZzhpjJ0zfhPP9M8Ukvl7egGWuEVw9/h61vn6qQS8MRxyTZIfsRkSd89
	 N5piRRgsrua2VxgrINx1Fx1nWOkNSQt7yyr95wSCR31omuAa0845g88XS2wMHr99gVA3k
	 cHy8yP6CJCd5wTv9yV7SbI+A3FJZsmIk+CBDGwyDuVi/LUpM3VuhEf7My50MXgNoIU37k
	 mKreQXBlweeWr6/MtwyQL+cJge4AfYQAyZedSRFFcmmr1JU4ftugobj8+Vqbc90LSlo8S
	 XLVCbpb3j5YpnZE9sWUQ7Hj8nZhWQbIYK8ii5kmszsEjbw+8nn2Px8VlTyeUZMkWofA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7D8C1F000DE;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183394;
	bh=C72gE790Jv7l0nPxyFVPf+iDSuUKgVj6I79reimwJGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HKU4nNNagAfW9byWNpkORq0lHKh2mWEQnlx4sbOZNOy0hjo287Tis644yxMoknVSX
	 HCfgI8gY6VLTqHdJsBHoo3+RJiZraWQ60PsPs3KtB+YjZ8slVOka4I0q9TfaV4KW1n
	 BcvCIlO9v4HDQhVT8VugVUUO7dGfqZrpQfD4TBG2MCQZa8FnPs8/T5Qm9dsaz8at/A
	 M4ThdRJX1HYaUp4jFpCWUUq4JcmFvR41A7gCG7/vbpOVOKuj1HjSxqoR7pA0+audpe
	 eiCeAne0g3QpXCqzJ0iG/gXrfN6CxmA1enWdZGZDkHYMf/XNjCQdjEYQI1vnQZ/SVE
	 SqtWU9Q+8NJbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 464E0578B0;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:13 +0900
Subject: [PATCH 03/10] xfs: fail the mount if the last log record contains
 its own tail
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-3-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=2266;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=FGI50vRBocKl8ccd+2+LLlkQoYJV8r2IaFIvSH4iSvg=;
 b=I7qAoyGCK1oEwwds47kIGfQBI9Z24jMND1007dLI7dNTwFP2ORFGFPR51Y8KT+06qk44RPa55
 lWXQwYdSe/sCUR/vSXwHgWi7bFbsE9sLB+7MnzzWkVWlpShfB8arLVw
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

If the last log record contains its own tail, the check for torn writes
finds no record and starts at an uninitialized block number. Recovery
can then drop good records, and fsynced changes are lost.

A kernel can write such a record when the log is nearly full.

Fail the mount instead.

Reported-by: syzbot+b7dfbed0c6c2b5e9fd34@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=b7dfbed0c6c2b5e9fd34
Suggested-by: Edward Adam Davis <eadavis@qq.com>
Cc: <stable@vger.kernel.org> # v4.5
Fixes: 7088c4136fa1 ("xfs: detect and trim torn writes during log recovery")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
cc9af5e461ea ("xfs: use null daddr for unset first bad log block") closed
this syzbot report. But it set first_bad, and the report is about
tmp_rhead_blk.

Edward posted this check in April, and Brian asked what such a log looks
like [1]. An iclog takes its tail LSN, and then later checkpoints fill the
rest of it. Without the check, the mount fails later, or recovery takes a
wrong head and loses changes.

I saw such records from a running kernel on 2 MiB and 3 MiB logs with
logbsize=256k. In my crash states, the base kernel failed the same mounts
as this patch. The writer needs its own fix.

[1] https://lore.kernel.org/r/adO_Rm7EN4vwWaYX@bfoster
---
 fs/xfs/xfs_log_recover.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index ad7c8a0f4e..f35d6d8e18 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -1048,12 +1048,15 @@ xlog_verify_head(
 	tmp_buffer = xlog_alloc_buffer(log, 1);
 	if (!tmp_buffer)
 		return -ENOMEM;
-	error = xlog_rseek_logrec_hdr(log, *head_blk, *tail_blk,
+	found = xlog_rseek_logrec_hdr(log, *head_blk, *tail_blk,
 				      XLOG_MAX_ICLOGS, tmp_buffer,
 				      &tmp_rhead_blk, &tmp_rhead, &tmp_wrapped);
 	kvfree(tmp_buffer);
-	if (error < 0)
-		return error;
+	if (found < 0)
+		return found;
+	/* No header from tail to head: the last record contains its tail. */
+	if (XFS_IS_CORRUPT(log->l_mp, !found))
+		return -EFSCORRUPTED;
 
 	/*
 	 * Now run a CRC verification pass over the records starting at the

-- 
2.43.0


