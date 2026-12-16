Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418488;
	b=a60YKowkzGIcUXHBuEj6pyxF1WJg3qkMEIYgV79h6rhUC5Dotzkznsk6gVJiCFFdobTN
	 cQDS9quVBYBw2Z+GDkJhVFOv+IZqtAkMPtbsLBagtJi/nsnTGC8cuNsz49AGu8I3pASMB
	 1God9MbHt9r7ABCVHkNLtRWMtZvi78uPcNj7xQwFGsRksL3BaovMURuNbg4SmT4MpmQFC
	 vLaYYLaGhBKTedl4P5hfqqmYBZ7ODR4YIZbKvTPZJ50OptsbalY7awWLQzClZUJyATJRf
	 giHss0xeES+Aed+HjbjAAWogfSrFAKom9sIwt8aLkHejki0yRdc9a6W7mSxUAHXhbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
	b=M0OO9/NoFdbxSGt+n78bfvboXrGTix450tofe5dam8gwwd3ZVyuDuCw0cHOHuJ3XFHje
	 geUdqJ6nMYfJMw2rBwkJ6EevAizSzy5wh7wow/WKhChYltFbI6qVgxQMOQZjJPcSgY94F
	 qZt04ZJ81Ww3kOpSihOfYzWnu1waAQm7RqhfWA0YW8N77RV85xOOJuiMfb8XD9XcPj9JG
	 mR/iGgvjA8OkE/8d2dxwlbxPC0jZTRdQHnya4nt8RR0Jzd/EXj9AwfBTz3bP4SUAnP/Y+
	 pOhEHD+a2BGHCEd1VWLP23aIMU2b6XAmqtr9xZyqfOWv35cvfjKsNy/2XX+pUyo0tjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BSj7hRZA;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8364F606A683
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8364F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BSj7hRZA
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1187787b3a.0
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418487; x=1798023287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
        b=BSj7hRZAUclnv0vr+o6Dg15nzpEJTYsopusnw0mIZ5eX2Kc4sYBChJIOflfTtoWpUG
         HnAW0tvEAQcPj1gymCMxXCmgqcsjRKZSrMCK5k6jR66rEC3L0IF5HYNzRiQ/iSJI4iQI
         shMeKFFm+mYq1PYNnJ3irAIVNqLjZOY44w1/XOEQiP568sEqPqI4YJqpuLHuludcHop4
         ufNnDm7hwoi0BlnDk9mZM4BwmhClirbincEA41JCnl4mSnCgbNlfYVO4ljujy90TzS4b
         mgpbro+tKIJ1seQb0G0UZOD7/BjD/YuGdeOgA9dzIjTsiOYlVxZxm27ins/QJG9947wo
         2rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418487; x=1798023287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
        b=S7/7QZ0DPa7VPh9cipBqlRDXGtkABoayStWQylQoJ8ZoCSCqQ8K3mCQZFYlO4D9eUj
         hndFA463X9vU4xMKhwNPS5gGaiNcyjgFYDs6TyIG56I4nwC1uFGuusctDPdUxAapkW88
         iyTMiRjhSV8i0MDwp9aQE0j0RdhKcYOC/DHuMj5qYzEwueCrJWWiIGhhsbDQ2RJsH2lc
         EddUo4lBqCvyCCPFmjFnROhvdeY7CyeWAlZ7jjMKfIT0CDdprs8FQ+PjD8rs8AxdnFSs
         b7mcWjjTyq5vkGQZVE47vQtjicIvSxjXyUKexEL2VEtrlz5JjfSAHIei0DYgA1rEK88m
         cl1g==
X-Forwarded-Encrypted: i=1; AL+hErF5dP0MBCsvxzLKBwtpqU/ePhOww6aTSpAivU7zDFgpe2HWC20bprFdcEbWv3HCgW+YZ1Gi5qZUDMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTeizgPeor53gASQ1w5DLOPkpG/ycmKsCWw+Db4KqkKv9YWbiJ
	c9pySTxacUewYMuGscq7kbLQJH2nXI33JHjedv5zFH+evTmrK1+0h1ZYCY1RByi/1ls=
