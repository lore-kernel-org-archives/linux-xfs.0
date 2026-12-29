Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548683;
	b=zpY5ZGwVomKag6oB0OT/aloq6v9Ngn8xRaNXqHhyC/AZjTAXLDZ+DVAuyj7psE54h53M
	 1xzdThnv6o6r5hykzzBzKvfMPucvDuktqUvMterowHVVw3tGO5fQGfYmKBr+ldTdnviJt
	 lVrOYCS176Xz8EAoQDxxLAxi9ZK25X1Sbw+ZUqKbwjAN/8dkTBJ2AOUDU98lOmrimaoJ0
	 vw7nNOB8obZTwq8ANzFpxGm+SYwZUfhceGeYOPkWM7L73QZkdawBXnSozz3neJHG+6TTl
	 BvL6ze8VFcJJFbdVeJAEa7o8EVUeEWe7CsOMCroLJX/bKYQh4Dv4TCkAC//NOP4D5kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548683;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z8fIR5nVWPRBeUFJiJ8qKGrTJU2N+ADV/o/UtTbpxlQ=;
	b=lDCVRMs5aAV+H9E6Kit3iZqLfGor+I18Vsf0XTyqD+H76kqIs8/KBSdgBas3GKFABHWH
	 jPsIk5oVh/6O0rdZZmXJAZdJ59lKCL+TkbmqCrzWMafyEjToWs9fiaSi+K9rChBEf7HfA
	 UcQImmAUnJY/ymXhvS5UmpH7uXxNRNnZzRV8kkrQRuXLf7wbxvb95kDgMQSGH8Eyu8Xs6
	 Ma4/63EupKzwek1EW+FLKHleWjnk0VS8qOnHHo2n1ffDDRIAkDoqZTiDfibNLj+jlRAO0
	 /WwaUAlZh88AzNe0/lPzACZ5HK9Lz5PYyhvtX8dVTDTMnqNp+tzpKaJP+ruDUfPawLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF7gT7Qf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4C7606A31F;
	Tue, 29 Dec 2026 12:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GF7gT7Qf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548683;
	b=0Q6OnWHrlDNUNKJXiAZ53ufUwFOaJp2pvq1ZnaAydlOuO4IICx4t9CmQZccC54pPDlu0
	 VPcLSegeUIzLvmkDe2BV+eoilC8/bS9lroQzziDG4C0N5GN1MH9CBfcY4y/1+/gu4gc6W
	 LlEwZfcwLn2Qdp1hHf/RyKAp8rj90VRz4Z8jAVZ5MQe3s60GQDsjlxRUeLlx8KyBEt6rh
	 mjP5dC4CW32r3D+Kn7IrwHj9/XWUwfWVb2R7XIUWB/QBGKxExsfh0P/078lzEqJmHPRb8
	 eRYLHF1x+9AwAJ1tWOmJj/c+VOuiNvymqGMMJ6OleAAhpOKwTv41DC6YHa4yHaoINyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548683;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z8fIR5nVWPRBeUFJiJ8qKGrTJU2N+ADV/o/UtTbpxlQ=;
	b=XnbS457ybw1QGGKomaQtWQ4feOTqMVSDABR10y9LPajvWBJj1ONNgxHhAG5hHm35hND3
	 y3rFxG8xg3Md6Nm432uK2hCATXpXgk56CwT7Khx+bi2eGWf0PZSXTlNheDG2L+Mz73F1h
	 tUFpDp3d9SHXTCI7olqcPrlOzo6g80rgIJO5pn755lJuHbvaXQVYCSHgGk1myzxH6ZOQ3
	 2l47qO79yDPnTFaUW3Ea35QHczOvs0663l0EHBtkz7/Fu6CiNMNejB6YtrLAREV9adZJF
	 bl2XhHrNg9Hl+syhPJ6dNtbiEow9zWsfQQ2O0JSJGF1C9MjZ/reHE/Bse7ze1eLzSMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBCF31F000DA;
	Tue, 29 Dec 2026 12:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548683;
	bh=z8fIR5nVWPRBeUFJiJ8qKGrTJU2N+ADV/o/UtTbpxlQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GF7gT7Qf9+CpzmerSWamR9J/MtLvPUpBg72OeN+5TCpNtKbH6JJGzEvs2254YhjSE
	 g2X38glO5JjqG/AI4UcQL1sbA6mP/qaIyHLWQOnEWMTMDSvQg56Vs5bX3VULRXE2KO
	 6beRRT4z3Vb0nlm/CDeqH+UIhk2y0TDb4Ro9I86OjxHDYGMvtZJ2IJRbt2vOGY1UZX
	 pVX/paqlxm1VIcSLpLvBgACVs3pWNCq2KUhvKeiyRtwa/MWaIUMe+hxRn6uNG1sNpm
	 AhJ/gPgNYScJSugFskw1FXZnEr7lY1flfn1+BXmHU4TXk5RfKXzVz/VAHVFvQcohjp
	 re551qBMcGT1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5772A58663;
	Tue, 29 Dec 2026 12:51:22 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:51:20 +0200
