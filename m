Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170307;
	b=X6XWO+h3NMkgRqxlRnHlj8ezYiVSueuIBkimIC1udYmOZB4WrfeAIm2QrDcVg6pyZCSl
	 In2Im5fLNFjUukeHkbtogdSUX3ufKCXP9aiyOvIJJ6gHU9h9G/RbyOFz18+KzIYv03ezw
	 qSpAjCcEuyu2JYJ2FxF2CMErsg+ifNsWBGbYcHNIncZq0OuPUkPmTXnDiuAmTrQMWLi+N
	 R90Zo7V/c8GUcT5XdTH0DgjousvqWBxOYjsI4w77GK0ZeD6Kt7DAfV3QAqARCu0gI3hZb
	 YG9n9Dv2eA/m1eZFY4XNf/j6VH5OUx/SVWdpZGuKb1Q4uO0I+B6u7HnmnzCSwmewqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AkXWjHzQha0ulcRz+T3pBF+aqig4vDJM9o6CyyUXIUo=;
	b=KqRwvJdDRi8N3jkauphW1jWmwqr3O4cyxmlgNAve06WbqT+lTJDd0W0SjXw44wpV6I+o
	 H6FMPxR6VJRsPSpqaZjPvtSMxTVbYx2lDGDDnTe3fnXtuqmhOmudT/Co0cS4V+PAIGLP7
	 lgq0sVxJaYI3zsNg6YVLj01RcRblPWES2HUcdnDemPYAB10zSpRCGB0cowTuJ0IjLBdv+
	 zw/KiZNCYI7hcbwIsIiXd3YGZApL1nF/fbdU02W0ha70exlCo1z0ezs/tIDPxChb++GAf
	 rsbg3WJypS1+q8Br8ezLVI7/aoEsCXJhEls+PJ0oS5Ak397LSi5DhdaL5rj3NXgRaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJcDzXoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A340F606A33A;
	Sun, 13 Dec 2026 13:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJcDzXoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4067D1F01562;
	Sun, 13 Dec 2026 13:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170307;
	bh=AkXWjHzQha0ulcRz+T3pBF+aqig4vDJM9o6CyyUXIUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJcDzXoaH93cenuouwtilsG8YaWDyn1gGbdL8MxJRzzbbkAdKu54O53mcL+Dx+bQ2
	 hUQMj4FN8uBlsAMuCz0ISnI7YsjxqW4a0bvDrv2clXLbhg562o0rRZIIel1DTThdAC
	 SxPXH/pBIHOrnQERbT+QL+KbfUfQWL7UnPsJVGvsGm5i7Nc4zd2p4Wk/JXEgCQcOq6
	 Q2YPf3mMFkq5j9+v5z9dl2kAIOXyrggkYlwE2UAV2JKM/uVNTaw4epkNfFTlVqRpcU
	 7T8+OyOlOn5WPnM2wa+imwxJwNbEtdB522vyFYQJipPH0HF3f3WZLVwf77J6YgVNnq
	 NIZwg0wtLK+ig==
Message-ID: <sashiko-outbox-266838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 0/3] iomap: don't stop zeroing for a fatal signal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, ntfs@lists.linux.dev, exfat@lists.linux.dev, tytso@mit.edu
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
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
Date: Sun, 13 Dec 2026 13:58:26 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ntfs3, ntfs: extend the initialized size with iomap_..."): 1
  potential issue (1 Medium)
- Patch 3 ("iomap: don't stop zeroing for a fatal signal"): 3 potential
  issues (1 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-ext4-ei=
ntr-v4-0-08bf52277046@northecho.dev
