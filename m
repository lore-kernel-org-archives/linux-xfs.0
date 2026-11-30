Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036665;
	b=HZoKUnF2qYz5i/4eJFW8V+vUG3vJ8j1tAmUoNdbzTyoXxGcofLXyVIXDkF5P6hwurohr
	 uP1A+1kAcRsPmP5HUPMSPFFfdFvocOR4+2uI9cevU2yuMv10diwp1RoL7RpJaRfFoMN4K
	 3KoSk5qNIhqA/aerddKEVSLoBZfb8ogrGuZLsMbaJuVr0d+4WneoxRbcrFYboP9/zX+Xm
	 rAUsAh8MP09GEXFCuxYjIQw3b8zZ5ZbbQbf1CC2JCZ3OtJDdWP0DUMbndQBIHOH6WP0yc
	 tXIBAYdgIEQIjBNU0bFHRuz7ipRM3hWCqn2kbvSww60CCPSD3UzoYlusRcgYvRRewew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YplLCDBQFblApjlj6RtmzopjqlpPbV8DuwY9f2dhyy4=;
	b=PFWyG/DZu6LCp8B0Zm2bmD/wWb9bkIghapitGCH9F143M1eHrg1UNkI9EolUhAn9Njy0
	 gp85hs9gb+56Jge5oKpMqw2aYmmvGaZou1UwBeerPyksXhxlqXwy3IHKWnmZrM/8zuwv2
	 Np28bdXIJpd2QF77DayF3+NQN98WZ4ITllHD0yyUsqVdYgRx5XaQGKuy1lz+wOte6QXcL
	 riQFNSL/WqYaWwnPEm8S6EqixxwOWudSqf4Rpsn0DrJeF/HvucPY8HWx4eRi65woh375X
	 SHll1JDFvkC/MBTKDFyFahIuMM8Fg+h4mkazFDNDkYJ7l/3Cg0+ro6w6tw3r+OQ5AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLgZyuE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38CE606A331;
	Mon, 30 Nov 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLgZyuE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274CF1F00A1A;
	Mon, 30 Nov 2026 11:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036664;
	bh=YplLCDBQFblApjlj6RtmzopjqlpPbV8DuwY9f2dhyy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hLgZyuE9QAXQzeDFPyuxL4BI3a33KVRmC3qbfFt6USNAvf5eIN52iczKs1+oI2ROR
	 iNGkf5xxU6nL1OlpY34j8n9EXMWR/u5azCE01UDGazFBZ7zT8UiAMx9HEGb3XB35wn
	 3LC97vsApJWm/M5Hff+SGHnN4f9GpkNZfd3XjE23etcxt/qb4B3dzOc6FmTV5x2Jy8
	 +sFJdJk7CM9XgJ8Kd/e0y3GvTBqGidICfsYH4/Ld5kZVDApqvoKl9pJUV1iDjV/5Hl
	 saDbsQXM41NE7qtPU9Uc/oIPpnWOwbf6mN3Vb4OK+qqcA8hFE5Ya4SzcUsu9AjgYtJ
	 3+RG+FZt6+XDw==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 19/20] fstests: _create_loop_device_like_bdev() remove unused variable
Date: Mon, 30 Nov 2026 19:03:21 +0800
Message-ID: <20261130-f_fsid-v2-19-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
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
Content-Transfer-Encoding: 8bit

Remove unused local dev.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/common/rc b/common/rc
index 4bd83cdc11f4..48aa2373369b 100644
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
