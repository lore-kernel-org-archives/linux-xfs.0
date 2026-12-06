Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561045;
	b=2/iqL4j8q8TwRqwbO2DEfySu9AEY4T8k89XR9jAWJE6TVvRtYEP6x1O6oQVloV8o5BEN
	 Q5mq8LpQkYG6ytJ3af+MLlLzWDofrasQo3zXNQiNJo+c7d7I7cCqkpcnQy0t7XzDfNT20
	 6bQL8hkVfqtL+QFzYAqJtOiSPaZenYP5EotozPTrveERYqGPSGtnxBj5Kj41hNAxXj+Cu
	 8uHt9kFKssKWwtqWMA0WXjkhn2S53+rhi8YASsa2OvkPavoUgc9eTnHzQv+YjqOd5yYT8
	 Kd37KzHc3nG0WxGIalvq/vbM7q47w3YCBbrdbDNzzBSa0ZXHgUr/Yk0g3K11+jZZfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
	b=byOy5/s3Tz9ynOad+sFMkbwnl9E0Mvbiaw0XBknAABvNQTDqErfx48pmnGIUAvdaCIKd
	 0JKuMMIXXrcll4C/gcHCXoADXe1hai2YOi11fvtWencyVDGfr6z1ak0sRBW6Ngo9Gu5mN
	 0DSG6A8W9d01yhmIRXD8qJkyWIbPzpYmrWrgGirDl2gLH3VGVaP93C9Gbsq2y76pGJktG
	 TUJ4Cm7Opgyb8cCJ+LQb5gZa9QfjWSKEZZTZpUfI1kTl+fdEgh5qW2gh9Ws4Hy4T9lbeo
	 fzWuoTs4Uqc1q6s0Fgv+nkoX+3cfqWtUnkj4djLZkGFzTiL/7iPh4aPWffCX2zjT+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZkRHq3T7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2A0606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ZkRHq3T7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so3382795eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561044; x=1797165844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
        b=ZkRHq3T7SxVV7RNfkvT2/gythhI8pfGUhherywm/n0/ydz62ZFQajFtUso4yhcTK5D
         TTslyw9NFAHwJVKuvcm4ykTrBb/keL2gJXeC7miQdWxw+6oSLh+uYd2T8bDIy9qRhvNu
         BgP5p2wfAVnY6yTKlCx7smV58uov0cPTBNipg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561044; x=1797165844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kDokpLFWKgEIJvC4vjh1eprvThfgKAyZXm8KJnL2/jw=;
        b=B5ZJJg6LqVe72E9TJDuxsz2J4sJj3+gvY2KgxiCAEpyX03Idz7vBsfQHWp0dCY7Gsb
         BdHsFG4mhFJTvx2IO2NNPOtKicNzkejvH4cEsJBBNGFw37yQuLXaoCKtT7va8Np71hWg
         HCSOMQGbmNhODLl8PDAFJSKbgpzRmt0s/SRq2TSjgpYXGK8DLQjwRYq2LRuRYFMkEodT
         k6d7jbx0gZOG8VbeDUsdqy8BD9BUsq7/eqwTOx9vUZX9ul6JYXV9j6x+oTg4yLvs68cG
         ROi5Kl6uF8jyQkx3/nFpiKssgpVAlLs97inGwnB4o5r3wW9UrIAQWEmw1AWyCNoXXk/X
         g09w==
X-Forwarded-Encrypted: i=1; AL+hErE7JCM2hN5F6rRFbSuweVL6syujasQOxNdLFPTIm1QgJbRNbZTa7WgaDS2c18FWU2y/sNwC7LMBIa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Kud1C6C0HsMPY2xtY7zlRs7loLGEftEy5QNBQtcytwCQeOzfQ
	waVhzjT0BRaNeqxnrZbIhZcmNmMqhSxyWjeCTpewY6yn6JUCJfZ9WjlJD0Ews6Ux9fw=
X-Gm-Gg: AZFdTZe+vVV9/jB4/6AefLn3i+ae64+gPSDAECj/RBCueV7ZVOrluZ7PGsQQG5jEaU9
	LYtBsvmCOzvFkDA5FVr09B6IBEA/NhlaVWnmJjaYxFPbCULu2AiLLhuRMfBNUg3/M1TfrlJIRZj
	og7uA/6aWHGQvNQS9Vkx0wg98IET8tBRQ7H7/hCqSLOOLP3jrwe4uxGB8HAK+0CBheal3ZtPwaH
	ZD3rNH4xQOsEX766wNQtzjZzqlMv0J4mt68SsJOmueCJBDI8kr4BkrZWmPGWf0tVb96n0yI+70y
	UQVCHCg+X1AfYrMCkVrttzTFAEMtWH2CZ5RwZZthsJWaiKaGNIujn521G/nXBmAuyLTyFqdBPFB
	uad4xF1eVCSW9IwEKtkVCe8+Ox1XuH8yhGZLUv9bsC6gYWMPiA1xIzQoe3QKs8wlrcP6i+QUKsz
	T7F6CTLhHp6KhyAvN4oKBd/7lhQ3tvwVR0+xjiSWpWBDkxLWxrllz4NdQVm/zTPvN2z5GkslGU4
	Drvmp1bA8sQ7/aNzZHxE2gpi9yxpxLYjmrP2eJ4chHldQlv6QnkdN/h1z0aYl9HK0L+DkLSPvRM
	MOY2uHmc670vuKJ5KrH0VXZYU6HvO2wbAHktJVQP+LilOb4EBchVEa0PygM/qPbfJgwnSrsrVzS
	DIRy4aQ9IQVh2EDJIhopD6dBscNlI9AVCuVSzjGbIFQ5yXXdIsTXvz68ABJxRmGJULg==
