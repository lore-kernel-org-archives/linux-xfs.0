Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746351;
	b=Vwo/9NODpA6AL009NyoKVaIwXYw+Lg/3Qf3oxvidnKxR3hlMc0ZiRDhnNrhZGjNiB0Rr
	 YrR2AvWcRageleQT3E00DJlKUAWxnJxGg8uWPUS2MGz0HAhdMYp4sWcXAVb2E8GOTPArl
	 SQ5b17O9J94F//Otgb8Ph4O7Iq7CXo0jHe/38WP/w1gQp/2siTWYhgaFtdjzRfTW5aP4s
	 GpwEotgK0JiBjoNjnuoCH87Zfw74aubp7wBVem/iZONuXtkK5N+OJ+mOQ6P8XSVeFOEGT
	 9yPzZfduB7Eg1kyp3/XMhIXWi8g/BUXKX21VrhXrENHZ1a2X5vvz47fLkcPPoUhoHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-ID;
	bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
	b=BpLC+0LsYzwwbQ5rUvKM3LUefkb00FpeWpC7IijHH/IZDRWMBdZrnNoXVQdIJD4gQEoO
	 gcsjq7g1XT34SxC3Xh4HWugevFnmEOYUBN/SdNQO1OTqoMc01p9ycu+Yg3/vN55gBhHtj
	 6OjLqRAko13U09zXlMmgF9yGIMP4NVny+lJnVVyCeL+6tHvvabGFsBP68VKSgfxGxzN7v
	 hpzuIYFuufr+WRV3Q24Bou+sTO9M0Ju58w6aR2CdKfuWp5OdA612I8JoUMDZiMw8zX7S7
	 BZuSRvswFfvpv2iwM0VbXIRU9aBCY+0U544wxBdKT/nKPToQLZpdpwJvJ4dL8sWF+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10175606A330
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 16:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10175606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL3NMYDC
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2698318b3a.3
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 08:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746350; x=1797351150; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=hL3NMYDCqTg+OVTGsSFmt6OOQRAJjlFfy8y/bgje6rcnCRt2cAndEdQfWhWFx5uBcO
         y38OWt5fMYUMPc//r3pQL3JdoDt//rDuX/ACAdlEH6rVLULJ6LVwvJOmT5gTklkP/4YE
         shy9MhQn3jlPrsGSevVNA+hNfUdEMrTMPZkbmLXWMPqxgEO6svkunHNGV2JYijeJSpLy
         ASfQn001YdqIKJqT4JeVn35AqOTcOdfxFV6MzBHBlI7qbZkSIFGXJJGiyfxvmuIjqDdM
         JIffS8lAsWKwLOJ1At3Iq7EGtEGfHKwki/79sfOMSqUwVQ5GoVCeWfzh1BBy3u/7tvMz
         HPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746350; x=1797351150;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z8Bv0G2y1rGovSowRoRmko4MqyZeV08AGumqpFMGmio=;
        b=o9fYbKxFcvuh9NihC6oGxOM8b3aJc9V6RXPinWbTJbHBEZ90N0BaPDnIO4yb0iEp2u
         8m4ZsRAkuJIrtZl+GAaXtWkoZ08J3qLHc3uPo0mnG30Bqv/b98x9e7eP+Up+W6ArKBF+
         X5n9f9dOGo3MJxP6KqBWmDCHW4cIPvqa5hnwl7asxeudCFsmiD1Ys9ISB5dLq0e9uG2r
         N9zI/vCHf2DhahasJv7wnF63zgnVN0/mxw/QQQiiTqiiOs+MC0f4u6oTkUXQoqYoULgB
         LCe9Fjm5f73dSlQWfMX/Vh43JBYYdKfoUF/YJRa2RwQt+QaOmZ/HT7pBTh/y6LYxmZPQ
         7LXw==
X-Gm-Message-State: AB4q+uHfmG0k2Tx/cVBGaWIGjOQz8QFkAwNuvOBucjFeZStsLpcKjWN9
	UON9Zj4Fh6eB/tV1zBt2PQvvl107HeAZ1Gm4vBHzyaBnsKHKxZfZSYa+iuKBrw==
