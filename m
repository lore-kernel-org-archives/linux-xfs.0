Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855050;
	b=O3FxOQJ/sYEZjbYu1PcaftQ04ERzxFDLcJBH2KEWscvPzrGqkYaIP/uzEQobSbrJOCVd
	 E9AI7sG/es80U9BREAmDp1aOImw2uQrAzcLSQGWEBc4xzIQ0VLfUPuvQqD0GScLTlpgg8
	 ZW6XbzojIMx655OSEIN2NlrYteACtlyPSPuEkKemJGPpmhkwEHQFEplxaiGq5iIP7apWE
	 CpBh6Y5EyYap2M05ViPT+xREc8bIVbGkQMEA7RG+p/UzVwTJBXzYbo72uotXMGV/5QEZB
	 XKgs1/8VYzCssdedKJw3mNQqYEmNiDs6xOhRjtIruGcFfddhufeSlTtNl7ivb2UaqEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
	b=KWxP0aIazhbIHPbLDd2Su1TLeF7QOA19ien50qVX3eHUQQyO1+TmslkcFSVethnI6rVx
	 BtZQEV/bTVJtWoEV4ZGokyf6sQBXd9aqTx+2UtlA6kdggxoIGAc0Riax+FZjsqjnaZLm/
	 nJVXIM6Sdq6gvZWIb7j7CeLshyGR3c2aDrZSDHjSMtnGa000r9bmRvBAqb6+/uWfwd6zK
	 5PDL34FqYhBhOKQHKJowcRGdpug+8RTEbwjbT1TOrgzoEVeE2c1npjR3zlZUUdG3SxfTz
	 cdGsiPsoJAET2+dX4Bni8+/6bfIfUB2x6AXQuYjww0lp7I/8lPP4t8JDqJU3blg0Pwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PMqlh2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ED7606A332
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 12:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3ED7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PMqlh2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36019045e9.0
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 04:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855048; x=1798459848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
        b=P1PMqlh2RuTj7riJywub+GG4n8rg6xt1OAZpgfSWxcrY43bXlBd5usFNSfvTnMJr69
         dYIdUoA3U38SfZ6MfhcqYoz/XWcoasqI3+NcdV59yeM60LLcgrkXDnAer3vNtotIjQmZ
         JVW3J3n0ooz2TnoUTe/y+g8+crq0KLAi0cYPqLjtOjyKej3TsU0Q+uEJ7cAQcrk89/5m
         OJn/uhINHV7qwhT0oLZBIy6oFuKcgYVnigSyqoXwhZfcJlBHQ4R/1lGxmvMT30SQM2iz
         zTVOVMEXtw57JnUhhHIZZ5k7QxTbsDDEoWhEowY4onTW2D/Mp4m0VUk7hZEXfLHKb0wA
         cLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855048; x=1798459848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQmLrO72HuTq6GAzQT4I/9BZJp5/3H6yfptEx4/bKPA=;
        b=cEyTV7nCIBzOeJ6dxGREVdbMOFIWp9zpvfekSFzMvzDz/JLkr7/cI7UDv5RtbKav9D
         6RNvEaUNQ4NM9zZiM0kTFnAEVtC4iRoiroZEIk8Ytph476WJyfIhUSCOjdK+eq3LjtKh
         LUYakCXq2wRLlIyby39OqbuxR2FGaAOVh3EELgN67mDqDZ0aH4KqVYSIktaSYbRpMAmQ
         Zi+SoqllGcEmeFgCVhRrp24mvk3Mee/eBTPCi7emUq250t2fkHalGvXL8YySJ+oMLPht
         BNTeVnJrn9g5AW2RcOHyjXArHYJdyqfi4tjBvpm3qgtvSBLdoxK76p0HRXnKI93DTLR8
         rehg==
X-Gm-Message-State: AB4q+uHj8zHj74rqgb2CN7eyBdpNfIRpy8Jhl2Kw5bMWEn9Tl2XYwMmk
	HuQMccYI1o6hY+DVoygbEdGhIglVDtHjIj4URu3J61wRS8YG1RP0IPPh
