Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947518;
	b=oy7BmziFv7aXQjP1lGqDaPxSExBkH7+az19S2A9IQdoa9Pa/P9QuoMp7Sx/6at7eOd9d
	 CdcS1+HWlwu2SvswrYokcvfvbJZDJp73FZoaBwgX6iCxxQy7ABRg0Xop2DzSIr68b1rb9
	 zNq6A6lRnUjNFd+eDGukBTM950GW6VtdXzXLj08sOKiFrU3fVuGi+K0RZjeG2fiUXlvW3
	 s8gu6bvRAPB23n75Q2o9tdwu7jlvlrqUcbIR56YGlnVEys7lJCqACeS+EY9gqCi6G2epx
	 4FC7MfFuCRq0MbsFZQVZxtCxXx7SC4oO9Ia7artXjW7FLOQ+fyV2KlqluQqBZuH2K5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947518;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZS/v/1/uxccZEuFCJz/+3jUaOx+suaQyJosl5WV6+lI=;
	b=y45aRMYjHYVXMyifZ6r8oKw7TuEXT9xFAZhdi5h8VwLYFQXpKDOueiJBnsY24OnPP0TD
	 m2Tki6esfoUHS6D/i3ih8PAiCi2OoyEgrI3gU3vst0/yI7/sFrG0KDGrVjSmNUHbwjlqB
	 Qe2pFfZFY7PCoC0FNGOl6s2wJPo4yv9J9ncWLD/Jx7Vf33nPNsYcjqebkzhKQAyYZBPw0
	 WLFGHFE3zgJ/OrarVPzI5XyVREkeML4hAdk4zVSwNuqSFgwvi9vrV+i5RFqRV8pC10761
	 Bulz1Dkv269shCY2FkrkPylH3j9qeKv1knxxko0XjlOv3BwOseFuu23NXNAhYM1z81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFCQ9eLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6FA606A31A;
	Fri, 11 Dec 2026 00:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFCQ9eLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216001F0092B;
	Fri, 11 Dec 2026 00:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947518;
	bh=ZS/v/1/uxccZEuFCJz/+3jUaOx+suaQyJosl5WV6+lI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YFCQ9eLbJzBHNDbdUVI7J8JQfLInKf2fppyznduAX0WQQ3sU8HuFA1CzBgDo58Pqh
	 mcIYswCVVcd0tjlRI+6ftVu4bWKDFwbxBtTqnLNG188IuIV94aXM9+0iLlADRCSU+I
	 Ng3/C+TqSzY3dxjBHdbvtH83CH0vKmn0F8Poz5ipfFFcbiP3yZUmYPj7lgxmmggF3P
	 EJ0HLlpM4CIbsXjum0ohTDHvpXnYg6DEgNixRxWAa/sl2h0V3fSWYyeQcasLzW+IU4
	 vsk7ugYLdJzFA15CaAk9ZOTYHeY5SVpDnRQkauCPjezX2suuo1Cl+cwmEa9GyjCs6p
	 9h1M5Cp3xkapw==
From: Christian Brauner <brauner@kernel.org>
To: cem@kernel.org, dgc@kernel.org, jack@suse.com, djwong@kernel.org, 
 hch@lst.de, linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Zizhi Wo <wozizhi@huaweicloud.com>
Cc: linux-kernel@vger.kernel.org, yangerkun@huawei.com, 
 chengzhihao1@huawei.com, houtao1@huawei.com, yi.zhang@huawei.com, 
 wozizhi@huawei.com
In-Reply-To: <20261205011151.3117141-2-wozizhi@huaweicloud.com>
References: <20261205011151.3117141-2-wozizhi@huaweicloud.com>
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-Id: <20261211-hautnah-anbot-kaffee-83c1a871472c@brauner>
Date: Fri, 11 Dec 2026 01:05:13 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Sat, 05 Dec 2026 09:11:51 +0800, Zizhi Wo wrote:
> __iomap_dio_rw() only rejects reads that start at or past EOF. A read
> that crosses EOF keeps its full length, so the bytes past i_size are
> still processed, and a hole among them is zero-filled into the caller's
> buffer with iov_iter_zero(). Those bytes are reverted after the loop and
> never returned.
> 
> The extra work also costs performance for every iterator. For a
> user-backed iterator it can also fail: if the pages past i_size are not
> writable, the read returns -EFAULT instead of the bytes it did read.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] iomap: cap DIO reads at the last block of the file
      (no commit info)