X-Received: by 2002:a05:693c:881b:10b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3875211c1a9mr7866320eec.24.1796561043966;
        Sun, 06 Dec 2026 04:44:03 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm47377844eec.10.2026.12.06.04.44.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:44:03 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Long Li <leo.lilong@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the dquot log item regions and offset in recovery
Date: Sun,  6 Dec 2026 18:13:58 +0530
Message-Id: <20261206124358.1311023-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-dquot-boffset.20261206@iiitd.ac.in>
References: <xfs-log-dquot-boffset.20261206@iiitd.ac.in>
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

xlog_recover_dquot_commit_pass2() finds the dquot at qlf_boffset in
the buffer read for it, and the offset is not checked against the
buffer.  dd_lsn is read there, and unless it is newer than the
transaction, the logged dquot is memcpy()ed over it, as many bytes as
the logged region has: the region's length is bounded only from below.
qlf_boffset 1024 on a 1 KiB dquot buffer:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_dquot_commit_pass2+0x2f8/0x5e0
  Read of size 8 at addr ffff88802770b470 by task poc/9461
   xlog_recover_dquot_commit_pass2 (fs/xfs/xfs_dquot_item_recover.c:143)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
  The buggy address is located 112 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the dquot buffer)

It and xlog_recover_dquot_ra_pass2() also take the dquot from ri_buf[1]
of an item sized for one region (qlf_size 1), one entry past the array;
the NULL check there catches a region that is missing, not an array
entry that is.

Check that the item has the dquot region and that the region is the
size of the struct xfs_disk_dquot it is logged as, and that the dquot
block at qlf_boffset lies inside the buffer.  The error returns through
out_release, which commit e2b4a856085e ("xfs: don't swallow dquot
recovery verification errors") made return it.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-dquot-boffset.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image
before and after.  A dirty log with one field changed and the record
CRC recomputed:

  before   qlf_boffset 1024 on a 1 KiB dquot buffer, -o uquota: KASAN
           at :143 in 4 of 4 runs, and with kasan_multi_shot the
           104-byte copy at :150; qlf_size 1: at :37 in 1 of 1
  after    no report, alone and with our other log recovery fixes; the
           mount fails with EUCLEAN and the messages added

Stable trees without e2b4a856085e ("xfs: don't swallow dquot recovery
verification errors") return 0 from out_release: the access is still
prevented there, but the corrupt item is skipped instead of failing
recovery.

 fs/xfs/xfs_dquot_item_recover.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_dquot_item_recover.c b/fs/xfs/xfs_dquot_item_recover.c
index b8854316ac75..bfdfdd9b2b5b 100644
--- a/fs/xfs/xfs_dquot_item_recover.c
+++ b/fs/xfs/xfs_dquot_item_recover.c
@@ -34,9 +34,9 @@ xlog_recover_dquot_ra_pass2(
 	if (mp->m_qflags == 0)
 		return;
 
-	recddq = item->ri_buf[1].iov_base;
-	if (recddq == NULL)
+	if (item->ri_cnt < 2)
 		return;
+	recddq = item->ri_buf[1].iov_base;
 	if (item->ri_buf[1].iov_len < sizeof(struct xfs_disk_dquot))
 		return;
 
@@ -79,14 +79,19 @@ xlog_recover_dquot_commit_pass2(
 	if (mp->m_qflags == 0)
 		return 0;
 
-	recddq = item->ri_buf[1].iov_base;
-	if (recddq == NULL) {
+	/*
+	 * qlf_size sized the item's regions and the dquot is the second one;
+	 * the item may have fewer.  The whole region is copied over the dquot
+	 * in the buffer below, so it has to be the size it is logged with.
+	 */
+	if (item->ri_cnt < 2) {
 		xfs_alert(log->l_mp, "NULL dquot in %s.", __func__);
 		return -EFSCORRUPTED;
 	}
-	if (item->ri_buf[1].iov_len < sizeof(struct xfs_disk_dquot)) {
-		xfs_alert(log->l_mp, "dquot too small (%zd) in %s.",
-			item->ri_buf[1].iov_len, __func__);
+	recddq = item->ri_buf[1].iov_base;
+	if (item->ri_buf[1].iov_len != sizeof(struct xfs_disk_dquot)) {
+		xfs_alert(log->l_mp, "bad dquot size (%zd) in %s.",
+			  item->ri_buf[1].iov_len, __func__);
 		return -EFSCORRUPTED;
 	}
 
@@ -132,6 +137,16 @@ xlog_recover_dquot_commit_pass2(
 		return error;
 
 	ASSERT(bp);
+
+	/* qlf_boffset comes from the log: the dquot has to be in the buffer. */
+	if (XFS_IS_CORRUPT(mp, (u64)dq_f->qlf_boffset +
+			   sizeof(struct xfs_dqblk) > BBTOB(bp->b_length))) {
+		xfs_alert(mp,
+			  "dquot ID 0x%x log item offset %u in %u-byte buffer.",
+			  dq_f->qlf_id, dq_f->qlf_boffset, BBTOB(bp->b_length));
+		error = -EFSCORRUPTED;
+		goto out_release;
+	}
 	dqb = xfs_buf_offset(bp, dq_f->qlf_boffset);
 	ddq = &dqb->dd_diskdq;
 
-- 
2.34.1

