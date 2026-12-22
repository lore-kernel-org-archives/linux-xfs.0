Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897666;
	b=J54Ho2weCXjrZlZ+WmRIAzPrPEN5JLsN8HNxxEMnbCzkXGVSiQ9ssjsFt5NpdqL49tAw
	 p9b3IoRNdUT+PvmEul9AH2QMM8er2dfKLrl/jjw1R+Pk9bo3OY12DYsSKDK4pbyXgvV0b
	 OcWvDE5+SKMXbHV6Wyg9Spq52uX/fghu5It2RsLrWL+Ykuz6FfO/wlt1sc8bIHYhFzazx
	 nhbAG4FHzYPujxMBjAwFdu/2h6ZdIGFYg3D7RMMs6Pidmqqd8uCAUEelTa9lwtfmwT2gU
	 dnPBxTlBOVjYgrHdLWBXUfIC1HIcZhmnEGiEOwNYs7TRmhK2RjrF2vu9fxNVuf0iwOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k7H3l7R2a5uJdnoZY1nsoMFhv/36j0zUzWHST3LQ7X4=;
	b=Q07wB/UygHM+ADShPH1akS8yeFJjoPFE0PW/O+Mj9h9Qv9mHaKq/CXTlNJx7A1rTyB9E
	 6kGEMNrLlLx7SaML5U1dW6awv/atKae4729/AtAEKIrXVtuKWw1QuX1sRF4UJVVQTmaUz
	 r7m3QUwt91ZScgJgYz43hU7wSsC8GDlTwqj5qjBPobZ/VTbtrGGGP3WLJoqlN6Rt9CMDg
	 nIDxaIJ3qqYAro+OBUh5meBjitd7bLAwUSKhxVRHTqHpalJ+9UPyDSxP3BQtsPnpuKV+c
	 taVFx1lcUCYoeLZWb56s8Y/LTD2+vD4S3tKdHYZo/L9PQN7ZP8u0Rg8ESB28AIxT20w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDPnPUb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4F2606A33C;
	Tue, 22 Dec 2026 00:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDPnPUb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55541F000DA;
	Tue, 22 Dec 2026 00:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897666;
	bh=k7H3l7R2a5uJdnoZY1nsoMFhv/36j0zUzWHST3LQ7X4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kDPnPUb3kbW0mhK7Y0DU2E0M6z5CKqDzaUsHGuwncM3dWT9arEHBNIgM/fpUDT2lK
	 D4qs/L2UJ8fnwndwdTSploMANoE6wP88LReHBS8fXa1ryEU9xDbiL5fLtDjjBpiqB6
	 NKp/CIhKE99TmumgkzPTv6nXuYulsPbuJn+/76/C8yMCVOMJp5fn+M/dJqcmxG79Dl
	 NHS94vpQML6Y1CQxOS9E00Km5VEDcUYNmgSXPNmz0GuVvgkWteL+CPWFbHe+8rBbk5
	 JfQNAmGqpfd4Hclftcng2drGgvvhj1ObBhPfv7+cJcyFKwME7Mxw0eytJKMcQ7Eckx
	 LAnfB+ah/sWVg==
Message-ID: <sashiko-outbox-283503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 00/27] fs-verity support for XFS with post EOF
 merkle tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: tytso@mit.edu
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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
Date: Tue, 22 Dec 2026 00:01:05 +0000

Sashiko has finished reviewing this 27-patch series:

- Patches 1-9, 11-14, 19, 21, and 23: no issues found.
- Patch 10 ("fsverity: measure i_size under i_rwsem"): 1 potential issue
  (1 Low)
- Patch 15 ("xfs: don't report dio_mem_align and dio_offset_align..."):
  3 potential issues (1 Medium, 2 Low)
- Patch 16 ("xfs: handle fsverity I/O in write/read path"): 1 potential
  issue (1 Low)
- Patch 17 ("xfs: use read ioend for fsverity data verification"): 2
  potential issues (2 Medium)
- Patch 18 ("xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten exte..."):
  1 potential issue (1 Medium)
- Patch 20 ("xfs: add fs-verity support"): 2 potential issues (2 Medium)
- Patch 22 ("xfs: add fs-verity ioctls"): 1 potential issue (1 Medium)
- Patch 24 ("xfs: scrub fsverity metadata"): 4 potential issues (1
  Medium, 3 Low)
- Patch 25 ("xfs: repair fsverity metadata"): 6 potential issues (1
  High, 4 Medium, 1 Low)
- Patch 26 ("xfs: check and repair the verity inode flag state"): 1
  potential issue (1 Low)
- Patch 27 ("xfs: enable ro-compat fs-verity flag"): 1 potential issue
  (1 High)

Detailed reviews have been sent as separate replies to patches 10,
15-18, 20, 22, and 24-27.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org
