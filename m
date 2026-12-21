Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886308;
	b=bhPDpupHj0TE+LbcmRbJJkpRbnuvx93tLiBLg5v6YkY2YsqGpLS3Rnxbqa0Su3hhKChY
	 0yIGFYGmEov2MeLgmeAY9LVBBd9uoNFzfbX5kzbr3FJRqv4nBsMSMxl6lrCTyN7HFUAsk
	 40chR9nRjGBJo2f7pCKABQiLan8+0e/2ZGtfSJquKaLmdDpDaw4PzE8tidsF9FwDcaEft
	 reB1xs7ImQpb9K7E5xq3E5u0dwdzMIsazlpzZ22grJDKlUReR5sG53fdkWLvzSNfyysTx
	 9/AadhBX4/3OeIcJ/wZ2eupyoadmu4fbA7ppwa8ufcBhMnBB4eolMi+pCWTZCjg4+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5xGOidWwGYnPi5tl9mUrrsNdiZxZmAIKh3ABOIQ8S38=;
	b=o8E5SAz/N+z6FybDndxR19nGAcRx1DlV3hlDLtFNqU2F255mtaDsgPXsamdkYnGGXyYB
	 iOhvIFmgdvuzLXNP4NCEMS0RA6N9Sn5humAI44pelSdiRlizk1ZbO4D+SzsAPgidonB0B
	 VX2gKQzs32nRlyYNrB3B3rwO4lFCapsZQ6Tm9vVHGNePwfm+F+tC98VNRyQkUxMaEtUov
	 vA14J/grdho/knOWJfIOqbQz0Ft6Kmhr0gzeUTzaTcCQssDY8z39z0vaH6BqBpX9n5Ykq
	 iSyGfFEyetgkK44dESaH1crAt2MKVH1tq3WAY7r9D9euzlVWTwAm9AEtASbhvy535JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SROGa3dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E62606A31A;
	Mon, 21 Dec 2026 20:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SROGa3dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F9D1F000D9;
	Mon, 21 Dec 2026 20:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886308;
	bh=5xGOidWwGYnPi5tl9mUrrsNdiZxZmAIKh3ABOIQ8S38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SROGa3dcee0qiXkuqdCHzJROwVxxKkwXR+Ys2Stjr8D5F1x+VX9fIRx7YiixmbH9B
	 X8UdBivMUusKy7GGusXjoVp5Aw+ME8BoK4hg6IIy2Ii+kib8HOM67/fuZ/OVUHiCmb
	 uSv2Wf+BFIV8DhdEHHMDgWQ8+QNIanqU9w7iGZb6Gjez+5i4eQBg/dBVF02tjFCe89
	 8Q05bnmBwqE3s+8so3yKvD3HwJQxNdiXHHLZ4zCIf4iVVGXnq97bN8rAtje+E9cjw/
	 G3nvquliHtqtaW1TE4VWh1aqVWNse4HKmQzfc7ghh81UUFYlsCiGghOT0yTfb9iXI9
	 3OseYzbqAje/w==
Message-ID: <sashiko-outbox-283306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 10/27] fsverity: measure i_size under i_rwsem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-11-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-11-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 20:51:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fsverity: commit message says i_lock instead of i_rwsem in
  enable_verity()
--

commit eb7ccb1e61aa70cdc34271bd0af167b1912a1173
Author: Andrey Albershteyn <aalbersh@kernel.org>

fsverity: measure i_size under i_rwsem

This commit moves sampling inode->i_size and initializing the Merkle tree
parameters in enable_verity() to after acquiring inode->i_rwsem.

> Sample the file size only after taking i_lock.

[Severity: Low]
Should this say i_rwsem instead of i_lock?  enable_verity() holds
inode->i_rwsem via inode_lock_killable() when sampling inode->i_size, while
inode->i_lock is a separate spinlock taken later to update
I_VERITY_BUILDING.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D10