X-Gm-Gg: AZFdTZcQ0PtT34GIYZCKuTnMTbb+f261sFe35jSeNXUSqrqccG/CzALPBAUoNiB0Im6
	dcbPZtkux27N3Qsf+zb7Z8EY+USWHdC4db82ahywcRlo63nxZPZ3s7cRrCIXx2GMgxm1I6T64Vk
	3fw+FAKYW5ndxuM0pghCEol0XfmBTbvAx3bq1MD1GaMKidU4h6ZY4Ax9HbLEQ1mauIGCGW3zDVk
	McyOH1noLY8svxxsguxq2sRs6bZmTC+NuJH8LSFowgRkyuv0z5NQwFhb/Nidwcc73kMmisFwSd7
	3cFIxvCg/rgVwdytiJBFapE7ydWz1M0vUUIVV/mhm0vDyZTeB2aI4xp60GwQ3TUzwIpi/9Sz2az
	dIHGPZu5fZPkN1rj3EDhVxeEnmgrV+AxS7W0SuTKJVA09QXaob3Tu/oFSFxk4C4scVfUxv45+cn
	yf/UBveCsCN6ak6dILt+hNBib9VOUJZbgYXfrcdOxvBURQ7FZeE1r94W/wdASvEVzM4UkfQu7RR
	PdgqPjQTr9lpWy6Qnxhbljk4WmNLDUwd9g/ovxvkUUzbjfcuTNOCsvAYIM2WK9gqfaD4quoVV3y
	o6xUGT5jCEVS1+M1dUlwJl3tGU/AU5FeuZgPKKRcb/FmhS9tsiPOyqxveFUlhBck5wPMUcgeOGe
	o9poUlhkuX2Ghlag=
X-Received: by 2002:a05:6a00:3c89:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8f0a3905734mr1672488b3a.60.1797418486929;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 1/2] src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
Date: Wed, 16 Dec 2026 03:52:36 -0700
Message-ID: <20261216105434.1376465-2-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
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

Add STATX_PROJID, stx_projid and STATX_ATTR_PROJINHERIT to statx.h,
and let stat_test check them with "stx_projid=<id>" and
"attr=[+-]projinherit".

A project ID of 0 is a valid value, so stx_projid=<id> also fails if
STATX_PROJID is not set in stx_mask.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 src/stat_test.c | 12 ++++++++++++
 src/statx.h     |  6 +++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/src/stat_test.c b/src/stat_test.c
