Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259541;
	b=B599liVesoHhJZMlfaWmJ+0MiFh+omjgsgIRXnZ1C2AXG0gQsnbBIJdPMMXb0Cb/39lA
	 ATOIfjKs6Kx4bh53ofe9VltX8keQVIBzXihaBBOWW2JcCrSfykvxGV+MrF7akFw6XHPhk
	 Kp6JXPGQhq49nAh997eVwk/JL2AtZgPYfhpkATKIUckBE+IsNBZmbZKbl/KYXIynhSNYy
	 SOH3ymuCwe5cevIXpGUesk8aMNix6CNiu9GU+93QOX/FXHzJOo7owULS4Ywe24gsRVNCf
	 JHaWpt47wuUDKvVaGYNJ/u0Bkt6UooZ4DskuJOX0WSKe9YIIhsR1GUcwIX+Y1wLCmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259541;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6uQOCxjr25OYNJXP1ZU3ssdmIwBU0TuBsBKqiSxGei8=;
	b=sJcXjLK8Kr/08BHH9r+yptZJpgBR76B3Ux2W1l66r758FwN/YNL8N3+qb6418xr8KP80
	 ofjDxwoGYW+3hduckieU68Il5ZF9HT98RwJRx6p7/5oWkZqQWD81oSqaAbNAn+a8Hz84G
	 3Hy32SryY5mk4ydbSnPs+Br0tMnu0lvKxtsm08KVvDuE7pMBx8ZoBLRmx+g69gbjRlYjI
	 MyTVqu1OG6PBZLpau7/FAFp1qNN8pD0UDhX48fHeRsVcGtW7Gi7sOvr6fE8UiUcnws2gA
	 350WJS+p+Fk976D36P9EaluIZKroiPnaO2B5MsKjHMseoMgK3+Jw8FFLiP3yukyVyew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjDcrByV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DFA60A382B;
	Mon, 14 Dec 2026 14:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjDcrByV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05141F0157A;
	Mon, 14 Dec 2026 14:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259541;
	bh=6uQOCxjr25OYNJXP1ZU3ssdmIwBU0TuBsBKqiSxGei8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EjDcrByVDEyIGIhUjPTLNTOS2ExKWzX3DWEz6Vq+bEF9e1VICabWfYbRBcKFLqHmS
	 Xfp1xPfmhv3lQKVtZewyQ/DKaACynoKMzfflFhVgm3uZVu3qQj3H4AVN54syY/KCNm
	 YBqooptJ077NPG32+N1mvzZZL0/s5BbTOoTm0S3PBSCvMu56OSX+R3PkvApGj5clti
	 4AMUcPAE8xOTIJDZVTxT4rB6+arIqD4CG448VgVOTsetH+AGhH4qHGlA62mOT1H1Rd
	 eLTLJYHXibITH98oMr+z2oPNndXrv9ZYOP6DGH2J5MqS5A/XY26Kr6Yk5dPbxeLMu5
	 u4zbrwUwKPqXA==
From: Carlos Maiolino <cem@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, 
 John Garry <john.garry@linux.dev>, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261205012232.34935-1-evanfengff@gmail.com>
References: <20261205012232.34935-1-evanfengff@gmail.com>
Subject: Re: [PATCH v3] xfs: don't reset max_atomic_write on a remount
 without the option
Message-Id: <179725953927.531644.522962431001826549.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:39 +0100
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

On Fri, 04 Dec 2026 17:22:32 -0800, Yifan Feng wrote:
> xfs_fs_reconfigure() applies the max_atomic_write value of the remount
> options whenever it differs from the mounted one, and without the
> option that value is 0, the default.  So a remount that does not name
> max_atomic_write resets the limit:
> 
>   # mount -o max_atomic_write=64k /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,relatime,inode64,logbufs=8,logbsize=32k,noquota,max_atomic_write=64k
>   # mount -o remount,noatime /dev/vda /mnt
>   # findmnt -no OPTIONS /mnt
>   rw,noatime,inode64,logbufs=8,logbsize=32k,noquota
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: don't reset max_atomic_write on a remount without the option
      commit: e277f6d2de7500a650ca6fcaf86d9b9305200cfc

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

