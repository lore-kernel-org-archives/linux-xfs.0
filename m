Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726934;
	b=soiIMOztIjYeM6M/FglvC4XgoEWQWSnTVKlAaKxkTftRQ5DlA5/yCazhk1EyakBlxcZn
	 UyCPHGqU2sw2V/+0nGHOvnrDXzg+K7haofpvTASoPyzHw5bpyEk2jHcuTn8qtZAhocVNa
	 elw8aru8JtSOzkYBIxezzIuBcfC6s+Dd3418vt4DvJ+immEhpXYaPoG04sVFCEtDwbLvW
	 4j7+BN1fOiC9LO/dvLJAcvubDskCxw3ZsKxiRjMypbtQeQbIGakFpz6GV+s0jS2PXgCr0
	 wDcNTSaUhWOY7bheInhFUZjS8uRy/mwiveQN0nByUeeJ4RKSOvXUlR9KoPTc+UjGGaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gr4Yw7DgQT3PFAmidf7FnI6oEorq+/38RrilDLnNdIM=;
	b=p75DBeLiUlG4PiLFxAJvyWEhFLLRaorFUKeyAc0oKCTy29Zrc3Ibv7fhkM5UrHfsx7i9
	 E/ukkguuy7NCYs7ss6531ZhodNKtFNaLT1i2WOlP9BYPU/VRjiw4bP9W9aFMYWLGrz+qV
	 I1I4jWIYry5sYVxVcdPqYPd9w0Jfh2MqAb9DojAoiOgBb5XEy1p57U0Mu9g4uqhn9S1hV
	 xzIGkXs4TlGcf5x82TMNtG8osTi0yO4oDgMdKhogF3WKTrK1iaMfeVo+v6qNIjnkAu8lg
	 vf1LtceuDXJbneWeeveU2288K2FxM2sBlHuSiwEaJVuqLpgIKsmKcnygqNf44s1S5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CotQ9+SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D507606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 10:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CotQ9+SP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EB71F00936;
	Tue,  8 Dec 2026 10:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726934;
	bh=gr4Yw7DgQT3PFAmidf7FnI6oEorq+/38RrilDLnNdIM=;
	h=From:To:Cc:Subject:Date;
	b=CotQ9+SPGtZXOdH7DzvOy1tRvXIVBinBJJQktLmHj+jhOcsAQm0tC47WY+YBEkcXF
	 t5XdsPKEs593SWa4YahV8WpkmXw1HMy5GxxoU5wNV8xc1bdzMfQpt2LkzzKM2mkg6/
	 vaErnVMnB2eizuxI6UvmouihI9SefeP2osL3ncCswieWHYJTLmIK/+xX6RiHBXgKN3
	 T5oXDztnXysblN+lomHSj6iJVAKJMb1wroY+95nwIDVzW+LifrdVbheJnVpSr+NJa4
	 /Lkd6DGF9fkneAiRU7gBLc/d9Oyf5ARIAZDJXVa7XWAVqQO6/vRGvH7Pt17Zg6r3l9
	 9S/aF7Ewgg2QQ==
From: cem@kernel.org
To: linux-xfs@vger.kernel.org
Cc: hch@lst.de
Subject: [PATCH] xfs: define a xfs_gc_chunk_event_class
Date: Tue,  8 Dec 2026 11:48:36 +0100
Message-ID: <20261208104843.247752-1-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Start by adding a start_chunk event triggered right before
submitting a chunk for reading.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
---
 fs/xfs/xfs_trace.h   | 35 +++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_zone_gc.c |  5 +++++
 2 files changed, 40 insertions(+)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 28d49f158b22..75fd75baeb80 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -507,6 +507,41 @@ TRACE_EVENT(xfs_zones_mount,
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
+		__field(xfs_ino_t, ino)
+		__field(loff_t, offset)
+		__field(unsigned int, length)
+		__field(xfs_fsblock_t, old_startblock)
+		__field(xfs_daddr_t, new_daddr)
+		__field(uint32_t, rgno)
+	),
+	TP_fast_assign(
+		__entry->ino = I_INO(ip);
+		__entry->offset = offset;
+		__entry->length = len;
+		__entry->old_startblock = old_startblock;
+		__entry->new_daddr = new_daddr;
+		__entry->rgno = rtg_rgno(rtg);
+	),
+	TP_printk("ip: 0x%llx off: %llu len: %u oldb: %llu daddr: %lld, rtg: %u",
+		  __entry->ino, __entry->offset, __entry->length,
+		  __entry->old_startblock, __entry->new_daddr, __entry->rgno)
+);
+
+#define DEFINE_ZONE_CHUNK_EVENT(name)				\
+DEFINE_EVENT(xfs_zone_gc_chunk_class, name,			\
+	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,	\
+		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,	\
+		 struct xfs_rtgroup *rtg),			\
+	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg))
+DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_start_chunk);
+
 #endif /* CONFIG_XFS_RT */
 
 TRACE_EVENT(xfs_inodegc_worker,
diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
index 00644d997963..193a2326b34c 100644
--- a/fs/xfs/xfs_zone_gc.c
+++ b/fs/xfs/xfs_zone_gc.c
@@ -761,6 +761,11 @@ xfs_zone_gc_start_chunk(
 
 	WRITE_ONCE(chunk->state, XFS_GC_BIO_NEW);
 	list_add_tail(&chunk->entry, &data->reading);
+
+	trace_xfs_zone_gc_start_chunk(chunk->ip, chunk->offset, chunk->len,
+				      chunk->old_startblock, chunk->new_daddr,
+				      chunk->victim_rtg);
+
 	xfs_zone_gc_iter_advance(iter, irec.rm_blockcount);
 
 	submit_bio(bio);
-- 
2.56.1

