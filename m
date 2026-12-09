Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825588;
	b=3Ca0WzY0KTbGK5mtfwrU5oE26CGECweEW19yAPdSEIfRUpu/PoIdRPic3ZMbPCE2J6mN
	 L5h3m+yvlo0l3IW5eSdaRzxDfM4f2dhkRe1qfwebRxZfM4Zc67PVa2oDYkIf2h3fprMqJ
	 oJ8VQaJZNGgkAEwSMlCdBF/sxj7afvLMKvDkI19++MySrZz3tw/4nGTNEsWa8CiQZG0dW
	 GGFoftmCaG7QFCrNkveRIDxTOsl90y6ma2zu9oLKtYzjGxd8Q8/TELF6Yn8tv6Yujfqs/
	 moLCI/BF43oiDn0K9vwFlMPop+fWCadvb6CNRr6/BrzOkvThA4HNTV4EQJZUVDXBizg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWVIy0frYa11Hbhi5JH8ykNmJeFC+CtHI5oO1ivUnrA=;
	b=udh13l0NJo1MV/E0pbMeLlxjcUb2d1rOutCC6CipBR/UruExeTDnE62+2wQQlrAz82ds
	 bCMEpbpdi2/uHAc9tvn7WWFrJmea0T0fJ9fdzBXOqRoIGU2OwYoJOOvDxgyy8TEIf1oiu
	 a6eh1zXv49aFCfSzeGUoVD2zriHsuONmUroiHmSrN4isaHsNpfm5tkROuovncVNe8yhbH
	 UFyJoLJX6QAKVerNDA3xshVYfG5ya57jrjiV+3t0XTzu5QDFYAAsDc/rZxGwlcjcziMnQ
	 GY6SbP2n2TRp38xR5JNk71GhyQCD9lbmK+JXyEtSWaC/t1GhMS/8LVKv/kYrDVm0k2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrNQIMop;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482FE606A693
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrNQIMop
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246671F00A10;
	Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825588;
	bh=UWVIy0frYa11Hbhi5JH8ykNmJeFC+CtHI5oO1ivUnrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrNQIMop834/j/P4D50k+nMy/ntmMT/Nj2aTH6yq5HBRa1x5sA2POYhvMLm//oU6c
	 vHnVkXlYh867LMNXf/OWwPjmlpdmWIrvorYyDhfLtWbM7/sudKluN9acz7mNr/Dqpi
	 XXxs8vL4Lns3svu1otaTeknl7B6R6ZlikrX5B88VkNsXJeazhFzw0i3czqWSrdWtWN
	 xBNsQPNVWv/xWfojtmOFa5gb5h4gXwjNE8AUVV3SY5WFpxh1eLK6purDCFRUBAM69p
	 UHQbR91xGbVwfshb+vyxHlOnQe2kTMvmndfiDg4qlcKf90ydzVLUZc9XEv9NnpoN/t
	 9ORwmzgStPiKQ==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	linux-xfs@vger.kernel.org
Subject: [PATCH V2 2/3] xfs: define a new xfs_zone_gc_chunk_class
Date: Wed,  9 Dec 2026 15:08:59 +0100
Message-ID: <20261209141256.327679-3-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209141256.327679-1-cem@kernel.org>
References: <20261209141256.327679-1-cem@kernel.org>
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

From: Carlos Maiolino <cem@kernel.org>

With this class we can create tracepoints to trace different periods in
the lifetime of xfs_gc_bio chunks during garbage collection processing.

Start by adding a chunk_start event triggered right before
submitting a chunk for reading.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
---
This is the same version sent previously as a V2.

quickly answerying Christoph's question, I opted for adding a new
class for this tracepoint as I couldn't find any other class that
would allow me to easily print specific fields of each GC chunk being
processed throughout the different steps.
I also thought would be useful to have a dedicated class for tracing
GC chunks.

This patch initially adds a single use case by tracing the
initialization and read IO dispatch of every new chunk. This is the one
I'm immediatly having use for, later I'll add tracepoints for the same
class to other events like write submition ioend processing, etc. I plan
to add those ad hoc accordingly to my needs and not just for the
sake of addng them (I could though if anybody finds use for it).
Another use case for me of this specific class is that I need a way to
trace shared/non-shared chunks being dispatched for IO, I didn't add the
extension here yet because it doesn't make sense for now.

Current changelog stays the same:
V2:
	- fix patch subject
	- add dev id to the trace print
	- replace some formatting options to hexadecimal
	- rearrange some of the fields in the output
	- rename the first tracepoint from the class to
	  xfs_zone_gc_chunk_start. So all other tracepoints can follow
	  the same pattern: xfs_zone_gc_chunk_<location>

 fs/xfs/xfs_trace.h   | 39 +++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_zone_gc.c |  5 +++++
 2 files changed, 44 insertions(+)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 33c0c9452a09..0da61e8ea81a 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -507,6 +507,45 @@ TRACE_EVENT(xfs_zones_mount,
 		__entry->blocks,
 		__entry->max_open_zones)
 );
+
+DECLARE_EVENT_CLASS(xfs_zone_gc_chunk_class,
+	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,
+		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,
+		 struct xfs_rtgroup *rtg),
+	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(xfs_ino_t, ino)
+		__field(loff_t, offset)
+		__field(unsigned int, length)
+		__field(xfs_fsblock_t, old_startblock)
+		__field(xfs_daddr_t, new_daddr)
+		__field(xfs_rgnumber_t, rgno)
+	),
+	TP_fast_assign(
+		__entry->dev = rtg_group(rtg)->xg_mount->m_super->s_dev;
+		__entry->ino = I_INO(ip);
+		__entry->offset = offset;
+		__entry->length = len;
+		__entry->old_startblock = old_startblock;
+		__entry->new_daddr = new_daddr;
+		__entry->rgno = rtg_rgno(rtg);
+	),
+	TP_printk("dev %d:%d rgno 0x%x ip 0x%llx off %llu len %u oldb %llx "
+		  "daddr %llx",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->rgno, __entry->ino, __entry->offset, __entry->length,
+		  __entry->old_startblock, __entry->new_daddr)
+);
+
+#define DEFINE_ZONE_CHUNK_EVENT(name)				\
+DEFINE_EVENT(xfs_zone_gc_chunk_class, name,			\
+	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,	\
+		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,	\
+		 struct xfs_rtgroup *rtg),			\
+	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg))
+DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_start);
+
 #endif /* CONFIG_XFS_RT */
 
 TRACE_EVENT(xfs_inodegc_worker,
diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
index e6d8ba701546..cf2b30a7b5c1 100644
--- a/fs/xfs/xfs_zone_gc.c
+++ b/fs/xfs/xfs_zone_gc.c
@@ -765,6 +765,11 @@ xfs_zone_gc_start_chunk(
 
 	WRITE_ONCE(chunk->state, XFS_GC_BIO_NEW);
 	list_add_tail(&chunk->entry, &data->reading);
+
+	trace_xfs_zone_gc_chunk_start(chunk->ip, chunk->offset, chunk->len,
+				      chunk->old_startblock, chunk->new_daddr,
+				      chunk->victim_rtg);
+
 	xfs_zone_gc_iter_advance(iter, irec.rm_blockcount);
 
 	submit_bio(bio);
-- 
2.56.1

