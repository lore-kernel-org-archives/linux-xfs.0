Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454836;
	b=uZCuXryhviXBdV+q7Hpt1fwiUvItd3vWIYygQRldIJokYnCNr9j3QSHbd4eZsQFOdjXE
	 am2CFHefZCr0lLbqaD8r5Op3e6KmPVfJwuTROlURwUs4/h6HdH2tbyDAjqojB36ZBDOYo
	 W6T36qQLFm6qI+l1nydBG3XcHAZmhdByDxa/xwW9Si5ys2b1zFRtuMa2DKD6fHn0JsuYt
	 u78ouHN9SXTxHtH3tRp7DFgnRZExEB8si5wTWWDkjfyzV5O0CBgiXlrueDuLgTK0eTPwe
	 JZZGomB2rUWuxY79CJeyfryDE9XoBvwfO9sJjN7kSVUFy9p9kQREj8L+u02yTI0Ph2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v6IRs75SiHsDQ8xwRr9t1PdIPDPknEbZOKk4YxRHdhQ=;
	b=nULMXJjUjBlPwKFcA7bxJOcSfCmlUZITE/vUov/OM3WcjKEiMj5qsEacnxSlgquCcSfu
	 eCJ+7bYiPOAiTOzDbaQ4Xa6b7y33unjV0DdK1vbVkxqIcdTs4wz//mNan5qeNyYUJ7Ab1
	 SGhlHKcz+iY1tNRLefGUkjwRYN0Fdu4pyIDYZm3FRYiSfE9YNRLGn+bRzeS2T/1VFlb4z
	 0BbleA2LjH/3s0XxsYbu0vClOU261geCPTLz0B4ZJK4w9waxKW1wuxJQd7kdrj0flLxWQ
	 HoekYgfzJUeUIfwo7VAElNY9fe6XbYKk1OBuCUeUV6o80jP5TKyNV7StEiLxmpWW5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJylON7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8871606A6BC;
	Wed, 16 Dec 2026 21:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJylON7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C431F01565;
	Wed, 16 Dec 2026 21:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454836;
	bh=v6IRs75SiHsDQ8xwRr9t1PdIPDPknEbZOKk4YxRHdhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hJylON7ohVZsEOOPhhVNjPq7QjFKewfR2Ja4r85MRHeJzH2JhsjORuztFywryfafQ
	 dV17aOfOvs3vWPqSNn40Axj5hn2U0j/JrjwdWXJ+5AW74hFF85SP9M+HDMBgjKY34N
	 HfqIQV/iCCnnmbq/keg4k1r14CSC4vi0dqt2C8FHi01B0cqjXlD/HkqvTCsp4MHBRA
	 9mFCwLQifM+DqRxg79If9vnuJm4ZtlmIbimAm/2y5OAc1t7fnwb66tCE/oCx/dx8yw
	 gvWq0UP0DCtS9ij2k+CyrjSi9Wtbl3UmgK6RYVQeOARLUKFAVmblrXayst96Y5iOAY
	 Lg4M+Zfceg4RQ==
Message-ID: <sashiko-outbox-273875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] xfs: fix direct write retries after -EAGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-xfs@vger.kernel.org
Cc: exfat@lists.linux.dev
In-Reply-To: <20261216185153.1450-1-mason@kernel.org>
References: <20261216185153.1450-1-mason@kernel.org>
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
Date: Wed, 16 Dec 2026 21:00:36 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("iomap, xfs: don't retry unaligned direct writes on -..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185153.1450=
-1-mason@kernel.org
