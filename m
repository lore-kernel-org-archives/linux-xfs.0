Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934856;
	b=thKfVi5gUlyXA6oRiQOIqRDMnoGiNKnG6b6Yc76GEJzzibxcO67lwP2md319RpJA+Au3
	 Grs/pOrCPJJCD2/TgJ672Ue5CABvrSes3itFZAGn12ouk2GzjD3gQjECVaztVUfGrVqkg
	 bgfVlJvQj5Ndmpq2yY25GKc+Psz0XGyHKLGSGdg5M2kUVmC3RHrKXw0276UhQEdYXyfrt
	 5AMZ9UhtWmotZoI/ts3kZVPF8xozMRU8I3RbjZgakccHeMo++LWFax3MC2T42y7LBrmyn
	 Ynk4YDT5HNE8Yc98CKGvl5LYX1LDMKJy9yiDztYDSqLP+/S79Axyxr8uQvzIDb3lr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=anSic1d0uUd5Y/Iv9+ZAKoyzl3OvjnsM1vjMdgZqWXM=;
	b=oYi8OKheEf2QbODod+6S2rK1ZZWwjTp4/xc088Omivor0Izd7AepDvyki3ReieHaF/kN
	 oDcyqdS3dsCd/hrBftyt0p2uqiVFpRSXodGzRKK5aSWqCGc8y0MOxEzeb3CnB29rQux2g
	 UW5PYIqmeo3XVjqUt7fzs9llmJdnvwEnuGLtjwvHsOcfy79GdBaUSXMEBqQPF5tqIfpa7
	 36n867xBM/+sJNqb5U107XRTU2PQ03sO2E+eB4889AuTiOSQrfGHwgsb+jplDFW5//r+u
	 HWepgXgCR/Ct641ZOFwhx3mRJ7iAMv8v82bkYfzBUfFjqwxG+e5j7S/Mz8f58XRvDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFUMUdWv;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF5F606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 10:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFUMUdWv
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso650496a12.2
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934854; x=1798539654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anSic1d0uUd5Y/Iv9+ZAKoyzl3OvjnsM1vjMdgZqWXM=;
        b=LFUMUdWvb4h1mk9D4CDNe+aMCP0WS3XypZYmSbbFHGMtl6YrrCjjNJuWR2JQXgy80J
         wYjNSNj/Z3uN9KKkoF9QsWrswEm3/+LG9VI0ClvxFkcu4zGSrFLgSDovUsIqR53J1MhJ
         aZiNpKdznMxyXcpfTLF0pS6G2Cj/l17GxZsk4XUDAs4RhJGstcSvpK87XG3+XZB1xvqI
         pcaumHDGeWOvIbz5MxmU3qOFg3Y6Cu0k0a4QYx41EvQBfXNpIRhh+p2VUE9CClRD3Q+K
         zLuHQSbbZ/E9Lq4aQF/edtlIJf/8l5tAaEpyenkYzUTLEP6J5itCS8oORNlx3nhvtGhG
         hbVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934854; x=1798539654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anSic1d0uUd5Y/Iv9+ZAKoyzl3OvjnsM1vjMdgZqWXM=;
        b=k5Jgek4LYVqTHuXDDCf2Rp/AGq3QRfdZrw5pUgX0Sw0T3McC76CYaONLjl8+mlice2
         2yI1l3KtMnFAPSrS4LsBNWQbQ0U4h4X9KBRqOSYiwN0WYvg1Mxpf7CzY+w6SFDizW6YX
         bVRpt/HT7LPo8YP8k+pq+6S4jrt+R4ktilglHzOcZaxp5YHyB4eLEMXBXPh0GCXgri43
         Yyo8f9AwPrydHH10D3qG+TQtNl7u8pGNLqtOlycD3tEzU5e2gN4lJ/P57cWh4071FtGX
         WpJNN/0Rop1fZxo9/F6qUHRW6Ka605hhj5OZ1/N03LHwYkZzJpEpCOuoDhCcdZLbXGfq
         7r9Q==
X-Gm-Message-State: AB4q+uFXc7dafdFT8pdEoHTbumIgNoZZflMOZH2g85VAmqkfAoctMMC+
	KSMvZ4E+B2H0thU7UTIyFwp3NpXyipXy0v0dqnWqSW6R/1irsfigLTTSoTGvRQ==
