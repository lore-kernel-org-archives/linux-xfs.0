Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469726;
	b=Iv4ilT5YnM8wKfeSxb6myTPQdlp8E4Goxa4+ivCD4/CChWNo3v3mJlXEPtTLAewThcb1
	 SPzZbTq1H8l0ks8ii8jUGMhM1WnBasLUYWsvgUDNw8lMqcxxie6WjIlkKbXol2GluTnQT
	 tFG/1nyKYBy+OaxieVyRAaMaORlCbzMESUJiMGEoI4ydKebhA07kpLK4h4wucv1uP+uLL
	 PQcoPIXi4ICdUKhxbVc8RvaCHYGuZQquTL3bm7i0ts+X1lnLzVcZ0SNvTn8KhI44r31Z3
	 gmgwI0CoPq1FNii5Dg/tOJ8gsulv1ZuEmZQU8npzafa1WGeTi2+z95ndgjO0HMjvosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469726;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GTlia1+rGkxRYhsPOsHu+GNNd82WW5Z4pWA9HFiTdSk=;
	b=NGeL3cDSx1j2tiAHt5q/sEaimTUtSTdVA2WuRe+Hy+uqdJohB1yGoBthvqiAwyFEFgoQ
	 JMtRaN0pbmnwYw42EO75bf30uadHtmQ+qK6rZeU481Wf0B3HxLbedn+vhxzy+RRlLmA3E
	 sNcr8wAN0MRgUiFdd/LkckvgmPTXovhxD1jjOEA+Y3l1OUvuOh79gFTgr3uWugKZwfyiN
	 IyOtvsG7kNZbgCz+kbYwWvnNIl7EDt8+nSiSYIt/zSM1inUHPlo1gCTMOpu7Z0lK429wJ
	 gQxoQoxd//ePQTPGiyOl9Ee/swoBA/cSrZ6k11B4lEIYDGpyrIkp0r1caND2WTefe4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isxZ6MCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3E960A2619;
	Mon, 28 Dec 2026 14:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isxZ6MCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D2E1F00AEC;
	Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469726;
	bh=GTlia1+rGkxRYhsPOsHu+GNNd82WW5Z4pWA9HFiTdSk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=isxZ6MCZR7S6/+2VgkB5Agma95UT/mONIu6z4aUFbl8s0jiURy2poo8AA77LZNMzG
	 JMP5DrtRb5V5wBMVk/yzi6y6GAMSDfnczbBz3XQ+bGEtj83gpREbGgg2fOnYzhVugS
	 3B3nNHZ2nnROSSX25PqDbiK6FN7qa7WVoMYAAapJgZ6JojvSUmcbZxtGjHuKoUTvTO
	 a/rDkjFsF0jd2bw3scIkzkTYs+ytUzjTLZ4HSXyFEspuk49n6ebJ5wzgbba3QxTOzj
	 JQLSGOwZHVMWC87mw/WRwqGvi2FPKoZ8V8i3fiX4RDiHHKuY3T0lcjtpaJqg2z2CL+
	 HNfeOsvJCWlAg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:54 +0800
Subject: [PATCH v4 18/19] fstests: _create_loop_device_like_bdev() remove
 unused variable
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
Message-Id: <20261228-f_fsid-v4-18-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=449; i=asj@kernel.org;
 h=from:subject:message-id; bh=7kD3AQ94WvPbJj8zgKl694d77WxqpMobn6WJ05QliZs=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqyWb+54svCqJ0vb1ZJYL3YBZ7kmzb7oqY1BS0WvF
 8t9lu3pKGVhEONikBVTZJn70Tj+Xc+MRqvzE2/AzGFlAhnCwMUpABNpjGZkmBdlwyOgxnPadEsz
 u/GeBS+UlE9LnzmiGj3lY9ispsX3bRkZPrm5vtZ5wr7zc4Vam0jCK49wJqVgqRustQVcbiJNi3L
 ZAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Remove unused local dev.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/common/rc b/common/rc
index 1c243e322228..942d3d63e9a2 100644
--- a/common/rc
+++ b/common/rc
@@ -4829,7 +4829,6 @@ _create_loop_device_like_bdev()
 {
 	local file=$1
 	local bdev=$2
-	local dev
 	local blksize
 
 	test -b "$bdev" || \

-- 
2.43.0

