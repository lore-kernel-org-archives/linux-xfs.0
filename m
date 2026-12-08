Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740456;
	b=Rp5oyJMeThm6zwiXS7XbMV6lDWP1tMQOjLdCyHcdkCANwc5CEwhZOKvsnrD/cfua0z7H
	 NOB3VslnRHnaTCoqTWKGYAXsQjiXQb5HMn9x/llMZcch/OTtgaG/y0nt6VcNOFGSO2syj
	 8NtuWg5JqruT/f148pl8HCdwu3QizvHTTIHFe5YS07buT04fdqcYA8BWYAjFwLyWsKvst
	 kNGRL+Rb02zltcSbGq3Wzc1j9hnvnUl07+FGhyZkyjbaMFhAwEJdv6fnmFUibGHDmVQFM
	 ZFgtW4nmFiUDAyJWTmyKSsTI+FcWnozEQlYZ2jGFh8kI6+4Oi+GenopDB2j+HFsxhJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zyb5m5I9pTln6P7piRv1F1KNY5n6Mn5uxy2JXTSGs0=;
	b=jpmIOxMfQ18N4BdHUMh7PEK+SW+s7ktT7eAtmKjnRRHuNiq97AmqO7C4kVfAaQipPytu
	 Ku2nVxsfKABOQ863iMxMd6X7ryP9P2/lJzhnysskAnYwHsKKTtNiHlmDVtp4sCeX0vh7R
	 XVQ4SiJu6vmy9rX7G0oQwwMC9UnR11+igG61mFG9aZiFsCSOfQgfuNX7adcVwxpRrVOJX
	 Srq+eOOT9IX8itRC/ALuYtS29oGdos0GghGuzFwfzJXBrGqFZj26f8pDUhD29H11CZd0G
	 ka65H5dzUHvPqjMfUYu0ECLylwZUZxywUrJiqpYUJUFN5QsNdpHkBOS/BIJgtsGSOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5yY8+cS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C2C606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 14:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5yY8+cS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E791F0092B;
	Tue,  8 Dec 2026 14:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740456;
	bh=5zyb5m5I9pTln6P7piRv1F1KNY5n6Mn5uxy2JXTSGs0=;
	h=From:To:Cc:Subject:Date;
	b=j5yY8+cS8AX2NzfAxswAW8Q7R+OIPa+6ADLgUr2XlmuUPfpHU83yCteztcPO9uLLO
	 59kvL5pnVzCQWnd/NoxvZexGTzanlRVLpnVF2ALxaT1FI9gmgRq5GVu3wHgLF2Sdha
	 xUb/bxe6Yb93/xSvjFvi1Rv4tsZnRKr5KhvBMU0x5R2vn6gFapJyu1yllf8rkst84B
	 oiE8rsuorTJass18qOIDoSYhiJg0SaTIrzd67L1FcXGoav/06d01/ixzn59+ifbRzR
	 +dpsncZ5XkXF9XJXWW/FXGdAa37s2TYU1fobSJthk+0gZDIaGREmjfdCkSei/y2zqa
	 +ZQs+XGeo/IQQ==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	linux-xfs@vger.kernel.org
Subject: [PATCH v2] xfs: define a new xfs_zone_gc_chunk_class
Date: Tue,  8 Dec 2026 15:33:42 +0100
Message-ID: <20261208143409.264119-1-cem@kernel.org>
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

Start by adding a chunk_start event triggered right before
submitting a chunk for reading.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
---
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
index 28d49f158b22..b8df350ee889 100644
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
index 00644d997963..8724308aff60 100644
--- a/fs/xfs/xfs_zone_gc.c
+++ b/fs/xfs/xfs_zone_gc.c
@@ -761,6 +761,11 @@ xfs_zone_gc_start_chunk(
 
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

