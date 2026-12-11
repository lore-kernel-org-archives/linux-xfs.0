Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995641;
	b=VkQnhmyxprsURmq292dQH5RCweOZIEFMhsKnSBMfA1T7HUYQFalq3LnLV/NrOxX1f1vm
	 Ib3RSE3QqgzRCAO76NGPy8gWn9c+sng1bpCmyHKBftL26O5hM6rcT7/YkiF8MtsUwifke
	 98e/mW551OgW+3RMPTzILluZIOnQGIlZ5eukxEqAnmEv/YYII5P28SwcyOig4RgUn/PTG
	 vx70eXyrFCsfas/WOj/YUkrQAh3DIknhS3QFh4PBCU7gjnbtKX26SBwL+Uy/arJQUP6JD
	 R3JQCa9ZmkwDNKMNiKQTOdCM7wuxmYJUZBX9CjBSGsVE8L+wFp6lAZVnw7WM55PtIUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1FR+1JixhJwpSLFHLHY0zV+gHpISxF+a/tbseE9KNE=;
	b=HmLE0luAu5UmcdwzFOATIGH6BgsmKGTjv2Drs1LGMYA2bUYXrHhO27M8FxSQmbqf4FDX
	 AtVNPKx9+7K8KdME6Ylp92nCuc8jAoTmdbCc4brq77uhUdj5tBTPkQSNkqoQ4DF4t74kT
	 GjIXD326lx4dpSzivVWpOl6c9Qx4GhFzT2HGvf6t5efhtn/fHAdt0TAMx85K1G71AC9cp
	 6fQliYeQZGKE5Q0OIZno6ElH5lLPKg5S68OY3Q5glFrWdxOHYIocRcPoufMc5+VTn1DWD
	 bSt/HtMqjuGreX0GCdiwFBTkelFnEip9SY82grgjft9worooFP0ImJqqVB+auSy9t+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpyEEvO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBFD606A335
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 13:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpyEEvO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1691F0092B;
	Fri, 11 Dec 2026 13:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995641;
	bh=l1FR+1JixhJwpSLFHLHY0zV+gHpISxF+a/tbseE9KNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpyEEvO56M9Z2mSvXvlAv6PCRTbCIpRO3+16ZpjJWIm9slABVS3Y8PKElb0+Nbi2b
	 /k8WFV4+8Rl74ZnYlydSBlAn696sYbF/rSH6ZuNKi76xW9T0nLj8d0pxYtB4QjB8Ww
	 elvBmdZpxaofyRn6vKOaz9fAiNC5zef7EYhK7JKcSiYQh+CS1nCCGDn4iq965u9Rnk
	 WCTC3a4MySX7UJL7UJDqXn1u5W4XenLyADpjWra6Dg8of70DlqhxHykSK/T2/+uhm7
	 ZBWmJMfQlLhxIcJ1k9AAuUZRgnrUaB4r1T/BJEZve4qJC9fMS+c4F4a9XJ/fOZhUhv
	 Wi3sGkj7Lbh1g==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	hans.holmberg@wdc.com,
	dlemoal@kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 2/3] xfs: constify xfs_refcount_extent_class record argument
Date: Fri, 11 Dec 2026 14:25:12 +0100
Message-ID: <20261211132703.430929-3-cem@kernel.org>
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

The tracepoint won't change it and in places where we also have a const
record pointer we'd need to cast it down to a writable pointer which
gets ugly.
Change the pointer to a const so we don't need to cast the parameter
being passed to the tracepoint.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_trace.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 33c0c9452a09..b937dbbcea8c 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -3638,7 +3638,8 @@ TRACE_EVENT(xfs_refcount_lookup,
 
 /* single-rcext tracepoint class */
 DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
-	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec),
+	TP_PROTO(struct xfs_btree_cur *cur,
+		 const struct xfs_refcount_irec *irec),
 	TP_ARGS(cur, irec),
 	TP_STRUCT__entry(
 		__field(dev_t, dev)
@@ -3670,7 +3671,8 @@ DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
 
 #define DEFINE_REFCOUNT_EXTENT_EVENT(name) \
 DEFINE_EVENT(xfs_refcount_extent_class, name, \
-	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec), \
+	TP_PROTO(struct xfs_btree_cur *cur, \
+		 const struct xfs_refcount_irec *irec), \
 	TP_ARGS(cur, irec))
 
 /* single-rcext and an agbno tracepoint class */
-- 
2.56.1

