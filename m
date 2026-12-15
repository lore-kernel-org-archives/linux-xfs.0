Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301042;
	b=TTEM4h46or4S9C/b47uURJIp8aGDOnS/EMv/LWSNht7cmeS/2/3RCWGeE2L+LNfCER+i
	 lMKGVImwWyTa8f10xmaP5WmAt8tfBms1aVEEvPmYnqrmRRY4clDv5pguWq4/rZharlVC2
	 bQQMjfbrnylmntHcNmfZQk8A+AolcatTswZRHEMWgOQbPQAOGu5DWanDGGjo3A/Oxk+r/
	 sDSZdcjUy3OSUQoswDIylNO2Qz58MxS26Aa5U/+fYiy3TSMkB3SMDm5GjDD3Kr4Pv6DSz
	 YMig0RGzEW44vkP5YgEWeShacbgRF6YO6hZpm4rKkGhFbYZ2o31NAQlXSJJnPja+rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KxcxeOWEaqOsuCFfqJNBf7eSEp5AzvUslofs8kKllZA=;
	b=JinOswCoz+h5VeHw+9Tl7Ir/3FSTgOvme+SzzniAsf6M7YTRm4sJS5zQfj+jNOMjydzl
	 F6+sNLE0/u8cGUZYLYLSlVQDcyP28E96LTSRGqiEw0nJ6+gaj2/FbeethYQucD93MaJui
	 uO7M4qdiy2H+CwoDbHTkyvL6/j0nXzipeK+AH8HS1KkICdEFHwtdwL/mBT0038QFNYYxR
	 ofUMMYHMDJBlPQO7OsA26yKroVTFK9pafmi7M/vbsS3FiK47BpL4lcUrHAm57nTAMmVqK
	 e3XB/ewdIIczTihvndaczYsvofcHFmFNiuqTxx9Ih9UtdFJN1vIu66FINDNiVxc9vYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HN4Ecacf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17AE606A31D;
	Tue, 15 Dec 2026 02:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HN4Ecacf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4421E1F00936;
	Tue, 15 Dec 2026 02:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301041;
	bh=KxcxeOWEaqOsuCFfqJNBf7eSEp5AzvUslofs8kKllZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HN4Ecacf20dDp/c5PkqqBxUfvWAxSlbBmekmWaIE/xbsAeJ5nA46r7i1KT0+14hW2
	 8ezIZHQJDe0bTHb2Su7Hv+lIHMQeKbKHtucxvzF6R5tt2RDW+j9KF1rB+8fyCtw2HF
	 gedA1XhJs4gT7kAkui4m5TeGv0+jgtVCuFD+LrjgcTwcVCuizkE+98KQF+MufepraW
	 urhrltZB1cDrkcmrXbLosFX4K3kXqI0kAWFD31lD4hv2PP4jYmP8Jp2T3MB5cI+8yc
	 3SL7kkPH+n3uUxGW5QfndarfVQ/w4oDtkNK1Tm1O+tiX/K5Yl3faVTtXQZz+sP16XS
	 /MLhr4jYq4cHg==
Message-ID: <sashiko-outbox-269820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v5 0/4] iomap: don't stop zeroing for a fatal signal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, ntfs@lists.linux.dev, exfat@lists.linux.dev, tytso@mit.edu
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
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
Date: Tue, 15 Dec 2026 02:17:20 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ext4-ei=
ntr-v5-0-8472d845919d@northecho.dev
