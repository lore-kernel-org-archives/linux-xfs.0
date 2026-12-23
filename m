Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986942;
	b=w045nH6y0v3GS+IjzlLOydOwUe/QoooHIKRokCa6kVlSV8XsGAht9lcKg79ZvlKUs0Jm
	 PtFAce/WCKvAgcRKHP+2polUekib0pbrN9k67i2CbbucYHZ21d4T6hz9KpQC9d8G7oG7P
	 mvFlftZPCcs4PX6hWv7LRAkyY72HRmDTTzpw2ot0uUKRnXugbq8S5Zk5b66oEZ+mQD8Fm
	 7tsGGQgfK+WNEUy4W8xIWVyn+5k4/nWrUTsZLdQ0L77VrwZ2bqwuSHtOUJmvlsydOgZ2m
	 XlLoVR5aBgFfdUNljEGOEDuQQptFYqvJzTy0STLnJRYUq5ELD577xE8nvkIPwmVJsSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
	b=5MsQn5AWus7j1kmjeDTdje+XyY9M8l/JGgQDj8ewipFIxU0sxRl8ZamUiz3YERq7u8XY
	 HkbUeZkRpKad3PDvcnfMOUPYHQc2xvfecmxKvQ+fOJSxGPmfW0tRYTCvJmwPNqgQJr6hf
	 L4lTW/JgQngcKxfk79AhxeVfQwImSfJ30U0hTgmAqQCuYGwcw9fFDMxf0b7FIC/UoeNNI
	 XSFlgvzQMWzsm2GUf44/GzP7LtfWIPOecOcL4tMRzUIuTbSNmTdDvXYGHow1WITyiinQY
	 +kpDlE7amXg9OM27Dwogd3b606NMZO98hrJUUiHcjUSzyC9gtasPUPXPMCCvbDeaW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL+GMGHU;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0527606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 00:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0527606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL+GMGHU
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59df37e6bso3523975ad.0
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 16:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986941; x=1798591741; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
        b=xL+GMGHUZJoqVmY2JDuM+eShED8IShtl4MhmCX3Fw5JpqFkkOZ2KrcQiPmsBtHIILz
         491HTTKze/KPy9JG9nCJPJpm85aSB06IkOtKmwDcfg6LESPjvSfGWwXyVc8t1q9T5BlI
         onTitpOzCfPmfKx8oZp//GoMpbb516xPYJIiqolApROTayoKOQe4R3JkY5pmzjX1T0vZ
         fhqr1gQTOVFMd9MtbA/G4abU8XvyCz6UgPMlt8Cmc34cyUyLNjlHrvnWVyH6jL1cAwpm
         ixJgf4B9t9asrrt3Mc2o1v7Ink8xOI+cydFUKBtZ+nEOt3XzeLkHCxZLbzWNW3PQHNFk
         jX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986941; x=1798591741;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KP6dlM/088bTxYhH8PnDGe9MyCFI/7WD8fL1aLJMIjE=;
        b=mMkoHlAlBGFCFovaj/8GIPcUG4N2tweNRr8Lqqs7jBTgStPfYo7A2FYhcJqqMXbnUn
         ZBlnsvihcDl0n1DdOWn98sSR19uFwyJTvAd+GP5fg9/PRrnuupojV+BX6Nw8n4NyfXSA
         yM1LCcugSpBYY/YcmBp/2PPhTNyPaYw9Y8IDu8JPsvJLt45X8IIO/t+bCWeAct+ew6id
         9nne/TdaBPWFpZ8IShV2c4UPlZXRdkDj+WO3S9aATF5oMyesTpTdxplVKjXmKbWz+dkl
         AtRJ0MJV2UDsKsxx+7yWympHYvEEuOgYvSUKhlQeFNGySGWqMlwrxN9Lko9miiTAFxqB
         MllQ==
X-Forwarded-Encrypted: i=1; AL+hErGSP0mYSnJgSNaGD/mLM2oMbtkbYg/Z0OeTFOPyag1bpVpmOmZitYGoNelNLTd5kgnqu7Q//gDsptw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpPS6Dc+fF4PW+o5wwXvlpjz78A3KYzFi60m9UGA0ew0EjKUWj
	itd5budrJ1EzWwFCT+PXkI1CXbDTytiAo+IMfDDbuMNHYVHrf3KZd7wucuPNPisT
X-Gm-Gg: AZFdTZfOZXeBkSniyyxMgQJG8sxwX8CpkpSaRs5dqxQDo/WG3nNhGM15mOXN21kcqA3
	nwnvdKHfEs+lSbGCVZjxFtjbx7u1Cppz4xNHcSPD9XJRqR/0eh7jSqdwhoYcocxfBz7qQ9pYSXn
	UCcNxOb2v1HUejdimk5urPrLLKU5eOdC4lSAYHmC3hrKvJ28y9/9LVyDgRtEb02ZPU346zB1RBv
	zYb9VBBBl+7nT+hdADrqpqUaEJ+fpYeKw+OXjm5hz/DL/34yYXZsKoHK4a5qpmeqevA/dlDFtzQ
	vL25pSWCu9E85CsrFfcAI+jM9FUsrpMDYb2UQcLBBWNUA1MegULccyYHcZ8rmFTY60bw3606Ezm
	A2ODLhqxpAA5BfNTm/xsZsb8+BlHjUDltHbwCyvIX4i7Oa++o6VaIgfXoNEczuBshKcHfGy+LwD
	XWyzvdfjXxXSDcNGwhh7GMur48UCs+Nc+OqPJwu5wFFF81jsVyi5yXL5lXwPnM2FFGqDVsstGnV
	RMqBmHBWFwj0iNYblGCYdd2dhBW7CXnjLIczJL8EvVeP3IV1gt621bzwiqT75QqLKRuhsLOZPFM
	g47rmCH4cEaq5Qr/7Kud64yHPrumGvkmstZSl+6XniFDULiKb6cOPA==
