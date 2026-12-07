Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614053;
	b=3GpOFAZ4e5qbpIfMmmPLXUjvBjXGLPdQx9Vjo/2Y1Bm12XM9IKiBONkncCLqyUyr+tB+
	 gBMarCBJ5p1TPjEBDnfN8p7qqlVeUAdjsZM7rLvGdHBD6FpEzEGIpd4pAAR8uFYUIKjOG
	 tamRIxYebNzF6C3FWJRR7bYviS8svoRjjkCkl30ZWXz2e/+E3RvmEc4Plk6mg+LV48UFX
	 2WVdnR/WStzxp4aFdFa1jgAvb3kzoPHYW52XSbfNZKOzXWQmCr4WTTtpou/lcKDICYfoT
	 sjk3pCB0o3A2BYzE0cqn5aKZ/ZnNtDnHgh8Ik/WV7EP1HOyWFDnqWwu+0XzdzslwBjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
	b=QmBBWOR4TFp8tg636ltvaAwwi21EQiY9gk9tzNFINahuqCKv3VScFj7FY5MpJHUQ/gJm
	 +Z6JF2u8R/vre+5VbGk6xOzTNnIBWqRwD3M2j8Ryxy/f6Ipwz+VVDRaV81XdapBLeNBe4
	 M4n1/WF/sw1h3scyEoOif+A1o8aLExwxz9a2h1rMqXY5JTGsMF/E/fC5NWBVtAF0beyo6
	 xfoRtLfyiXTEXU28nMj6PKFKuoTNP6WPQtrSArQuRmYC1wVuMzxhIjTJRLXbCvSdq4a/R
	 OT1/n41IMOMvK6nqMO10Hrg8OqpGFtSN049UG7m7/IQd7eRGbCz5Ya/gW48yxPKI8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e5GIHWfX;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1C8606A31F
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 03:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=e5GIHWfX
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2243923c88.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 19:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796614052; x=1797218852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
        b=e5GIHWfXWvI3GDSoAp2cDRPmlodzXoskp4CXwNx+CaCTOV3UM8H54Fkfo7HZb44r35
         e6mRTdw13XMuQwrdsY4KKiNPLzj/OE4VF1H+Yr5mauuB+z5AWHa9gUOeakMBdoffilNl
         9rY59T7QNAOz167UrWYQPdD+NoPydA28lgX3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614052; x=1797218852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyYjzE5M6qsoMhuSM8o/NQtNfpEcRLsDXPJKYR6IrqE=;
        b=pDRnlYXBD1t5vGNpDBPOKCAou2bR5xjZujyZ4Xsbhy0CY02DauEv+FxFJJ3TD6YDsa
         io3mywA/WUYnYzaZScoQUlr+S/zeMRnyye+VXQ/fpU0n4mLUFEV0PmpWHgWYiYvk6LM1
         l+3ARlxPk7cWSIxulraB7LYcq+b+uHvuA7yZ9AvV8o6pVu4X0eoIWseOSFk+gJH2JLzQ
         +eFDiEHMCcQAJxfXgpOHDTO2eq87cOLgEOJyPyLnDvMHYaqV2yjRaJkS0YY1NdHOffK5
         PsQpv4dkqzQZP2BwqnUuAU5lD0xYFNSHA1r7w1fBaXR+12m/yqP6eq9aJx6+SLTJtfEN
         yKqA==
X-Forwarded-Encrypted: i=1; AL+hErEp+jyCr2zKISLTe0EnLeWkNJKjnZf7KyTB5C+/lAHrl6H+bMV+uMveMbrcumhgx7SkC+f39yfk0Lg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XjWyfY1VvIkZjCUnZd9M5YqwjHTpe9P/nglzfoMPzKQYqVgZ7
	LG88TL/xFL6+1Dcm8w1c4aXoRpVK9YzxkNbLSpnUjxwRMNoru656iScldeKp8EO6ijjESe5aK2U
	iwlk4FWQ=
