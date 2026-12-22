Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916468;
	b=1vUrjVsSTB/Uyjh0PSMC/ygsSAClGGdUC2TZ9UowwUI6BdDY5Unj7LoA5ls5t7Z23tr0
	 QLLM7pzkqbeB1femSZ7/4iaRGgDzS0JCaG+kwn/UjRJwdNYQjc2i/+OCcvQ8YfA3txcDK
	 vRP23ltx7NEIlAffwEm7hXXwrsWKeGKz0m+qIFAmRWADUnUimXWe2El9fhEDjr3OgdbFc
	 zD1js4FW2tKrxYpjJBcJSBjuQ7oiG5RoY8p+kOKEP/61zKMiOY+NkSjYKaJ5/i4fsjdBX
	 nP+3bZqr5kW40v8a01PX9YcCbBQy0J9qTzcpSiEJScI8+kuxEB/TcVFsH9bqGEjnCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fPVJXBaCe03HWEJn9YIo52kWAvdthepm/RO4P68QHkU=;
	b=MyMIytcJvEKuFrhCN1H6l0YAkFxkVhgsryjU+4YW8GQXOkt3FizJNg+nm5W5N9BuRJ9B
	 i0OtBSHttkMJFK6/H0czAf0D8/cKYRviVN+SypftdX2Pdv+UN9xKyXdbrckwRZhg2IKxm
	 FVFzWPGhjAqHpLeQGbEklshNHobgDx7rTsWEUVQBN+G4TD4lEBUx52SM5a4IMKU9ZshgL
	 A33KnptTy8LDUh6VP5wJkgw7eQuvZLhfbhY6ENtfjAZLzqqfSunJhmLXkSzRtqo+6zqyF
	 uSy6FFZeTJwCWmdf2cdG1PIwUnb+NRElw/wxzCP3JGweBrnh8M1K2WA3MjZ+OTu+i4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7wLvdm0;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94301606A337
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94301606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7wLvdm0
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bb70a29d57so286727a91.0
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916467; x=1798521267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPVJXBaCe03HWEJn9YIo52kWAvdthepm/RO4P68QHkU=;
        b=B7wLvdm0nVaKK8L7XFYHAnCKU15+niaXUdAHjhEiLMYMxkfgRmg7z/KtVPeluc9j0g
         5+ziADNLv+1i80jLNu/ix0mG8dJA26Mey/6j+NnLlkd944nkSEFZOUgAYeUOHgI96+KQ
         xvAoFb3QX+e1U/zWUDqW5Vou+qNAjecS4onbjKkindgg4GruoZEumyVr0eM6a0o6qYqG
         u6Gvk3rEtzVVux9XZuY6Spty9uyuDt4+YYMV7WGuLBT2v0dUe0LGZw4uggaBEW2z02wf
         4YuP0omMKp70tOpZfKKpV+r5cQLmqnJDQXdIWLu+8p/wU/z4PwlMFHqWfvDuPV6H6CMs
         bkdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916467; x=1798521267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPVJXBaCe03HWEJn9YIo52kWAvdthepm/RO4P68QHkU=;
        b=pNvp0Fce52KA1KTusXq3F+yexeiXfhbpEZz2wZAaeOInHySa0igYXEehxu3oapQtYG
         7Izq3tGnNu9ALNQWiKPnOVVm9DPESNDSp84bkwB2AzynOSDajqaOsSjt+yRY+hxKIlEg
         V8JrAPJ93ybeCdk3+mqLjTlytKznoGQKG5zQueqy2pIKPyYCrY5tf7veBwVIuG9WzTtq
         9WGYSJrfcT9ihm4zT1yz4zIiISJHGya41GW7wOYuS95aEAQpsUYFlPnqJ6a5WY2rnNox
         H7y35s2fajImn8dy042KGR15AlHk8RtpfXSM1doIkGOFfZQfZZJ2/ivPzvJu8b4ut5Zm
         MhDA==
X-Forwarded-Encrypted: i=1; AL+hErGmetLmoprxA/zBtm7DqWtM9908I7gzOB92JViN8Wd99r2P/LimaxgsgoAIYGm3dArl/DLy8CrOuJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqduYR3k43bI1PoHdORRveXrLOnm8lEu8LbFDLOZoyXnZUFJW
	Fftt/9BY9+nQa77lBAP4gkYuEHVXg/iunMfDueSDdsYrWsOqqyMZYOHo
