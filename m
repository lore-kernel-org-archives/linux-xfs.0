Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419843;
	b=RjxbFT1+VfWEqZF15HdlNAhLw8GisfuZf09FfeTihBVHuSI17tdSJkJ9AOrBiRUvy2Ms
	 mrpp85zvu+qszlASPvt/a6xumAjda/THoUwx4wRl9LLGMtCvyGHMEsjkLOosHTJMy+1xF
	 NxjHwNdF+s1thUx5MCxI5XbeqmdGBaQfOY2Fr1V7ybHjuPZtjdxpbJoMbs5X8FnTdbxE6
	 vmaNF17xVwKISqYouq9ETXr16/wYqjH5PJwANlEtkvW8hPRENe2wD7A0rKjy5xCqQf1x+
	 OPfCvZATgf8p7IG4J3oSUKdnPCtVvarQQ0irSBmyQTovSSZiif54EEv2AKmYR7LrPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z58NSArz6zvGezU/n8qSR6AviNbPMTTfTwo9H8ry7fw=;
	b=p/w+V2jlXmAYjdBYbaIXnBVyJt3iOwa79CUVb7sCiCRiRQr9M5qy/HXRilQ/HVvdEEzP
	 rW+Jn5FbDWlUu978uXsSQUTAyhxqZoK0S6MdaPuJk25NxZheNlwTVqyxRM9uq1LIqho+1
	 PvovR18ZOxCkkRypkLgNQ0thnBFF1kjAFo6oJKATPE+Lru9ZUvtxrFWlxkAgGnk8nyznt
	 32oiEvb+x4Q7TsdxBlmrrKwlB4C5d1nmj5GsgJxu2Q8BLvxX9O+IxDRwk688TzxpN9krN
	 veXS1zm5tGXsDSQlJWf5gwV5QTYnNzrYPdJsoZhVcKMKmXCgnI+4SX4FsbStVGGW/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRZ7u+W5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8597606A31D;
	Wed, 16 Dec 2026 11:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRZ7u+W5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078A61F00936;
	Wed, 16 Dec 2026 11:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419843;
	bh=z58NSArz6zvGezU/n8qSR6AviNbPMTTfTwo9H8ry7fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRZ7u+W5Xx+NODEwSfFOaYqopP8pqbhKzn/mh49gQJFCheYXRkQOiYyjL2ikYmruu
	 7zcRg1erSvkv72y3cI1lPGipYF6L3s66lHGCtskrykYYENnhJu91YCSG/LMhSxCxSc
	 bQBiu4azS0omUgD9W1aGMYMg/D3N5ok+e2LMhedw+ZuXwFFYJdmaTa6ACeSGjLBjys
	 6gF0F9MxmlRHQysbSMHnw+FmoQ9YXWja14ok+XJq+n63erKDXp+c55aGDgcM3BnRZh
	 hpL10pHwHuyiasNpKqRE8oaVKZWbSdzD8nCybh1Dhk9Ha0anMuE1iWYJZlY4arfcCy
	 0xsp/g9I7fNdQ==
Message-ID: <sashiko-outbox-272871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yi" <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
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
Date: Wed, 16 Dec 2026 11:17:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: mapping-wide AS_RELEASE_ALWAYS adds hot-path
  reclaim/truncate cost
--

commit 70e7f311bfbc62548eb00cdb1bebdde73f6df489
Author: Zhang Yi <yi.zhang@huawei.com>

ext4: use AS_RELEASE_ALWAYS for the iomap buffered path

This patch sets AS_RELEASE_ALWAYS on non-DAX ext4 mappings when enabling
the iomap buffered I/O path so partial folio invalidation reaches
iomap_invalidate_folio(), and clears it when disabling the path.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..0a4793c7f71b9 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -6260,6 +6260,16 @@ void ext4_enable_buffered_iomap(struct inode *inod=
e)
> =20
>  	ext4_set_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
> =20
> +	/*
> +	 * Let partial invalidation of a dirty folio without an ifs reach
> +	 * iomap_invalidate_folio(), which can create the ifs and clear the
> +	 * dirty bits of the invalidated range, and avoid the race between
> +	 * partial punch and writeback, which could otherwise write to freed
> +	 * and reused blocks and corrupt data.  DAX doesn't use that path.
> +	 */
> +	if (!IS_DAX(inode))
> +		mapping_set_release_always(inode->i_mapping);

[Severity: Medium]
Does setting AS_RELEASE_ALWAYS unconditionally on every non-DAX
buffered-iomap mapping add avoidable reclaim and truncation overhead on
clean and single-block folios?

With AS_RELEASE_ALWAYS set, folio_needs_release() returns true for every
folio in the mapping, bypassing the inline fast path for clean folios and
single-block folios where ifs_alloc() never allocates an ifs (e.g. without
CONFIG_TRANSPARENT_HUGEPAGE when s_blocksize >=3D PAGE_SIZE).

In shrink_folio_list() and truncate_cleanup_folio(), every reclaimed or
truncated clean folio now takes an out-of-line indirect call into
iomap_release_folio() or iomap_invalidate_folio() (with
truncate_cleanup_folio() also calling folio_cancel_dirty() twice).

When buffer_heads_over_limit is set, shrink_active_list() additionally
performs an atomic folio_trylock()/folio_unlock() and an indirect call to
iomap_release_folio() on every active folio even though iomap folios hold
no buffer_heads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103911.3301=
249-1-yi.zhang@huaweicloud.com?part=3D2
