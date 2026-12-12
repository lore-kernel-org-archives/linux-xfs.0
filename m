Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053154;
	b=r6QW8hfQZAVCqZNQ6iQfYTwi2Z3TvVsg8S84OMGVtq3tCMbrNPenqLJo3an0MTh55bUJ
	 IfmHfD2rVs6RiGMKW/nLUZ5TBIcBF6f7QCnhKjRCW0qeD5e1J75zLJ7x1OFpNa8iIOq3U
	 DYB46WoroJXq2RYKrmD+pCJMPfAhiZDFGDECjfqcmSJ1dIZg8BVfkmI0b1dEHbUtWjNzH
	 4CzaS+Y6IKj8ZB8nLkho/MwHAThS8qbVyBXFEhWl9VK9Zb1vOkwxesHUmrIXWBYLCW+K7
	 0eT2kLBLmeJRSWO3QWvuT6eTEKALSn6RNvC7JY1K3DJCevJ5POrznAPJF9THGY5sxkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
	b=tYhgP9Rpe3UmQbLt8/QomOe7TJGZswPtPsqK6mJ9Por/briU47cxihpWnNgU3rtT/lGb
	 D9Svo4HCQZSlXahCQ+/pMtAOTHnejtd03nyD6AH7K0kd6yblS7/2N/cHE8wBR/5ne/0+Q
	 QuH+w4kAFcvHf5PJy5iEbPTUKTIzZLIW2GGMCyua1K76SU/ohkCO60nCtC13+VmamAmA0
	 9QJ/A1c8wP6ke+AtZBBxvgSchuyh8V8Y5yrClEkvSeanM5xQmXnTUu9tgcqC2AmIToeRn
	 pMUeaMxT9e77Z/cwtYAS0YDfzLhZMiHW4h2NPHnoBqAinqQYS8WNzE3/NadA1xkgNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB070606A31A
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 05:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB070606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1201820a12.1
        for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 21:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053153; x=1797657953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=DmiOkEHcKUhP4Wb/0bGbwpRSSMM99M12dNdE4Hp9yXDny3eGSYOlQ5zxr8ahhE+eXO
         jyuI1LJ+JQe4yz5PK/32Ea6KbXrMe/Hqae33Bx6AarlBIOen+NvgQyF1rrjIko1Ga0hf
         yK7nsoEV2tSr5ssM688J9PMl18I9sbRonfVljTtovSKLNwSB6zQ578FVE6TnsPU95IaY
         T8A4Oj9TxXr9vUQ80SGnKLmoAVJ9RmFgyOOeCMv2m+8DBMA9YQuPUSW0+5r9bwExfxYq
         QcQUOB+8apgWOaiK53qQUo5H4+FUdfUux9IJGzFeXfob7n+60WSDP1ulHtWTasLqdEuH
         adNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053153; x=1797657953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=eB8/B/a8do2XjNjd+X6ZvXo5gAdehrhZsCaFJrWvKxWRuLZG7qerO3t0vtkImLO/De
         uYEAThC5g/GFr/1e/s44qnxl+LzgVcIuZdSiVw5ADFf9OS1nuyc1onQPg9PGIxOsNUrn
         PYfQ8mfkghu3vKIxAaekp18gbbN6bn5IoC1r3gy+Fhvflbll0O26XFDAWpDjbwOBKkwD
         L7TgSGu9yzJEvI0VBbvAHFMOYr28FsOxyZJQ594YpA02fREdlOHv1jN4M+cCikr7ERDo
         Kuy5KKkh4ipiPCseAeGgf/y14ZKZFHxRWK8DkFhPtVlooEt2AQUAqaaJv9mNmHaxQsck
         2KeQ==
X-Forwarded-Encrypted: i=1; AL+hErHMu3uN1+LiuAooDhWkx3Sv/i/q8XaTZucuOJ1oF9rtWoE71MzIdYUrBmEVdXMARZOZi3WY0+jbNos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHewwjChIuKXHTcUGC4MpRh+p852lRDPjcSb2VcZgFhXo3MMGw0
	gvRwEWuIkRR0w0egjTV/6KUjGlU7tKxYIcZBlFq12C5ONLLJbCbjpP+h
