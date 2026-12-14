Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259553;
	b=xDvEA2E4XfonYT9Q7+CJlXjYogfd135JuljikBJiTL8uZOt2PW9o66MGqlWtJ0whq6JG
	 ihxSSsoNm3DJv2UEK3hXnRLr0/PYPhu+d8W1rgLgO7fXZBRM4nXWbsI/FWHUMvQW15f6l
	 fQqwVEdV6hUIjEQUrEdjeCGKkZMBlpEdNWOfKtfx8WIWvgtVYZwaqkfluO8Ty1RMvjO3M
	 grIwZ+Rx1N84ffSTS0SZkagJkbamWSX1VcxGWNmkDyKN+3NKdzEPVVuMBE3l9Jso/saij
	 Pscik9IoBIYl6y7EzGekqg5eA9xkYBgxrB9wWK6snxM8CU2w2kU9j1w1I92LCJhG0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259553;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YLVCVErOc4nsqHTJ8tshc1TvnTX+idCXDTSDXQhrMh4=;
	b=eEHwPUSnc8fKHHtR3iBQLrELg0G/VOOVTeTHs4j6EmU6U1+Hop/0sulCpnr00i5WcS9/
	 WBh+7Cvz0fj0crgc1bTOUVlMldmkGLR2NpjLXtx0cfLQlu2EpXQoRR3WbluW//JU8GvT7
	 LKfhLNKs6IzCfa4F7HEX4tV+Kjys/4LDxaZZumd+F+dENkmzFYCal+FvQzEqPTspgfOMa
	 4AhfbKWPLKZKdQdLHDLi4KFxGBaztb2g1z++HZx5naWB439hZTLrf+VCZQjv+gGKfQEav
	 pVhr7WabZW0KmxC1wXlOFMAJKOnkcOtl8Y6nrrLFHAY2M4FmvhUf34oNZkvyvkLocuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqZNOiRx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229E9606A68D;
	Mon, 14 Dec 2026 14:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqZNOiRx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29261F00936;
	Mon, 14 Dec 2026 14:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259552;
	bh=YLVCVErOc4nsqHTJ8tshc1TvnTX+idCXDTSDXQhrMh4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oqZNOiRxvZQbPXxmdstme6i5TiyoJsDdnzQDkTvxWGBCd6DQQbqa2nEGKruG8Huul
	 c5yXH0j6xmjptj2vb0fjSgd+W7YzYRR4671qXcVXnv6et0Q/OECH21U69HgPRjoyLA
	 SofvUrytt400Z3dlGrmy9wSDrJMqqfZdWzWTg7DCO85O9hADXfc+CM2L4oAwpd4U1O
	 EfEPwhv/so3YTANlCK9QQi8TnB9bh9tMR9GUv5WUugJ+iG85Okps1YNcVmWP5Lsde1
	 DfwxBWz9Nqt5ZPCrMbARyUlacXpTtM1QOYObaLP76P3KEWGfdMq9oNQXmyMwDZ6J6o
	 8Hgs7zO5kiAyA==
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org, Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-kernel@vger.kernel.org, hch@infradead.org, djwong@kernel.org, 
 hemanth.selam@gmail.com, shinsj4653@gmail.com, 
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, 
 stable@vger.kernel.org
In-Reply-To: <179674634279.5596.6057552254007214678@gmail.com>
References: <179674634279.5596.6057552254007214678@gmail.com>
Subject: Re: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
Message-Id: <179725954948.531644.8866843504704195963.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:49 +0100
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
X-Mailer: b4 0.14.3

On Wed, 09 Dec 2026 00:12:22 +0800, Zheng Shuhao wrote:
> syzbot reported a slab-use-after-free read in
> xfs_defer_item_unpause() while online repair was rebuilding a bmap
> btree:
> 
>   BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
>   Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: fix slab-use-after-free in xrep_newbt_free()
      commit: ec03b3c568859f6418ccdfc19aea5cd3b9e779e7

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

