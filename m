Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934867;
	b=m40H7nL4VFmkcYpBNuxfwOJ070B6mSKOCnUmhK49fWl7WNPY4JAuWEiG51DTcKI+BNh5
	 toTncfHSljacy3Z2icnHC/NjbZkSFESSH9YJXiX5hbebNkrjGB+MgpTXyaL54qKO6VKdl
	 s2/HviVMnuS6T3/59NefvEK29g5JTPcHWkUwb3Xj2RBXKgkrWK+JoKq1Iyq4bZFQhXBYo
	 1JuJupxCHbY+hY7MBRfhGvnENkmF+aFc/CpwLPvgBMHnwh+mIaG/tngE7THZ+XvA/lWb6
	 jSu13HqmoBR0rdpjr0Ny9YA99DRCpr34ILqHEfDDyGHAX18YR7CluJMUx9a4nkg83fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6n6W1VdERZ3GsSz+R2dHw4cu7582Ks99FR3sJMww6wM=;
	b=qoq9vnHt5YSXxM3Rb+CULwL/arzzeOuKTGOBXMfcAFJWHVT5m4TFsobMGZvmY+doLtvS
	 4V2unc8F8s49wyZnIWDu6aHJnIWpGlg/1r58wD0z5po4eygcpK4QThPoFto17GbryaLZ0
	 iPk04aB1IlA/UtyZWdbuV05yw1NmRZXMCXWxAmRNtfx8lqkj6f2if7Q+76bfrFx/vN1oq
	 fmckoIV0URaDD8Sm7gP66qFBI0CYa1Du8FCcmzZbJF7IKmc2B+2zhvuJOcFrhU/8aLsAg
	 zM8GpyRjwLpxCDTWGuhMf4wEnC/ZtbhPQLRtDle7ObqhTOf6K1Es0XvHjeOrsl0SlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJTVKaEh;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8308F606A33B
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 10:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8308F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJTVKaEh
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so100736066b.3
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 02:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934866; x=1798539666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n6W1VdERZ3GsSz+R2dHw4cu7582Ks99FR3sJMww6wM=;
        b=xJTVKaEhS0Q6z77U2IrBTm6tS+x6AJiZ5FbausTKKVsYaPoq+m4Zb+e1KOq4BWC5AV
         JSxxAXcv0B0/JnndKFAPXF0koXcQYtma0uR5kx3Qf1KUiTNEHUP8Rk2/LgkZxgFrS5qx
         4lFkmo7evK6RJH3xdZcEmhoCM980Xg8qz9M2plc+1jgQcTqq4TWiseWPy6T8LgaLrbcj
         kB/NXqUp8cZz7Thxw7xJjsvZCIxOvqeUCx923QRS4rYnmUcS5uqvBQYrInXkhmE45OQX
         HN2Mam1P1nMx1Fw68WIP+6OFz3vT4Wp2M5nxJEhMisS7YuSGuDO2B+hKM1kPsLK5TTW9
         F3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934866; x=1798539666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6n6W1VdERZ3GsSz+R2dHw4cu7582Ks99FR3sJMww6wM=;
        b=WrX7/Xq2VdP1Ccv+8P2plLedKdBqPnR1K3PlMMZZKndAv/mqWZIkDOT9I7kAxU487W
         DJ1QvsrCbRCAs4UXJI9Z4PPWEYnBOprDqikgTJZ5at2QnqaDzJhOx+PamkPJ5jm64TYZ
         2supGN7i44ubOpBDk0g45rQ2cFS69nwPT0btflJEmu0V7PK/YRuogio75ZKYcVelL7rW
         kFiDEIZwxfakjJ6sftWSvyNqECdjU4bfGGbu8OjlqLXNj0b/6A1ByRDy6lMZDtHEMdvr
         dLsgWQc2CoNOBNw3tXDrODXF28T3o4NuW2idL60XsOnn3Z18i1LUAo0n7RoJVuu4B3HX
         FhAQ==
X-Gm-Message-State: AB4q+uH8aZTXKt7iLNqNvCTJXge/zv1MqqUFaYRbYiJ6yvXIy3gEPLDb
	lwgKIoMuXFYg5eZIhjvYJa4UAQkwQvHyTacAt0N7o0XBTfbHQB/fwozri3G7Rg==
