Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995643;
	b=g4i8aNX1T4KmdiaQP4S6ldEtfVN2Gb7m1tPfepNZAgbWSjFeX+6T/Lvrivx4PxLzC+yi
	 dlvwRvtOpr72M51HJPl45pRO4JJ9UyA2XtRO55ywjVxaNhErv2b4WSFZ5QL8wdYIYBu3v
	 fDKhJcY2v0Sa4S2x4MTp53EeZuLXzE3bcqemFos/Doc3TuVXzeg1f047kwHDCxB3kNKdQ
	 0GxnXGzLIIfdQfvjnMHyXUyF2/Lnqzu+7PwCbIqbsk3zutgbSVUP7MIN26jR53gaBmTx7
	 g6ymyZeBaQM3bLLJM/RjnCZ9i3rnrGJXfhd+5Biv8mE/aAxs3YOFtEVaiXiM9t8DeqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sHsJGzTOGL8CVKjXUIGdPxVTWnGQcGUgsGQALCC44RU=;
	b=a5m8nooo0M19YArgelz/qRA66JwIw4m4GJwXXJGsPu+nHr3cMTDyMGY+xt/rFERiEQyu
	 mvwuycGU/HCD11HzrsdvFVo7j2u7+mQMX/T1tIKnxSbtbztM9EXFTwNZ31T5xmdtg0/o4
	 K6pZlO7mpYOGw3rLejftZBvu0l/i1V3Yc5GbRAZ3MwBcecTbJhr3eLS6w4udYVlvC0bz3
	 Z8g1vnHNqfCvRYABrJsEOwa7U9r25dQjGDI8uVR2fTimA7ATpYxB7MJEf9IM08GVc0auV
	 INHNYJwfA0MLmigEhBY9MGHM4dAeuYKETkyAd2aEJ5HYjtyDq5uOQ61wlyr+0EeV48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1vOYRWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A77B606A334
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1vOYRWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1751F00A06;
	Fri, 11 Dec 2026 13:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995643;
	bh=sHsJGzTOGL8CVKjXUIGdPxVTWnGQcGUgsGQALCC44RU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T1vOYRWtzgC/azIc+W5Ul8YUbKuN3oiveDAXKfZZlwehsockxZ46T4q5p7lAmE5AI
	 3/OHChJhddCIWFBuBnSsbWrHt5lSGcTPMFspkDpDObl99V8WSKxeyEgvE2sqK/6GOS
	 FB47laK3Op2dctoYm/iqz4BuzAGaATmDPEYEQid0XLOTygzTkdaSkMb7weTYHFVo9Y
	 NPjeWjOrlXghuGmfPzRGsxxvRJR24cv3fCFwhDDjUJBWM9C59GnRMeHEeaDX5FS1Fx
	 Bz5tGHtIBN503B0D6QQCI6sp10VugEEo+fNc4DwDtvzaQhjiT5JRl0MZ7M2+nC3Zz/
	 f3fvw7KhuE2RQ==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	hans.holmberg@wdc.com,
	dlemoal@kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 3/3] xfs: define a new xfs_zone_gc_chunk_class
Date: Fri, 11 Dec 2026 14:25:13 +0100
Message-ID: <20261211132703.430929-4-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211132703.430929-1-cem@kernel.org>
References: <20261211132703.430929-1-cem@kernel.org>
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

Implement a new class to enable tracing of zoned allocator's GC chunks
throughout their lifetime.

Also create the tracepoints derived from this class.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
---
V3:
	- Add the other users of this class
V2:
	- fix patch subject
	- add dev id to the trace print
	- replace some formatting options to hexadecimal
	- rearrange some of the fields in the output
	- rename the first tracepoint from the class to
	  xfs_zone_gc_chunk_start. So all other tracepoints can follow
	  the same pattern: xfs_zone_gc_chunk_<location>

 fs/xfs/xfs_trace.h   | 41 +++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_zone_gc.c | 14 ++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index b937dbbcea8c..2508b2872d33 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -507,6 +507,47 @@ TRACE_EVENT(xfs_zones_mount,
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
+DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_write);
+DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_chunk_finish);
+
 #endif /* CONFIG_XFS_RT */
 
 TRACE_EVENT(xfs_inodegc_worker,
diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
index e6d8ba701546..4f75590287b8 100644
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
@@ -794,6 +799,11 @@ xfs_zone_gc_submit_write(
 	}
 	chunk->bio.bi_iter.bi_sector = chunk->new_daddr;
 	chunk->bio.bi_end_io = xfs_zone_gc_end_io;
+
+	trace_xfs_zone_gc_chunk_write(chunk->ip, chunk->offset, chunk->len,
+				      chunk->old_startblock, chunk->new_daddr,
+				      chunk->victim_rtg);
+
 	submit_bio(&chunk->bio);
 }
 
@@ -924,6 +934,10 @@ xfs_zone_gc_finish_chunk(
 		chunk->new_daddr = chunk->bio.bi_iter.bi_sector;
 	error = xfs_zoned_end_io(ip, chunk->offset, chunk->len,
 			chunk->new_daddr, chunk->oz, chunk->old_startblock);
+
+	trace_xfs_zone_gc_chunk_finish(chunk->ip, chunk->offset, chunk->len,
+				      chunk->old_startblock, chunk->new_daddr,
+				      chunk->victim_rtg);
 free:
 	if (error)
 		xfs_force_shutdown(mp, SHUTDOWN_META_IO_ERROR);
-- 
2.56.1

