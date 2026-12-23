Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985984;
	b=Nu8w26LuDrSAJ5EKNq9wJaF5WtRPjcfqrZdF87JF+vxB82cWtOM66WqXBlmIHILB+qCt
	 TuYVjUPC6oOjIivMfNRnpqmkes9wt0hM7W+wUvcmNZz6hW4fF14hDnKPI9E3xxVJNOiQI
	 jd8lCGPNZoo+8CWOUjrwzbxUJaZblCWMl+u13IDkY4Q0gssccs8OVV8jeahtglZ3DcvZg
	 f9ldmV8m9P6bEhU9rbr5LrRtaS4XjBWNQ7sv2PqmVgJ5EWPk3FFPZg3FpSM5SqmgH2nyP
	 2rjd1hjJUY1OgykZwO5pcb/2i19JKfs5NgjBiQP+E93MQic01ZE1oRWxofLLRKU7Fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
	b=fhgNhKZLXHfx9gXOGDIGS5FWy/lHNl/ZxK0umoXQYTUIQYNCsqJCHoCPC0ZyMe+gsUgS
	 MPfRIcczznIKQj5UGtGbLPywEC61AsP+N+OUDfO8WsVG5OYWKXLFf+ZIG4RVpRtPVDESs
	 eGWuOk/B7MbstVhNrs6z1NCX9QJeXbXm7/kppDFqU3avHna/aQ9Hq1I3KaJ9WHw+m175o
	 5W0jPl6w+7SdHMTQE32KwmyXEIGWu50TmkmKgEfXZGkVP7mW9P1yYKHJivL1orodk26IK
	 LeISjEEKofFKXhGMVrGcjEZ+qNW5WA4CIDMiWL+Ljh7BQjUKIf62ovoYwBVyWIdh37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeTznF8M;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3840D606A333
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 00:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3840D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeTznF8M
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so1725613c88.0
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985983; x=1798590783; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
        b=ZeTznF8MAX6QCtRvtnuwD4JitdmQ5JDoMnGedF5foPQ4mfy9cayHp4ydSBWtmEbaHX
         KMmVXhPH3EDcDR9lwh1mEAdRDhRnTo7Xxr7ySiHgQzh6/KBmtGT1Ocjj0dLjmwWmEWuM
         vY1IGv0n/ywWI61/V5JG+f1MZX1Er/2aZSrtBmTQ/H+zNG5buzK4QwwUJn4DXbsxVm67
         fxUbwRdbCaQGNLzrgzRRaIrVYtzeDwgPK3HWM9rGx36ySnhuCxjbXtqvn3nqiGzNweSh
         QnUcnPux0mPeU5e7HEiJ9PcZ3fhdPxXnXAa7fXXapH2frHcYeEXDcn45XzGTfUb8h6NX
         mFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985983; x=1798590783;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dmJM9G6XKQzQy91eOYxv/cD7wxiQc2BsWDvxgGJvro=;
        b=BxFmBrVqvrpT9hhTxETTVPyEWsI9+HOjPfukWiPaq2rPeq4YgRHto3d4gWnv85WZTG
         LTTA4bc4DAy6VGNHAC1LvJaVzDbTvX2rDWZaS3Odo+3XiOwyTKcUBJLa7eJWn9ttVatE
         IOwBNVDOzqAjimFx4MN2FjBicMmygUmCYHbvmsdZBbVgf2YShcW172UfDyJi1jIFaNfS
         AsCsgsc+cic8uzL8MwlWxVQ3SY4U1j71DPkQNG8NZbuQyOa6qh7DnnZ+dRW+OBkMPIgf
         oEd4FRFld+cUPmh26Wbmrvbz+NdoI55yFxP9Fxm6rCEM0d1ThJlI1b3mHIgXbOf2Fz4d
         wjEA==
X-Forwarded-Encrypted: i=1; AL+hErGMuIl6bfcjP3l298PdultnxQdghZSaaHfN+PxBKDKSZiMnLfLNNKoWFTnUbd/gxXAUUF6w+2hCj6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqJdFXAeoNKXclh08pStaFakt+4AzKXTVRQxySlrv7BvGODq9H
	IvI+ITAPOqvucIP3UzyydRG3twgTFoWopzj2e8XahSOPTkz+/tk/AM22
