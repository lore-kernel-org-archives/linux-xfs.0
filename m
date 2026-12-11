Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951207;
	b=kOJQ0XNOVT1QoMJysExeR4ZwFNSbDIqmTtan4CJWAtoprpPc/0xuYdnAVsqOzyikg6Pn
	 GqC21/FuVCoh0sBCqKrBV2GL/brL41LTZcVT2IOIfGRNLv4iYbGlNpjnJ92VPNoYke0wu
	 muGCELk5e5t4alTBmgMEjfQWIYfhuU7y4jVRutmzxpF6yix8mosi/7vqFsiv/ApVE5yXg
	 JdzO4Hz30zog+Ncv495MdQs9YLu3Z0DpHJcjysnfX/hitQJ9pJwXMPp6nPBER3QmcYIlr
	 ls5zhdGCqjU4D/hzoXWw+tCSxYtM19cTjyXHL1B0wLrcC8NyCG8QO0/+ipED7cveKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
	b=wBVJbFxDW4JhXj0lkYuJkx8H0W2YGh5F18tbtI2YSARtUMvKp6HxqpbVuu8vMuSz/B8r
	 2SG00TUzC9XfrqWsyA7EeCtAr35TX9cealvWP6ozAWjvfIEW+UXPGeHBM8ihCCrJVYd5S
	 +26ch2n63Pez18xVMRyExYrDOsV/3kqXSUoyMFVsCcrDsy9nQL0JdC7ipf/YEZiDxV0cu
	 57k8yNvrdtMlTkhyxXT6LM7iBBlxx2oqU84NXfD2xIIITkLwKkMtNtK8nQOvQZTuWINPk
	 PIPo0p7nuTpBjjsYquIvl/TpUAhX9GoMOYCmeWnwlWR8jXGs4lr3R84USfpPSHyY8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A652606A33B
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A652606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4c2da74c0so3480537b3.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951206; x=1797556006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=WX3EvMdz6C0cuStaTeb/REL9kT1fofMgJconxxqZC1OyTR8z6Wa+shY7icPMALwO70
         wRsQzaQRKkqTmv3J/DCvWNt2lqibO+IcYpJidufzg2B/BrEFJrhWEdhQsk5gABiKwoZq
         uO/YR1TabaPMBO+vHE6UvfwquMFPzudeOSIGSngLqGP1cjRLbYQzuDCFSw66JwlpgIz8
         sHhUAYT1zC+xMu+fpb7iEikViiWUDSoluUNYKgRGrGMqY0GzMRu43aeLcOMQZ6WAvKc7
         Gqi3BPLYy8IGqlhL4qT2YqbanTai4b0bVKEMUe4GYlTqN/bgP0vHcXslOlTwMNzS4qeN
         gcfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951206; x=1797556006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=r7pCKLCl/ezOgo+2bEUcles+j+WT0JC7ir+x1SdissFVYz1uFx6RegHgeOTjqks6VY
         5F5C1+JPtYevYxseaNqNbyy5BmhzPJcOdOIRRGoOXixTRLOW2PKB0RBs+h1QomQ0x6mt
         hMEg+JRyZh3EDRe12DM6kYYKVO+cHGKr72W/9kic8i3AqW0wQztlLdfq0bxAI/Ncr6OS
         kB2D1SnOEWhHz7TOensj+LiBy9yw2FVYhD+ZuTVBJd/B3DdJwCA71naisY4ScYugriPv
         Hzo5hIIBEv8AfcNgpf8MrkVgGoCRb7QI1nDIjGXukwrg0esHlxlqzfb0cmvAGp8uWq4K
         Xs1A==
X-Forwarded-Encrypted: i=1; AL+hErFYMLXjWiSPgMMR81XSVzswqGT8zj5MPUotDAkyeSFN7KsRPWk0YY+Qd2CxnyMDAcuFJHrYboCw0xM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wovenfV+8hIkYoblsgT+KY0LIn1QS7OKysLsNijYvNChbiee8
	MoX4/wZMlW/t8BdQ4etwQtBWkZf1xCuGEI7auaVX5FxVnzZZBKzMSAt522gvpQC+sVM=