X-Gm-Gg: AZFdTZfoVvZlnaYaB0nln283F62S7WyC2bFHVJXVvQvwzNYxC4jerWvPKBxh+9jApxv
	b2t98fKhAywHZUjXyVTm/ze2Hp5qqhez2oyY072I1qY/BiQw4cgmkV9/GIjzzErEryYqFSYdUv1
	nvGYgmYT+tNdYUgCV8Zk+a3ysWnceTY40xrwaaifL/Q5/Nq2D7ABFGjBRRX9zr4xiKzF++FlzMm
	/oOFwsAy0TfjtLMMyPSoEX8m0mQ/JAO2SZDJG4JLsztW/woltpgZzLueJI8TlVarLQ27f81ugBD
	lerKahlBUCri1W8zj6J1BLiKwzqiW+xfyLEhTR9FUFTRLeK0ZkMh3NieVJcOS7/3fUIHPz3MVFb
	VIt+c/T7KXGU1V6OCsVZT9qEErJMEBzALZBCtLKUQjjeyU4wy5DVD5Rx3I76LMX0/JaoWfERK/X
	HSItUvJfj7ju8fNgYg28j3AJdLYQCSkmWYAsPw6fn6afd+JgKKsA/hpsFKKMBFv16Bqz1UqS1Vq
	So64GtqvxikLDNtS3kWIL0vH9FtjcdMOSzcQC5bwkUXozSyCdYlhXqm5VwjlKqolDJLuU4EiLj5
	wIdLixFMAYlw1NbdPkJ7YkdCc5Y89OBL2a0SlGpqoasAWZqn+HZmxCVBobGJNfRYpHttdwCDjzw
	gV7FdP1MdXkilf7erNmGex3SEbY8O17VYAw==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr52410165e9.10.1797855048066;
        Mon, 21 Dec 2026 04:10:48 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm172449535e9.1.2026.12.21.04.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:10:47 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>
Subject: [PATCH] xfs/633: check that rdump restores xattr values
Date: Mon, 21 Dec 2026 13:10:43 +0100
Message-ID: <20261221121043.219794-1-moha.bekh.pro@gmail.com>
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

xfs/633 rdumps ATTR.FMT_EXTENTS_REMOTE3K and ATTR.FMT_EXTENTS_REMOTE4K,
whose xattr values live in remote value blocks, but it only compares
stat output and file data.  It therefore did not notice that xfs_db
rdump restored every remote xattr value as zeroes.

Record the user, trusted and security xattrs of the populated
filesystem and compare them with what rdump restored.  ACLs and
security.selinux are left out because they depend on the destination
filesystem, and special files are skipped because rdump does not copy
their xattrs.

Without the xfsprogs fix below, the two remote values come back as
NUL bytes and the test fails; with it, the test passes.

Link: https://lore.kernel.org/linux-xfs/20261218140217.1182904-1-moha.bekh.pro@gmail.com/
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 tests/xfs/633 | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/tests/xfs/633 b/tests/xfs/633
index a389b51..ece80a7 100755
--- a/tests/xfs/633
+++ b/tests/xfs/633
@@ -23,12 +23,14 @@ _register_cleanup "_cleanup" BUS
 . ./common/filter
 . ./common/populate
 . ./common/fuzzy
+. ./common/attr
 
 _require_xfs_db_command "rdump"
 _require_test
 _require_scratch
 _require_scrub
 _require_populate_commands
+_require_attrs user trusted security
 
 make_md5()
 {
@@ -91,6 +93,24 @@ cmp_stat_dir()
 	diff -u $tmp.stat.dir.$1 $tmp.stat.dir.$2
 }
 
+make_xattrs()
+{
+	# Dump every user, trusted and security xattr value in hex.  ACLs are
+	# left out because rdump may not be able to restore them on the target
+	# filesystem, and security.selinux labels depend on the destination.
+	# rdump does not copy xattrs of special files, so only look at regular
+	# files and directories.
+	(cd $1 ; find . \( -type f -o -type d \) -print0 | sort -z |
+		xargs -0 $GETFATTR_PROG -h -d -e hex \
+			-m '^(user|trusted|security)\.' 2>/dev/null |
+		grep -v '^security\.selinux=') > $tmp.xattr.$2
+}
+
+cmp_xattrs()
+{
+	diff -u $tmp.xattr.$1 $tmp.xattr.$2
+}
+
 FILES=(
 	"/S_IFDIR.FMT_INLINE"
 	"/S_IFBLK"
@@ -119,6 +139,7 @@ make_stat $SCRATCH_MNT before
 make_md5 $SCRATCH_MNT before
 make_stat_files $SCRATCH_MNT before
 make_stat_dir $SCRATCH_MNT/$DIR before
+make_xattrs $SCRATCH_MNT before
 _scratch_unmount
 
 echo "Recover filesystem"
@@ -136,6 +157,8 @@ echo "Check file contents"
 make_stat $dumpdir1 after
 cmp_stat before after
 cmp_md5 $dumpdir1 before
+make_xattrs $dumpdir1 after
+cmp_xattrs before after
 
 echo "Check selected files contents"
 make_stat_files $dumpdir2 after
-- 
2.56.1

