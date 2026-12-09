Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825590;
	b=VtUkJckPlkZjwV+MH03voTRs8snYgwPqg4Zvtm5BoJc1c1Z5IwCl9HVwsPEBliTz+yvF
	 8y6duEV5975Go6p+N3Cq+Kk0qIBCKm1xyTyZijXiqBYjXBoGVV8G4TVJ2VoD57GjMNjIO
	 2rrJIjT3JcLd1RfoVuHVzroOf7J3mWQcFtIfH5YfYv9e0SjCrY1Miny2UjVtCZbM/qv4g
	 D2skGVfpXr8AaZnuYKiIHALA4YgnoFQJegl6DEL8CBe25f1iwCut/gjhTc4rtG6ya0s/M
	 PM84yHyxGgrrAFVN+zaLoGT3KK7EwnzAD8zHhDz1uyV15OiPxHQm7Aj4HWrVBOd0l7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DyOWfNV3GV+YdB1/GkHCY7UB62nt6lewVSoa/LpAFIk=;
	b=ZSg0D/dYvucWkIXgKaeZG1XwOEiJ0q+jw9YIuu0Li+uAaA481rbshykW5PXg2cJBRvOh
	 LkgEpFEjg03BcsFe0tRyGf3qOWZe6q+1MeSpiPF9qOOLTo6oe64V7OcN4MuuLlOr/BVvz
	 MTW260Eo15+RP0FnYFSbcTc2bLY9TygnxIt+3RXxMcVWj6LfhILvwx8vK4Rm7QRA+n+lE
	 dF7hSQxyEc0Z9QGDy0cJaiur8dhdRP9B7ggrLY/Q87V8bLzR0PrFeJiGrc5tpG7c1VXAo
	 4tvuD+b06o9VFcnKSKyt3++162+BDkEA/YW7UZ0WKX0QPRnV4cdUuct5am0cQLanoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw4X134e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A23E606A6AE
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw4X134e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE33F1F00A12;
	Wed,  9 Dec 2026 14:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825589;
	bh=DyOWfNV3GV+YdB1/GkHCY7UB62nt6lewVSoa/LpAFIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mw4X134e46BccGSGeEgboDQ2irhFudCZ3v47CbqicgwPIYKilqC5HU/194D992+1a
	 849IUk5QsrvTDjxkU1J8gd1mSFdCQpi4CJIJtnxbHkhVdgnV8gy/cSUaHAPHoNewh/
	 5/RBHGPDipUH1GZKSpq0+paAmYrtMFFSYAsPII6HUWaRU/2RbnKYP0m8g04MIGWFb0
	 VPsCEJDEZtXRg6m0jQa1wZyeVyusCJI4f8fjEaQAjX7AaCk7iixTUOLYOwPMvUcUve
	 2DGffEJydHZfJ3g96a7yteehnXa44YwKLttuTBBt7/nklNqrySg0xNJ7CWoBOS3tss
	 MaK9doHs+6bTQ==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	linux-xfs@vger.kernel.org
Subject: [PATCH 3/3] xfs: constify xfs_refcount_extent_class record argument
Date: Wed,  9 Dec 2026 15:09:00 +0100
Message-ID: <20261209141256.327679-4-cem@kernel.org>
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

The tracepoint won't change it and in places where we also have a const
record pointer we'd need to cast it down to a writable pointer which
gets ugly.
Change the pointer to a const so we don't need to cast the parameter
being passed to the tracepoint.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
---
Note this has little use right now, it's just sitting my queue of prep
patches related to other work which I think Christoph thought might be
useful to send now together with the other tracepoint changes.

 fs/xfs/xfs_trace.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 0da61e8ea81a..14e64105a54c 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -3677,7 +3677,8 @@ TRACE_EVENT(xfs_refcount_lookup,
 
 /* single-rcext tracepoint class */
 DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
-	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec),
+	TP_PROTO(struct xfs_btree_cur *cur,
+		 const struct xfs_refcount_irec *irec),
 	TP_ARGS(cur, irec),
 	TP_STRUCT__entry(
 		__field(dev_t, dev)
@@ -3709,7 +3710,8 @@ DECLARE_EVENT_CLASS(xfs_refcount_extent_class,
 
 #define DEFINE_REFCOUNT_EXTENT_EVENT(name) \
 DEFINE_EVENT(xfs_refcount_extent_class, name, \
-	TP_PROTO(struct xfs_btree_cur *cur, struct xfs_refcount_irec *irec), \
+	TP_PROTO(struct xfs_btree_cur *cur, \
+		 const struct xfs_refcount_irec *irec), \
 	TP_ARGS(cur, irec))
 
 /* single-rcext and an agbno tracepoint class */
-- 
2.56.1

