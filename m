Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571900;
	b=pd9TiP/cQF0+iwJQBYqScDpQ1YnpMblepTxkROHpLjIyHuXeqgK02+GOuLdDtqTUZYdy
	 AdCZkdphyR5yV0zebpTROKleGG2JcC8VYRwytI90sDQULyviVKNeTrfZ7+Q/fyfbUbi2i
	 Sd2uF7Ngoge3cMOvYAC5FKKoPqbm10GdR3+25F0wSOR8o8razQ49cj4+xoc1K/Ka0lgk2
	 NcXOhRfqTUDWh8suJ8IZTqMvC6CZPBaZDIQRaot+0jFfrceqnBM5fcxO1N93jRHVuXVBd
	 0h+kc+PWrMKOuV/59ew/L//HIBb+hkQIM0kR3JM5WfRTbWx6OGuyfdbZx9YvLznHz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
	b=Z/AMLsxlncBc5XCOtxHXJjINiI9wloAsqGO7RPxoC7sgUBFJgzpXzZbzfYeFLxXS9IML
	 wUMNK7DUXfH+uWNgmwv2TcjBlz6uWflMH617c27xnGZ4eUXaKhloCSF0ev+JUaObikOd9
	 KZwXIFhVR7Qr4elnHlBE1VgGdajEsZEXAdojNpuppoPJQ/GUvwhlj5gJgAaHtD7q5rTEc
	 DE2pqfT3BVUbGXH8AXYeQkozUMNTpNMzRilJ2uE1Fk1SYkJ3kXxNVaVv65kAzYSyP4XeS
	 fXxX/7DNUZ08jbxv3y+AecjiHWOTn0JDD/w4s6bkHzcBPB6WwWzo6gAhAYa8bloJfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=j3b2aGhJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9FE606A321
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 15:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9FE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=j3b2aGhJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5626648eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 07:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796571899; x=1797176699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
        b=j3b2aGhJ1V7cR0szKTx/V4nqgQ3GLr8UYFL9dIvOXk1+0szTWrovMy+Z5OnWf0gcU5
         +tzezsIY+6/q2rCZZ7QDMpw+sk+gn/BryvAdvtI8KE75uLSHPpODN1RUvHQzUGuufp6c
         U6dUXd5Jp90btpaRvh1OzZznhG48PPGT2giGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571899; x=1797176699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9701khzLNqynQxFkPY4WLQ4QT2eZlmgWNhIpw+BkIw=;
        b=OjXZKnWw6cZZGCs3VLnQ5XgYq0aoKbLH47FnUy5fHy/lyqpgs2Usjb9OAg5xUl5dBY
         XzzHiMQMFJKkZVy7SS5VuMejTDPf0ihvxd5OLpOSDfxCOBQP+eqqu/E7ttiLARwtFrSF
         2hs9wKNHV5Yd8yj5vuaIsT3YDG8rKidFVTo1jH+gP1ZcjtfMe33+aIjZDXYx4pSQvpZv
         n+I/x06O6wtiWveLdXjchFUwq85XluA/a5MI5iJhrChDthqg12umRB8p+F+1FSfdrDHT
         RyGGF8U7DWI5UNaKMEbMLMMVHW4WTmXVVzVVT8GjBFbXV3Pr+YLsCs95chD/PYZpS2zV
         Anuw==
X-Forwarded-Encrypted: i=1; AL+hErGs31n06czwLiv6N4rutREwpdhhgBOROpmsYP4ByXFfPiH+tIzu6YoNaqV9P7CmzT63+4lrOMKfIZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaNpBjTmU/gG/943nFz4x19kGtTTNEPUjg+aL2yr4ht5JfzBU7
	G0dD3BLMReOpA5TsN4A1WhUf31WEpaTodX2b5QMnuX/IFHQ+UXlvAcmN6xVHU7Hu60A=
