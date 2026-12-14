Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259560;
	b=JVcZnTK3ZA/qhsEnXEoboNn6aAtQi8sJAcf8ic9IM+SlKms49sADoGNfjZLRcIzoco6w
	 oiVTu72uuFZQ2vbQb5UR5rUPaK7shXhUV5NKwykF3YB6ebSQcYTuDbPsLW/By8ANcbBh4
	 4a0E2mr1q+CkKYXVY6XWx43nt1QsCH5jxTWIQiE1zqQM2nqZuicE0tiPqNAuAIQvAK/Mc
	 x1czEpL5YvyCm3tXU0bN067lrETXde3oyS4wdsIuIlQIqoqVQDEC8kmLrZJqIWAsltnhb
	 LNYpwVX9BswztzzZw2TIBnfiXijWEHcxwmW24POlrLE7IZb9u3yaKvu9N2/oQPesrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259560;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=p3E+/G73MLk4h2/zDGVBcTlM+HRRK6mwOnstIuUesZY=;
	b=PUqPxSsGB/rExBibsalzjrFI7aSU9UiujfARMRi/tM+db8cDzLwFDn1k+5mUHhS1eSNh
	 zuWh7S5KJ77jxnrXnIlQoFB0HR3LRKgAsH/yWH5em/dMqs4IzXEDDlBo0yLULBzR4+CXa
	 I3jr+0t/SMPm+2IF6Ev0VLqouP2nuv8PWsHqKkDvN8ihbyAmpkEi5J+JPtd2T5h4Bxznn
	 sRayOwtpUuCipSIAIpjV7Qe5NQa9O7BDtopO8AAlAz+BabIoP1PVHrrbo5DHQjUvFHl1d
	 I8vI9a2v3tnGjY0vgX24Mj0EgreZigiCiuOr6rg5f4foH798JAYUUZAApU9hgGWuzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8IuHDnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE83606A6A7;
	Mon, 14 Dec 2026 14:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8IuHDnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0E71F01563;
	Mon, 14 Dec 2026 14:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259559;
	bh=p3E+/G73MLk4h2/zDGVBcTlM+HRRK6mwOnstIuUesZY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=g8IuHDnE+ARGpGba598yv2oz871tpVoSn1QF3JnA7/b/moWjiCzcKr36ObU0DSJyL
	 wIzfZ1sxFS9vIm+5CmRwxcxuWlQQdtFgvDZA2YqXqYGjihJKtoBlk2J5RDb6McCck2
	 BBbmlNKe7UFD/sHRzRpRHs+nqhL5SGEF8WhGWiGNQsaSQ2whmit0+FP4cj9B5gtjo9
	 LwNsIf7R/m8JV49Isy1AugF0wrvQVrWw88ylZ7psBdbEVpM7IWpA2XX54ImF/WWhSH
	 vvyweRmYq5KtaefBvW/XOqUReF2a0MrLsaWTM2UhpxmmkieE37AIkH7njB2UR1kqg9
	 Q5T05TOqmvsBw==
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
Cc: Pankaj Raghav <p.raghav@samsung.com>, 
 Pankaj Raghav <pankaj.raghav@linux.dev>, John Garry <john.garry@linux.dev>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic
 writes
Message-Id: <179725955643.531644.17016635138724681432.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:56 +0100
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

On Thu, 12 Nov 2026 09:41:56 +0900, Daejun Park wrote:
> xfs_bmap_hw_atomic_write_possible() checks the alignment of the encoded
> br_startblock, not of the disk address. This was harmless while atomic
> writes were capped at the greatest power-of-two factor of the group
> size.
> 
> Commit ec8f62cc109a ("xfs: don't limit software atomic writes by the
> group alignment") lifted that cap. The block layer can now fail a
> misaligned write with -EINVAL, and XFS does not fall back to COW.
> Unaligned AGs, such as those made by mkfs.xfs before 6.16, and rtgroups
> made by any version can hit this.
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: check the disk address for hardware atomic writes
      commit: 22d6f14a698a1c2d5cc96be523c466e928016272

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

