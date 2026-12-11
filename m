Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000948;
	b=2fo9jyE+nDeb8JNRVp9UMQTzujLxaN19wiqrl63vfzrsWf9zzfl1zgkD3tgzMS/sTaGe
	 5tf7ScOj4E17MXbIHDE4SUfokYHZhsIOSq851F1hiN/LaiUKuCExTa5lOR+nBd2MX/IkU
	 iRi1CXfXL2uo1kY4fZhAw8Ia0oqiNP7vNf9fLCGiHnnyjuKHbEnJByohgGBzjuClMWU7F
	 G/CmMdFQBVfveuqRoI242zKUwNtl/ckAcwgV4BhYcGXBlWiI0JgIE1vGU3jpFBizhz8j3
	 QapA4iZNc+8hZiQ8gYyDMvMN3HAlXDYi7+cBBGdbXNdEOJYTn2Gwy31eCdBYyyDFXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pRq20p7MXi8GWAUF1TgOzehXdHd7Ag0y3QBGv/p+Lz0=;
	b=Ab5mYFFROrDwZOIjk6lnr7YA52hWeA/DozY+yJD52MzsUSd40DmtZ7ZmMWfRZzYvs2Xn
	 XJ8UkrJXcNmayP0sSIDKIV4Qvel00IXLEl6jiU1io+6tmmG9hdr8V6GjwoSbJfvQumvW7
	 9n1unqkGSHM2ep2LwF435p53jNtKF3qe4xZTlXMXVtfQ0WdN04E9uCTvL3u0BGLJBACMb
	 15tK9ahc3s+/WOhvSfAcevRiRGXspjAymAJqajnqz7JgiGhXpCIpqo9PBWLwfm2lAGLHZ
	 qkuJzT2kTd0jIVUkSeVAaBgRlD2MjU7Nxl6y4aAbR5zc4CnuraXFcyNUa7BGFO4cIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et7zQURz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55215606A31A;
	Fri, 11 Dec 2026 14:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et7zQURz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC781F01565;
	Fri, 11 Dec 2026 14:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000948;
	bh=pRq20p7MXi8GWAUF1TgOzehXdHd7Ag0y3QBGv/p+Lz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Et7zQURzZxfFifuaCTVA/+umUpzB6SqZS/Fqzz3lt2GZpBg4KTuK1MeegJrCbvpeI
	 yg2JK2T2w4fxKELwD3LLxwDHPUFATApuoQUgWbruQFD+xH6AsKfhqQFxvCBmnd+yQ+
	 4z3OhVm4a3SMqNrkONpMulfd4C5YwBlHR6fWDSkLGVZMDSxOImH+cyA1UX7rirpVRx
	 4tuH+vGoTBH40VrfYloFDm29LSNGdrk5LQ7Z+28eD3ZQ9o7nYbv4+/vOXJt0exgxiU
	 +zWmPxt72oXGSqxOSmJS3qTOYJEyFK6RYFWtakZ72a/Kwteps5gSzSLi4zI6sQ8noy
	 8J+lLOrcrdeLw==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 1/4] check: add long aliases --iterate and --iterate-while-successful
Date: Fri, 11 Dec 2026 22:55:31 +0800
Message-ID: <20261211145534.3138580-2-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211145534.3138580-1-zlang@kernel.org>
References: <20261211145534.3138580-1-zlang@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The -i and -I options iterate the whole test list, but their
single-letter names don't clearly describe what they do. Add the
long aliases --iterate and --iterate-while-successful for consistency
with with the --loop family of per-test looping options that will be
added next.

Signed-off-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 check | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/check b/check
index afe855bc..f87a0cfd 100755
--- a/check
+++ b/check
@@ -62,8 +62,9 @@ General options:
     -b                      brief test summary
     -d                      dump test output to stdout
     -h, --help              show this help message
-    -i <n>                  iterate the test list <n> times
-    -I <n>                  iterate the test list <n> times, but stops
+    -i, --iterate <n>       iterate the test list <n> times
+    -I, --iterate-while-successful <n>
+                            iterate the test list <n> times, but stops
                               iterating further in case of any test failure
     -l                      line mode diff
     -L <n>                  loop tests <n> times following a failure, measuring
@@ -389,6 +390,7 @@ parse_check_args()
 {
 	local short_opts="g:x:X:e:E:s:S:lnri:I:TdbR:L:h"
 	local long_opts="fs:,exact-order,large-fs,extra-space:,udiff,help"
+	long_opts+=",iterate:,iterate-while-successful:"
 
 	compat_old_option "$@"
 
@@ -466,11 +468,11 @@ parse_check_args()
 			fi
 			exact_order=true
 			;;
-		-i)
+		-i|--iterate)
 			iterations=$2
 			shift
 			;;
-		-I)
+		-I|--iterate-while-successful)
 			iterations=$2
 			istop=true
 			shift
-- 
2.56.0

