Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934866;
	b=StQ3Xn+sNuRDJHZyRiNA5bi7mQ5Mz6Ax6SyVWtH5Gojmq6lzp2W3cq6qJvS4gjhuK0Y6
	 5hiNOHJXEEYi8Hb+XnyabXEJFTawulAMG3CISeZoNcGv/BXGCvCYrXLFPuxDhMlNx9VPQ
	 DR6ucCu8aTvwhgJciTTCMGbOdao9Ij52LC50IuCFnBAMFz99ptNJ7xcCfpXBVzz0HWQkl
	 ZOmlPcyDOUBELWURKg1O+9Y5gQENtwkgEqyMIg2781BNZpEF6CTeTiOpUOzyyg1M0KWud
	 VztBVxZEmTpwzbjVv7fLoQgBGtBpe0gcliF0sOkDLB1+zyAPUoRLeDy3ky/ZN5V9tXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F23+Lkodtwor3O51lhNpE3QyYWU4LZ5iwf70AL4KAMo=;
	b=w7lUaEybcpFVs8fi/y5lW5yCpgbcO0oMn+2trQXaqK19WKTLVvw90hVZlYn8WG+twDfe
	 xMgdR8HJV5IYghEqNI45gaKrtdHrZyBLkK1HkJarDp6oegqNvL6ECv/tI422GnmX8yHZH
	 1W7nU09vOQyaSZZ/OwSrKkiXJl4F5x2GiqmgrUJPy5kH63hBBYxPNavmYDEdH/qCNec5p
	 zgTdfe9DjB5ikHlSigTkmYv6NNdLjL1pakK5BLU2YPoLL6V7+PLaEhgN4Q0HXVAgORoSc
	 1EVnNzPIuolJdkqBo0KwJuoimAwXIY3DgPwxSES9TAhS+dQWLTmRIPFKVXsxlvlyeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaUvfauP;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E6E606A333
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 10:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GaUvfauP
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598afac7ebso99591266b.1
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 02:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934864; x=1798539664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F23+Lkodtwor3O51lhNpE3QyYWU4LZ5iwf70AL4KAMo=;
        b=GaUvfauPhB5j8d7oSwdLURzONlHYpjfaES04vT0t9Dj552Eh6gy+mxZZI5rD5n9Pyi
         wJxYZ+sZbi0nAJive94Ge09RKBFOrbIrCWbslUixlFcPf77YpjeoGJq/BuexaxeJq4GZ
         AFAdrRFpRSOB0d8k+ZhcD2WT7C4ChGVDwVoEWzh4fNCp5h3FAD8p6V+aBR/N24FxsHZF
         KwrETOaIiIjMvl+5e54JUwgodz+Ou6ekCzgnqt/dxJACw6zrhRT94b5OseFgzTKqqZ2c
         WTbD6AGVkh8O1MMXq0UJrZlkV0m/B53zWzy2I5r33c8eEf3UDEeUJOzWB/SUrJjoTRIC
         fwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934864; x=1798539664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F23+Lkodtwor3O51lhNpE3QyYWU4LZ5iwf70AL4KAMo=;
        b=vAn+QuRM/hBFTN3b6VX//SishIZm3Z8vLa933q5PX1jrlmCHKXjgyQ/yzpJk07HJ14
         X2nL7zdnNhMfjpe9LCSFfQgQAyBstaQAsMmIk6FPLc0sWDA6FVrqAkbK4USThbPlUF1y
         WLpbhg/mGKcsdAH5VmCPjijEAHA2bUNn9mA4Ni79/mH28hLKHtHEhcJ0gKlIvERlpO0K
         MUCV3qAFD+jrS9wp0Br/l5UQAzle1LION3GD8E9HElCpyhPY5v9e4uSUewNsHgrRjj0r
         p67eSNkW1v3IqXKr6+pBdH34MIMfhVr+sk2HrHV4Gsof/uykqfI+t/pSYwCy5RzKrIWw
         H+TQ==
X-Gm-Message-State: AB4q+uEfdYlHakFg7VNzFCSt0LF7L95By2NTV75+FUl05kWV4Kxu7VfO
	tPaD1N6Pgg1o4eFEJmQjPZf6q6Im6iRqP6ET3XCZRPUY+8MUJb7TAjQxG4GHBA==
