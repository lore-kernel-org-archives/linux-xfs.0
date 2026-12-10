Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928052;
	b=SZWL6p07KzykuShkU3tgc2pe+m+ksfiAdGNUVSo/qARGFby0qxaSOrgDLgdBCTwTIOhP
	 zJPiYSUOJq7dDSTFdLgmSHh5CRR/1JAL+ZXis2Ym6ViThwEYPExT0OofO5GSF4I0lET7j
	 62hbvqTJVg77nFUfSx5Sl8mXD9jUW13COE8egTkoopIUh4toNsJ90rFpueRTTdjlnP6dF
	 HvPOtnhZU7aKfzsjt3YN7hv7PFKKn1i9lcSwjMvDRYWe7Xt2llI+mwzQE33xc3rN/keBP
	 bPFl/oB/HLnULoA/L1C/KiwjSmBvh6EKIl8mz5BIbcIHJ4yVBPd43AnBrzfl+CDGrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xBuKtGER2ItC7kMVg4IrdIcxb5tn42hhubngeJJMoRs=;
	b=IsuKQrLD7JbfAojoc4Po7H3/9elHTROQ0RqeLYS1+tKeSMxoHJa9t7ammFjtS5XECbds
	 hN0LAqnn8ZLezH99X8CwO5DTmJLW852U7EvPoMIw3FWNhmTFSnYwgEORsdiVNRL9UhUPI
	 CIzRSNeQlC11Lkox3709MHWaiwoehOEhzO/O4RDkXz2rrDIknOm2+RFMpCR9M9u9WdfGr
	 GCMbbTSoQcV+AMBfbnbDwASZYfFJfMb2xdfQSR7lLzLlPZxeRMx559haWIiatTU/XiZpv
	 UG2XJ54Ozpn4aHRJKUpMYtNxmyzfRe7VdW8nKJ/bEC3WYDMgIFJz70RsgGi0RmBIEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQJaebQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A703606A681;
	Thu, 10 Dec 2026 18:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQJaebQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026F41F0092B;
	Thu, 10 Dec 2026 18:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928051;
	bh=xBuKtGER2ItC7kMVg4IrdIcxb5tn42hhubngeJJMoRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQJaebQk8phqMouXvcZiY6dXyg9lNABEJBSlYhhclCe3jq2gw/Sn6uBpcZ6ua89ax
	 9MrXCImstujLvVv6JQMJabASqU65dHpkwyovxQhEVILG7v0S5qHQStBpwuWSUqTiW+
	 UcX7MXOrMJQM/YMO8l/XF5eELaboivg/3MgyXZrAEGAddISlX5L8yx5yT87CIsBf95
	 BjVnIQoWwvBZLgHwOmRikV20qFDU/LNJ8jBJZR4KMH9OvpR050mY+yQeMbT6dhq/H8
	 NMH3zMJbihc2EZBHqAvXq8X3jM4LIavG8mSoXMNz8ROENeCYaEY2iOYMQNcNwERJLj
	 IklctXshVqt8A==
From: Sasha Levin <sashal@kernel.org>
To: Jeroen Beerstra <jeroen@beerstra.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	amd-gfx@lists.freedesktop.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-xfs@vger.kernel.org
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9 7950X since 6.18.58
Date: Thu, 10 Dec 2026 13:40:35 -0500
Message-ID: <2026-12-10-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
References: <40B5B6E2-BB1C-421E-BC33-E5D9BC4922D5@beerstra.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Pretty sure 4b963fddf470 was the last one I booted and marked as bad, 7ea3850b9ce0 does has the problem (system locks up completely at the moment gdm should exit).

> [  523.972409] XFS: Assertion failed: new_size <= XFS_ISIZE(ip), file: fs/xfs/xfs_inode.c, line: 1051

Thanks, that settles it. The lockup is an XFS assertion hit in the
inodegc worker, not a graphics bug.
b854e1c4eff3 ("xfs: close crash window in attr dabtree inactivation")
went into 6.18.58 without its prerequisite
e942498385bf ("xfs: only assert new size for datafork during truncate extents").
That one reached 6.18 in 6.18.66, which is why 6.18.67 works for you.
Nothing left to queue.

#regzbot fix: d4e0f75acf26

-- 
Thanks,
Sasha
