Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125107;
	b=d2ZdtnpHxK5H9DXuqsESbOLhxVRywjYLLOMxR2wD7/0vhao4dLHkxBk/B2XybpgAFdah
	 wGcERf+l+kn35n2QQa87ZpbZ7zX4j13wk2E0RgWkVfClgbVFC6e3HHV2v8DPHuGWH1ksh
	 Vf4GKpo94seiDJhSxiNJ8VMwY++LfwcMzxEZRSxna+eqC9a7ftK1nvkMKD1oqAFoCnDwA
	 6fwTB+zuaSH3Keu3mmujsb69lKM1tpGoNOPFwzJV96o6SE2YD0po6iqTuKK/W8hc56quF
	 zAiBB5x3FnKmJIwCyxE5RaWVqtsMi5FkrqhuKFHvNqhzgKk09NLvvHunSZoAoM8yUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125107;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GefCGI+U+PhHdJCCPZKmRR2gh+/4/GDXsgI0dYUmcoM=;
	b=Tu0hsEoAkKxNzCoozPS8nlf7ZPOyzbazPKYQnAfBlbT6MgR9J+q5im72oGz0dFHjkzNe
	 V7KtNW4REudCTkG8xYqoUcRCW6f1ZIo1glxzfDsz9NPb9IjBprlj4GmRJFme2xDuUZ24B
	 V/N5tUd6ckHRsXb7rDc/kzM3KeuvA0Ts3GDu3vx0R0gVYIg4cGb6p8Mnzesi6BvXwR07z
	 XHTbL/KiL/376H/kpwXvQidI6eaIs6agYf5Ql0O0+OnBxSUODcZwlu/Y0E933w6g0JKbS
	 pgEYaptmXQiXqlNbGLI6why6OOtOr1Yws7wGmyDrgp1VuQiqo9RytruAupkwSlBSOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0acngxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EBA606A329;
	Tue,  1 Dec 2026 11:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0acngxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFDE1F00927;
	Tue,  1 Dec 2026 11:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125106;
	bh=GefCGI+U+PhHdJCCPZKmRR2gh+/4/GDXsgI0dYUmcoM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l0acngxktn980or+ljLYTLeD1z1t2mmxFcOJawm2W1c1LHmOoI81/ZH5O6jfpcVDE
	 nmyPYw29uPvhUWoQEzGov2DYbjIVdOrlWKUwQGf1Mzp90sEfx8imEgSs6zab1ggi2K
	 jLP/qNSBpbAIp4kVuinEAQR7KqbxUQ5NcdeYJLLS2lbRoHF9rsxuJBulCgQSnrVQg/
	 HSywhydoPHEntFzEphzRTLoZOpPSvEQRhR6PloN/1sNIoCnAbTSWygUuquvN9If5mH
	 N+4IiA3j3bo8QszWHdNJtwkokGTxmzaZyYKR24TlfnnWHGJmLB4eX0ULgFkY0HMSqO
	 qA3CW+Ot7hqJQ==
From: Carlos Maiolino <cem@kernel.org>
To: dgc@kernel.org, djwong@kernel.org, hch@lst.de, 
 linux-xfs@vger.kernel.org, Zizhi Wo <wozizhi@huaweicloud.com>
Cc: linux-kernel@vger.kernel.org, yangerkun@huawei.com, 
 chengzhihao1@huawei.com, wozizhi@huawei.com
In-Reply-To: <20261130140058.2600810-1-wozizhi@huaweicloud.com>
References: <20261130140058.2600810-1-wozizhi@huaweicloud.com>
Subject: Re: [PATCH v3 0/2] xfs: remove duplicated lines
Message-Id: <179612510395.60675.12586286561523199731.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 12:38:23 +0100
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

On Mon, 30 Nov 2026 22:00:56 +0800, Zizhi Wo wrote:
> From: Zizhi Wo <wozizhi@huawei.com>
> 
> This series removes two duplicated lines that were added by mistake:
> 
>   - fs/xfs/libxfs/xfs_ondisk.h checks the size of struct xfs_attrlist
>     twice.
>   - fs/xfs/libxfs/xfs_rtgroup.h declares xfs_rtginode_irele() twice.
> 
> [...]

Applied to for-next, thanks!

[1/2] xfs: remove duplicated xfs_attrlist size check
      commit: 57ae4e27cedea62a763f88ce19590af785da990c
[2/2] xfs: remove duplicated xfs_rtginode_irele declaration
      commit: 388fb0f82df87d8be2f39a1f8cbe478031a33af7

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