X-Received: by 2002:aa7:9319:0:b0:8f2:380a:6bf3 with SMTP id d2e1a72fcca58-8f274d98c90mr2430036b3a.6.1797986941160;
        Tue, 22 Dec 2026 16:49:01 -0800 (PST)
Received: from [127.0.1.1] ([137.132.214.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm9451293b3a.22.2026.12.22.16.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:49:00 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] xfs: update st_ctime on both inodes for all RENAME_EXCHANGE cases
Date: Wed, 23 Dec 2026 08:48:57 +0800
Message-ID: <179798693793.509060.16023690853914526031@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In xfs_dir_exchange_children(), ip1_flags and ip2_flags are only assigned
XFS_ICHGTIME_CHG inside the cross-directory directory-handling branches.
As a result, renameat2(..., RENAME_EXCHANGE) leaves st_ctime unchanged on
both exchanged inodes for all same-directory exchanges (file<->file,
file<->dir, dir<->dir) and for cross-directory file<->file exchanges,
updating st_ctime only when a directory moves across parents. This is
inconsistent with XFS's own comment in xfs_dir_exchange_children() noting
that userspace tools such as backups rely on ctime updates, as well as
with XFS plain rename(), ext4, and Btrfs.

Initialize ip1_flags and ip2_flags with XFS_ICHGTIME_CHG and always log
both exchanged inodes while preserving the existing cross-directory
st_mtime updates for moved directories. xfs_rename() already locks and
joins all participating inodes (src_dp, target_dp, src_ip, target_ip) to
the transaction under M_RES(mp)->tr_rename, which reserves log space for
five inodes via xfs_calc_inode_res(mp, 5) and already logs all four
inodes in the cross-directory directory-exchange case.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/xfs/libxfs/xfs_dir2.c b/fs/xfs/libxfs/xfs_dir2.c
index 0c0402a..eca5fc4 100644
--- a/fs/xfs/libxfs/xfs_dir2.c
+++ b/fs/xfs/libxfs/xfs_dir2.c
@@ -1053,8 +1053,8 @@ xfs_dir_exchange_children(
 	struct xfs_inode	*dp2 = du2->dp;
 	const struct xfs_name	*name2 = du2->name;
 	struct xfs_inode	*ip2 = du2->ip;
-	int			ip1_flags = 0;
-	int			ip2_flags = 0;
+	int			ip1_flags = XFS_ICHGTIME_CHG;
+	int			ip2_flags = XFS_ICHGTIME_CHG;
 	int			dp2_flags = 0;
 	int			error;
 
@@ -1090,14 +1090,7 @@ xfs_dir_exchange_children(
 				xfs_bumplink(tp, dp1);
 			}
 
-			/*
-			 * Although ip1 isn't changed here, userspace needs
-			 * to be warned about the change, so that applications
-			 * relying on it (like backup ones), will properly
-			 * notify the change
-			 */
-			ip1_flags |= XFS_ICHGTIME_CHG;
-			ip2_flags |= XFS_ICHGTIME_MOD | XFS_ICHGTIME_CHG;
+			ip2_flags |= XFS_ICHGTIME_MOD;
 		}
 
 		if (S_ISDIR(VFS_I(ip1)->i_mode)) {
@@ -1114,25 +1107,18 @@ xfs_dir_exchange_children(
 				xfs_bumplink(tp, dp2);
 			}
 
-			/*
-			 * Although ip2 isn't changed here, userspace needs
-			 * to be warned about the change, so that applications
-			 * relying on it (like backup ones), will properly
-			 * notify the change
-			 */
-			ip1_flags |= XFS_ICHGTIME_MOD | XFS_ICHGTIME_CHG;
-			ip2_flags |= XFS_ICHGTIME_CHG;
+			ip1_flags |= XFS_ICHGTIME_MOD;
 		}
 	}
 
-	if (ip1_flags) {
-		xfs_trans_ichgtime(tp, ip1, ip1_flags);
-		xfs_trans_log_inode(tp, ip1, XFS_ILOG_CORE);
-	}
-	if (ip2_flags) {
-		xfs_trans_ichgtime(tp, ip2, ip2_flags);
-		xfs_trans_log_inode(tp, ip2, XFS_ILOG_CORE);
-	}
+	/*
+	 * Always update ctime on both exchanged inodes so applications
+	 * relying on it (such as backup tools) observe the change.
+	 */
+	xfs_trans_ichgtime(tp, ip1, ip1_flags);
+	xfs_trans_log_inode(tp, ip1, XFS_ILOG_CORE);
+	xfs_trans_ichgtime(tp, ip2, ip2_flags);
+	xfs_trans_log_inode(tp, ip2, XFS_ILOG_CORE);
 	if (dp2_flags) {
 		xfs_trans_ichgtime(tp, dp2, dp2_flags);
 		xfs_trans_log_inode(tp, dp2, XFS_ILOG_CORE);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
