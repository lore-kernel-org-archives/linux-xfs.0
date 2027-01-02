Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867711;
	b=GBWrQjUmrpw2u6k6FHA9Ysnj41+0sAtlXxiPUX4OlXq9jTwSqtJ+nQrG1644EBhcyzxo
	 L3ZR6PgcvTs5wOSovuMFv18E63N+SBKlhxkxMwA1wUWAppK3MJsOdKa5E5qycTM3kfma0
	 R267BwSObssmQuQWouOwb6syj6NwYNMBPFfqZadDyze/M3TA29+xDnIkFYPyXGfY6k1/P
	 QqhgW7cwXUUIfNuX6FYrWcJ/vb0002A9I6IehYef1+eC8jzInTbnN1or6ukTqnUqoJWFv
	 XHkmwMTpdw//v5hSOkLSeXG9Yua+Rfncl5mfFfGG+X6japf4XMOBWyTbJVbMrpYi+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
	b=v9AhVGHa5uE96RXWx26W12bwIiEqFSg3X9tOa3wrjXJLmzneYgXb76QDk1knT+h65JAY
	 2vLm7kz9LKbWlcDe65J31cz2QqZN94oxuPTkcHLZIlNKY6YbOeFyJjIVqLuu92gE8T0DP
	 gNru7wsDlsWB8yAcAuU7e7Gb8fidNuhjJv/N4kPKZxURUo3IkWVtoZG/yiqPdDSQDh1yK
	 j9KTjKRvT0VdI4VFwScB9xTj5xFYDABFnsK9eu0A7GHxZugyzFUTHsW1fI0jEN2bi637i
	 s+Xp6mH2bekQZ94GlMsaR4NzdzSRAxCaajTK0ov7dUzY1bNvzl5Sk61oEfxUmN0bN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKJZDgXh;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E21606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKJZDgXh
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5606ff21b94so145973781cf.0
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 21:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867710; x=1799472510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
        b=DKJZDgXht+Z6L3PjRB/KsROBsOJNr9Y5pUVzXeexKk9TGFjqvG2+kO2DBh+RI5O/7m
         oTLGKr9gL3+QfBPARo7mYvZ+AGGsOSI5ozX2GIEsdfac7eG7ccIW/Q2IY3Vn9b9UCdd2
         3zdnrf3omr9hEbX8whdGLO1F6GpMTeWedwN26FoMSydoSs/tJMvR5Jr/I41hDS8g9EM1
         FTyjDBmZ2t8iJ4N3e/V5wxBqOEZV1rqWpAYD5+zxhjsZlFp6uUcy2H80HB67XfPInlV3
         WmmVLVwl+HT2LU/5JoJenR9O/FD+jMQJQwA4zyd3xDggwfsX0BD1SQejkf8NN02UHSZB
         UIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867710; x=1799472510;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0ZOVbwoA5fGvdKILo6QCYYxmWJTFOINJeZKvt4n7js=;
        b=2OEAKvDU8zUIQxP3I4wNn4hG88GZslvekDXeC696UetEDFrkwWanNEX5ap1CVggQwI
         A62doKQcXg8YK/HTSOG+9gE6P6Nj3AtG4c9bKF5JvvHkPYxkUuV7tRdMWHWkGQKDV25s
         03ijGeIwXJ3JyBFhXNIosEDKIFja3CPba8Rc269JOKateScALGPIlHOh+0zvkWwW9f3o
         ZMpjHYSV0g41dxCcaMog7pvPsyx1CUX9mBZa/8pmqP10C9TNDs66WjNS79aqjYsTltmK
         47ttfSO957ZbkJwiMdRruKxHv+l+4kR+VFDVKJQWJPltA79wBq6ZaEWaA0N66vkOM73M
         1z8A==
X-Gm-Message-State: AB4q+uER3sAS94MCLqT9CmNGJ4fCAgrmcPxvZ2pMR8ouG4Wo7ngUIiOt
	Zu+G/IGr17AkdxOF3kxqV/8nAFnAZlb548j3tjrQR29ACGadux8Cl/Qj