index 95cfdc4f8c..de9ebccca7 100644
--- a/src/stat_test.c
+++ b/src/stat_test.c
@@ -49,6 +49,7 @@ enum fields {
 	stx_mtime_tv_nsec,
 	stx_mtime_tv_sec,
 	stx_nlink,
+	stx_projid,
 	stx_rdev_major,
 	stx_rdev_minor,
 	stx_size,
@@ -84,6 +85,7 @@ static const struct field field_list[nr__fields] = {
 	[stx_mtime_tv_nsec]	= { "stx_mtime.tv_nsec",	STATX_MTIME },
 	[stx_mtime_tv_sec]	= { "stx_mtime.tv_sec",		STATX_MTIME },
 	[stx_nlink]		= { "stx_nlink",		STATX_NLINK },
+	[stx_projid]		= { "stx_projid",		STATX_PROJID },
 	[stx_rdev_major]	= { "stx_rdev_major",		0 },
 	[stx_rdev_minor]	= { "stx_rdev_minor",		0 },
 	[stx_size]		= { "stx_size",			STATX_SIZE },
@@ -113,6 +115,7 @@ static const struct attr_name attr_list[] = {
 	{ "encrypted",	STATX_ATTR_ENCRYPTED },
 	{ "immutable",	STATX_ATTR_IMMUTABLE },
 	{ "nodump",	STATX_ATTR_NODUMP },
+	{ "projinherit", STATX_ATTR_PROJINHERIT },
 };
 
 static int attr_name_cmp(const void *_key, const void *_p)
@@ -155,6 +158,7 @@ void format(void)
 	fprintf(stderr, "\t\tencrypted -- The file is marked as encrypted\n");
 	fprintf(stderr, "\t\timmutable -- The file is marked as immutable\n");
 	fprintf(stderr, "\t\tnodump -- The file is marked as no-dump\n");
+	fprintf(stderr, "\t\tprojinherit -- New files in the dir inherit its project ID\n");
 	fprintf(stderr, "\tcmp_ref -- check that the reference file has identical stats\n");
 	fprintf(stderr, "\tref=<file> -- get reference stats from file\n");
 	fprintf(stderr, "\tstx_<field>=<val> -- statx field value check\n");
@@ -460,6 +464,7 @@ static void cmp_ref(const struct statx *stx, unsigned int mask)
 	cmp("%llu", stx_rdev_minor);
 	cmp("%llu", stx_dev_major);
 	cmp("%llu", stx_dev_minor);
+	cmp("%llu", stx_projid);
 }
 
 /*
@@ -489,6 +494,11 @@ static void check_field(const struct statx *stx, char *arg)
 	if (!field)
 		bad_arg("Field '%s' not supported\n", key);
 
+	/* A project ID of 0 is valid, so it must be marked as returned. */
+	if (field->mask_bit == STATX_PROJID)
+		check(stx->stx_mask & STATX_PROJID,
+		      "%s not returned in stx_mask 0x%x\n", key, stx->stx_mask);
+
 	/* Read the stat information specified by the key. */
 	switch ((enum fields)(field - field_list)) {
 	case stx_mask:		uval = stx->stx_mask;		break;
@@ -506,6 +516,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:	uval = stx->stx_rdev_minor;	break;
 	case stx_dev_major:	uval = stx->stx_dev_major;	break;
 	case stx_dev_minor:	uval = stx->stx_dev_minor;	break;
+	case stx_projid:	uval = stx->stx_projid;		break;
 
 	case stx_atime_tv_sec:	sval = stx->stx_atime.tv_sec;	break;
 	case stx_atime_tv_nsec:	sval = stx->stx_atime.tv_nsec;	break;
@@ -562,6 +573,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:
 	case stx_dev_major:
 	case stx_dev_minor:
+	case stx_projid:
 		ucheck = strtoull(val, &p, 0);
 		if (*p)
 			bad_arg("Field '%s' requires unsigned integer\n", key);
diff --git a/src/statx.h b/src/statx.h
index 0a27bf030b..41b2197568 100644
--- a/src/statx.h
+++ b/src/statx.h
@@ -181,7 +181,9 @@ struct statx {
 
 	/* Optimised max atomic write unit in bytes */
 	__u32	stx_atomic_write_unit_max_opt;
-	__u32	__spare2[1];
+
+	/* Project ID, used for project quota */
+	__u32	stx_projid;
 
 	/* 0xc0 */
 	__u64	__spare3[8];	/* Spare space for future expansion */
@@ -216,6 +218,7 @@ struct statx {
 #define STATX_SUBVOL		0x00008000U	/* Want/got stx_subvol */
 #define STATX_WRITE_ATOMIC	0x00010000U	/* Want/got atomic_write_* fields */
 #define STATX_DIO_READ_ALIGN	0x00020000U	/* Want/got dio read alignment info */
+#define STATX_PROJID		0x00040000U	/* Want/got stx_projid */
 
 #define STATX__RESERVED		0x80000000U	/* Reserved for future struct statx expansion */
 
@@ -252,6 +255,7 @@ struct statx {
 #define STATX_ATTR_VERITY		0x00100000 /* [I] Verity protected file */
 #define STATX_ATTR_DAX			0x00200000 /* File is currently in DAX state */
 #define STATX_ATTR_WRITE_ATOMIC		0x00400000 /* File supports atomic write operations */
+#define STATX_ATTR_PROJINHERIT		0x20000000 /* [I] Dir: new files inherit project ID */
 
 static inline
 int xfstests_statx(int dfd, const char *filename, unsigned flags,
-- 
2.43.0

