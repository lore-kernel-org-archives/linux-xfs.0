Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934859;
	b=e1pbYW0s3uMOZlkJgwPtCmGVikYlBIqTpDh+heOPFXlwIxtLD+ybeaCgDkeajfCCUoki
	 7QnPFoH3yqV4UyjKpSjI3ni80/4qLd8IgpDaBR4RgI1I+UxoRuX6q5vo8Ad94C7LXSO2+
	 mI4g1jiGz5g1uCQIUWCoPS9Nyp0MuYafwItcHS4k4o8jkRaigSnHaxJ3juCito4Qg0s0u
	 bKAsOm61R/KpctU6z2/nUVh/NB8dDll8hFdYPuknk1eJRTWVt9+kWLrSHDR5KPvPcBrQx
	 PTn33MNBYoD9SbR9cQJo2FPaZn1SaVY7CxXimrzCIHdQhoUVc9ZLclE1yY8sNUHI8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G1/nJiZRv5pOqfKWwCAoVtLnde+WFCn0QwvVsU11XJs=;
	b=dkJKefOfLepkQ7uOZ+vJwVLyrO0segonNb2PgEx5u/ULh/WiUOkbo5r2zVUIH4mY1Xo/
	 fbLzPeVEQFPLteQovlYbamjIl29N43LBp8xE4tYRxihRVZh8wXk7e5CVGzQxqNN2hoYDu
	 cN54CZXlcGKxZ/V1V5BekdPvzaSs/t7c0Gjf5oOzlOAzJ5/kX/3hi8hPE5Nenam2iYZab
	 9yQSDFBN+gazWNGvnFjCvn0DqrHU90L3tlJlr0vy2xCGTitZxap8TJztCrPnl1EjhHv7r
	 vhLzdhf3/c88xr6gim2fZ7B1qWKNdDwA7osa/J5rtcbnAdcIan/D/jNo2kEN8qduzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR1G6E6I;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23929606A334
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 10:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23929606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR1G6E6I
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598afac7ebso99581666b.1
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 02:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934857; x=1798539657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1/nJiZRv5pOqfKWwCAoVtLnde+WFCn0QwvVsU11XJs=;
        b=qR1G6E6IQPxX9QTJu1kcBs2N6eE67lCZroOQ68+viB4dspkcbaAX9SQ1UN/pkf5aYK
         Q9jshz131QFE5CGVdLnJUbqrr4X6XxM31GMwn8QaphGA2nF/IjIdH+3GvLclBR2IYyun
         xGLC3cWxtepSZeJ7dxKCVYsSlJjhxGgqowbDCkoRqZyJUMPGGWQDznF///uzOdeB/Krh
         2B1tYBIkKrFNqzvBj+rElSZiNNBuUJl46bxkY7sgqvGe6dTVnNk+ZYYKtlgQebbjNVCm
         7i8jqpmKODlig/v6cy2398VYnVA35k1mgWTbbzs8BGanEuPAoUjouqyxOJppux3BzhNL
         wYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934857; x=1798539657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1/nJiZRv5pOqfKWwCAoVtLnde+WFCn0QwvVsU11XJs=;
        b=c7NfiwvEhbEuNElgC6PO5Wr3sSJprJrIqPHwOjOKU8K7jsu8wSs9KY/0ebT1ewDze5
         0esdRxxDk+gSmk1tgiaXe2z8AOwKPcaVFhwTvfQhje4BRfogeemiMoFDPEBZ7V8Ab+GO
         iKedYPFXcSQDnUEHmFzinzrVdfL4m+Uu1ttOG20G/Cp9ieAFik2GGMwEVQDf4xcE39Mr
         +0RKBRrNw21EOtXffgTSUZG547+BI3Y5glK9UOO1FBYlHJ56DbQz9VBpPNR/wzYaF3vl
         fil6nab1VUGaBjQZx9Tbn7JllgLgmWUmQ35FFAznvtzYhcYZb/5sizXZ3r19UHiAnJKa
         l2SQ==
X-Gm-Message-State: AB4q+uH86WyxeNCId+pHgmOKD0MPSIfMGBRPMk6rSeLPCdEG/h51nNI2
	jNUkdESXMUcMsJJ0bczuMQcbkZmUPgDzWu+pfrtvC9AeCo5NVIS5GaX476/s0A==
