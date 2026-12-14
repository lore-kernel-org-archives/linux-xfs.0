Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259549;
	b=VVbSkjq+5dTlFL8HbPYk1+Q6rJMpoRCyWX5fzz2B8j3ci3PgvlH18tBcLxGYywn6/Xzm
	 liuMkdyiiqzm6ibkQcLZNQdEDqTpJ1TEpGLXdguYeTqgZvz6VlRKwieEqeOy6/zt8Lz/0
	 ACa94tKqgeyYrMOC3iIh4GMjcWJ7MTdhl/IuWRjomrXLugx76eSGc1CMjOMpnEXhDqcOd
	 d4uHRqYsAZpKZXC234KHvJGeBRuF/xR8Im0cI79Vgae6wRI1lqgLrkMVw8/dvqTbPSHW/
	 shLZqZfVcznWLkWAVlyJuCdjVhuulKxqXPSo31LAuIliV2Z88HlEsGoSVNILsoVMTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259549;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=61kxkuFfqHwJ+co25OqYNqUvL0nojuZPxGubOlUINE0=;
	b=K3pptXUIfFesG7FWir3z1QOkCl+eHHenEG1WeR4p3Emsp9XB1Rn+GEQ+mBdmbyTxtujz
	 c8QJvoxsTRC05jpkExTUgvpyyaKe2f3WjgphyuUHyAsK4lQ+DrbjOBFnSyKlfBX1w/TBc
	 yhpYCUZMrlnlvSDnI6fF5q3FPPa43NZM7epoXQweA0JOb12aJXd+maGUQW4wOLJhtb5Ao
	 OVzelAuzh/enm9ZYSQtXBFlSRoU3z9yYfAqMtJHK80/Odhdzh7EGfjpM4iyDP0YKA3hq6
	 MKoV5199TBEaJZ8yR81Fq4GlCcSzSeM5iXuBuCJIXP4alzJzmxqrDxpbOkezOQwqlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYUDBh1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A415860A5BDA;
	Mon, 14 Dec 2026 14:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYUDBh1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439A91F00936;
	Mon, 14 Dec 2026 14:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259549;
	bh=61kxkuFfqHwJ+co25OqYNqUvL0nojuZPxGubOlUINE0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XYUDBh1YhhCANlxf9W97y3iKbJCOyWmeI7cuEYlSWBl7kLSWzE0VUUoBj8xNZpc53
	 66w5Tc6e4tVvqzBaMkZhROVeo3L7X3MRvewLLnvC4js7NUwDFoz0SXrM/ZOGRM8P8D
	 EYXJZVRgeYrOIkjMYK5TGtnPxkwGXayjQ5VnqvObu+ruvxUvJ3uIMDAJl9bn952c/P
	 2/eShxIO2Ftp4/esfXtxL+SG3BdOmAOrj9jcTM1k8sCdYNYGURZBj8c/94ObeuWBGu
	 M9Ak1tgk04b8CvVWzt0ZbKTpb7KnNth2BvTtqjB9/XRLdza4N3BRYc5NHvGvJy7iLg
	 TfErAXw5QaSbw==
From: Carlos Maiolino <cem@kernel.org>
To: Josef Bacik <josef@bacik.io>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Dave Chinner <dgc@kernel.org>, Jan Kara <jack@suse.cz>, 
 Amir Goldstein <amir73il@gmail.com>, Daejun Park <daejun7.park@samsung.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
Subject: Re: [PATCH 0/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Message-Id: <179725954592.531644.17086686837565465160.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:45 +0100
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

On Fri, 11 Dec 2026 11:19:50 -0500, Josef Bacik wrote:
> On xfs, posix_fadvise(POSIX_FADV_WILLNEED) and readahead(2) take the
> IOLOCK, so a large buffered write to the same file can hold them up for
> seconds.  The lock is there to keep readahead from racing with hole punch,
> but readahead has the invalidate_lock for that nowadays, so patch 2
> removes it.
> 
> Patch 1 fixes an old bug in xfs_fs_commit_blocks(), which readahead could
> hit as well without the IOLOCK.
> 
> [...]

Applied to for-next, thanks!

[1/2] xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
      commit: e735d7fcc69b09c1c90133d5688253ab672656e9
[2/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
      commit: 4544bb18ff1c78fa444adba4aa2653f7dd5d14d4

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

