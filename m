Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875283;
	b=NcYU1sEvfEltTC46d6WXkB7qghPr2Po5pUm6WCMk6GbyZif6TKWcqF6ytm94gt1DN/8x
	 IAIZsorvIje1a0rruy38BXRaHF3VtbOLKRLOAjBghI5tA0DE8Mu2gWmgq8dnR4ll6daos
	 K3nvXrK7rtH2//Knxfkltsg8QuJ5K3xPrLM+FO5Xj5lzPyPQFEXR4oVTbtPFI8OH+t6MQ
	 fqkDDNdpV9WvJMM5vCLB6oBN8Quux681tTsJSYFo4j34JuzZXFXNoscUqUW0NOnoD8uex
	 dYcJrsNFQax8eN3MUobaw49s4p59tn93dkua7gsRrkvrvl9XdbtTCvoZpxplvSh9KjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rq0CBkbExG0HRic5MzYxP4qbDv0N067qlvI2sWWl3p4=;
	b=UUcIqiznpeyhdPZPCPY7J6wvY/4leJFh7iK0I1EPUbau6j/fNwDq826Ov/5w14i/TYfp
	 PQBNvy7QZykIqTNCbRbrQJZeII4Gp0e8dMFpeLg0OUplYxHCm9g9C89FTXBvclJsqOg/1
	 5BDh6nldtEbK7sJeEFmMkMSrRbSw0/M8CbigAmF/akTfn+bDeYbt3L+oCz+XxW49y13cA
	 3e7x3Us/Q7cIOadRIMixXWOT/5Z+O/qXMIsQYdCVkoUPiFLVXKb8enUOcumYwom/taAwJ
	 491k0fPe7CWIB8FLRQo+KSb54TLHgNN79Zy58DYD/ICp4+m6z1rq0QHW58aWRUYKq8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a53fhlSe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97111619845C;
	Mon, 21 Dec 2026 17:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a53fhlSe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4C11F000DE;
	Mon, 21 Dec 2026 17:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875283;
	bh=Rq0CBkbExG0HRic5MzYxP4qbDv0N067qlvI2sWWl3p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a53fhlSel13DI9FfvMrnKUEWPgKTI8PkO7fC42X3zOEgf1fMFZ1cNyP+1xgEypsM7
	 ZDRgzKg6rfJ1dRSkm3P7BkDEJ1oOnFXynOOtsyYB9aQ7sB6+uORRWQdz94GU/0gbFi
	 gvgW89cMmsYwHXsZTKNpnhRAQZ0EoxGcDyKecPrlcb1jYfw/f0+4dvddMv6lf+opAv
	 3KLbOXYoqn1NP74uj4VMlKLT3aYKVT+jOkheXUE/tYviWMgEBYu1A7utBKW2ma6wXP
	 YcLO15QeNyp0Y5uETz39uMN1gfhLo4GX3HV1VqMlL3RqMiEJIJSiqNZh4BzhH7t9HS
	 m07NdO/mAy/lg==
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
Subject: [PATCH v23 22/27] xfs: add fs-verity ioctls
Date: Mon, 21 Dec 2026 18:46:40 +0100
Message-ID: <20261221174645.47242-23-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