X-Gm-Gg: AZFdTZcsVWn39UDBSXAl96z9hslCeSYTrW3imvoyxNDFYKJK6ohiAxFuX3rQernGT5u
	4dZSY1lai9iDwUoy+uznArPFrRsNh+FKjfpLOdIPkDEsWKjVqWot5Heos4WCQiyTX09qZwAdone
	mbWyR9unGWYjw0fvIDYxYjzp7wjdaGSq56ZJvimtWHydrvh6eEanJCM1WVKvX939PpR00O56dSr
	m/xRIp8ZunWVqoQgJQf7cXWqFU9nB8u5qqkpFleehIMXoDqWWdh37TUy6hQgbtJ28Aps2PXQMW9
	bUVSZp3uBoVKQbZT7yCcGwhAk65Hh9b4AC2mgl9KEgkbjsrK9+qn8E0dftX12tO1xoyYQmznwFo
	Y7eJ2MDJYhF6Alc2mF7ppZ1PcrEiSFZh74jxKePY3T/DXWrkx8eCDfR1yI82MSDe2XKBIobgfDU
	e31p2hIBRsxyZJMj72qZwUjmOH/MivoKFgZQ/KDcM4C+aVed98o5AnRIqiEK0/U1IgpSt8VtNiK
	PMsHOZBwFZVNDNXHleFEhwN5SqH56Y1FaqnmVn5sKlSfgxAR0uZIa+/5mHKru1y3fdNKz8KFnzz
	zSYhu/KmASFCxYOr31Yjmr0vJfzGxlI8nRW07VhQHmCxn9W46ea5zVu+/vMnzLhsx9W+nStZJud
	bCyxkIhJidbh7lxPWsThWUGh71bGMDnvQsw==
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr104116566b.3.1797934857372;
        Tue, 22 Dec 2026 02:20:57 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm237829666b.5.2026.12.22.02.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:20:57 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH v2 1/3] libxfs: teach xattr_walk to read remote xattr values
Date: Tue, 22 Dec 2026 11:20:39 +0100
Message-ID: <20261222102041.170454-2-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222102041.170454-1-moha.bekh.pro@gmail.com>
References: <20261222102041.170454-1-moha.bekh.pro@gmail.com>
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

xattr_walk() passes a NULL value to its callback for xattrs whose value
lives in remote value blocks, so every caller that wants the value has
to fetch it itself.  db/attrset.c looks the attr up again by name with
libxfs_attr_get(), and db/rdump.c tries to read the remote blocks but
does not know where they are.

The walker already has the leaf entry in hand, which records the
location and length of the remote value.  Add an XATTR_WALK_VALUES flag
that makes xattr_walk() read the value blocks directly and pass the
value to the callback.  The value of an incomplete remote xattr is
still passed as NULL, since its value blocks may not have been written.

No functional change; all callers pass 0 for now.