X-Gm-Gg: AZFdTZcJP7ubD/Qm/23fj2pQQyyqULDewYmcDg6avj7xR579a06jfN9zPSf14rYBZaa
	UxnfQGpy9VAZ8TvliH2kpdFUNn7QVvyshFPXoQLCstGFcOcRP509d6uTMd+425m3H5oEILJaCiZ
	UdlChlF/2z9naZiXb6CLJ9dI9A+ahjCWPT18HMUhY4pWcyubHqxchz86g56fQLup1/9PESDjYja
	Uqoz89V2eJuSwQ9PtLz9wlLba2G7dYLEUt8FWmQhtPdpx7EJY8ikr+U4fgPggbGUuZn9KoPc12d
	lJNPW7feTatNvEIGroVhKhClv400cKT0X+PpL8FhiNNAQqUVOT2QOwfoUkNVvsGOwwPZnhy4XRf
	pPXd6xi1vnyoDscsCgxqHqt2Eo5NPblCbZ7uTwf2L249r2nmPGwxXC7Bvcumvyz5MbKrVKiUKrq
	mRpXk5ewN1uhm+ZTlX7HBQABhZD3h+Da66swYa7z5kXVrwYK9SlTITrcVWm9Aaz5LK5hN1e5E4u
	fFQWu7lAIZqNLJQCWZeytpaWXaWBRiOxnpL4eASBcm9LGAEeAlnr0Fxrp7CsAsvrFKJpj8m6enP
	ux05VSTT6uxTUFNfhQGzAF5aSDjNb/LnNknlafJs5CaZ6cX37MDk+w==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr5125023eec.15.1797985983146;
        Tue, 22 Dec 2026 16:33:03 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm5248554eec.29.2026.12.22.16.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:33:02 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH 1/2] xfs: update mtime and ctime on equal-length pathname truncate()
Date: Wed, 23 Dec 2026 08:32:51 +0800
Message-ID: <179798597148.477337.2652574015069209074@gmail.com>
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

Calling truncate(path, size) with size equal to the file's current
length leaves st_mtime and st_ctime unchanged on XFS (both for non-empty
files and for zero-length files), whereas ftruncate(fd, size) and
size-changing truncate() update both timestamps and ext4 updates both in
all cases. Under POSIX.1-2024, successful truncate() on a regular file
must mark st_ctime and st_mtime for update even when the file size does
not change.

Because vfs_truncate() omits ATTR_CTIME and ATTR_MTIME from ia_valid
(unlike do_sys_ftruncate()), xfs_vn_setattr_size() previously skipped
timestamp updates whenever newsize == oldsize and returned early on the
zero-length fast path. Set ATTR_CTIME | ATTR_MTIME at the start of
xfs_vn_setattr_size() whenever neither flag is set, so both the zero-length
fast path (via xfs_setattr_nonsize()) and the general truncate path
update st_ctime and st_mtime consistently.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index bb7c5b5..abf31e0 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -948,13 +948,14 @@ xfs_vn_setattr_size(
 	if (error)
 		return error;
 
+	/* Pathname truncate leaves the timestamp flags to the filesystem. */
+	if (!(iattr->ia_valid & (ATTR_CTIME | ATTR_MTIME)))
+		iattr->ia_valid |= ATTR_CTIME | ATTR_MTIME;
+
 	/*
 	 * Short circuit the truncate case for zero length files.
 	 */
 	if (newsize == 0 && oldsize == 0 && ip->i_df.if_nextents == 0) {
-		if (!(iattr->ia_valid & (ATTR_CTIME|ATTR_MTIME)))
-			return 0;
-
 		/*
 		 * Use the regular setattr path to update the timestamps.
 		 */
@@ -1077,23 +1078,6 @@ xfs_vn_setattr_size(
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
 	xfs_trans_ijoin(tp, ip, 0);
 
-	/*
-	 * Only change the c/mtime if we are changing the size or we are
-	 * explicitly asked to change it.  This handles the semantic difference
-	 * between truncate() and ftruncate() as implemented in the VFS.
-	 *
-	 * The regular truncate() case without ATTR_CTIME and ATTR_MTIME is a
-	 * special case where we need to update the times despite not having
-	 * these flags set.  For all other operations the VFS set these flags
-	 * explicitly if it wants a timestamp update.
-	 */
-	if (newsize != oldsize &&
-	    !(iattr->ia_valid & (ATTR_CTIME | ATTR_MTIME))) {
-		iattr->ia_ctime = iattr->ia_mtime =
-			current_time(inode);
-		iattr->ia_valid |= ATTR_CTIME | ATTR_MTIME;
-	}
-
 	/*
 	 * The first thing we do is set the size to new_size permanently on
 	 * disk.  This way we don't have to worry about anyone ever being able

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
