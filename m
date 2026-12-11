Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032310;
	b=x57JQ+rqiqzBPNph9Id5ywbdVub5ttoebNzBcAmHLeYKuQ/xn/RWNKVGhbeP5KN7gKoB
	 1H7ThxDk7GDVvllrPPHUpA9clh9OdF0PFwW8cNntZ5aBPAgOOaZl44YmH7sz3WvwJw3t0
	 dSu0L/EyFPbxGXesWVb50KIBYJKd97OTh3tgaNFhWSimHKnobvE8/iQIWovntdmYf1nu4
	 mHMYZ+C8HNFHpN4zUSkYIj40OuAiDFYFMviSAFNK9NTTGylggtAPm5vOYRmOk14GOfDMJ
	 Z1tN8MDnA2zyBKRlCmqcDoh/F0BxSpWgn9J43Dpfq29jg9oxJWbLf1EjuHszaRK8cKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rq0CBkbExG0HRic5MzYxP4qbDv0N067qlvI2sWWl3p4=;
	b=sguiIBWV+bjBN+tto2XF0BFtsTQrLahgie2GVl3HcyUx1cspZK11b+1o96Jp0GUwBmRD
	 vERSC0kPokFc0U0zWVCE5FJFdmN2CDmx8guhWqz39A2wGIppwFdDnmOjhWr+vnbpuARNI
	 nOS/OYeMeZU0pUusWKBFKOnj4JLTY3jPYs9pSeY/EzJn//PEKZKMxF+fZKBhvpW05Zs2I
	 VfuaC733+cQ91dTPKaH1zSLBndIL4VG5H35xTH569ocCBGRsJZhgO9e2eCg4XVHPh285T
	 Y8otoPY8DRPiUNWD32/kz4EFugP7LVkMg5hNTiZIc/TYfohbmv76wCUxoGDe2EviHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdNpcENA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971EE606A31A;
	Fri, 11 Dec 2026 23:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdNpcENA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5D81F0156B;
	Fri, 11 Dec 2026 23:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032310;
	bh=Rq0CBkbExG0HRic5MzYxP4qbDv0N067qlvI2sWWl3p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdNpcENA4+9ADY6dFnLUzADuL2w2YGWaRHi6o9u8/gTl40JZcAt+iEOLAWhGFpD75
	 tzxzuVI8CwCYu9aAHykuYysQXFcJIzGxpedsNs6RtnQa3EPSq0jf6q+J88QUbHfmI0
	 N8EaAmpKXyfsOllr6Y+L/OWlY3x/d9UG0VW21+d9cqloCXcB8zBnLJsDr1nvrjlZb9
	 0UrRcYDTltBjyk+xU5GQiYzUFOgWETXKFSyuYyhgDkZ6k5gIXG6snnUyynvjPBr5qz
	 B7H0jGbounxgigtE3TLJPgbPhQJujRDFU9Jn6vsZEhYjsxGa/R/Shb2spOHsX4neEl
	 8HZXum6JhWGig==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v22 22/26] xfs: add fs-verity ioctls
Date: Sat, 12 Dec 2026 00:32:28 +0100
Message-ID: <20261211233232.76047-23-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

Add fs-verity ioctls to enable, dump metadata (descriptor and Merkle
tree pages) and obtain file's digest.

[djwong: remove unnecessary casting]

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_ioctl.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index fbec233a76ec..5cd9e7d6e78c 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1629,6 +1629,19 @@ xfs_file_ioctl(
 	case XFS_IOC_VERIFY_MEDIA:
 		return xfs_ioc_verify_media(filp, arg);
 
+	case FS_IOC_ENABLE_VERITY:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_enable(filp, arg);
+	case FS_IOC_MEASURE_VERITY:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_measure(filp, arg);
+	case FS_IOC_READ_VERITY_METADATA:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_read_metadata(filp, arg);
+
 	default:
 		return -ENOTTY;
 	}
-- 
2.54.0