X-Gm-Gg: AZFdTZf3HLirikEBoocDE9YBilGNGwjxkTAct6o8WzIHHpLAlEp5s0WLf07NukH94CH
	KvclyAC7F9taALbBjNutidTDhU3dMR4H5Py+mcetwMhWZ8+wbyIlXrwhLxpZVrmx8r+NaWMEvUA
	tYG/ngmd8wOLzvMJrtRbM9TwgY416wiADSI6Ps4Rg/mym/20/BrSjGkCe0ljIc9ttZCzrSvN8NR
	vQr5p2EOG9qFxKV35RftWUO9OAXfRo2BupU63PPouFzEQUBllZNYvuvSsjkO6XwL7NVLRYfV8qR
	Was+yRIYp6WkSTvPntuAIj2Bn1jKo2IE7IL9eh9ZZwaUtXP5sE34t+HDeFO30sQX8qubsawXUw4
	Xa2qii1deLnLRMPuicFG8casM8v9QWu6bQkT665bBmy85mUzFB5xWjWnhU19ISoC4cv23dny/Tp
	JAhx/fB74EmryImEBCWbkpcd5Vk8WrtNmTNXXc2uHlP5pI1+3kHE9dAqjP8rN6rnoclzDtVdDbl
	3ut2YiREGl+uFh0iUCeEwmpOxL5/aYCuSsC8RrwB3A+yhaL8HmONLjTSi4b3TXqaQmGtHY5b9sy
	pGp6/SdGUf8gBLymqP4ouowp0BscbAzoT5giUZusa7TQ7sxkHtngBHmomYzol5VmuBtjqkwy2vy
	TzcDgat9zPeTLpaZLUxcHcIBDcwsVx7jLdIgeDnBiFmT8HeAepzvoMVo/0P0aKFZ8
X-Received: by 2002:a05:701a:8443:20b0:1b5:d569:a038 with SMTP id a92af1059eb24-1b5d70ff612mr9300818c88.17.1796614051949;
        Sun, 06 Dec 2026 19:27:31 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm30203170c88.7.2026.12.06.19.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:27:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: don't copy a value a zero-length attrmulti get did not return
Date: Mon,  7 Dec 2026 08:57:27 +0530
Message-Id: <20261207032727.1944074-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

An ATTR_OP_GET in XFS_IOC_ATTRMULTI_BY_HANDLE passes the caller's
am_length to xfs_attr_get() as args.valuelen.  Since commit
e513e25c380a ("xfs: remove ATTR_KERNOVAL") a zero valuelen asks only
for the length: xfs_attr_get() returns 0 with args.valuelen set and
args.value left NULL, and xfs_attrmulti_attr_get() then copies
args.valuelen bytes from NULL:

  BUG: KASAN: null-ptr-deref in _copy_to_user+0xad/0xd0
  Read of size 100 at addr 0000000000000000 by task poc/9470
   _copy_to_user (lib/usercopy.c:24)
   xfs_attrmulti_attr_get (fs/xfs/xfs_handle.c:517)
   xfs_ioc_attrmulti_one (fs/xfs/xfs_handle.c:582)
   xfs_attrmulti_by_handle (fs/xfs/xfs_handle.c:641)

Without KASAN the op fails with EFAULT; with hardened usercopy the
copy hits the BUG() in usercopy_abort().

Skip the copy when there is no value, so that a zero am_length returns
the length of the value, as a zero size does for getxattr(2).

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: e513e25c380a ("xfs: remove ATTR_KERNOVAL")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Reproducer: a plain filesystem, one file with a 100-byte user xattr,
one ATTR_OP_GET with am_length 0 (CAP_SYS_ADMIN).  Tested with KASAN on
d70570cf8003 (fs/xfs identical to mainline 9437ee8b6cf6): 7 of 7 calls
hit this before, none of 13 after; a non-zero am_length behaves as
before.  Reproducer available on request.

 fs/xfs/xfs_handle.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_handle.c b/fs/xfs/xfs_handle.c
index 4924e676ae91..4680066a6acb 100644
--- a/fs/xfs/xfs_handle.c
+++ b/fs/xfs/xfs_handle.c
@@ -514,7 +514,11 @@ xfs_attrmulti_attr_get(
 		goto out_kfree;
 
 	*len = args.valuelen;
-	if (copy_to_user(ubuf, args.value, args.valuelen))
+	/*
+	 * A zero length asks only for the length of the value: xfs_attr_get()
+	 * returns it in args.valuelen and leaves args.value NULL.
+	 */
+	if (args.value && copy_to_user(ubuf, args.value, args.valuelen))
 		error = -EFAULT;
 
 out_kfree:
-- 
2.34.1

