Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351706;
	b=qUoTLlZImatY68822LesGYAILKmTaxfTjCDQKUo4FDsPsLOEj52F0LWK4gLLgG/4uIFU
	 t0I9M9ssUzei2nclLkru5fxjR1YRY5D7rHK43ZwdnfEcWNHpOjAAcjCO6g9OD0Tqamms5
	 1w44tuyOEBjwfEm5DoZ+CVbFPreUt84FjVPpC/jiKcFbY3qpcrm/UOtxOdpzSRIsqjXME
	 XWmt5KEGfsmySC77j1cRw3Hewv8BN6zg2ZwVsz2wCkQ2L2W8O5R7rPa1zJfcaVk2ebGjD
	 1/MVTyOPEESu+12iXDUeP3Brrok1LS2qEee2TaPx/m5j+g/l3m0f9dimilkckUF540g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351706;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6+YQM5I6TtxgWQFpcnUi45IpFI+h4t61J0hki30Rl18=;
	b=eThVb2hQcNXdR/o4f+YVhx50EBso4TJb/YJ/aac2PDAiM6HMN+doMfhjQO5wuA1xlJAs
	 +E0sUGhUh61Q/lsnVgBKKVYK1k3PEqaoOwpO0PaDXapmWldM6B1+4h8M6M1lOdr+72nC4
	 c5YwpeiDNTBYuiEJeG5sS4AoR0zqT/TApFHVyvowfXMxAwisptpt4fcpt0DvMgLkRZFFT
	 Thy6izHHelkxePexAa/ZnYlxHW9pV6wuzOQeo22DE8gdPMqXVnR4iHOMQlWQozHhEBCkk
	 KszfjXg0UIatxJRDsDy0WHalQLK3K7+HnhIYZFS5FnjOtrZ9TO4VizvLRB7JfH0ei7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkVTwmsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9571606A31D;
	Tue, 15 Dec 2026 16:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkVTwmsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1101F00936;
	Tue, 15 Dec 2026 16:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351706;
	bh=6+YQM5I6TtxgWQFpcnUi45IpFI+h4t61J0hki30Rl18=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=AkVTwmsYuxsiFO52Juqahb/lGJ9nnnAP2J6Hw3JtGl7QlLqinNLOx0Q/5t57KQzBe
	 PcNxUdImeYrBGgjUiq0dBihEWSFTXRiHpOsR0rQoAOwBcb7qivCIyiYTzgUv4aOqCi
	 STr363/g/f3V/LS8hLuHnXmXsLRycq6uNv2G3LKfM6cEJN7kGEMxJfPTNo9qRrsTxJ
	 UyiO11UkPjsTC7NiqBHgH+eng7h3D1dgMczKHLwNSPVli8ohAcrQwGwitSgXSA4aZ+
	 ltCnRtwRTCwro+T+qlW0lazWbu+9QP+SBtBwlqkpOmfxJht+hb2pN0rJ3FQLl8LcnQ
	 ktJ1ryD0g/vfA==
From: Christian Brauner <brauner@kernel.org>
To: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-xfs@vger.kernel.org, Qu Wenruo <wqu@suse.com>
In-Reply-To: <cover.1796980162.git.wqu@suse.com>
References: <cover.1796980162.git.wqu@suse.com>
Subject: Re: (subset) [PATCH v4 0/2] btrfs: always bounce direct reads for
 inodes with data checksum
Message-Id: <20261215-kursrutsch-zumutbar-dabei-6431ed3095aa@brauner>
Date: Tue, 15 Dec 2026 17:21:43 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Fri, 11 Dec 2026 19:45:06 +1030, Qu Wenruo wrote:
> [CHANGELOG]
> v4:
> - Simplify the fix in iomap_ioend_unbounce()
>   Follow Christoph's advice, with a minor change: only call
>   bio_iter_iovec() after checking to.bi_size.
> 
> - Rebased to the latest btrfs/for-next branch
>   There is a minor conflict related to the recent direct write extent
>   size change.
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

[1/2] iomap: don't rely on bi_vcnt when copying back bounced reads
      https://git.kernel.org/vfs/vfs/c/3562b8643749

