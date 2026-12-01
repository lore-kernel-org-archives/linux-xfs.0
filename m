Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131526;
	b=OimbXPhVrIb7Frd0zPmX2cu/2uJ3ODOJPmrbjxY8Wv1/hW2usvkV3F9OSieugW8wdc4H
	 oq/fPfSulUk8AxXyLgxBrg7aHf0K4Yx9c/stXDwqUZ1T3M2yeY7qskn/dGFcNyEPOqyBw
	 w3btCn8J0/A7ZXEeQSqsCFsrob4pu/X79B2/ooTZaKxVlp9qcNe5eKwqYlcGOv3lyKlMj
	 a+ENxs5zVDC77GLxRsxFrLAa23yJseK+HA29qOv09MnJDruGcOYcSbDkBmEW1AaZXLYGv
	 lYnTZ21Ux5zW+/LJw3Qym93cTg63nARPeE6lzUsKfK9nm6H15fJMDy8STdofZ8lZTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131526;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=+bK4L7E/Ottirqz0h/1PWinpgx3D6vRR+arTzfJp1Gc=;
	b=ZfQ4mD792VqH167bAxkQBehWz0JlAe7N29YtuGzC7+EbVMoQoWLBF//rA64O0cgEFuDz
	 drgkZ6uPXuDGD4mzxAm7Fy4kaoxSTE1wbuHOyd36DZqqhnbbQlUm5Ej6vgy/rxp+FQFJL
	 H7+EBBuqxmjaU4sPzagONbxAsUbPM3s2hAcXdI1eoyJsk4aqJZfHnInLfhTijLkpwJaqg
	 9Mtl3WHJ9FWItdE9L4c3J1bFA3sv5KSjxbg6akAcK5ChqDBR852aPASbgQE7Zbtzag794
	 PzFkH/oAIGC38o984QJZSQhsC2RyhaEzCWKsNZ00PiQT5JMjEbArABF28rRoZRAyHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEJqUnV8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1221606A31A;
	Tue,  1 Dec 2026 13:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEJqUnV8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125711F00897;
	Tue,  1 Dec 2026 13:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131525;
	bh=+bK4L7E/Ottirqz0h/1PWinpgx3D6vRR+arTzfJp1Gc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JEJqUnV8VpR6bWWL6OjSNu8kJ4JUpD6PeD2m/s7hJJu+Ey0LWE38WQnFNm8lwvctN
	 ITnvGLyF76osP/e6IuN6ZFD/3VD3MYmQU2TnQ1D0fXySlXtKdL1tCHbxggmaBWVIAd
	 1kTMOjaAlwjUeWv/PfAr7s9OvsUz48lITdDfOmlAAVYogG9cINXGN2l/BkU09yVObr
	 pYo5e+kWHwoTEw8lXt5R5dl7AVQh+ADVKe0URRp1JCu8UQ+ruW5XZBaPdomM9ROCix
	 7eoy52q5q5/V3mJFd3pcMvbArJxphpUbC/a0xJv1C/RCZC+nakJopwCMS8EcaJlcJu
	 Ad+hv5FW5t71g==
From: Christian Brauner <brauner@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Ming Lei <ming.lei@redhat.com>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org
In-Reply-To: <20261201034922.203226-1-changfengnan@bytedance.com>
References: <20261201034922.203226-1-changfengnan@bytedance.com>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
Message-Id: <20261201-irrtum-gemobbt-entgleisen-1f3cb0ad4ff4@brauner>
Date: Tue, 01 Dec 2026 14:25:22 +0100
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
X-Mailer: b4 0.17-dev-04696

On Tue, 01 Dec 2026 03:49:22 +0000, Fengnan Chang wrote:
> With IOMAP_DIO_FORCE_WAIT, __iomap_dio_rw() waits for the bios of an
> asynchronous kiocb in the submission path. That wait does not poll, and
> the caller, such as io_uring, cannot poll before __iomap_dio_rw()
> returns.
> 
> Such writes usually do not poll, because a mapping that needs
> completion work clears IOCB_HIPRI. But IOCB_HIPRI is only cleared once
> that mapping is reached, and a bio for an earlier mapping may already
> have been submitted as polled.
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

[1/1] iomap: disable I/O polling when direct I/O must wait
      https://git.kernel.org/vfs/vfs/c/a302736c8c0a

