Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379237;
	b=FM7lmKis6SsKtmb3xMSkHT9zw8TIu8FN/K6azqz66p1D7anWXWU98UPzFgi46NhTVXFK
	 +Jiab4dU1w4ZhvR7JaMUDvHXaiUJ0sEiEkIe0uBqQPsqzChXGdeEJu6WFH6ki0bvfxXp9
	 49lKYoyCzde5UJ8iVg9cdDtfJbPz/b2ZAZar1VDvr/D8GsheOrc/UaBwRRm3gBUGgqnRC
	 w5c1LIq8QzgmoTpQQRDFx6emEzDeyN+WWdGxFY3erxP/qwcFXHAoQRUfLJ7/XihhM8L62
	 u//oq9nmMnwJAWCmJTO7Wk+RoE+rozoDxf5AYpUZs0WB/s78oPc2sSzBhNpYO64/+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379237;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=itk9iDdJmw0NGovSaZqFBtA4kmQCzJwqmDgtcelUCts=;
	b=WNMzuKdolD5njOMWdlid1KwX3ryer3GRZdQf06cBIYXDlgCWJ4eTYk/wTcCjgJ93KFzE
	 g2e5bPBPhPpBarfD3jitkdWiSzfbTsuntavMOJq/NAHTOSJYDdsexqLSqZkIapUcg7azF
	 rYZQIg1EqI16pHQQx9q/KukzqSkCfTUSPiA26KqheBMBv3ysxyxzJs6AhMRCmmHxFKztn
	 0JZxe+02HMEowRXCa513zdn/EsB/T7q0YSR7IChpFonX2kXF1ZZO3ssK9gAXfIXOo1yS/
	 IrMcecGW4x+JoEeT+rT5gxkrW/zsKjTSDxGzyBBcqutrPQJGGgMb/+oOuQfzozTGQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0hEMWV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC7C606A322;
	Fri,  4 Dec 2026 10:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0hEMWV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 244791F000C2;
	Fri,  4 Dec 2026 10:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379237;
	bh=itk9iDdJmw0NGovSaZqFBtA4kmQCzJwqmDgtcelUCts=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m0hEMWV10Tel4PEhSy4VbrumUUUnxLhtEqyiEQjIjgvjHBzHx8Ij+LDCwjU8A4Imr
	 2448LUHuv3yqhAlBiRit19oFWNuUBM3RE6DC7nxHw4LwDlEF2N3nelHQ2ug1NeG1eT
	 ErGGcNx/+fBtjNZwaM7iaJThZjT6IqxzyRwsD6z8m5mqPq4JLWmCzJxABgxqjUi8By
	 SPGZLlOES2LHWdtq8pix+UgnTSwM3jMpiKv/NkQ+/43LU6gC15dzQb6yMaxgHPDpGz
	 bdoTDvVNC8sjTaZdIJ8d3w/UsAsfvAEnUrpkYQQXojUy8V4Im5mSjRCyUlM1Rrgym8
	 NuW9hj2fOVktA==
From: Carlos Maiolino <cem@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Ian Kent <raven@themaw.net>, Christian Brauner <brauner@kernel.org>, 
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130001917.56901-1-evanfengff@gmail.com>
References: <20261130001917.56901-1-evanfengff@gmail.com>
Subject: Re: [PATCH] xfs: don't drop inode32 on a remount without inode32
 or inode64
Message-Id: <179637923581.161209.16225340339031685367.b4-ty@kernel.org>
Date: Fri, 04 Dec 2026 11:13:55 +0100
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

On Sun, 29 Nov 2026 16:19:17 -0800, Yifan Feng wrote:
> xfs_fs_reconfigure() compares the mounted state with the options of
> the remount, and those start out as inode64.  So a remount that names
> neither inode32 nor inode64 switches an inode32 mount to inode64, and
> new inodes get numbers above 32 bits:
> 
>   # mount -o inode32 /dev/vda /mnt
>   # mount -o remount,noatime /dev/vda /mnt
>   # grep /mnt /proc/mounts
>   /dev/vda /mnt xfs rw,noatime,inode64,logbufs=8,logbsize=32k,noquota 0 0
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: don't drop inode32 on a remount without inode32 or inode64
      commit: 20aad2c2cca73c7fcc87d586f6d76dbdfa955856

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