X-Gm-Gg: AZFdTZexGOSgPO9KYaKjM5Rb0PK6Vf4txeoSf5vBHz+lioE2wjRAILbfObowt+9+qxw
	/1RH2WZsJhYIo0oSwWAOtuO9FwmVieT+3tVQuMnIR05LbfnoU+w+XpzaBICfdos6q456Shc7YGT
	DFEPxWYzSQF6hteVRSli0leZPVF9MkXNUHN2fnG/xTQi8MI8YigoFut/IFB4vo1yNEHqjWsXw7i
	c3aWn9sBoXqklRn1X8506hygjoaMpGwDB/WDcpt09pwRRyqj1j8b0XkvEdyGcFhJHHPXqphxEGQ
	RPHCy51JzUFpmzzHfR1MdtRulLLoXUECWDDumtNglZxVu0NWiR8yupCyD779k/66P9Oy1cGF8nk
	S5wWljUBZMPHKVPGNyW/2DnuQyQZAoo7BbjGTSw92dSciJVns5opaIrFmAA5VXFuIDhG83fgMve
	GsvtddY4Af3DxQnQXUz8OHWjT6bhzQ5iaAZnx3Ur9Cxi3Q4Gu4i8VD/728CzK3YB8462V996ItX
	bxDmteTYCVocJ4PqvEKmZeSoJuHuFBrevkvuw0DE4IF9337iOoB01efB8U2N19AW2fQnKELDOyH
	7AlkkSXYQlRkzrx66WPlpwH2VGJxaMc3Gu85gDV3WFbwK5Ljv2yUgP0Us+thLj49SXiHWI1ISpu
	aDtdZAVq3XQ==
X-Received: by 2002:a17:90a:d884:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3bbbb48d0d6mr977671a91.28.1797916466881;
        Mon, 21 Dec 2026 21:14:26 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm2846887a91.2.2026.12.21.21.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:14:26 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Cc: Allison Henderson <allison.henderson@oracle.com>,
	linux-xfs@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 1/4] xfs: keep attribute fork when parent pointers are enabled on leaf removal
Date: Tue, 22 Dec 2026 13:14:10 +0800
Message-ID: <20261222051413.1429075-2-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261222051413.1429075-1-zyhengzhang@gmail.com>
References: <20261222051413.1429075-1-zyhengzhang@gmail.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Commit 7dafb449b792 ("xfs: don't remove the attr fork when parent
pointers are enabled") prevented xfs_attr_sf_removename() from removing
an inode's attribute fork when xfs_has_parent(mp) is set.  However,
xfs_attr_shortform_allfit() still returns -1 when removing the last
entry from a leaf attribute block on an inode whose data fork is not in
btree format, causing xfs_attr3_leaf_to_shortform() to call
xfs_attr_fork_remove().

When parent pointers are enabled, linked non-root inodes must retain an
attribute fork; otherwise subsequent online scrubs hit
xchk_pptr_looks_zapped() and mark the scan incomplete.  In particular,
if directory tree repair unlinks the last parent pointer of a directory
whose attribute fork was in leaf format and then fails or aborts before
moving the directory to /lost+found, later DIRTREE rescans see the
missing attribute fork as zapped and refuse to complete adoption.

Check !xfs_has_parent(mp) in xfs_attr_shortform_allfit(), mirroring
xfs_attr_sf_removename(), so removing the last entry from a leaf block
converts the attribute fork to an empty shortform header instead of
removing the fork.

Fixes: 7dafb449b792 ("xfs: don't remove the attr fork when parent pointers are enabled")
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/xfs/libxfs/xfs_attr_leaf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..1824299dd523 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -1156,7 +1156,8 @@ xfs_attr_shortform_allfit(
 					be16_to_cpu(name_loc->valuelen));
 	}
 	if ((dp->i_df.if_format != XFS_DINODE_FMT_BTREE) &&
-	    (bytes == sizeof(struct xfs_attr_sf_hdr)))
+	    (bytes == sizeof(struct xfs_attr_sf_hdr)) &&
+	    !xfs_has_parent(mp))
 		return -1;
 	return xfs_attr_shortform_bytesfit(dp, bytes);
 }
-- 
2.43.7

