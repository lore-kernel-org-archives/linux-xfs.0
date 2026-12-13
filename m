Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164582;
	b=TcWQV48+x6iGxKiZwv9GkxfwawCzEaYB/QZPOmFcLDK04ZKz5nigAttCt7aPuGI4oOJM
	 3UX6+VOSgT24eqI9c3i38EvO9zlwe8+GkvD22tDJPOX3z2PkSgrZNSxMRvLWKQ+3jcn9Q
	 /6o5AT7QijoNCpN+eTzbseZH0IpgJJL1ioi066FLKcpDFslqEn7jX0mZu2gEOl3QK29pm
	 QNUcHZBk+J6Rz9QglIQ8jac6t5vtU8g5taoJzSku/xyAO//Lq4MRXeGC2DH0YjOUGO3ek
	 lba6CKhMY4fe34WLuN/4YkIqNyVyY0462CIUdZfNMXuXTYrxFaErMMgT594I8QIGAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PbGgomyBEFkKNbqo+7mDuoEfr7aIyYbEcsY5dcOfTrU=;
	b=D6aT7D5KexnmffzEbeUOeOfY5RTf4oC99pTFARvYGTptfJbJe1MEq6h6VmJVmiOn1uhK
	 W+vZTRdgb9+gpeb8gnuUHw4wrt5P01MuY8YdCK9zKplHVESqnq/6icTqmUxSw8r8B3PTX
	 z9KHycIYsO9hiOf8PGhO6+ENK5Iv2eAS6sjmQQYjnlcscVu5KKLSHBU64EUv1r+KtJCFi
	 NtcdtUsxYHiAfDHJwiFXCExI3eUDg8YrPYAdWowObUpFZAGqJ7tYluM9LCjHcGGhvCAE2
	 KlMHLWfJGBNNVRNFBSQ75Hk9lyZCpg2ztofSnOoCYXznTJfWuNR2Yu9SU3lCgFzFsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ej9CV7zI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA78606A32D
	for <linux-xfs@vger.kernel.org>; Sun, 13 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ej9CV7zI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76A21F01562;
	Sun, 13 Dec 2026 12:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164581;
	bh=PbGgomyBEFkKNbqo+7mDuoEfr7aIyYbEcsY5dcOfTrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ej9CV7zIkFQ2w+zL1twSl6ky0ktA08nXoDWpZ+B2FPlsPRphQNX7rT1YGQpK0uQBU
	 KX6b9RPVvo0GENn38T5R0lF9ZyqGHEb2THFE9iVAZ03cU4YkYnDUSxJo87frU3qLR2
	 IOjihIHIFRiXgwGhPtger0HfpU2bss+JBZWkkSDMeyiKKew+wNnYYBD1OyNb/rUxAO
	 8sAQvPqPZOUxVLZBNmH+Bm6trHY5x2lNkxz1fdeLzAh/Ykvl8mAQyjajDldnT3bxjj
	 UNqYBcyCoZ5onw9dF3RJlUt+jXY7RGOU5YSmcfxztbkK/3QVJBA/TtWGwZ5MaqQbWc
	 y2MAnrf/DMxUA==
Message-ID: <sashiko-outbox-266758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] fs/dax: fix PMD CoW downgrade, CoW fault
 rollback, and shared read faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
References: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:23:01 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("fs/dax: downgrade PMD entry on PTE CoW write fault"): 3
  potential issues (2 Critical, 1 Medium)
- Patch 2 ("fs/dax: revert CoW entry on fault failure"): 2 potential
  issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-dax-shared=
-read-v2-v5-0-07b735608522@echophase.com
