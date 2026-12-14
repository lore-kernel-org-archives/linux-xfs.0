Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259544;
	b=AXnFhn8hOaSc+GTpXW+xwUgYJa7t2xOlW0qTVny2jWJSwcZtYO87mmfz/D2Klv++sQ+h
	 TaSGvv50KjCntnPVPiLhQyl0pVj3AsbziKRyKQvSPf4TO+Hsl37/dX83BJrRnraU+oUDC
	 ikJDBx/UwSC+qZlTWInejyADqO9AcxIgrNRcH6j162IJFFF8sekmTDq0kWaBsExjLqZiL
	 36hW3SLqJU7O5xaz1EUfxDZfWAaTAWSAd60MFjdvEJvAoTSkd3GizF1lkz3E7qblW69p3
	 BDDiqtZNgveBw4mcvMPmjsmohBaO6uYOWKGCIbtqPV3CSpvsVexAlfeP/7K/lidUwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259544;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MeFGYOiDRRNjcUBthoTOVEMcTpajmbA/4QpLnTSF5xQ=;
	b=lHzIJKtg9kQS60KMZgL3L9/iXgA8wpk2OoXPKokQIVTKaQ+fjNjv7NVRvbrs40IBBYWK
	 v4HXRqncbqZ1JlvTs+V3uIbUil1G9rb+0R9aSWbzJXPH/v9CTHI4xJUpwX24tfrcZKE0I
	 Yi24i/fWDR8I9WfhIA9wd30At/ttIxjoc6UMSdJRw2qWlrsNWj8gKLwVahUMFqKI6VykQ
	 OtzffZQ6sDRZMs/UHMFKY83LBgyPDSmiNu4xNRXuX4MyjBCdgniqF/reXDZw6GzLaAvbE
	 xxLluBVxZR2kS2o9TNbHigQ3aSwaNFdZwNgbJ5OYg7XCtsO6EzmssQTLtRKI8qi1fAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOjPy8yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A45607A676;
	Mon, 14 Dec 2026 14:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOjPy8yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFD21F01563;
	Mon, 14 Dec 2026 14:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259543;
	bh=MeFGYOiDRRNjcUBthoTOVEMcTpajmbA/4QpLnTSF5xQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eOjPy8yfDtrSRmqRYmyJmi89gXOv2Cj4xL94J4fte/D3PqHcsGAHjrt+zLe8cQvQA
	 fb8L1YxpQiBN9+7j2qu9e5LdDV0igtgBxAj18qz1k2YSbeCBkfMageJNiPlRGkB9CI
	 XpD2MFsJNKmsuc+57H6fRen9MMavOvCWlnxtCvG/wSLdhyrOA93g2KsCCBguzp9uVh
	 8dl51aVl4f5pzGRyw/nwW+VfhxnxvCpuRVoCkaaEiR9urxl1dAL+RQMe/q1AW4FpST
	 jjIiYPcXyPRxsH+7u4wr15EqvOSFHXtf+RNOANaoWjvQVRyUn5oJZWooJNWmwIRN5C
	 rY48Au8XfApSg==
From: Carlos Maiolino <cem@kernel.org>
To: "Darrick J. Wong" <djwong@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Dave Chinner <dchinner@redhat.com>, 
 Christoph Hellwig <hch@infradead.org>, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179672126876.633877.14352750820609325278@skku.edu>
References: <179672126876.633877.14352750820609325278@skku.edu>
Subject: Re: [PATCH v2] xfs: reject same-inode exchanges to EOF
Message-Id: <179725954152.531644.13509083336628255677.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:41 +0100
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

On Tue, 08 Dec 2026 18:37:59 +0900, Kyuwon Cho wrote:
> XFS allows nonoverlapping range exchanges within one inode.  With
> XFS_EXCHANGE_RANGE_TO_EOF, however, the exchange also computes two new
> file sizes from the two range offsets.  When both files refer to the same
> inode, recovery records two different intended sizes for that inode and
> the live path writes both sizes to the same VFS inode in succession.
> 
> The final size can leave exchanged mappings beyond EOF.  A later size
> change encounters one of those folios and warns:
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: reject same-inode exchanges to EOF
      commit: d8dceab708c65521de77fd31b8064f05cd3c2e55

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