X-Gm-Gg: AZFdTZdWhmfSPsITSu1OP4+X/H3VwkrvuGjHXrjnBH6iRBl/3N15RlnX8w4MtKc6+qr
	VYYzfIbVkON7wb8VX0+lKtQRFuIp37KkMEEFo6IgKRZlcCJDLzVwqOYQp/J2Tc4uoCx73FHto8l
	J3nFUzdpoPZrSmkka9GtntBZNXwUx3cDuZ30yXHVAFPvLisgxrALye0qRQ1X5csKJteTJs85/Gs
	5hWKEDVmAFzS6/N2pMWNXNa67QFC5XigSlKCscrkIBIbuv7uP0N2uJxw+ltiDPKk4wPH6zacJvQ
	5D9l8ksU7dNxIFTabphJ+ypUyFdpeV+R/oTzBdObDOQmhgwP1GujCINf/DPXPO5lpAVNt89Yduu
	YC6O3c8hSe3WpBS+90htzpin0vr1UDGqOZevc0c3QbPmEJtJbnDYDwFa8hgaXh5Xl+xsqyYmQFF
	FCamOuI19VY8lyOAI7+0ZMQZWMWVlwmPl7YT4usbrN+NGrMGDIvC7EB2ogb4MdRT0FUYpT3kD8l
	sxkn6JTOGU4m4gInTIGb7HfI8CceLTl84RXuvtHS8ExEpIt/q31cRx1F/xdPwfcatxTHfJ8kp52
	M7rYd/zg3ozcFD4Vz3OwCr3BMLUglS7E/0T/UYW2ajgfJzd4Ap59tLCr9WIlW2jWsPphM74aCP7
	rng5Z43uHggo7y6aCdNB6yzKgYDx+VjDbBJVLRIvZRDuCcyrhiNJT062VTIJ8VM2s
X-Received: by 2002:a05:7301:6197:10b0:389:9e26:4c7e with SMTP id 5a478bee46e88-3899e265424mr72870eec.11.1796571899314;
        Sun, 06 Dec 2026 07:44:59 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm35352210eec.19.2026.12.06.07.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:44:58 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the length of a log item's first region in recovery
Date: Sun,  6 Dec 2026 21:14:54 +0530
Message-Id: <20261206154454.1541994-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-item-short-region.20261206@iiitd.ac.in>
References: <xfs-log-item-short-region.20261206@iiitd.ac.in>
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

xlog_recover_add_to_trans() reads the size field of the first region
of each log item to size the item's region array, and ITEM_TYPE()
reads the type field from the same region when the transaction
commits.  Both fields are in the first 32 bits of every log item
format, and the comment above the function relies on a region having
both or neither, but nothing checks it: the region is copied into an
allocation of its own length, and a crafted log can make it 1 to 3
bytes long, leaving the size field partly or wholly past the end.
Mounting such an image:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_add_to_trans+0xd6/0x570
  Read of size 2 at addr ffff88801efef042 by task poc/9450
   xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2225)
   xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2313)
   xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2465)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 0 bytes to the right of
   allocated 2-byte region (kmalloc-8, xlog_recover_add_to_trans())

The kernel writes every region in whole 32-bit words and does not
split one before its first word, so only a corrupt log has such a
region.  Reject a first region shorter than the type and size fields
before reading them, as commit 2094dab19d45 ("xfs: fail recovery on a
committed log item with no regions") did for an item with no region.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-item-short-region.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log whose newest large record is rewritten to hold one
ATTRI transaction, the item's first region cut short, the record CRC
recomputed:

  before   a first region of 1, 2 or 3 bytes: KASAN at :2225 in 7 of
           7 runs (the fuzzer's three programs included)
  after    no report in two boots that each ran all six programs; the
           mount fails with EUCLEAN and the message added.  A 4-byte
           region passes the check and the ATTRI handler rejects the
           item for its length, as before
  control  the region at its logged 40 bytes: both kernels replay the
           item and mount

This is the patch that our report on buffer log item regions,
<xfs-log-buf-regions.20261206@iiitd.ac.in>, offered for this read.

 fs/xfs/xfs_log_recover.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 457617979668..535cc4033749 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -2222,6 +2222,22 @@ xlog_recover_add_to_trans(
 	}
 
 	if (item->ri_total == 0) {		/* first region to be added */
+		/*
+		 * The type and size of every log item format are its first 32
+		 * bits (see above), and both are read from this region: the
+		 * size just below, the type by ITEM_TYPE() when the transaction
+		 * commits.  A region too short to hold them is corrupt.
+		 */
+		if (XFS_IS_CORRUPT(log->l_mp,
+				   len < offsetofend(struct xfs_inode_log_format,
+						     ilf_size))) {
+			xfs_warn(log->l_mp,
+				 "%s: log item format too short (%d bytes)",
+				 __func__, len);
+			kvfree(ptr);
+			return -EFSCORRUPTED;
+		}
+
 		if (in_f->ilf_size == 0 ||
 		    in_f->ilf_size > XLOG_MAX_REGIONS_IN_ITEM) {
 			xfs_warn(log->l_mp,
-- 
2.34.1