X-Gm-Gg: AZFdTZeO/qdf91CcVCXwkZHbCh/x7WDpWKSMKqETpAiLq8R2mTiKgYbTlqYIhPsQJDp
	inuOT0FGQVbnZKudg3J/YEYk2TPRbFq0iwZtKb28WufoKa8d0xI9ARSCbetdrEntVuupi2g8a6i
	nwoF+/A18HPwTXIeODe2tT4JUBv05NZc1jbh2irxqNkcAfl7yArSHaJ7dXkyz4F80Z+NFgLMi3h
	eSyVhOc3rWmd3TwSXocE1UvcNASVY0RVNxtjtaz7dlFKIWhY32KB9+kuv+oizBDqb6KJEsojxnE
	g7hT1sKpkvRP3hccPe+DfDQiTf4WFYJjl+7s/N15I8JDCMYHCQIri/JGXUg1taT466DtV4VimXz
	31KqwqrHQ03qwb6iosumrPBiwlny24IH6iz3ahL2iHAwMrnWq8vQ+Rm5AxpiEJSZNbUqIdwvGXR
	s2IbtY7R5wrzRAwkiGAA/9ohnImqtZ6K145g4oDSi3oOsoW9i4L8ZFV9cZMHUV56d9cNti+n0Xj
	y9rUZxQhWuw3Kg/C4H2fDtZUjpCtGT4y/9Z6J8xHyeO1CnTQQs9fAYODiC4nXPk5KPiAg8Xapnl
	+gMk66xdYp55w78ef83roquNK8Omu7vZULH9aWNUgAm08zsKoF91tbXo8/tpSaiXBw0/BX0J33t
	4wuta1rLGxFqiNw6QKFCC4f6U7qrL/8uezA==
X-Received: by 2002:a17:907:85a0:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c59ea93d698mr115276166b.44.1797934863770;
        Tue, 22 Dec 2026 02:21:03 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm237829666b.5.2026.12.22.02.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:21:03 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH v2 2/3] xfs_db: fix rdump of remote xattr values
Date: Tue, 22 Dec 2026 11:20:40 +0100
Message-ID: <20261222102041.170454-3-moha.bekh.pro@gmail.com>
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

rdump_xattr() calls libxfs_attr_rmtval_get() for xattrs whose value
lives in remote value blocks, but the xfs_da_args it passes only has
valuelen set: rmtblkno, rmtblkcnt and rmtvaluelen are all zero.
xfs_attr_rmtval_get() copies args->rmtvaluelen bytes, so it reads
nothing, returns success, and rdump then calls fsetxattr() with the
untouched (zeroed) cx->value buffer.  Every remote xattr value is
therefore restored as the right number of zero bytes, silently.

Ask xattr_walk() to read the remote values for us, which it can do
from the leaf entry without a second lookup, and drop the 64k value
buffer from struct copyxattr.  Incomplete remote xattrs, whose value
xattr_walk() does not read, are now reported and skipped.

A remote value that cannot be read now fails the walk instead of a
single xattr, and rdump_xattrs() reports that error.  It printed errno
there, which xattr_walk() does not set; print the returned error.

The bug was found, and this fix prepared and tested, with the help of
Claude (Anthropic's AI coding assistant) while I was working on a
personal project, a read-only filesystem reader that uses xfs_db rdump
as a test oracle.

Fixes: 8c4e704f370e ("xfs_db: add command to copy directory trees out of filesystems")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 db/rdump.c | 31 ++++++-------------------------
 1 file changed, 6 insertions(+), 25 deletions(-)

diff --git a/db/rdump.c b/db/rdump.c
index d4bd0d62..92248faf 100644
--- a/db/rdump.c
+++ b/db/rdump.c
@@ -283,7 +283,6 @@ struct copyxattr {
 	int			fd;
 	char			name[XATTR_NAME_MAX +
 				     XATTR_SECURITY_PREFIX_LEN + 1];
-	char			value[XATTR_SIZE_MAX];
 };
 
 /*
@@ -370,29 +369,11 @@ rdump_xattr(
 		return strict_errors ? ECANCELED : 0;
 	}
 
-	/* Retrieve xattr value if needed */
+	/* xattr_walk only leaves out the value of incomplete remote xattrs */
 	if (valuelen > 0 && !value) {
-		struct xfs_da_args	args = {
-			.trans		= tp,
-			.dp		= ip,
-			.geo		= mp->m_attr_geo,
-			.owner		= I_INO(ip),
-			.attr_filter	= attr_flags & XFS_ATTR_NSP_ONDISK_MASK,
-			.namelen	= namelen,
-			.name		= name,
-			.value		= cx->value,
-			.valuelen	= valuelen,
-		};
-
-		ret = -libxfs_attr_rmtval_get(&args);
-		if (ret) {
-			dbprintf(_("%s: reading xattr \"%s\" value %s\n"),
-					cx->pbuf->path, cx->name,
-					strerror(ret));
-			return strict_errors ? ECANCELED : 0;
-		}
-
-		value = cx->value;
+		dbprintf(_("%s: skipping incomplete xattr \"%s\"\n"),
+				cx->pbuf->path, cx->name);
+		return strict_errors ? ECANCELED : 0;
 	}
 
 	ret = fsetxattr(cx->fd, cx->name, value, valuelen, 0);
@@ -434,10 +415,10 @@ rdump_xattrs(
 	cx->pbuf = pbuf;
 	cx->fd = fd;
 
-	ret = xattr_walk(tp, ip, 0, rdump_xattr, cx);
+	ret = xattr_walk(tp, ip, XATTR_WALK_VALUES, rdump_xattr, cx);
 	if (ret && ret != ECANCELED) {
 		dbprintf(_("%s%s%s: listxattr %s\n"), destdir->path,
-				destdir->sep, pbuf->path, strerror(errno));
+				destdir->sep, pbuf->path, strerror(ret));
 		if (strict_errors)
 			return 1;
 	}
-- 
2.56.1