Prepared with the help of Claude (Anthropic's AI coding assistant).

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 db/attrset.c             |  2 +-
 db/rdump.c               |  2 +-
 libxfs/libxfs_api_defs.h |  1 +
 libxfs/listxattr.c       | 70 +++++++++++++++++++++++++++++++++++++---
 libxfs/listxattr.h       | 10 +++++-
 repair/pptr.c            |  4 +--
 6 files changed, 79 insertions(+), 10 deletions(-)

diff --git a/db/attrset.c b/db/attrset.c
index ec51ce2e..73b38792 100644
--- a/db/attrset.c
+++ b/db/attrset.c
@@ -833,7 +833,7 @@ attr_list_f(
 		goto out_trans;
 	}
 
-	error = xattr_walk(tp, ip, attrlist_print, &ctx);
+	error = xattr_walk(tp, ip, 0, attrlist_print, &ctx);
 	if (error) {
 		dbprintf(_("walking inode %llu xattrs: %s\n"),
 				(unsigned long long)iocur_top->ino,
diff --git a/db/rdump.c b/db/rdump.c
index a0177e5b..d4bd0d62 100644
--- a/db/rdump.c
+++ b/db/rdump.c
@@ -434,7 +434,7 @@ rdump_xattrs(
 	cx->pbuf = pbuf;
 	cx->fd = fd;
 
-	ret = xattr_walk(tp, ip, rdump_xattr, cx);
+	ret = xattr_walk(tp, ip, 0, rdump_xattr, cx);
 	if (ret && ret != ECANCELED) {
 		dbprintf(_("%s%s%s: listxattr %s\n"), destdir->path,
 				destdir->sep, pbuf->path, strerror(errno));
diff --git a/libxfs/libxfs_api_defs.h b/libxfs/libxfs_api_defs.h
index 300135fc..dcf4ea69 100644
--- a/libxfs/libxfs_api_defs.h
+++ b/libxfs/libxfs_api_defs.h
@@ -39,6 +39,7 @@
 
 #define xfs_attr3_leaf_hdr_from_disk	libxfs_attr3_leaf_hdr_from_disk
 #define xfs_attr3_leaf_read		libxfs_attr3_leaf_read
+#define xfs_attr3_rmt_blocks		libxfs_attr3_rmt_blocks
 #define xfs_attr_check_namespace	libxfs_attr_check_namespace
 #define xfs_attr_get			libxfs_attr_get
 #define xfs_attr_hashname		libxfs_attr_hashname
diff --git a/libxfs/listxattr.c b/libxfs/listxattr.c
index fb6f1d53..70dba191 100644
--- a/libxfs/listxattr.c
+++ b/libxfs/listxattr.c
@@ -35,11 +35,56 @@ xattr_walk_sf(
 	return 0;
 }
 
+/*
+ * Read the value of an xattr stored in remote value blocks.  The leaf entry
+ * tells us where the value lives, so we can read it directly instead of
+ * looking the attr up again by name.
+ */
+STATIC int
+xattr_walk_rmtval(
+	struct xfs_trans		*tp,
+	struct xfs_inode		*ip,
+	struct xfs_attr_leaf_name_remote *name_rmt,
+	unsigned int			valuelen,
+	void				**valuep)
+{
+	struct xfs_mount		*mp = ip->i_mount;
+	struct xfs_da_args		args = {
+		.trans			= tp,
+		.dp			= ip,
+		.geo			= mp->m_attr_geo,
+		.whichfork		= XFS_ATTR_FORK,
+		.owner			= I_INO(ip),
+		.valuelen		= valuelen,
+		.rmtvaluelen		= valuelen,
+		.rmtblkno		= be32_to_cpu(name_rmt->valueblk),
+		.rmtblkcnt		= libxfs_attr3_rmt_blocks(mp, valuelen),
+	};
+	int				error;
+
+	if (valuelen > XATTR_SIZE_MAX)
+		return EFSCORRUPTED;
+
+	args.value = malloc(valuelen);
+	if (!args.value)
+		return ENOMEM;
+
+	error = -libxfs_attr_rmtval_get(&args);
+	if (error) {
+		free(args.value);
+		return error;
+	}
+
+	*valuep = args.value;
+	return 0;
+}
+
 /* Call a function for every entry in this xattr leaf block. */
 STATIC int
 xattr_walk_leaf_entries(
 	struct xfs_trans		*tp,
 	struct xfs_inode		*ip,
+	unsigned int			flags,
 	xattr_walk_fn			attr_fn,
 	struct xfs_buf			*bp,
 	void				*priv)
@@ -56,6 +101,7 @@ xattr_walk_leaf_entries(
 
 	for (i = 0; i < ichdr.count; entry++, i++) {
 		void			*value;
+		void			*rmtvalue = NULL;
 		unsigned char		*name;
 		unsigned int		namelen, valuelen;
 
@@ -75,10 +121,20 @@ xattr_walk_leaf_entries(
 			namelen = name_rmt->namelen;
 			value = NULL;
 			valuelen = be32_to_cpu(name_rmt->valuelen);
+
+			if ((flags & XATTR_WALK_VALUES) && valuelen > 0 &&
+			    !(entry->flags & XFS_ATTR_INCOMPLETE)) {
+				error = xattr_walk_rmtval(tp, ip, name_rmt,
+						valuelen, &rmtvalue);
+				if (error)
+					return error;
+				value = rmtvalue;
+			}
 		}
 
 		error = attr_fn(tp, ip, entry->flags, name, namelen, value,
 				valuelen, priv);
+		free(rmtvalue);
 		if (error)
 			return error;
 
@@ -95,6 +151,7 @@ STATIC int
 xattr_walk_leaf(
 	struct xfs_trans		*tp,
 	struct xfs_inode		*ip,
+	unsigned int			flags,
 	xattr_walk_fn			attr_fn,
 	void				*priv)
 {
@@ -105,7 +162,8 @@ xattr_walk_leaf(
 	if (error)
 		return error;
 
-	error = xattr_walk_leaf_entries(tp, ip, attr_fn, leaf_bp, priv);
+	error = xattr_walk_leaf_entries(tp, ip, flags, attr_fn, leaf_bp,
+			priv);
 	libxfs_trans_brelse(tp, leaf_bp);
 	return error;
 }
@@ -197,6 +255,7 @@ STATIC int
 xattr_walk_node(
 	struct xfs_trans		*tp,
 	struct xfs_inode		*ip,
+	unsigned int			flags,
 	xattr_walk_fn			attr_fn,
 	void				*priv)
 {
@@ -214,8 +273,8 @@ xattr_walk_node(
 		goto out_bitmap;
 
 	for (;;) {
-		error = xattr_walk_leaf_entries(tp, ip, attr_fn, leaf_bp,
-				priv);
+		error = xattr_walk_leaf_entries(tp, ip, flags, attr_fn,
+				leaf_bp, priv);
 		if (error)
 			goto out_leaf;
 
@@ -254,6 +313,7 @@ int
 xattr_walk(
 	struct xfs_trans	*tp,
 	struct xfs_inode	*ip,
+	unsigned int		flags,
 	xattr_walk_fn		attr_fn,
 	void			*priv)
 {
@@ -271,7 +331,7 @@ xattr_walk(
 		return error;
 
 	if (libxfs_attr_is_leaf(ip))
-		return xattr_walk_leaf(tp, ip, attr_fn, priv);
+		return xattr_walk_leaf(tp, ip, flags, attr_fn, priv);
 
-	return xattr_walk_node(tp, ip, attr_fn, priv);
+	return xattr_walk_node(tp, ip, flags, attr_fn, priv);
 }
diff --git a/libxfs/listxattr.h b/libxfs/listxattr.h
index 933e0f52..b2d5139b 100644
--- a/libxfs/listxattr.h
+++ b/libxfs/listxattr.h
@@ -11,7 +11,15 @@ typedef int (*xattr_walk_fn)(struct xfs_trans *tp, struct xfs_inode *ip,
 		const unsigned char *name, unsigned int namelen,
 		const void *value, unsigned int valuelen, void *priv);
 
-int xattr_walk(struct xfs_trans *tp, struct xfs_inode *ip,
+/*
+ * Read remote xattr values and pass them to attr_fn.  Without this flag, the
+ * value of an xattr stored in remote value blocks is passed as a NULL pointer
+ * (valuelen is still set).  Even with it, the value of an incomplete remote
+ * xattr is passed as NULL, because its value blocks may not be valid.
+ */
+#define XATTR_WALK_VALUES	(1U << 0)
+
+int xattr_walk(struct xfs_trans *tp, struct xfs_inode *ip, unsigned int flags,
 		xattr_walk_fn attr_fn, void *priv);
 
 #endif /* __LIBXFS_LISTXATTR_H__ */
diff --git a/repair/pptr.c b/repair/pptr.c
index 84cd27d6..d1c52beb 100644
--- a/repair/pptr.c
+++ b/repair/pptr.c
@@ -1218,7 +1218,7 @@ check_file_parent_ptrs(
 	fscan->nr_file_pptrs = 0;
 
 	tp = libxfs_trans_alloc_empty(ip->i_mount);
-	error = xattr_walk(tp, ip, examine_xattr, fscan);
+	error = xattr_walk(tp, ip, 0, examine_xattr, fscan);
 	if (tp)
 		libxfs_trans_cancel(tp);
 	if (error && !no_modify)
@@ -1418,7 +1418,7 @@ try_erase_parent_ptrs(
 				strerror(error));
 
 	tp = libxfs_trans_alloc_empty(ip->i_mount);
-	error = xattr_walk(tp, ip, erase_pptrs, &fscan);
+	error = xattr_walk(tp, ip, 0, erase_pptrs, &fscan);
 	if (tp)
 		libxfs_trans_cancel(tp);
 	if (error)
-- 
2.56.1