X-Gm-Gg: AZFdTZe//P5g15AJ0nJHVgrz0nTCJFezPsngUC+SiZXxg/KaqNmlaI2kiZJW10lvac4
	P04IVW8xc1wMe5YD1dSQQcMXe+qF9c1WX1OEotvo7U/6aR/iwlZexw9qA8Raijpr3zCWUC2HJpE
	SZkQLGRQkbUPx6NZvN//Z+W9724DKD/Z8Zbs7cTnvqlD/yv3jZJttjz4re5GsIUYk38r0uz+NqZ
	1CarWzKDMxdj5umkQCEW3dk3QMNRCW+EUHp7jJ4ab7dZiJDtFGDiTUIWrskR0a2Qdkswg+Yaytu
	hD2OpIFWprFvyda9UUimsu7lmUG1qSWDX1txJaVkBIylX0JsuNLsA1lk1cRDt2D2+QLZmVezGT6
	lSS8UNYwyH6SfahBJJsxC/a/1mWCP/m/uPO5/w7+lLStvIhBAR8qzyDAk9ni56iu5boYMywB/VN
	JxS9JqvUakfP51/ndRm/7df/F1hc9khUqhOTbfPjpBbipaI1yy6MWNXQvE7cBOk72kkLNqRaNig
	bp4bgetWd/dIJ1YEKoSCi33ZK3ZOvl3UIU7cXkKnqdWOxshRis5BJjfq1DeBI0bEfeorAxIa1qh
	svpFSXkjqN6PJzDzn9AfdZYRippkhVxikOfC8ADbMx6o6tJaibOMy5z//DPn2ltzmLm4AfRiIU6
	dhRTTXi5z0ilTgUuFTwIBaUi9PqU0O2bvBg==
X-Received: by 2002:a17:907:7904:b0:c52:590f:5919 with SMTP id a640c23a62f3a-c59ea803c29mr102073766b.13.1797934865720;
        Tue, 22 Dec 2026 02:21:05 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm237829666b.5.2026.12.22.02.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:21:05 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH v2 3/3] xfs_db: use xattr_walk to read remote values in attr_list -v
Date: Tue, 22 Dec 2026 11:20:41 +0100
Message-ID: <20261222102041.170454-4-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222102041.170454-1-moha.bekh.pro@gmail.com>
References: <20261222102041.170454-1-moha.bekh.pro@gmail.com>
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

attrlist_print() looks every remote xattr up again by name with
libxfs_attr_get() to print its value.  Let xattr_walk() read the value
instead, which removes the second lookup and the xfs_da_args setup.

An incomplete remote xattr used to make libxfs_attr_get() fail and
stop the listing; it is now reported and skipped.

Prepared with the help of Claude (Anthropic's AI coding assistant).

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 db/attrset.c | 42 +++++++-----------------------------------
 1 file changed, 7 insertions(+), 35 deletions(-)

diff --git a/db/attrset.c b/db/attrset.c
index 73b38792..88605eb9 100644
--- a/db/attrset.c
+++ b/db/attrset.c
@@ -696,20 +696,8 @@ attrlist_print(
 	void			*priv)
 {
 	struct attrlist_ctx	*ctx = priv;
-	struct xfs_da_args	args = {
-		.geo		= mp->m_attr_geo,
-		.whichfork	= XFS_ATTR_FORK,
-		.op_flags	= XFS_DA_OP_OKNOENT,
-		.dp		= ip,
-		.owner		= I_INO(ip),
-		.trans		= tp,
-		.attr_filter	= attr_flags & XFS_ATTR_NSP_ONDISK_MASK,
-		.name		= name,
-		.namelen	= namelen,
-	};
 	char			namebuf[MAXNAMELEN + 1];
 	const char		*print_name = namebuf;
-	int			error;
 
 	if ((attr_flags & XFS_ATTR_NSP_ONDISK_MASK) != ctx->attr_filter)
 		return 0;
@@ -733,31 +721,15 @@ attrlist_print(
 		return 0;
 	}
 
-	if (value) {
-		printf("%.*s=%.*s\n", namelen, print_name, valuelen,
-				(char *)value);
+	/* xattr_walk only leaves out the value of incomplete remote xattrs */
+	if (valuelen > 0 && !value) {
+		dbprintf(_("skipping incomplete attr %.*s on inode %llu\n"),
+				namelen, print_name,
+				(unsigned long long)iocur_top->ino);
 		return 0;
 	}
 
-	libxfs_attr_sethash(&args);
-
-	/*
-	 * Look up attr value with a maximally long length and a null buffer
-	 * to return the value and the correct length.
-	 */
-	args.valuelen = XATTR_SIZE_MAX;
-	error = -libxfs_attr_get(&args);
-	if (error) {
-		dbprintf(_("failed to get attr %s on inode %llu: %s\n"),
-				args.name, (unsigned long long)iocur_top->ino,
-				strerror(error));
-		return error;
-	}
-
-	printf("%.*s=%.*s\n", namelen, print_name, args.valuelen,
-			(char *)args.value);
-	kfree(args.value);
-
+	printf("%.*s=%.*s\n", namelen, print_name, valuelen, (char *)value);
 	return 0;
 }
 
@@ -833,7 +805,7 @@ attr_list_f(
 		goto out_trans;
 	}
 
-	error = xattr_walk(tp, ip, 0, attrlist_print, &ctx);
+	error = xattr_walk(tp, ip, XATTR_WALK_VALUES, attrlist_print, &ctx);
 	if (error) {
 		dbprintf(_("walking inode %llu xattrs: %s\n"),
 				(unsigned long long)iocur_top->ino,
-- 
2.56.1

