Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418343;
	b=oVqxKSsmKaQXjVfzcymJhwGrIk9crFZJ4ZsREWhN/oIhr1IOgYpTTFjcTcQvNYneDEd3
	 4bXjxEL4aOjqbcT1WdYhJIfV/jnaJnCDEUd3+rrohWAaenxhLvL3UkjjIwr0yzgHiegQU
	 kFhBm4nxE10SbewSJNYecOO2dcA6w51QP6MjknqynhTCT0u4rfOiziI1unqw5aYim8egg
	 vUzp3AdN2Xq6vJVp2GzViPJh9LTNGgcPPZRWnAHp5NWUsP3F3D299ZEN+PCX5XCozRDYP
	 NWVBhPPktw5tx7VkutWzrFowbCJp9nq2jJLhKGeyvF7x1RJV+Q/ZOnsbF3jgSHb/oEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
	b=4hai0qicuIEHAGSS+FuXP+89k/PB2Xgp9gOoBJ0x36uQDys9hw9de/DpXVpBXvgiW7ss
	 MZruLt37pmFiLx6NMzA7iAiSc4AJwnFAbybDXL5qDlv/lH+qCtH5ennpyA1rJxL6moCDe
	 fm4Rd2XiOBY0Q19N60tku3PSIjdr00yfXLyDqtJdvKiLug4I6PZLYd4+ngoK4i7SnNv0z
	 RmuW3iG+eKoc0nmUInrEj1b/qfOZKtWGM2i4dPfBufODvqFLBZHxdoEoFPAWcuIddp1NY
	 sbzBZsZy6EV9d9wHbJuDz+eQrUbKhVQrv9VWgRaepGcwBSVrGGEDDq7ryBCStLkCXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="E86I/LGy";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D6F60A261E
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D6F60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E86I/LGy
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1157579a91.0
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418341; x=1798023141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=E86I/LGyK+qVb1KNdPOWajaSYXUaswccw6Trq//H0Ih5SNxZRIxEcAavt8r/nBzA3f
         BXL4Nk0RXxo7WJabzSyrY+T/Glf8EVzhXRc3UwRCM/0Lh1aAw0F2Kl8BSmlLtEr66xvh
         Gm8T8BtcFlQiRmVQN5n+N49chku/gTcEQ341S0D7VQBTypgAt6t6i3FoE/+WrvsTD31y
         b1LWPkZG16asnUj9DaA2hMGfDB7Uh+iWN6yxd6W31p7eR6b6cSbd36TaAmS2ZU2pVBeN
         MIJH1zNtbMTlsS5/zqKMzfke2hS+S3kzzftjs/kk7eSzHd9waWFtQkMx8RsWutTqWFJU
         K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418341; x=1798023141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=2Nv9JImaWHpqD/rp7pl6p4On7hvkPEccQKyzFUwyj4mooNt+YvyPWqfgG5oNeNz16D
         UvEPToR3kgp0xIe7dz1FpTE4Ed6dilxbtsIDwORQY9HP6jPd8eP6oPEBNZTiNY1LyFkv
         Wzn7dG0Aog+iNzdZJ5cwpzjt1sx/prbwWB9MA6r7I5osF/8lX2IHHupZsKqIhJiHS5vS
         1SelHqN1RgYs1/8Tzu451a/E1NM5u0AKOIHEyHUsoTVNHtL4ttpyH5uoCUUxuvnb2D1E
         wh+ag8gWYH5Neg9B7v7p/yffML++ZJKfeNZCefMBSUHj9nSe2okGaA7n8o5Gd4OBi60a
         IdTQ==
X-Forwarded-Encrypted: i=1; AL+hErF4v+BkW5vrsqpYDoVNg0sb7LG78AqX7jGb13KX5Ha/5fgz6iDDMdHf4yvlImxN44k1YSvURG/XbDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFj/jveRQXxQMhATQODEYHp4ion5iQXtHNqyndlKjXp2s+vQjQ
	ATdhTuoJ/uiI383BgY+Jg0AKb22Euen1szxi2B4y58w9uvOFCNjSA7W8YAKedBBwcaw=
X-Gm-Gg: AZFdTZdNVjQJ/PNbMi5RR0VYp0TwizJDZuIZZ0DQd/nowzjAlNKrvO++UhUp6+FJX9n
	kCZF8I66HOHWYXKl1iJw+bhUS6i9/sgf4EBBOLBMlRuYrbRuQQslIgNV5QHqbWyb4fknPBRGSq/
	QmTRaQSi+FBMiVHSRLlqik5jvTLKxWWGoqgVkKrzqWRwjHBQSBmZp385plE2W5+uKvi0gwJ1qok
	ScxXreNBp9zaUoujKdDjcL049vhU+bcE/oxshKHJtWP8M8s0M9uP/BeQJLs6IfBbKUZVak5eLYb
	q6gBFWZZfHH6j5o0j6vVehBSRyEo7GRXqoz7HOR0k+p+bMY+m8o8ctdtLGYK+tTB9bIoMBgyZ0f
	PS4moUGPr6sVOd60vXJ06sdu0Lzia1qNV7OA5W9DxHdlJc6Mdgaf6Ig76qc9WncQf9WTRMck0Af
	4HpmlkOvzpGWcljjrIbe31DwSwPDgLtNC8gBRSmxxCbYbusw9crWlxhxt41v8ufkDBOuzb4lEEE
	6+PWDgXU4JPp5K6RKUhndawEuRfAQeeKtNX3rqB8lH3C3HOZJ0UZi1l6nSiT3QZ4OFdafF0MTcs
	aic/DCZqs2/lPq0xIqg5pCRjT6bAGN4JFTNZDzUKC38iKuQYNVAQLOHP7FNJZTM1WYW9Zck8rc3
	+ey+zyXy3DCGLyWk=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559;
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] samples/vfs: show the project ID in test-statx
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0