X-Gm-Gg: AZFdTZebkxF34mzrndKqw80D7ylTk5a+4jjT14Lng0Qt3mKQeYEhJAxMxs3YACrguD7
	2LTSMyTELlzZugCM+AOcMcbdbdXpdQSnaYbA4ile3rCPyLNNhXi/oN9RUNw2Sd1iMOCoFEtQCf+
	EmPZuuQJH76tUseiETPgCe4n53zOhPOQoxjpZluU4VqpgOGx6230BhMaRaeZE8FXwguNhdqo1Gz
	W3noNB+q8HFVw3ab94V/HPN3gmXDHdEdDMfUmawNIevLpAQYO1bBE7eheVAzA6fzNtLm2+cY2PK
	0XnjmXFnxblYYU7snI5BXmSxOjzWyyQ1/sj33MLPYhxPhGZO5ca9Vzf92llNN7ppu5jJeVWs1MM
	+Eyv412kHQQm7RdQhVXKpAdbbU812gx1YkhlDg0T6FGdZVDaCZ9ot8w81lioIlhoI7nJ2zcg8/2
	+L1D0cg+RyHIwgQWG7nA33v6MiQuzIfvFoFu6sGk3M8xuh19N6NLZx0WLKOFftYRJh9MXyvPmQH
	YDQf/Un4Pwqj8I6fK4mL0jv6Xni/fNlkmGHKMltniCDOpcsO8vumlem5OLKe3lv+8y6+9ZQWzsc
	zw3qI6TdzNMauQCA4WvoiDXoJdZTKQlQvUbARf8sxcHqUQvToGcpYx0G4cf5NCY/Z2SZElxXZlV
	BIzqJtfZCFyxZZVflEbpoLK37sd/YGx2pt4IfTfz1Pw81csiZE4pGJgLiCkP/sA9tioS4WuDXu8
	ZQYv0L4LXUWuuSOJhZ
X-Received: by 2002:a05:690c:e21a:10b0:8b1:8aba:b011 with SMTP id 00721157ae682-8b75eb02f90mr3101747b3.48.1796951206371;
        Thu, 10 Dec 2026 17:06:46 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:45 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
Date: Thu, 10 Dec 2026 17:06:23 -0800
Message-ID: <20261211010633.502503-2-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

Several file systems implement an almost identical ->end_io callback
for direct writes: if the write succeeded and went beyond the current
end-of-file, update i_size and mark the inode dirty (for example,
ext2_dio_write_end_io()). Add a generic iomap_dio_end_io()
helper for this case, so that file systems don't need to open-code it.

The helper updates i_size without any locking of its own, so it can be
used only by file systems that issue all direct writes extending i_size
under inode_lock() and wait for them in the submitting context, for
example with IOMAP_DIO_FORCE_WAIT. In this case iomap_dio_rw() runs
->end_io in the caller's context, which still holds i_rwsem, so assert
that with lockdep_assert_held_write() before i_size is updated.

The helper is exported from fs/iomap/direct-io.c rather than defined
as a static inline in the header, since it is used through a function
pointer in struct iomap_dio_ops.

The first user will be HFS+.

cc: Christian Brauner <brauner@kernel.org>
cc: Christoph Hellwig <hch@lst.de>
cc: Darrick J. Wong <djwong@kernel.org>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-xfs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/iomap/direct-io.c  | 28 ++++++++++++++++++++++++++++
 include/linux/iomap.h |  2 ++
 2 files changed, 30 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index ad041ac3252a..6b8497b47879 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -111,6 +111,34 @@ static inline bool should_report_dio_fserror(int error)
 	}
 }
 
+/*
+ * If the direct write succeeded and ended beyond i_size, set i_size to
+ * the end of the write and mark the inode dirty.
+ *
+ * i_size is updated without any locking of its own, so a file system may
+ * use this as its ->end_io only if every direct write that extends i_size
+ * is issued under inode_lock() and waited for in the submitting context,
+ * for example with IOMAP_DIO_FORCE_WAIT.  The completion then runs with
+ * i_rwsem still held, which is asserted when i_size is updated.
+ */
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+
+	if (error)
+		return error;
+
+	if (size && i_size_read(inode) < iocb->ki_pos + size) {
+		lockdep_assert_held_write(&inode->i_rwsem);
+		i_size_write(inode, iocb->ki_pos + size);
+		mark_inode_dirty(inode);
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(iomap_dio_end_io);
+
 ssize_t iomap_dio_complete(struct iomap_dio *dio)
 {
 	const struct iomap_dio_ops *dops = dio->dops;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 5254430844b2..fd34caf59270 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -717,6 +717,8 @@ struct iomap_dio *__iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		const struct iomap_ops *ops, const struct iomap_dio_ops *dops,
 		unsigned int dio_flags, void *private, size_t done_before);
 ssize_t iomap_dio_complete(struct iomap_dio *dio);
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags);
 void iomap_dio_bio_end_io(struct bio *bio);
 
 /*
-- 
2.53.0

