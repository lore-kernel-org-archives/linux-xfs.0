Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418487;
	b=xhP51DNWuL+y7Z+7mPZc9eXarSZlSDr2f8Uw1YSnoTrfsDlbCk0w9DmYwyLo3R3LWSEF
	 kYwDIoSX7HkIvSOO1/+rywB9bVquRPd7rsvvqmBXNYjXtNdDd54ZzuSFHt6b82nbvGEsm
	 de4ScYRODasfMqgt5u39ULBEqiHKGkZOAQ+SqFg0W9fbzd/ZFNlNzBtesM7d7BZZ727B7
	 6jgMPU7NEXimucTP7eq0r3Xab/EtFpw+SIAFdLbuEaNemrblUQoxPl1tjavG0k9HPq82k
	 xq9Hz44AU7CqF+zz+ZBHTm/zOkuqoD2l9ZurPv0PIUM3KjNtCvs8ROt9g7udV7okrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
	b=ZrGn4TE28asE/PtbhCUwY4bm0feOrIwTunTXpKsMbGLf/lln6ICK0kExlYsM+PaMR6cr
	 mBMexdGYIp4rOPrUa84+trby+BIQyJvWVC23wMzUz9lscZz33viMAu3GTSyVc52Cc3o+7
	 nP+PNW5nqTINVb6qWoByFtfk+A72mAAlwV4spiI1dfJm7I2vWGt0ov0wcaxyKA5VpimR7
	 kIcaNmwehlozFqDgovg0N8MnT63REnDCBfeqyvjEcKdNBKqdvPJmhhthuehtL4FcufDk1
	 JxOD6J56dGprPjOnWKNFJ8hjrJXfiklTgedU8ZJOtH2DBVJeLCntqicfJFyPVwmxNlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD43D606A68A
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD43D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so822681b3a.2
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418486; x=1798023286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=bpTwM6YMziUd0eT1j4Z1/gpi39UwINl944ADAU1+7vmtXVRR24q27L61PWAbi1Tifk
         16vOWKYyqmEfcjRsj7fnU7ure7PjVjZ4XHew2b/m5yJJskvyIAVXtRZE2k7Bzd+KWtj7
         yGXcMD+/r/h8PvIYy3htbUEbSe7xX7eWFhcCn66z5ZRl5+6VUPosgVNEE6SI5TTrtvYp
         FAT31rFLFgIe6gYYiwpWL2DAFzv9egZmRrMJ4XZgh9qIFl6JiAhmi1WTfqnOcmfRZYNf
         uR4SfOPvsyFNzECMAFzGvk7h0dvTaPG5yX2h1xTA8O7xrOqd43EY6DxFlIDNZ4cjOkC0
         wh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418486; x=1798023286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=iYOJUKxbyRq4AzO7xcphE5F407vENzjxwPa9gf9PftE08cdx9wt2Uy7vw5farhblnd
         EVm9RzenZjGWq7uFUE9FwdIFgdDVOZYID76Xpb2Q7GUbtQtAYE3Vtrc2u5NOWUXMRX4M
         l/Rjzz/rDcI0UcyH9SXdVTJO57TCHKTZTBUdeHmXNJWrboyW72ADYKZH5DccKEQHiqDv
         vDRtQW5RjJ5skK4OkxYcvXUL1ZD8E0CMY5tlGpAJRLykRqRzvHXXv74RQGcxoSZrbMcK
         UwjMNYKfMY4+KYn4HPrjX5DCKTWk6pU5e8SK3AX/5YJxqXcyR9XhVUO2Pu79AdlP5NUq
         6SHw==
X-Forwarded-Encrypted: i=1; AL+hErEhakOXwcoL5ck/dW0WeqDHiFze2BjVlqysRK66tpQ2+U9RFvNjZvBekryJwG9I3q/QKUkqyEyHsGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmIsuFxdz0NsmWyFvAoTT1SD8EuHOidBZGGxuODtuPpgKKj7RL
	CQYSy6tAZ4ohwCtgABxgn2qQpLPePkFIUxwpxFAMudjfEQdJrLPIfsbaytlW4DxxKpM=
X-Gm-Gg: AZFdTZf7TcXzTO+3WfMKnISom6gdn6RfKcqAve+wlqv/WxFkKT9QqYsqmaHuKxfxgQ+
	FsuOAYeBkEb6Ws8rQgJ+0agYGoQHelV6DFBxFsD2ho9hgcuXeVWXpUYju6PkHci9pfAmV6fhEbs
	qtapdqeoMjWA2zlwXCW6U9uMPbuw/Nce7VnzRqH7sxSPY3zgUdK3bYYJQI2XDt3B0qxJFjkA0kr
	SwaGMdYkMuBCis7LbbD2OlZSSs92ks+ZeR8sVLao9jfh27tuGeqo2bOLOFAD7jE9kaZzJ3vzTMx
	QLWLZ4X06n/1qvDi6TAvvm5fiGTbWONdvbq+7wfqEtzUzXi1e9/yUEDi821Nn4BrrYcx7ZEjjSK
	2amDjEi3Nor8wAePLHQnVs9v/yTvpUw4Kj0VpVLZHM+iMHrsoUX6ZzjaHqAis+bxzbtZYsc1jgw
	vhY2S1ZhJ4c+QUPZomMes2Ak28BmD9benkE/KpeCa/tx9QaNKeKlX1loNax/rC7V4NdHVfhVUq7
	oVRnlQsL+m6n6lH4bvHcH5IvABCmJkTqVgDz+zYQhKGhvEt+v5soMLQfuP/8UMtmb1QulXNaHeZ
	ZcRJ+LwYSskhaHGS3PxWDU2o55YuCao2bDOA3MyVshmas32uEiD7hQ1P0NM5m0q+Yh9mTsw3cYM
	UXXFADg8H4MvyMMM=
X-Received: by 2002:a05:6a00:4506:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f0a3906493mr1481973b3a.38.1797418486021;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 0/2] add a test for statx() STATX_PROJID
Date: Wed, 16 Dec 2026 03:52:35 -0700
Message-ID: <20261216105434.1376465-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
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

Add a test for the new STATX_PROJID statx() mask bit and the
STATX_ATTR_PROJINHERIT attribute, posted to linux-fsdevel as
"[PATCH 0/5] statx: add STATX_PROJID to return project ID".

The first patch teaches src/stat_test to check stx_projid and the
projinherit attribute.  The second adds generic/812, which sets project
IDs and PROJINHERIT with xfs_io, and checks that statx() reports them,
that new files and directories inherit them, that 32-bit IDs work, and
that the values match FS_IOC_FSGETXATTR before and after a remount.

The test is skipped when the kernel or filesystem does not return
STATX_PROJID.  With the kernel series it passes on ext4, xfs and f2fs;
it fails on all three with a kernel that does not copy stx_projid out,
and is skipped on v6.18.  generic/423, which also uses stat_test,
still passes.


Andreas Dilger (2):
  src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
  generic: test statx() project ID reporting

 src/stat_test.c       |  12 +++++
 src/statx.h           |   6 ++-
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 4 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.43.0

