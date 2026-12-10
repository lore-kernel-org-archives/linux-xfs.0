Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938346;
	b=hvMf+f309OWfnF6Dyn1Tx0Mz1kMcSDXbp3Jwja9ZlyMf8BiCQmw/EsKcu22lP6fYw4Ym
	 KTWN4wduqqLA62DyduP5V57b00UZuHxUmxuXykUx0JEjE/LwFhAc8rmwm/Vs3s0bRT7Go
	 fdJyKPOpiayzpWhtEZ6WQdKh4BFEVZ5sIlLeZwRsOp+jUbJBcP4HqE6wys8KllG8MzyUw
	 e7bDrEZlBrypa/+3e11s8DC2day1pSjrBpml4KYpe3T7VkDGeC6U3D2Ibzj3JdLm4oDQu
	 U08L2M8bkBDc6FhHMR5an78meQrAjclsByu5Fm6Tc32ZXZPKnifO2LueeU9bJ968J/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
	b=g7oTBxKX//FzqP8rKXcv44agLeo1oV2fVu0m6H/NL8PWbaYv6sQBG/k9yFRj/KyMh8tr
	 jBGdfT5m74LIhu4p4ifPeC6L80C1hRU1aMt+iCwaZKI5ZhItkmbRfYo2K0/dr3ir5QUXo
	 CgjAnDjTX2MIG8i85gNbusodx5osk/UiI+Dj7t2NedUJGVexmQzQc5Ii+jcPLtpaz768D
	 X0mGQterJv7JAyGSuASNywXN9NVkfuVtXVZbo9rG36Jc/nWfcwlha6qfWjnLM42Mgljpg
	 uiOgjCL82V6QPscwC0gnJzk/ScdLxDAVH/kfS0FV9Zx96a2VmI/5DqLk3Wvmj965tzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhangkelvin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkLN9l5m;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB95C606A325
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 21:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB95C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhangkelvin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkLN9l5m
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so307052eec.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 13:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938345; x=1797543145; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
        b=hkLN9l5mDL78h3lTs6F3hHDl7JVGAEqaTmRJdSkrG37tOCFDXhs0QbGGid59hP1NYS
         6LKkHo17UYdRyZtGEgnVLMWAu+HcxQznSjwG/JHn8wTbBQxbavMeAG6vlOig2yxFnI7t
         2rCENP7ariD7OLGbS2+nFCdQNiyRhHgc6VRE9Jz3mEvVMdv0RwOFbDikRBDuFkU3Vl5l
         IgY62ZX2qmSxF/gB5Hio2ibAsXLPCtHXBTwVKyN2xm8EE3ZZXDr0stMoo9aE5l/w1zuy
         hrMHw+EG3vdl9SNvefhzll4xkTuhtmcAxhRXlFuHWNYoerFjJLkvraDapkt0baJsQd5/
         Z7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938345; x=1797543145;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mho1O3ii2/+5fIpkog2TVNoEH1azEECdKZNV+FxsbOs=;
        b=Z+SWNKpLHVTvMdCt2i27iMITmXMS3SXWQcFv7aM8FzkLZIukqfxcp2qPErfGSa75Bq
         vrkJCue3mFIB6lRRwHyNSOI6ADeIdEKTs1UCwiVfjojR2qAnL+Qi97+UeX6e13JWH/qp
         jmp08cuye8Q986bBPaycpJR/M6+KCUiG8aQ3CTQQcZz0AKlnBpcKz7gxfq7A3CqbIrsq
         8pdNCaOi2/HX6IeOeSHwthapOsEjF4R/BeNl4U4CmMAyQ9QHoeYbmhbgm7yWDp0AUxPz
         3Y3AFXCURHHK/9Uaosv/jaW7M1Uvcd6SJvlvYqIXsasDi66lSwDIzzMSi3Yo/cZpEInO
         cHSA==
X-Forwarded-Encrypted: i=1; AL+hErElxvYYvS9TWBfnJxnD0/aNGIOcqNAbHoI1fz/s3I9HDOxD7NSM0S6V1p7kXHnO/LURBU0FfTYlhIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa0hcqHNxk1w3sxZdsQyUSN2dn7DRwLDAOIs66TomY8kBz4JvY
	zbKAawdJY/hPoiE5lsKIfCrzdIOieH0cnoLgH9uHHiM6YFKCFNRVVk+X82NvLlLoJRPXGe5rZGu
	oUw38hQHEcsHS5+23yymcQigcfQ==
X-Received: from dybun3.prod.google.com ([2002:a05:7300:f3c3:b0:387:4aff:91d2])
 (user=zhangkelvin job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:1894:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389e35db59dmr389115eec.13.1796938344366;
 Thu, 10 Dec 2026 13:32:24 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:22 -0800
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210213222.490217-1-zhangkelvin@google.com>
Subject: [PATCH] iomap: mark iomap_folio_state allocations as __GFP_RECLAIMABLE
From: Kelvin Zhang <zhangkelvin@google.com>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	Kelvin Zhang <zhangkelvin@google.com>
Content-Type: text/plain; charset="UTF-8"

ifs_alloc() allocates per-folio struct iomap_folio_state metadata when
the filesystem block size is smaller than the folio size (such as 4KB
blocks on 16KB-page kernels or large folios). Because its lifetime is
tied to the reclaimable page cache folio and freed via ifs_free() on
folio release, allocating it without __GFP_RECLAIMABLE mixes
reclaimable metadata into unmovable slabs and pageblocks, inflates
SUnreclaim, and undercounts MemAvailable.

Pass __GFP_RECLAIMABLE in ifs_alloc() so struct iomap_folio_state is
served from kmalloc-rcl-* caches and accounted under SReclaimable,
matching buffer_head allocations (bh_cachep with SLAB_RECLAIM_ACCOUNT).

On an arm64 Android device with 16KB pages, this moves ~102k objects
(~6.3 MiB) from kmalloc-64 to kmalloc-rcl-64, shifting them from
SUnreclaim to SReclaimable.

Assisted-by: Gemini
Signed-off-by: Kelvin Zhang <zhangkelvin@google.com>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..b6e2b1f5b961 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -259,9 +259,9 @@ static struct iomap_folio_state *ifs_alloc(struct inode *inode,
 		return ifs;
 
 	if (flags & IOMAP_NOWAIT)
-		gfp = GFP_NOWAIT;
+		gfp = GFP_NOWAIT | __GFP_RECLAIMABLE;
 	else
-		gfp = GFP_NOFS | __GFP_NOFAIL;
+		gfp = GFP_NOFS | __GFP_NOFAIL | __GFP_RECLAIMABLE;
 
 	/*
 	 * ifs->state tracks two sets of state flags when the

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.56.1.987.g2ec0ab4260-goog

