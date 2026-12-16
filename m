Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419085;
	b=WVJGoqLKxZTdclVzW1613sTMHOtkilpzrBlj+v5x5r9uDG1l6aJe2/6pNVQX49StV23L
	 eKTJDWLWSLVzJDSwviKP4ydKRa1Kr4VKNEfrZVfP//OShTNjrl4JuuZe7+beajg5ZnHVw
	 kT8gxOeQgd9OoIa2YTpBo6GcmPvHlfDSN/WWPf7HpXtfc4SG6StgpsnESQaaxQqwg8ZyY
	 NufvDhP88M/VJRm9OBxi4QtWVZkfQP9TLJDTE3Ux+zWmklUzdEvM4V51c6gy5lPV+UeDE
	 kOLxytFk3OK8i44AypVxUNU/yqCxl2KIEr9kkc8I+iEGEW1OetPKG3Eb/3Ih4TRzOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EH/PfNjvZmYyguXRZsmJQcEGhlax7uE2cwfUlgPYgCA=;
	b=3wJCBSQbYLMGCjVHtdNb5KB9dGAgeOz59NxyVEoK39r9kpcCz0Q3ywljQ/DsY0tD7cXn
	 CsgCGn2RTuO7Vbn2CAOalHnYCLtgT3vL1HpxYnMRYsC7qCJ4wuVx2+mUR4fKDYW/gaOi+
	 +QtFkoJFLoBtc/2hdmV27bVhkUdysq+PePLn9OeOJKbSHr7felIZuHHmQ7akyk/kodVUz
	 FXhM+nuwprdd7pu1rHlCfrsPwnEawfWpf6fK7FeauAaJ+VbS6LFkQ6NITjmmiU5SUxuWz
	 IkE9J6DyUkc1OFLnPWJKLXR7r7JbI2HV3KNLDjWEjl9hHREnVaJpK3vG2P7+nE38+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3WrhnGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AC7606A31F;
	Wed, 16 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3WrhnGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824791F00936;
	Wed, 16 Dec 2026 11:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419084;
	bh=EH/PfNjvZmYyguXRZsmJQcEGhlax7uE2cwfUlgPYgCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3WrhnGRPGB9VAEr3fUOGbOk/edcJECB3Ke0oB2rN+FEn0cfSR8TsS6ERI+a1h2Y4
	 A3wvU9Yyzel8rEEP9BYE6F2YfF1MpTJkLHmnGa7Nt6pQOXOsQcpU5tl7UrJkiOc1Dg
	 CIwwzf9DgWGejI6w0kbWgpjWLa6v0dDmi/iK855p0WD3szYs/qTigKpXO6nRXv80LG
	 Qzog0t+9d/n1BO3gtzdS7CUhVcFAYRj0IMhjymmfZazwyBz3z5fzBJ4ik6DggBGUti
	 mgNPRoePbK+z/R9mMNB8dtIRWZt+670rSgwRKwa/zVQfTaGRhYnB9tXFzp/kiJCivd
	 0J6/m/2KpusRw==
Message-ID: <sashiko-outbox-272838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] iomap: materialize ifs when partially invalidating
 a dirty folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yi" <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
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
Date: Wed, 16 Dec 2026 11:04:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iomap: iomap_invalidate_folio() allocates ifs for sub-block
  invalidations
--

commit 806736293d8078b557f4cf6e1dc79f6198bd2f4c
Author: Zhang Yi <yi.zhang@huawei.com>

iomap: materialize ifs when partially invalidating a dirty folio

This commit allocates an iomap_folio_state in iomap_invalidate_folio() when
partially invalidating a dirty folio so that iomap_clear_range_dirty() can
clear the dirty bits for the invalidated blocks.

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 25915c0f5e1cc..3833ffc75022f 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c

[ ... ]

> @@ -842,6 +843,8 @@ void iomap_invalidate_folio(struct folio *folio, size=
_t offset, size_t len)
>  		folio_cancel_dirty(folio);
>  		ifs_free(folio);
>  	} else {
> +		if (folio_test_dirty(folio))
> +			ifs_alloc(inode, folio, 0);
>  		iomap_clear_range_dirty(folio, offset, len);
>  	}
>  }

[Severity: Low]
Can this avoid allocating an iomap_folio_state when the invalidated range
does not cover a complete filesystem block?

On a sub-block truncation of a dirty large folio, ifs_clear_range_dirty()
computes first_blk >=3D last_blk and returns immediately without clearing a=
ny
dirty bits.  Calling ifs_alloc() unconditionally performs a wasted
GFP_NOFS | __GFP_NOFAIL allocation and attaches a redundant ifs with all
dirty bits still set.

Checking whether the range spans at least one full block before calling
ifs_alloc() would avoid this allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103911.3301=
249-1-yi.zhang@huaweicloud.com?part=3D1
