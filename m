Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602544;
	b=PDKGEqgIcsTu8fugDLjiq3pxsubNdHh47r/Ae0jZLnd5LQR5i4LdoMbDjF3SjmyAc5Dw
	 zwIv+3901CF6FCSL8OTtzfUvzqcwPZWxjMFzu/XCiKqUZ+J2JG9U0rvky48W0F9z/fPCn
	 ix5GOvBsqj2P0lnHLTgbqWkNcRERy6659RlSpZSGarBa0sWm+/ko+/5czQFm1/XnlXIBO
	 em49w62MsF3IpgZO2y8bA8NfvvTX0wE0mGwmWR60QClS6ovhbCJMBQUIiein+e6A817UA
	 znjCeqA86yyZXhlAu6D8sk1jbY+c1A9mlXPB07C47/k6Vka5heTT1hQdg/uff83Bq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lBU/rlxXbYb9e+hlNfRWnOs3Om7Vfdqh2OwkzOUdrSQ=;
	b=Ld4s/HYLCmvhR8fIfbc9u7KzahVuERfxcerIFdcn6qN1+QZnAwE8+Llu9AXoj/6hwkXV
	 jNxkx2F9lV/HTV+KAT84CaUlVyALe9rHUL172sM3AhVd/7C2S3IE+CE4nWOsI/5Atqr/z
	 napbZrfyoKMgeu86QVkr55J/ZfTlN/0oKifp7CqYS6FfyWr9PZ5egFK0g9x/s84BI4lox
	 EKVYWY334RmiKbeNGdlHzFB5/M1lmqPUILx00mz2e5Cjrpy8ie/i0YTdG/267R4SbSm+9
	 06vlh+AIqbkoEM1iZESxYh2YGfM8S3uZfR6EsaDY+2iDTgyegn9l0bxAqW9kLAfflqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4fK9XU;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9948A606A32D
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9948A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It4fK9XU
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15001175e9.3
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 06:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602542; x=1798207342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lBU/rlxXbYb9e+hlNfRWnOs3Om7Vfdqh2OwkzOUdrSQ=;
        b=It4fK9XUzawd1py9D9bTgjI3KVKfDjplNppD+Br6NstCUHEe0qnjQKkUwAmTiiPnIV
         b1DmhW7jFKnG3Dfj3gCcPHIPCmGRZgT3qChurHSWF9tAlx936jBS6VBlzFJSAxBRblD3
         hJ9i5kl+amI+xCWTqt+DvLNnHirnN8OpyQHgWtMqwhZQZfJ0r8obU1Nv52roh/szxjy4
         whcVDIdZnnq/kn9xt5AITRgqrmfO0WhqUMKpy4g9ab2DrgC0hoDOxH5rU9mOpL1vLDHS
         4A/SHp1Ig3E7g+5jVMBZYyJkznZtSI2W3EIZHhDoCVqYRHH/lO/xgKEdo0rWZiGdEdmK
         aP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602542; x=1798207342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lBU/rlxXbYb9e+hlNfRWnOs3Om7Vfdqh2OwkzOUdrSQ=;
        b=kakUXSIvaYPVldq6Vibedv3lpYOD13T/AsuPBCZs+vc8s32Z+bTUeW6lufrkWuXisy
         t9wg9bQb6LBdNUcYG5p5T6SXXsYUIVRcjohYc7NBtoYZCoEqT+vuq7IGePQ/sM59TcUw
         tqw0hXLHudxkh491eBlwyh6/9R2vqN43fB7Zft/pfx482oU2Eg18funs4i1CscVxL6lE
         a8FABxbwOHWk0FGL0LvMJft+ufmpz3tFotOq1ZhCsm05LwvKeljuv2nbwJhmMzkXvaHj
         LhjtDQpkqkVNUyvJIqOnUaucT/b4lVxp9zOHQJify8t7vovQMrZzwvyPM5JQYB8axnDX
         rs0A==
X-Gm-Message-State: AB4q+uFZcjgbqk6Mvr1xsxfqKS1j59iS2jFjMR7uvKB5gSozTa6nRLwI
	CiV8u3caBq3zVSB6r86weylw1QXLToF1CoboUhXBwC+hwpuKOrnjqRa5DHDH5g==
