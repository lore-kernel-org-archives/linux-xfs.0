Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157899;
	b=AELQfd9Ys+Np0PgAhokMtOjTLQ/jO2cUm6o06rGmngPKVIm6m+Ysx7teo0uOuYVptLlx
	 L0DCIjwY5af4Bskxb219kghBTjGF1BbTCUsTgrbUSsvdb5KnNdZ/wWAVf1jK39ttr5gmz
	 dkzNKz51qqGwwmG2BG4kLU37v3hfI26RyyrF9GB/JJvAt2W2wHhxuvVOd95u+5tPzC2HZ
	 I6iUfx7qDfmZDuqwJoEbBaoIFDnJXheGlPhznF2bzGmiNHnI9tCXIxcbLo6ILFQ2jaUm6
	 aDiYf2TE0auP31+sqG3KPNWYKzRPptKN5n8n0L6WNuljhewTIlBxyGE1yaKrv4TuGWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157899;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Brvd7c2ThTWVPkwifP/RTaCeu/P506ZRYfgT7DCIIjk=;
	b=bk7KfgwDeTLiNiMkST6jJ1fy8LgJNZYZMhc9SiYVHSMZghMnRAB1XT5nzuznnF7AULaw
	 Tu8QbEXJKm+/bTKFPR8i3tJVT4X8Kdc6BikuEnNkttxWtXY6q3S/NrV8Ah9Ptf1J14w4e
	 fv8YN6cFSjAIF6RQkt9h/itMi155Vw/kZZiMnIl+tsrlrCt2tiby/PNQseJCCN6mh2bM0
	 k9CPwgjYo0f5etoo+13TFR6HX+h6niojuHe1pzFQDsG3GP2o+XjD+j1RSV2evnNQHVmiA
	 Nhq0q8y6QimygTXW2/Q2MiwCKAHPP1G1os+j+MspkSio5+P4iPLP7D3tSiRN/6RzrRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5ZzIyot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA02606A321;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5ZzIyot
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157899;
	b=vT7Si9LC7YJMxCqtwPZudZ818AihtdBSSDaHx8DfUthvuHV1DWUR87Ukr4U3NRls0x8T
	 wYHvS0ilpsSUzEEd1o5RKiMz9Kx1qNg4puHqKp6V7UjDFQC1Q7oCe0K6X8kZstCbRTNWx
	 W+SaaST/6AdV2Jy7e2lMA8JWkTs5N0KqoZeFfWoUWpvP9XtO840ZP4fmvf40b9no3FfgT
	 jXB/WivlyKjel/xIObrhEIcxGoiSZl+3Hrz5SsG56kGRZfXQWnJPluCqjTlCsGVgkQPLb
	 muZCVTeYieCfmcktVmUQdlq7C5+a83IXeUzmeWKD7DIR33G+ZHWDhcvRK7UQRuI4HFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157899;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Brvd7c2ThTWVPkwifP/RTaCeu/P506ZRYfgT7DCIIjk=;
	b=ggVdpH4FEk03VmYBeEA1PEVFZEtGCIxEctBBB8hxyWU/vR1pxWxAbDoCvNCL5KN45wjq
	 /gAuYQR9EBUrdBDhePtiv1B4S9zXlcxf7OXnRWDznoc/udAypMJ55V+y2G/58Mv43sB7M
	 QM4X63b1i0O0kJeayBVKikpwDhLyv46ttRB+Aa8FlcqoW9dsfz8EEBYVeO4smZ9Sia5jR
	 VexQavTZT2bLMHjU3mDvsn7HunRM994iqpGQX8fpTSmmB0ZzdwdJ9Zo2jtCwqgwTNCru0
	 RvR17/0tiAReal4ux0Q8pzoQk3oro/4PMQcyZV+UxBCCeP8IerUCaygc0fb696g+5RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C31FB1F000DA;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157899;
	bh=Brvd7c2ThTWVPkwifP/RTaCeu/P506ZRYfgT7DCIIjk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d5ZzIyotaFH/4rwAFB3qHnKKk+xjlVk/ztRq08LaE9oX5FvTk0RMpOpYzEmD88swi
	 8R5LifC810JemQv3heHt7HxJKIGiBSdRuwQsTZf5Dib9wRsibLf5/fEkzThzQn/M4V
	 DTcGemx746LHTckczFPJeb/Iswtzimy3OAAAdMGo9pN+hnp32AfLWpA18fn8pi6+lA
	 TNa7688Uv5WxweQk9jajUcBOzfA9vk9CWKoukR1G0MaAdTZ5oJp50NOpVMl2cRc04J
	 z8pN4Yad7jrdGdvpFBd+1FUqps7zY9MN3ZdtwU/ZlU8W9NTVLGXDvJrIW66chFTbny
	 U6UFiY7l0EpZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5436A57761;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:18 +0900
Subject: [PATCH fstests 1/6] xfs/185: fix the device number checks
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-1-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=1495;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=I1NrxwZGxIzMaAZInazQxrLb+iVnQd6CWGnA1WIC6zI=;
 b=VGrzAbJHEkUJGShh/aL9sq+CkNg7HedUfSkVAiebz3BF+Be3i/lNmupQgz/sNsCYIuNcSVCnM
 syUSsWGDcp1BDczU+YCN5YZbimRNph/o5TUxozsGFdny71bl5+CHmBW
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

stat prints the device numbers in hex, but the fsmap command prints them
in decimal. The test fails if the minor number of the realtime loop
device is above 9.

The check of the minor numbers compares the major numbers by mistake.
Compare the minor numbers.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tests/xfs/185 | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tests/xfs/185 b/tests/xfs/185
index 84139be..a224e9f 100755
--- a/tests/xfs/185
+++ b/tests/xfs/185
@@ -52,15 +52,15 @@ test -z "$ddloop" && _fail "Could not create data loop device"
 test -z "$rtloop" && _fail "Could not create rt loop device"
 
 # dataloop must have a smaller device number than rtloop because fsmap sorts
-# the output by device number
-ddmajor=$(stat -c '%t' "$ddloop")
-rtmajor=$(stat -c '%t' "$rtloop")
+# the output by device number. stat prints the numbers in hex.
+ddmajor=$((0x$(stat -c '%t' "$ddloop")))
+rtmajor=$((0x$(stat -c '%t' "$rtloop")))
 test $ddmajor -le $rtmajor || \
 	_notrun "Data loopdev major $ddmajor larger than rt major $rtmajor"
 
-ddminor=$(stat -c '%T' "$ddloop")
-rtminor=$(stat -c '%T' "$rtloop")
-test $ddmajor -le $rtmajor || \
+ddminor=$((0x$(stat -c '%T' "$ddloop")))
+rtminor=$((0x$(stat -c '%T' "$rtloop")))
+test $ddminor -le $rtminor || \
 	_notrun "Data loopdev minor $ddminor larger than rt minor $rtminor"
 
 $MKFS_XFS_PROG -r rtdev=$rtloop $ddloop  >> $seqres.full

-- 
2.43.0