X-Gm-Gg: AZFdTZeYEdhKDExqPuoco+SOJml7r1XAyq5wVulc2FbXajsBz2dfwTadXAqHEEpWkE7
	J9bMa8/NIsOy6FAf5zZ0XCv/UYNtuvkOQAhhNfwJJ9CuGlhAxv77wyFs7rI+RE9//Dd3+x6YMfd
	ZYi7EsKpTs1DVRQmd6lH1QOU98i0eiqrYROa7QgL05qYThs/LfSermfBPSzMNuj+kyFNDrldtiB
	bbTOMn6M+iqqrDWi4Q1OIjOLj0GhzF5dSAIT8XUHoVjPlge5lk0A6LFeMRwr/cRxGIXquCjR6eU
	s0Zo+R3BcfKtGNZo/OvpQ9zv//9aRYh69SPZgCKBZu4hohY/FRKB7nBGrpbIa//DrFl96FHLLy+
	yU4yks7W7+SKb4yuy9aXWjQBda+erW2GJ5Ngbi7pytWIg6+pz95UCyjUFM2D8p6w4LK3Hvjx0q7
	uggM216/TyxOoE2nCTh285Ii7vZ4q3iIN9opS+UhWxeKS4Pdkk5Dz45jG/OTMRf1syipDlHEzj3
	Hc0TRV7BqrQaY+oqvNKC8IH8eNYFdyPzKQUZzg0ps8A6div4NHM0yRYkrSjDQbgp7vJ3y/AzL49
	3bfAVKYxNtOVEqBVTrJrdHfwevR+lt2xnWBAGSC6pbDYBtdVM/FO2RuTb92BsbUt7+4ceVtak8v
	Ayf6ZQQ==
X-Received: by 2002:a17:90b:4d05:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b8e06beb79mr684020a91.50.1797053153108;
        Fri, 11 Dec 2026 21:25:53 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm632057b3a.26.2026.12.11.21.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:52 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dgc@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>,
	Daejun Park <daejun7.park@samsung.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Date: Sat, 12 Dec 2026 14:25:45 +0900
Message-ID: <20261212052545.6-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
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

On Fri, Dec 11, 2026 at 11:19:50AM -0500, Josef Bacik wrote:
> I raced readahead with hole punch for 2000 rounds, and none of them left
> stale data behind.  If I take the invalidate_lock out of readahead as well,
> almost all of them do.  There are no new failures in the auto group of
> fstests.  Patch 1 is only compile tested.

Thanks for fixing this. I tested both patches on for-next ab1a77ab136c
in QEMU/KVM guests: an nfsd server on XFS and a Linux NFSv4.2 block
layout client, sharing an NVMe/TCP namespace from a third guest.

Patch 1: the client writes and fsyncs 300 preallocated 1 MiB files
while threads on the server keep reading them. Files with stale zeroes
in the server's page cache afterwards:

                        mmap    POSIX_FADV_WILLNEED
  for-next              300     0
  patch 1               0       0
  patches 1 and 2       0       0
  patch 2 only          300     300

Zeroes reaching the disk also happens. With a 300 ms delay added before
the conversion, a 512-byte write on the server to a stale block zeroed
the rest of the client's data in that block. With patch 1 the data is
intact.

Patch 2: 40 POSIX_FADV_WILLNEED calls on a file that another thread
keeps overwriting with 512 MiB buffered writes waited 1.9 to 2.2
seconds in total, and about 0.1 ms with the patches, on a kernel
without debug options. 2000 rounds of hole punch against readahead left
no stale data. Without the invalidate_lock in readahead all 2000 did.

The other tests also ran with KASAN and lockdep enabled, and they
reported nothing.

Tested-by: Daejun Park <daejun7.park@samsung.com>

Best regards,
Daejun
