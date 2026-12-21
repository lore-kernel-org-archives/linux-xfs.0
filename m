Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843422;
	b=NmDePQ03NnjgPgX98AEGZHHXQxoXF++jzmfK6w3HVZfDqnwEuxsoRmrBd9qi7YuhGxFM
	 G5TY5Z+ULF57dWvTHYDtnxX9jd5pcCNhGidHgiu44c8S0onuSuQv6NnvGKlpu73adp8TJ
	 iKYadJ3v5gjDD0yFC2udZG9lQ+vIdvF9j4LsXp0KJSBsKXaDs9wZ0nYIgVFYdoQPsH/bU
	 q7rgXgaKrcRu6d0SOI7Y6hOqvC+36cMO4Uj/g73L6pymuocUeFgmK2FBHhsojE/o4GR50
	 xC4IoS01O+lYrpYLM2/xJ/CnfmvDwOb+0njFbBDqFk9UtcLriP+CyWGLHmwcP8GoGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Znr5upyzFZlcsnnFY4NLWrOKz3GnirHQkp0/qj7Xr5c=;
	b=BVratFZGnQIQCpHHqx4eeBg9SdpgD4hauc/VoMcpQodBB9aYwCujOVRkwjlJygdDvEw0
	 qOg9KAGmXxfclPzTACduRT2EdS2rzRkK7YqLMsQUaIgGERy8D70nWUIt9aL9DMeDYo0Z5
	 ey7COBcqzqlIpZLLDPCevMNtk+i9lG0fFKZhYnWghT6lenzacyHIUUcbLyeNbuE2pwBJ+
	 Op7NwzE3svGUS5/sAPQICvuoCM+gBS4hbUsBnGX0IAIqLhHZZPysO2PUpi/9X0utr/7Zz
	 Dmfo5aJZenPyBnlESGkBdhE/P7gQDN5XerW6ft5s6PBWNjBzGLNPfscS5LDieLn62JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSByNfuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8071A606A338;
	Mon, 21 Dec 2026 08:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSByNfuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258E61F000DA;
	Mon, 21 Dec 2026 08:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843422;
	bh=Znr5upyzFZlcsnnFY4NLWrOKz3GnirHQkp0/qj7Xr5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSByNfuWAkESB97n8vuWf7WGsraaU+ot4RVw0CBGQjKns6sMqPGfGp+2lg1CZSkT5
	 jbdENba65o7t0r2TBx08Etrm5DjsEUmYYA/e3LKt3NQWK9yCJlqFjrMxJBu8f1YB96
	 PPPf+oq0Og0QIqaXblLEVKJrI2ysxbqOEg9+dg46UX3Bh7AFgwOgrpdh95kNtxwYI2
	 4im97xIIKwY6I7c15Yj+bw1QR+cuHJNBCQk0CZxrGax2Zegib2B7bZ8Cpp91veLDQJ
	 KTosW8mFaezms51/xn2JT7Xyw2U3O3aBy80y0N+D2aqGtydfFgh1IJYPAreLygOnhu
	 nY+9sGxkru3jA==
Message-ID: <sashiko-outbox-281290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 00/21] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:57:01 +0000

Sashiko has finished reviewing this 21-patch series:

- Patches 2-5, 7, 10, 12, 15, and 19: no issues found.
- Patch 1 ("iomap: punch out a run of clean blocks in one call"): 1
  potential issue (1 High)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 3
  potential issues (3 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  6 potential issues (5 Medium, 1 Low)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  7 potential issues (7 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 2
  potential issues (1 Medium, 1 Low)
- Patch 20 ("ntfs: zero delalloc clusters that a failure left par..."):
  2 potential issues (2 Medium)
- Patch 21 ("ntfs: zero the clusters fallocate() adds before the..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 6, 8,
9, 11, 13, 14, 16-18, 20, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me
