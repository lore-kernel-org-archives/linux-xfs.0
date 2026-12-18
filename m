Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590531;
	b=zpRVa6zFXUUXwQyhVys+ytXTMtj8/GnMz8SBcXEn5IZHd+NQlyGx3rwF2AAdS+pGu17h
	 1Vx4x61vRewb2OOXqFKAYwEJ68BiqVBrvgmtwGd0m/7LEBGV14GqbgjIfl5rwJJIZkYcK
	 bME5xvg1/T4B10vFPb8u5XALePUSpnBCmMHDzJ2rsUqN2JM/VwuR8JswuCJyc0DCrnVMl
	 KoZQgDHNgW1oR2llQLCFJ3ycEkLAps+7mboQuVRrF0IYSD8GW3GYibbL49YvX/UvwX+B4
	 Gy9dyUAGpCl/0WZTQz1mvnUjhZ/TJ/WNf0LnEzgB4IZF9qBHiqWclXHaVXNW9ddXfRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HBzHRaXF8Q5tPLyMqOqbyUZ4zeFNQQD9O8sBQ4vfD/A=;
	b=IeFuBUySST+LmDaGXHUPFesmMFhmDv1dafXu/nLh/PAsq8LOiOUFkqF29ZpyL79CY8pU
	 hHyCwKys6XkzZTTJ29y3hBYZNX1UpFBS+RKz0CQ2z3PDdXcjFeAwcxeYdVk4DCkH2U9Lt
	 RnC5dSbXSzf5QNL7+oKzratqENSaHHkJ/NXGNO+E4nyCwGV8Oot51/s1Mw5QdC1+HiZEG
	 eSr+oha9ylOJ2k4AUfY8iHmqXYdI6VR1D1Sc6a696IvnGrx5Ajm5zTpj/bmnJsA0PwhUG
	 C4ktO9gR3+gWYQFyY20vpnQFyghJ/wDd7kkGYKrrhsG9eczAlPzG4UYCzDrmUmwkv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2UUVl7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20B0606A32D;
	Fri, 18 Dec 2026 10:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2UUVl7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE261F000DA;
	Fri, 18 Dec 2026 10:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590531;
	bh=HBzHRaXF8Q5tPLyMqOqbyUZ4zeFNQQD9O8sBQ4vfD/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l2UUVl7GTImg7edzttYp4mje0geuNppscRC3BXxr/ygOsQUme6jJYOoh7LJalslqb
	 lkQ+Ttp1j6UCejz412RtTHsWQYEyT9Ta9sCV7/hsudPBfMTAW2KvNxTZK3LiQfCcqJ
	 SA1ITgOYSlQ+YzqKxkKj+OI4bl3m55giUSnXgtQpV6Da7UGYh02Gwql07Jo/TjopMN
	 yUIlF8impCtLOu1Ei4B5pNDW1KJG0eP7aMELhxXdbUpD6NKI9zJigHoRNavKtK/nyv
	 k/m4twVXhIOx6GHQD+VujtJUXBoOZaJWtB4h+Y9G2LAG/WqyCFeI7yguwwNJycah7w
	 sNtPkCm+9shUg==
Message-ID: <sashiko-outbox-277355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] ext4: clear dirty folios during writeback on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 10:42:09 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: clear dirty folios in ext4_writepages() on shu..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 3 ("ext4: clear dirty folios in ext4_iomap_writepages()..."): 4
  potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102353.2641=
547-1-sunjunchao@bytedance.com
