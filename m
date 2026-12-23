Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025992;
	b=UeIt+D0f7HjVEkZsmmQpcdb3UOzAa8rgTv+vS981g3Gf4AYXVYPIu9fxWp1hPaCLBGPy
	 ZXu+389gWDlyrke4VGNwkZDZ3VR+yYIL3qB0qLKw18hf9G2MKLAgw1irvGrMkdHLhDdw2
	 M5NICNjzbSFOVbUJZ3uFq7JoBiMTpmkL9uPbHDzDKbcHQTWnRQ70/fS4zZIiFYMsoxgEw
	 8NUyGfmbn2igyf9Y/QA89OAPcS1kNyy/diFa7O1AC6Cusha2pC2KeKd4NBj1pRvfWPpXc
	 f5JR+CuBD+aGdu0AClKMsGV30Ak8AMHCjxIbHU7jDRF5ytr+kljSLLsmDV5TYskRuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025992;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aEozvyUdFTf64UP5H6SLwKhmpPlLEzvV4kP6MK6wKOs=;
	b=fE/inQgaLBoEYD9fc4fW9uZrA+daMNmavjJFoa94o4f0UVijC6Q8MqXULR0bq08IW8G4
	 Xz9W5uy6uSW43UlTeX1F71nFAFFE8O0GA5UNOR6GG+jesV0ZejSd32pOLeT0PPY6JUm5u
	 AY3RnQwI8GQfdKaH0/LvlfplRvlP/EkGHlXB0y/9JKLpob+jpP9dj7nKxHql8A+/Bw2xb
	 szNLJno7iRgK/ldVSfSVuHxAGiRGqc6t9rONQxrC5grD6FneSwfgnlsgLGdPzdx0bgvzH
	 h8+7YElU5knoBGLD73TF2DbRAPQ8+yTIQP+R2AD7Yaw9yUGBwZIeV7D5RO/XOJN/veg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=lr1+vPVn;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E69606A336;
	Wed, 23 Dec 2026 11:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=lr1+vPVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798025989; x=1798285189;
	bh=aEozvyUdFTf64UP5H6SLwKhmpPlLEzvV4kP6MK6wKOs=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lr1+vPVn39Wxj8Kl2t1Pa05hOaSx7F2tsK/SC+fT+KqHO1A2MiYEwYZ01N1yUYpBa
	 RC9MLX4OXHTmQbcovmUN/8x0cU4xWyM/h3iRA75CQLhdHj3L5JCipWAFzjOVZtHlZR
	 oRCLCARfBlmVPZglOVkdbbY+lMvgpw5klr1whfqWAFEystDWVvj4TZRQAWh2dlsApu
	 13bwW2EArf+CuwOEBS+gf/2hvO+lvOra67ojwKQhHFxPWSZAxCsmD4Tu5+peTVEhUU
	 HTwOaeBZbDtalQBLfj2QmNvLu8t/4H+G5P40PY38EZoi0xcPLM+8yunIQF8G+vqtKP
	 6r7M9Voo4iEOA==
X-Pm-Submission-Id: 4jvVQp1j98z2SccQ
From: Miroslav Cimerman <mc@raidlab.org>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-xfs@vger.kernel.org
Subject: [PATCH] xfs/006: actually test fail_at_unmount
Date: Wed, 23 Dec 2026 11:39:37 +0000
Message-ID: <20261223113937.210826-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

xfs/006 checks that fail_at_unmount stops the retries of failed metadata
writeback at unmount. But the test also passes with fail_at_unmount set
to 0, for two reasons:

 - The test loads the error table with a freeze. The freeze writes all
   dirty metadata back while the device still works, so the unmount has
   nothing to retry.

 - Since commit 4f929ebc5928 ("common: disable infinite IO error retry
   for EIO shutdown tests"), _dmerror_load_error_table sets the EIO
   max_retries and retry_timeout_seconds to 0. This undoes the
   retry-forever configuration that the test sets up first.

Use a sync instead of the freeze, so the metadata stays dirty in the
AIL. After loading the error table, set the retries back to forever.

With this change, the test hangs at the unmount if fail_at_unmount is
set to 0.

Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Found while following up on an XRAID bug.

 tests/xfs/006 | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/tests/xfs/006 b/tests/xfs/006
index b9816051..59edfb82 100755
--- a/tests/xfs/006
+++ b/tests/xfs/006
@@ -60,10 +60,15 @@ _run_fsstress -z -n 5000 -p 10 \
 	       -f rename=1 \
 	       -d $SCRATCH_MNT/fsstress
 
-# Loading error table without "--nolockfs" option. Because "--nolockfs"
-# won't freeze fs, then some running I/Os may cause XFS to shutdown
-# prematurely. That's not what we want to test.
-_dmerror_load_error_table lockfs
+# A freeze would write all metadata back while the device still works, and
+# the unmount would have nothing to retry. So only sync, which leaves the
+# metadata dirty in the AIL.
+_scratch_sync
+_dmerror_load_error_table
+
+# Loading the error table turned the EIO retries off. Turn them back on, so
+# that only fail_at_unmount can stop them.
+_reset_xfs_sysfs_error_handling $DMERROR_DEV >> $seqres.full
 _dmerror_unmount
 
 # Mount again to replay log after loading working table, so we have a

base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
-- 
2.53.0

