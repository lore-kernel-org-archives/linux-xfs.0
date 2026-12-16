Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419395;
	b=C3yXgyr5hkCJtD8gWwrGsWFiVZdkwdKYpCvXmp2byfwy3y23Ry3LOO/uDLQa9UWFdkv7
	 pvN19WobaA5+NVfz3TAHAJMFdBpH8MXu5hc8xPMCwgo7my+xMK+irJ6HGOU6VXAOKuZ0k
	 MDCvPra/qnuUCwnKi0qDWhPr3J1ev5y9FGnsDMUqFlw2skKSUcLpJhYfFQ2HTfPEx6AtN
	 TMlbFASV1Nn8xEHa19+YqL08Wa+EWSQNQa7fsqHN9zjwF2YyZn8eTkd9ScWhROC/MrmSb
	 HYvwkhcX/v9LxXZw77rXLDZP6VUWBzzI5zysERwP4IQvHDamOTcmEgaDF1217h5rpww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y94/MppuTpnSCEVi5jb4IIszbSDOQVtdfMaNmwTxfZY=;
	b=DwIsYAzrx8o8yf5EToM2McnJ5ICRWK4x8fwNA56vHw/imMTlLB8iXzHSAnx/ZVmlackl
	 /4Wwswn0wUbhcx/O61FNme89QdMSAEa/P2XWPzKnyQAPKwGfZhxjaDZjwvqiK1Q0VunsX
	 NmPw7or1GV96bzB7+7UWbPBcROgpSuF3Gjaljq2KuvuxlLlMW4kqsobeRVCXu1/fDxonW
	 fKbWrpQHmDtgFC6CdT7mk1is6cl5RKWaY/JzBYEL1P8igblChtfsDYKbCga99tDb296cd
	 QEOqPhvTh5tSRyK4avoejuwrA/atE3KnfwiWgZ8EvBKbnW1Z7CfuapBKPcs82BXKAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awCDnFkr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DDF606A336;
	Wed, 16 Dec 2026 11:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awCDnFkr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6622D1F01566;
	Wed, 16 Dec 2026 11:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419395;
	bh=y94/MppuTpnSCEVi5jb4IIszbSDOQVtdfMaNmwTxfZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awCDnFkrYmcqxwPr4/AE/ZmVpRglnDtVbQd++AMDroLBuXuY64Nm9RU0Xx2tJcJWj
	 IUqrB9/t57LauGZvQ2Mkcs+Tcbg9z2VbIIFmq7SMNflva3pC7ZIGkChP7P7Rai7XF0
	 smVmDXAzlMJlzwJ8jsZw/a2SLBg+C2tAs3E/Q7OKjv5ytIXZxgUzJmPraHVtzXOJoM
	 D9k39uKGPUeNYoOK5n3y7egTuFmfomnHeA70Y3H8sEVjhdPUvkIEjx1wesD+SDqKB1
	 OBGW0AWEmR9Hhujq6+vFMBrGpJuT+qi/uzwftlfOfE6UvNYOC7F9u8uKbDZuyGllxo
	 HmCfqNtShJFRg==
Message-ID: <sashiko-outbox-272856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] statx: add STATX_PROJID to return project ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Dilger" <adilger@dilger.ca>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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
Date: Wed, 16 Dec 2026 11:09:54 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("statx: add STATX_PROJID to return the project ID"): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("ext4: report the project ID and PROJINHERIT in statx()"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105146.1375=
614-1-adilger@dilger.ca