X-Gm-Gg: AZFdTZeTj1PYnoOFgrE75iZyfmQBp7sI5UvrEskbXo/fpkEOBHf2RRmKwkMxVVpSLF/
	OoODQnWUnj1I+sgIH7mE5zH1AwVFCfPkTyaXRLLF5Bjqbc9QeC2MnvFPnWCZ6MqmK0x/E/XchYM
	nQ5+rF+viXKt2LH2ymJ79DSZlmwnnVX1F/wwMo4gw82DcUh4D9FUM2u5dcegpxmXvKOa+8O3DOi
	A0J5hU2Pwykjv2msFVtNN+oxVRsCXMg/rquRh25brx9mc+Bsgnnpdr19iOB2mtCYCWgEbxeN9pO
	F2BggqRN1qPFLWa4897TP3BptEt1KnvE3ejEyaq/i+P62+9s8baML+reYFXvfNwsFvSwI0jPqeW
	vpUJOjkjtIzKrs8CReQ98Cf9fPEVR8IWezCix25CwVXvgsDRGeTuaHwdi5Sfu0TKgE/OVWhNPuv
	yW+Kf0sFx75KwETEUjNNqrpncecVwrXyzNASuGlHTUFHogTiGeVvIz7HJTVWoyvP9QhDt7sbq8m
	xf1LioRKY64FJdHnLp2/q4rGGmLDpr2qeclLhpDP4nCPizTsMg0OlsQYselZOTTYTSBNW/PbAVq
	4QhCAD8Z+3ecRL5yM2kSArrxov/qi+78SZgiKp0hCNXvvrJInIMrMtD0C06EUqenmaXwbXvg/pL
	6knAnwx6usTSEbIt3cWJBSdkmUagziTSP2ZggFI+sEUQ/nrIgrq132gk2eN+jBxq0
X-Received: by 2002:a05:622a:450:b0:55f:4ae0:e06d with SMTP id d75a77b69052e-5608f48d9b6mr595133691cf.53.1798867710332;
        Fri, 01 Jan 2027 21:28:30 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:30 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 1/3] iomap: add a separate bioset for direct I/O ioends
Date: Sat,  2 Jan 2027 00:27:37 -0500
Message-ID: <20270102052739.343755-2-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A filesystem may have to make the completion of a buffered write wait
for direct I/O to the same file. That completion work holds on to the
bios of its ioends. If direct I/O allocates ioends from the same bioset,
it can end up waiting for a bio that is only freed after this direct I/O
has finished.

Add a separate bioset for the ioends of direct I/O. XFS will use it for
bounced reads on reflink filesystems.

AI tools assisted with the discovery, code, and testing.

Cc: stable@kernel.org
Signed-off-by: Eddie Susalla <ejsusalla@gmail.com>
---
 fs/iomap/ioend.c      | 12 +++++++++++-
 include/linux/iomap.h |  1 +
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index 6620c33c952cd7232371579b89a92c61e1ce22e0..c383e631ca81031ff76773e371c613e7409a93a4 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -13,6 +13,9 @@
 
 struct bio_set iomap_ioend_bioset;
 EXPORT_SYMBOL_GPL(iomap_ioend_bioset);
+/* DIO must not wait for bios held by buffered write completion work. */
+struct bio_set iomap_dio_ioend_bioset;
+EXPORT_SYMBOL_GPL(iomap_dio_ioend_bioset);
 static struct bio_set iomap_ioend_split_bioset;
 
 struct iomap_ioend *iomap_init_ioend(struct inode *inode,
@@ -589,13 +592,20 @@ static int __init iomap_ioend_init(void)
 			   BIOSET_NEED_BVECS);
 	if (error)
 		return error;
-	error = bioset_init(&iomap_ioend_split_bioset, nr_mempool_entries,
+	error = bioset_init(&iomap_dio_ioend_bioset, nr_mempool_entries,
 			   offsetof(struct iomap_ioend, io_bio),
 			   BIOSET_NEED_BVECS);
 	if (error)
 		goto out_exit_ioend_bioset;
+	error = bioset_init(&iomap_ioend_split_bioset, nr_mempool_entries,
+			   offsetof(struct iomap_ioend, io_bio),
+			   BIOSET_NEED_BVECS);
+	if (error)
+		goto out_exit_dio_ioend_bioset;
 	return 0;
 
+out_exit_dio_ioend_bioset:
+	bioset_exit(&iomap_dio_ioend_bioset);
 out_exit_ioend_bioset:
 	bioset_exit(&iomap_ioend_bioset);
 	return error;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 920714c149c80aea2291758b3fb79c3a1d8a8116..a11b20519a304c10e263b14424c1fd9ebba5baba 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -824,6 +824,7 @@ int iomap_swapfile_activate(struct swap_info_struct *sis,
 #endif /* CONFIG_SWAP */
 
 extern struct bio_set iomap_ioend_bioset;
+extern struct bio_set iomap_dio_ioend_bioset;
 
 #ifdef CONFIG_BLOCK
 int iomap_bio_read_folio_range(const struct iomap_iter *iter,

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