X-Gm-Gg: AZFdTZfDH3xht3VsO72L4wFaLogOb04Pe8DxocZWdmjeZVQAarg4LaccYbdBBce5+EG
	Pge6EYe8Qk3ipMgHpFs2rnvmpBs3nxj7LqKFJj/6PIimgLwvoZv9hGlPEuM+advyZAAtnR/6XrI
	mR/dMNQpKVwxPRKjgfAqgI8KH+Yc2pz7R5+i/A2W/47NzaNeXsEVubC4S6E1Cpak0yl16cpseWM
	aOnSIlsoZ3GhxChtRM0LrYe6EuuunkbuRGvilOPeHY35/+pGme5RJOuqYTjfTB4lBO1v0R79+6z
	8HPB/xAzgtB35eg1O5kKb0zBMKRd0bDtiaEr9bPFNY7J/AS6rqpvnBpHI1hrG0Ck/k92s7AnQnH
	5MB0SXgYAUFYJXaHNlYkxGzuF8y98IENb++x79yww8W09t5uQ1NeuhLoAgqEzrKc1eWqZUEyHvg
	Agsmd9lHG6Z0USB+ps0vzn41C3Yvs3njqAva+wgHk8QejDqIBEOJSobomu0J5Jf/+L9iYtVR9hO
	9i2VvcF51c83LPtgJwVM0LO9rG6dz3r4bLOUaFtlQftuFh1W8hhjIrtU9mQZph6AO1KZRYHqyht
	Zx2QaoSaIlp9AgBtim9kqtjQr3VZ9wecMzv2/72USJzMkZKZGDVsev0gkpRUolxcvCBMD8/aSs6
	K7oNizEhZN/UhqS/bKJQNSKI7mBNbISCepA==
X-Received: by 2002:a17:907:9281:b0:c56:beaf:13d3 with SMTP id a640c23a62f3a-c59ea819959mr107813166b.22.1797934853788;
        Tue, 22 Dec 2026 02:20:53 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm237829666b.5.2026.12.22.02.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:20:53 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: linux-xfs@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Subject: [PATCH v2 0/3] xfs_db: fix rdump of remote xattr values
Date: Tue, 22 Dec 2026 11:20:38 +0100
Message-ID: <20261222102041.170454-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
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

xfs_db rdump restores every xattr value that lives in remote value
blocks as the right number of zero bytes, without any error (details
in patch 2).  v1 fixed it by looking each remote xattr up again by name
from the rdump callback.  As Christoph suggested, v2 instead teaches
xattr_walk() to read remote values itself when asked, which also lets
attr_list -v drop its own lookup.

Patch 1 adds an XATTR_WALK_VALUES flag to xattr_walk().  The leaf entry
already records where the remote value lives, so the walker reads the
value blocks directly instead of doing a second lookup.  The repair
callers pass 0 and are unchanged.
Patch 2 is the actual fix: rdump asks for the values.
Patch 3 converts attr_list -v.

Changes since v1:
- read the remote value in xattr_walk() behind a new flag instead of
  calling libxfs_attr_get() from the rdump callback (Christoph)
- convert attr_list -v as well (Christoph)
- report and skip incomplete remote xattrs in rdump and attr_list -v
- rdump_xattrs() printed errno for a failed walk; print the error

Testing, on xfsprogs master e02d0a8efd81 with this series applied:
- xfs/633, with the xattr check added by the fstests patch linked
  below, passes; it fails without patch 2.  xfs/803 passes.  (The
  parent group did not run here: the kernel has no XFS debug knobs.)
- disposable images with 4k and 1k blocks and with parent=1: shortform,
  leaf and node (404 xattrs) attr forks, user/trusted/secure, local and
  remote values up to 64k.  rdump now restores every value
  byte-for-byte; attr_list -v prints the same output as v7.3.0;
  xfs_repair -n stays clean.
- AddressSanitizer build: no reports.
- crafted images: a remote entry marked incomplete is reported and
  skipped; a remote entry whose valueblk points at another value's
  blocks fails with EFSCORRUPTED and the error is reported.

This series was prepared and tested with the help of Claude
(Anthropic's AI coding assistant) while I was working on a personal
project.

v1: https://lore.kernel.org/linux-xfs/20261218140217.1182904-1-moha.bekh.pro@gmail.com/
fstests: https://lore.kernel.org/fstests/20261221121043.219794-1-moha.bekh.pro@gmail.com/

Mohamed Bekheira (3):
  libxfs: teach xattr_walk to read remote xattr values
  xfs_db: fix rdump of remote xattr values
  xfs_db: use xattr_walk to read remote values in attr_list -v

 db/attrset.c             | 42 ++++--------------------
 db/rdump.c               | 31 ++++--------------
 libxfs/libxfs_api_defs.h |  1 +
 libxfs/listxattr.c       | 70 +++++++++++++++++++++++++++++++++++++---
 libxfs/listxattr.h       | 10 +++++-
 repair/pptr.c            |  4 +--
 6 files changed, 90 insertions(+), 68 deletions(-)

-- 
2.56.1

