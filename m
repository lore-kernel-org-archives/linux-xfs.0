Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375732;
	b=zfRxA3wYwEFnOj1RV7aqJsy0cyjDij8rLoqYO89rFI7mNXKBy4a3Y3O/9USfr/26xtMV
	 hrULTyffAyGqNKmfd+PyEHvP7912w7KR89BHnF3agmY1ESaKqAV+9y7gGctS694/O57PF
	 iQhf/j1uLKSfwblcwDsduV/PhOUX+CC58chmUADcFIB1o8tfooAPhhF2206v8MqrcTWXg
	 qX8TV5Qv1wL12dCGo32yOUp+6H10Qpj5lipHFPwxjDyqPRtp0RIULcVqRke4t0M15V/39
	 3VpwtV02R4Drx4MlAb67171azeHtRFyAXZX9TGEzKChtUi92yR+3B2JkGur2np0Kwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375732;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=JppM8yGdovV8MDWguuLNe9CwwFXSPMhyUVBVAAC8tTA=;
	b=WQxtemsrezEcp2X52clMXoiEw+ORVNTVm8wTsjJ/0JLIopOFJYbSZ1FAAZjgTVy5O1qx
	 l/lxmJa9Hu9UO6yR5auW+wjpZX9cCVIpDca8oaF6cjQVGzuTXY8r3BmYmPoj2rzvUrgJU
	 wokwCS9OtM5NRKoIC0GNZfwhOyRPZtcFsF5+pvilHJ546YYXsZMFZrp3EZd672dEDiioR
	 bSuVYebOm1IUfwVye2qDUB04iCpqcfj1eECKjLaImTmZM7tETfWGVanwCZmdvtZ5uYFuZ
	 c93mxtrFgPzpyFmKqdheAPZK8EgTydlGUBIm6pVlMDBjjojh1qVKhUKzN9QzDuXdxHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz1iVAas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F32606A31D;
	Tue, 15 Dec 2026 23:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz1iVAas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7671F00936;
	Tue, 15 Dec 2026 23:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375732;
	bh=JppM8yGdovV8MDWguuLNe9CwwFXSPMhyUVBVAAC8tTA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iz1iVAasRhNnUkyj1q8Im3DUs8saccMo3GdShQdC+jQbEqtZhVNmmB1W163l4k3At
	 dv+SzC0563X8GbREZ3RftMt68yhzEYGycXZJ9t4wjBxzwHEbBYKt938cYcYUjkKmei
	 RUKTz81zUpYqrxwOKSuaOpcWpMWSxP465XuBhmKF6uDiWF+7dK+T2mW89eqrSYkwKk
	 6rLKACUBimjRDOomxrTMyHxegEwXjthAXjM/iwGQJWdm1ZguACWMQTO3Hkxp3sZ2d7
	 71hDudIXxNfXacQqPQ4YXPOV2XTKTFZno+XQWC4OmWKrYA3ZHrhTInV9iWXevYIuiv
	 YKu6asDCyvJjA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Carlos Maiolino <cem@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, David Hildenbrand <david@kernel.org>
In-Reply-To: <20261214091555.2643-1-mason@kernel.org>
References: <20261214091555.2643-1-mason@kernel.org>
Subject: Re: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Message-Id: <20261216-muffig-putzlappen-nachwachsen-fa38d76bfed3@brauner>
Date: Wed, 16 Dec 2026 00:02:08 +0100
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
X-Mailer: b4 0.17-dev-61706

On Mon, 14 Dec 2026 09:26:25 -0500, Chris Mason wrote:
> iomap reports a false I/O error to fanotify if a task is killed during
> direct I/O.
> 
> GUP returns -EINTR instead of faulting in a killed task's buffer, and
> iomap_dio_complete() reports that like a real failure.
> 
> The fix used here is to add -EINTR to the errors that direct I/O doesn't
> report.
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

[1/1] iomap: don't report -EINTR from direct I/O to fserror
      https://git.kernel.org/vfs/vfs/c/d0933e972e8e

