Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961249;
	b=MHtjR7Pi8aIgeNhiCTRA5cPXflm1RPZHCkqrPsRWjJPY0Nygvat9iIMR7MB0cKKuMRaV
	 xqFfMN31yfWHOSRmKghUatJq9lZBTXvzmY+h/VvaIxpbNeT2+5nCIJoWONXMKjNB/KEAG
	 bj9bScIjkwfsxOllddTGYWZ9HhFwlSURgXS9+HGygx82TJj6r3pmGOc/YgG8yevZud/y3
	 EkH+vKu89qJ7VxOpOZ67CBvP8GvDfTBbz4CmQE3RLHpdZeo8oLIk1BCKlOyMMrVr3LUOA
	 g6M1NB53r0xgOaEgkjCr9RDDkjtMAzQMB3VjyU3Himd7MkoYVrvhGQ4OY02Q+hq8DjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t9LlH3UtOIpKShQxiJUn7qNY/q3tYX1PRDPWJbcLqyc=;
	b=27WMn+gs4lTpvZa+wMLdRhpJtfUUjpSa8zOhmrKJnwutiKBkn2CSM9iNQWgL0xAOt3Xl
	 CCJm2KXrXaFsant246IYOxKZdyj2L6Biz0BVleVDCHIYTXwga7eOAhC5ikd8s7cFzkmdi
	 ypH5H+6mFs37Qqy0MHWVkE3jKog/jD0qwWOBsRCJlpd3vnTBC93BMjwtpzyMIvIzsrFDU
	 ZUmGbvQ//xx2aDxhOc1rYQTR0YNqVT8cH1qoiDw1cKrMRDOv93lbGfN2wf9corvgKGJzh
	 avifgTw3ryaV1yzzIjJh1giSfsi4vWD/TfP4AmAQV6Cowg0/CHJPueYDhD/3ZulneEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiTwt4te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D230B606A337;
	Tue, 22 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiTwt4te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F601F000DB;
	Tue, 22 Dec 2026 17:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961249;
	bh=t9LlH3UtOIpKShQxiJUn7qNY/q3tYX1PRDPWJbcLqyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kiTwt4teHBdb/MrGQrMg9kETI0XSh+GqIj6lzujjhAHThe7EjD+hUf0ytQkdB5DuF
	 Y4K/ckR1EbjhVzNlfSjnUw0O05ahIw7MeLMCG8ryVFqtmP/ncm0A57marDBkBhK0Q6
	 w8jQL8LrkD0RyjqNgZyTjvTqG5GEb1ERBFARctUOZGbAGnhhhPCLWUhg+2Fz51u7wg
	 oWEwv74Wi4UqR3+k0TrQhKwpDVMK5351oPk6+sHuZUxeVOEMSd0v/y3PbbzzD8wYhp
	 Kk/klKpWrUHbONWRBic8hp2ROQJgtJ2zSV+Y1A5cbug6bspEWGbuQUPLvNntyNIBMb
	 bejrr1u9S/tOQ==
Message-ID: <sashiko-outbox-284747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:40:49 +0000

Sashiko has finished reviewing this 23-patch series:

- Patches 1-6, 8, 11, 13, 16, 20, and 23: no issues found.
- Patch 7 ("ntfs: release the delalloc reservations of an evicte..."): 2
  potential issues (2 Medium)
- Patch 9 ("ntfs: punch out the delalloc reservation of a failed..."): 2
  potential issues (2 Medium)
- Patch 10 ("ntfs: zero new delalloc clusters even when writeback..."):
  1 potential issue (1 Medium)
- Patch 12 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 14 ("ntfs: zero a write fault's new cluster before the ru..."):
  1 potential issue (1 Medium)
- Patch 15 ("ntfs: allocate delalloc clusters at writeback only f..."):
  5 potential issues (4 Medium, 1 Low)
- Patch 17 ("ntfs: write through the page cache when direct I/O h..."):
  8 potential issues (2 High, 5 Medium, 1 Low)
- Patch 18 ("ntfs: zero a partly initialized cluster before raisi..."):
  5 potential issues (2 High, 3 Medium)
- Patch 19 ("ntfs: check and reserve free clusters in one step"): 1
  potential issue (1 Medium)
- Patch 21 ("ntfs: zero delalloc clusters that a failure left par..."):
  6 potential issues (1 Critical, 1 High, 4 Medium)
- Patch 22 ("ntfs: zero the clusters fallocate() adds before the..."): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 7, 9, 10,
12, 14, 15, 17-19, 21, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me