Subject: [PATCH] xfs: fix 32-bit wraparound in the buffer log item bitmap
 bounds check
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
Message-Id: <20261229-p-28-v1-1-e4c2099cfb50@akamai.com>
X-B4-Tracking: v=1; b=H4sIAMesM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdIGFqZGqUkmxubGBqnqgEVFpQlJqWWQE2JjoWwi8uTcpKTS4
 B6VWqrQUAlZt2amgAAAA=
X-Change-ID: 20261228-p-28-5252dc73057a
To: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Ibrahim Hashimov <security@auditcode.ai>, Brian Foster <bfoster@redhat.com>
Cc: linux-xfs@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548679; l=2845;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=dQJDKEp5hYr6Jf4qLwB1hMdsGX22ASMycQrMR4rVv7I=;
 b=7POZfBQ+DadbHFe5wwbh/dWXzy7g/4EeW5SMZva1tG6Z3WP1S6WTFPEYHXYxqN7Ru1vlwxcP1
 AHAlMAjsrWtCkBrEyNQpya30bfb8I+3AEQaryE/hspO4U2ZEYEVs6Ev
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

xlog_recover_do_reg_buffer() rejects a logged dirty region that does
not fit in the recovered buffer, but computes the end of the region
as ((uint)bit << XFS_BLF_SHIFT) + (nbits << XFS_BLF_SHIFT) in 32 bits.
bit and nbits come from the on-disk bitmap, whose size is only
limited by the length of the first log region, and that region can
be grown without bound with continued op headers.

A bitmap of 2^20 words with only bit 0x1FFFFFF set makes the sum wrap
to 0, the check passes, and memcpy() writes the logged data to
b_addr + 0xFFFFFF80, about 4 GiB past the buffer, at mount time.

Do the bounds computation in 64 bits, and reject buffer log formats
whose bitmap is larger than XFS_BLF_DATAMAP_SIZE words, which no
kernel ever writes.

Found with an AI-assisted code review.

Fixes: 813f8136a2ce ("xfs: bounds-check buffer log item's dirty bitmap")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN/UBSAN kernel in QEMU with the crafted image; not tested with xfstests or on real hardware.
---
 fs/xfs/xfs_buf_item.c         | 4 ++++
 fs/xfs/xfs_buf_item_recover.c | 3 +--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_buf_item.c b/fs/xfs/xfs_buf_item.c
index 1a4ef34af8d5..646e5a3fbc74 100644
--- a/fs/xfs/xfs_buf_item.c
+++ b/fs/xfs/xfs_buf_item.c
@@ -99,6 +99,10 @@ xfs_buf_log_check_iovec(
 	if (offsetof(struct xfs_buf_log_format, blf_data_map) > iovec->iov_len)
 		return false;
 
+	/* A buffer log item never needs more than XFS_BLF_DATAMAP_SIZE words. */
+	if (blfp->blf_map_size > XFS_BLF_DATAMAP_SIZE)
+		return false;
+
 	item_end = (char *)iovec->iov_base + iovec->iov_len;
 	bmp_end = (char *)&blfp->blf_data_map[blfp->blf_map_size];
 	return bmp_end <= item_end;
diff --git a/fs/xfs/xfs_buf_item_recover.c b/fs/xfs/xfs_buf_item_recover.c
index 57929f115055..f4575062c319 100644
--- a/fs/xfs/xfs_buf_item_recover.c
+++ b/fs/xfs/xfs_buf_item_recover.c
@@ -498,8 +498,7 @@ xlog_recover_do_reg_buffer(
 		 * than copying past the end of it.
 		 */
 		if (XFS_IS_CORRUPT(mp, BBTOB(bp->b_length) <
-				((uint)bit << XFS_BLF_SHIFT) +
-				(nbits << XFS_BLF_SHIFT))) {
+				(((u64)bit + nbits) << XFS_BLF_SHIFT))) {
 			xfs_alert(mp,
 	"Bad buffer log item dirty bitmap (bit %d, nbits %d) for %d-byte buffer at daddr 0x%llx.",
 				bit, nbits, BBTOB(bp->b_length),

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-28-5252dc73057a

Best regards,
--  
Shahak Morag <smorag@akamai.com>