X-Gm-Gg: AZFdTZeSqzu9h8U8f5vI0ccPnFhdOTe7cXw/ALvfVmw78e7HSTwhjVWi/YA8hg+D9zD
	LAEC25NY2DHw4F0sEjA8g2E6FLm48328LKAXiVaPOoywcD6tGBuwSieBroI8ZCIs7gEQLsMar4/
	6JCw88ftJkT5nQc10r8xoy588Ep+HxYd9aEFzD3Dez5CcPExB1WijFKHIQf2B9E0xGWFEXb8fYF
	4q+Hpza2etSE79o2valQ1jQEdT2jTRbuWQ+WHmhsT23BGGGvz6v/76GiGhTqefe2rglfUx35i2A
	7NQWA08iz3S1dLvLz4ZQhMR5qo1SahpTvN6FKWuUtTCG1bAB7WdHKHuz06aL62unbIa49IWgBy5
	6O4dEsjnuQSQ9lM0uA3vG700kzFjwxawGZj72zYkRd/evkm2tHOQFXFiHhKR+mxyrwb4/67lXPH
	oEqvYSkrk8kpMwQYrwf8DdP+NP+3TJd9c8eVSkRl/qmHtbsEzomgpAlbjJfapBgnDDBa0XT0PFl
	pRQqYiGKXuWHR0kkdRaHjWsCrEuwIR5oQ553MjMxVIqBsynHNu9Z4YrFWTmKyz1dlu80Hr+MTzI
	Rby1uVRKXxlacLF4V49vM3fD51h5mCYV7MQJKEEpvfHDOT2FWnBeJXUJHUghKD0aKQaathfSL/I
	6ZGlk93c4uesRS9PvE7frOUdQlXiUhdnbdAYg89OPKSGoSGX1dIDpiEY=
X-Received: by 2002:a05:600c:1989:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bda5ee16a0mr40568315e9.3.1797602541657;
        Fri, 18 Dec 2026 06:02:21 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4adeeeasm31570665e9.3.2026.12.18.06.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:02:21 -0800 (PST)
From: moha-bekh <moha.bekh.pro@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH] xfs_db: fix rdump of remote xattr values
Date: Fri, 18 Dec 2026 15:02:17 +0100
Message-ID: <20261218140217.1182904-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

rdump_xattr() calls libxfs_attr_rmtval_get() for xattrs whose value
lives in remote value blocks, but the xfs_da_args it passes only has
valuelen set: rmtblkno, rmtblkcnt and rmtvaluelen are all zero.
xfs_attr_rmtval_get() copies args->rmtvaluelen bytes, so it reads
nothing, returns success, and rdump then calls fsetxattr() with the
untouched (zeroed) cx->value buffer.  Every remote xattr value is
therefore restored as the right number of zero bytes, silently.

Look the attribute up with libxfs_attr_get() instead, which finds the
leaf entry, fills out the remote value geometry and reads the value
blocks into the caller's buffer, the same way the attr_list -v command
already does.

The bug was found, and this fix prepared and tested, with the help of
Claude (Anthropic's AI coding assistant) while I was working on a
personal project, a read-only filesystem reader that uses xfs_db rdump
as a test oracle.

Fixes: 8c4e704f370e ("xfs_db: add command to copy directory trees out of filesystems")
Signed-off-by: moha-bekh <moha.bekh.pro@gmail.com>
---
Tested on xfsprogs master e02d0a8efd81 and for-next 29ec67f10fc0 with
4k and 1k block sizes: before the patch, remote xattr values (5000 and
65536 bytes) come back as NUL bytes; after it, the restored values are
byte-identical to the source. Leaf (local) values are unchanged.

Reproducer (no mount, no root; a filesystem that accepts 64k user
xattrs, e.g. tmpfs on Linux >= 6.6):

  mkdir src && echo data > src/f
  seq 1 40000 | tr -d '\n' > pat
  setfattr -n user.small      -v s                      src/f
  setfattr -n user.remote_5k  -v "$(head -c 5000 pat)"  src/f
  setfattr -n user.remote_64k -v "$(head -c 65536 pat)" src/f
  truncate -s 400M x.img
  mkfs.xfs -q -f -p file=src x.img
  mkdir out && xfs_db -r -c "rdump /f out" x.img
  for n in small remote_5k remote_64k; do
    getfattr --only-values -n user.$n out/f | tr -d '\0' | wc -c
  done

Expected 1, 5000, 65536; without the patch: 1, 0, 0.

 db/rdump.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/db/rdump.c b/db/rdump.c
index a0177e5b..c2d26bf8 100644
--- a/db/rdump.c
+++ b/db/rdump.c
@@ -375,8 +375,6 @@ rdump_xattr(
 		struct xfs_da_args	args = {
 			.trans		= tp,
 			.dp		= ip,
-			.geo		= mp->m_attr_geo,
-			.owner		= I_INO(ip),
 			.attr_filter	= attr_flags & XFS_ATTR_NSP_ONDISK_MASK,
 			.namelen	= namelen,
 			.name		= name,
@@ -384,7 +382,12 @@ rdump_xattr(
 			.valuelen	= valuelen,
 		};
 
-		ret = -libxfs_attr_rmtval_get(&args);
+		/*
+		 * The xattr walk does not give us the location of the remote
+		 * value blocks, so look the attr up by name to fill out
+		 * rmtblkno/rmtblkcnt/rmtvaluelen before reading the value.
+		 */
+		ret = -libxfs_attr_get(&args);
 		if (ret) {
 			dbprintf(_("%s: reading xattr \"%s\" value %s\n"),
 					cx->pbuf->path, cx->name,
-- 
2.56.1

