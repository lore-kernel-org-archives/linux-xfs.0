Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115164;
	b=EAncK6o00DNUhXlvfYvpD1BB4mg4LPVG6dAK0fYxtKGsqYGaYnCTZi5mlkvWPTH/+1A6
	 lsNZX69zLaQU+jySmACkPxR5LJZ58YB01PW6WnTLdeBhVaA6Q4jbU9CL5DrfUMngwKvGx
	 e33e0NZeGE3W3O4gAXl+oPIjIp56hn7/Tf23/NMDv/o2upqygGNd3jHalGx1VmeF1PsEH
	 IxP9f0v7VQVr5pFu8nh7pwnuokOvkSKZqU74Ju+r7kC7WNuNoMY/M/pJ9bRybxe7xw/Xs
	 4gnpyhz2uBPYJtxH2mk6L+NBwj1/Er9womMxBa65UPVID9C26PK91o0NHbpO8/OApJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9B9bapC8j864ChgeR+X4jr9KXOEda3EaKse3Bx2Km0k=;
	b=qaaWASRguExGolsyF2KwhRU6m0AdRTEkbEA4J8uR2ZgIOUCzDK9A+psOwmpkyUiVAnEJ
	 jH7WClp1bQFdJqy6UV3+0hXsevtJ5oUOWYeRyuLLa9+SazGKnPHXghTnAEspnzSNAeTqG
	 Vprri6hNooEMcbCH224IkpgV4+pUdj7fv2IbqHyqq0OgZx3qS3NhxC54w/LJ4wy7UrRVc
	 QztHwtAGbqzY/rAzbi0szY1+jL3PvbW6Wk4JjdZeLOPdz2bqd8rpMdpsssQm4DvG6helB
	 l4mGbrBgDwrxUGLdfu+j5siN4YKwwPbuBkodw3QKn5YlU75ehPC229kof9vX7inwLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0r55JtW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA11606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 12:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0r55JtW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B321F000D9;
	Thu, 24 Dec 2026 12:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115164;
	bh=9B9bapC8j864ChgeR+X4jr9KXOEda3EaKse3Bx2Km0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I0r55JtWwKPeChCH9Gqs5PwZBQRLvodf4tr1ftbMSg6C+DUhSC6NTPGu2Gar8ER9k
	 tphDFYI0FCar3EMhrzdMHSKfexDPsSvoZgO/04ktzY/hF6JNxTYU5zRzgKX3HIBXua
	 boOUt8AIqQ3X5Yhzu2eG5Zojv7DJgmjmaXJuAM/jvuUZjSfUJLFbDXBjuBcCF3HvrD
	 xeNYgXB4Tw1crwM1Qdj5ZPbfLdPLv0Hn79EfKm8nB311mLh70ugJAnmZW3VdtJiZH6
	 Ir16CnlZ2w4/76OOwjMpwRv0QvRezmRbMR5oVWr6089XcGVaixapHKL+MeqCyIO79S
	 Jpztx8RzpgNpQ==
Message-ID: <sashiko-outbox-287307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH fstests] xfs: test recovery of an exchange of files with
 different sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-exchmaps-recovery-test-v1-1-e1dd86b3a04d@samsung.com>
References: <20261224-xfs-exchmaps-recovery-test-v1-1-e1dd86b3a04d@samsung.com>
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
Date: Thu, 24 Dec 2026 12:26:03 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> Log recovery of an exchange of two files of different sizes set a wrong
> size on the file that shrank, lost data of the file that grew, or failed
> the mount. Stop such an exchange with an error tag after its first
> mapping, with either file growing, and check both files after recovery.
>=20
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-exchma=
ps-recovery-test-v1-1-e1dd86b3a04d@samsung.com?part=3D1