X-Gm-Gg: AZFdTZdxTtp13UcLpZno4vwfoIo3BHoiv7ld99gfBN7G5G+cPM+sPxupjEd9FK6SIAq
	eLsvkbI/mUV+NkD43205w5r8lx7Dmwzgh7OkY4TCAB3tOHxwAPMZzYeJ96VodoocR1kEaGh8FRY
	ynDo0bJyAIVxZicYbmSspuIO/mTMLUa5dsW00qARUvO0Ydk7s+u97j9NCbJ3Obdv6oD0osMseKp
	6zcIOymzvGBuS3XKPXyXyOTnhFgnbi2qYz64gJlTU4Ad0nxDB8YsSrilH7PDDv4Y20EjGfgTdp2
	lvrKL6j9C3jc4zHUbxgpff6iEUfdlavtzcoODhBd9GqSH2o4GkhAK84aQgBi5+37WrRJ1bX5UTC
	dXXWGSb26bZVD90Ac3GnXZxzB9cRmb1AIr8Y3q3OlgkLFkTd/pLzeyL7no12cM1U70J5f2+fAMR
	s2hcsa7FP60/QNHmPzQglBU+Saqy31i5hS6HRszY8VGCmCUWuqeKDHHmGaPsHYOtBg+4wvOCD2h
	z8/6G6xW/aPzC7rSiyznzUGUzzJIYUP6fhAOKhSdrA4TDkapBrNoADcqFsJgZ9I6k/1UsknD009
	YYnZ0eAmR3RAdTVsO8GaSC+5L41GhhgpMpEfVyZSl5bu58k6H692soNOYi4RmqMvpnEM
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id 98e67ed59e1d1-3b5e0628800mr13746446a91.47.1796746350242;
        Tue, 08 Dec 2026 08:12:30 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm4999461a91.14.2026.12.08.08.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:12:29 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, hch@infradead.org,
 cem@kernel.org, djwong@kernel.org, hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
 stable@vger.kernel.org
Subject: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 09 Dec 2026 00:12:22 +0800
Message-ID: <179674634279.5596.6057552254007214678@gmail.com>

Hi,

syzbot reported a slab-use-after-free read in
xfs_defer_item_unpause() while online repair was rebuilding a bmap
btree:

  BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
  Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327

Each new btree reservation stores an autoreap pointer to a deferred
pending item. If deferred work fails while staging the new btree,
`xrep_newbt_free()` can reach its `junkit` cleanup path after the
pending items have been canceled and freed. Calling
`xfs_alloc_commit_autoreap()` there can then unpause a stale pointer.

The cleanup path is followed by transaction teardown, which cancels any
remaining deferred items. Remove the superfluous
`xfs_alloc_commit_autoreap()` call from the `junkit` path.
Keep the original `xfs_alloc_commit_autoreap()` implementation
unchanged for its other callers.

Testing:
- The focused reproducer triggers the reported KASAN use-after-free on
  the baseline kernel. With this patch, it completed without a KASAN,
  slab-use-after-free, BUG, or Oops report; `xfs_repair -n` exited 0.
  The trace recorded one defer-finish error and one transaction-roll
  error.
- Ran `xfstests -g auto` on the patched x86_64 kernel in QEMU. The run
  traversed 1286 test IDs, with 10 failures and 282 tests not run. Every
  failure was also present in the recorded baseline or list-empty runs;
  no new failing test appeared. This was not a clean full-suite pass.
- Reran the ten failed tests with the required device-mapper support
  enabled. `xfs/310` passed; the remaining nine failures were shared
  with the baseline and were due to guest networking, the known
  `generic/794` EOF-gap mismatch, xfsprogs manpage-output mismatches,
  or the reproducible-image mismatch in `xfs/841`.

Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
Cc: stable@vger.kernel.org
Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>

---
v4:
- Follow Christoph Hellwig's suggestion and remove the superfluous
  autoreap commit from the `junkit` cleanup path.
- Keep `xfs_alloc_commit_autoreap()` unchanged.

 fs/xfs/scrub/newbt.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
index 584076b2a6eed..d7de07296edfa 100644
--- a/fs/xfs/scrub/newbt.c
+++ b/fs/xfs/scrub/newbt.c
@@ -514,12 +514,11 @@ xrep_newbt_free(
 junkit:
 	/*
 	 * If we still have reservations attached to @newbt, cleanup must have
-	 * failed and the filesystem is about to go down.  Clean up the incore
-	 * reservations and try to commit to freeing the space we used.
+	 * failed and the filesystem is about to go down.  Clean up the incore
+	 * reservations; transaction teardown cancels any remaining items.
 	 */
 	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
-		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
 		list_del(&resv->list);
 		xfs_perag_put(resv->pag);
 		kfree(resv);
-- 
2.43.0

