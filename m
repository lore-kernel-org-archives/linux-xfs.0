Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901680;
	b=4K7dDg+2Qse0rh2ifSnqO3I6sG714TWDSNuCWX3qhz/wY3zL/oYrgsMO5Jrx8ZklDXwV
	 DnV+Nu3xlHrQgDBM5iH56pXtn6ziDH83i8he0ym19AaTh0mnsqjEa6ds1nWwExTnvyWLT
	 vVM2BOONztggg9UaFV1UgFu4WiKXrnWdOLbS5anaW6InO7lqDPiGws1PgOP5l35gsv8zy
	 2u5e9dKCCZu/CmYRzkzxv0nNafVH2Nyj8GmvPWZZFxZgPYAvQ8B6RRgqx+uAQwIVVQuq7
	 n2PQATAlGZOQn77DY9lcKsrkJCCuGP0WkM4gGl3bqjKX1/stz4rZ3RUGhwJm3bB0l8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fgVxvSqlt4yY8USVMKswLC7IhTSQRXMV9X6ukzcm/g=;
	b=w2ou1OSnxkn91H+NTRVS+qF6O2kHqmPgEnwqq5SoQiwMFEh55cfTKwrZw91inruCd2KB
	 BIbmxIVvSkF3JCBb7X203xLcrMr60onTxosVXatcqZFXhBelXgqsmqhdCTabuWuN83yAK
	 R68Lh8EOVrtg1QVBxwKtfxFp+OukAnGqmxzh7ofv83uv/GPFdeZx5d6MpLKI4/33XWTlT
	 pFEWdjqrytdmJ8cVhySutbjCcO3bzP1Oe3y63XIyDlbCze/8OQdNRMLMQT4b6TIQqRZAD
	 VzcPGoiKzUzauPt9KPM2+/D9wNBdNbHtiRS1/Cd5W4ct9DS1zGj94qrhkb9N0nqE+qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC6ZHksk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4696606A337;
	Tue, 22 Dec 2026 01:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC6ZHksk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6221E1F000DA;
	Tue, 22 Dec 2026 01:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901680;
	bh=4fgVxvSqlt4yY8USVMKswLC7IhTSQRXMV9X6ukzcm/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BC6ZHksk/DzFfP3LOJhrbwYWSdzOc8Gcbj2PHswx5ebGCiJTT3xS2vQNqbxrwMmeJ
	 3YqCZDW1wqn0l7vP7DkVtKozzlaH6YAN86z1DKdpdK8ny6zHVnLM8CeipFOdfcN2c8
	 /Ione4JGUl5xrG61ktYvDXn0O+Kk/8v2GxXYUkktnsZLpJ83zK7+QOlHS7Z1hyQ4x4
	 nCwfhfGPqaR4T/nznONiofSpcTgOY2+VkfzN/0hQxIcF9yIeGLjHYGN6ZT7fyqoOhJ
	 F3Q7QA3BPzNJIoAvkAhOAvv4W9gkdig49MoQjURIVPclIe9HNjYXQtXi8WE4FqvrqM
	 CQ9XwQxJthmYA==
Message-ID: <sashiko-outbox-283593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 00/22] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 01:08:00 +0000

Sashiko has finished reviewing this 22-patch series:

- Patches 1, 3-5, 10, 12, 15, 19, and 22: no issues found.
- Patch 2 ("iomap: add a helper to mark a range of a folio dirty"): 1
  potential issue (1 Low)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 2
  potential issues (2 Medium)
- Patch 7 ("ntfs: do not shift the cluster number of a delalloc..."): 1
  potential issue (1 Low)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 3
  potential issues (3 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  6 potential issues (4 Medium, 2 Low)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  9 potential issues (3 High, 6 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  3 potential issues (2 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 1
  potential issue (1 Medium)
- Patch 20 ("ntfs: zero delalloc clusters that a failure left par..."):
  2 potential issues (2 Medium)
- Patch 21 ("ntfs: zero the clusters fallocate() adds before the..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 6-9,
11, 13, 14, 16-18, 20, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me
