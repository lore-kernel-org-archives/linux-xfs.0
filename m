Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701293;
	b=kTDCvErbMAu+uaL8HVRx7L8VgMpwmjt/tr3TiRN1dvQKIOHTS40RnLgOM7hmnEUTuf+f
	 Ehj4/51GfxsxX0dQejvBNc2Bcw8pW2Q5QaPaNiKbRnMueg/PDYAoiovFoGIwY9SHZdRXj
	 DWgGPSy8OX9kP89V2dYYTBc+9y4SGwBafr5zdXgpdh5cx6tLING4T5md62GP6hXXWb8G4
	 67rGoE26W7uOAvq6zobSUjgnaecHGlyFZ/z/PksGsUqQDQWuHg16XiXBhmPPYAE8uen3s
	 sHF9k0PVbPYMcNsE9KOTSiQT5mEO7Mhdei2K/zeo6CKRJIqam3Eal63AeoWSiWsvbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
	b=5CjC3ggIXuNqJQ+9yZw4jxYpc93l2UTWupy5le5lWzEbcYxEBmNg3XiG85Mj9DVqdimQ
	 rfO3YjnJG09Jjl9qiE0ufOflsQsc0qTyIzPywhIuUZP3M1qOpDiaUl6/iJfq6nMMAdrby
	 gZ9/D6v93DQpEruWcYeaahqKpK2/kBVjq4sDTeZGY8y9Jhica3iQSeoj49mjjRBBYkjWW
	 VbKAQCJlQY2elL9RJCLOZMX1TSDDbPhYPwUMdxx1ovWRh4cZ3NJhyweIpBYsW3VwX1+rh
	 3Mx7VUIiPG1rjSyHh/g91p3I6U9QiGFquZy9fHeG/PuN8JGpzZ+oNnjZPeZr0ooqpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0eCCtX4;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0ED606A333
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 03:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0eCCtX4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3204240b3a.2
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 19:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701292; x=1797306092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
        b=j0eCCtX4XV/M+9HgXXtg55xnhTI8o6tbG4fPB20U//Xshf+L4H+pUprN3/7xVC7udq
         e3/HyN4AY6PskSXHMC9kqy7MyCq+QUmzr6eLNBHm7F617WxonBYH/JUrQnWx7wuyrlyz
         TjnoWwRrJHKkrRPNLQf0CSuoEMraOzZS2SHXt1ue7yfBpOeBf6enRp66H7/62NohLust
         GZviSXftSgSV2A09lE1oVHgblTty1LsBCIu7MnKrvu2HXerkqrQ6ipx7vOAKXISNbW3D
         8X/hO6aW62P0OKvcP/r4a9ZkXVI9RcF+RCIj23r3rWflQkXbZjDZQafTYZ7SB8/NP7A2
         M3yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701292; x=1797306092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/b/hqKS9lwsiGqIYQQRGk2tUHyL1B8Aa5Lgh5eb2qm0=;
        b=NhNxsgvuuHZHZaYx7GWJK5jw+a7jsajKuYMEWO/W3DlGUu9nlpRFP49+rrGrHYv4M3
         7DOXYGvlipg2j140ibJhVcYofCPDCR47Qxwkmu8Avee0FbDi3DlGvTsESQ4a7FFcmWVm
         nENUrEv4OERBS5ipo/GP9oWgJZEsIXXteVa1nJVBenEus72UxaWVA8SWzioZMtVvyvRc
         /ytLZYPiFm41jebzOrI5zQewb2kSQ42wgI8EUsG2lDJQLG0fSoNTAof5Ot1O/2mfMQct
         ibUg4xCkhw8sN/CpvSJdvWs8O5CgU5JYxVWJgLWYHR+FcGvzaFCYqtlJ5gYwGhwC13Ws
         wINg==
X-Forwarded-Encrypted: i=1; AL+hErEGgnSH9okC/BJ1zhxjCup1RD9Qvu3mPilYxrqDjhIEhef3/w7maFNa9Uml867UdKau9eOlHx7wDtg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nY30IxUbeuaIEM/MI9+f3AiSmf7hITKCC8gnKOK2QoQIPrr8r
	wNxBdVRFFZOQCcfGTkYy281iFHYoCgOtuZOaEe2IBMfWLxhBZyVFOmhZ
X-Gm-Gg: AZFdTZc8V2LxA+xsmivT2eTSXY8Kodoha+wxPFI/i3WMUcg96TY5oWmr3gYakapYJMW
	4PV+6nWYXHt5Pwq7yCFOXK42LwvrSstydLprQ5qFfNcZ6+0E1ET0aTmQvtD7/BflAyR+EgrCV58
	Ia7V7K55kNuLj0P5YTFEkPZilbwq/zuANyfmsPRC/znH32QBmPznh8WyUCJXRM9oqZwtM5C4o4n
	xzbE5sASSo4WKarzY+nSrpnma76m7sLy8fQ54tSz/9iG4mgvs8r9NJtjoxK8ag9vbRveoYhOktT
	n04tFrfxSirxaKvHoek0v7xnBRDRjklliRQnMt4geRMZrmUqIhu/QQaltWO2y5GoqZGq+AbQQXV
	RSSRvzMC61Z6C7xEjnvNzZLivoJvvV4ycFPed7YcwRLEpJh3F97S7dF1mAY3nbTgioIpsDegUsr
	xzRF9MhCeHYEN1p8mRXtHau+KHvVm1IZpWuO2owIxuid6jxRcqC+UC5BsbIs+lUksgng2j+GX76
	/ukKJVVGnwwOn3URO1RYhAVG4gdTU1USutDFMFOuhzz8dtwD1UmFKXd1arnWpGlXEubFi+Bez/d
	GSgjB31cMoGPsyDWEY8GTAlx78HvMd444rKusExk8zralbZFPJNUhlJSXc6Y
X-Received: by 2002:a05:6a00:f8e:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e275e14b16mr3637667b3a.47.1796701292341;
        Mon, 07 Dec 2026 19:41:32 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm4090482b3a.56.2026.12.07.19.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:31 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] exportfs, xfs, nfsd: map a whole pNFS block layout in one ->map_blocks call
Date: Tue,  8 Dec 2026 12:41:22 +0900
Message-ID: <20261208034122.19-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201082453.GD26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-2-6d85b1388739@samsung.com> <20261201082453.GD26856@lst.de>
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

On Tue, Dec 01, 2026 at 09:24:53AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:26AM +0900, Daejun Park via B4 Relay wrote:
[...]
> > lockdep. With XFS_DEBUG, generic/013, 075, 091, 112, 127 and 263 run,
> > and 075, 112 and 127 fail with fsx errors as without this series.
>
> Interesting, I've not usually seen them fail with pnfs layouts.  Do
> you only see this with DEBUG enabled?  What is the failure mode?

No. They fail the same way without XFS_DEBUG and without this series.
All three end with a Size error: fstat() returns a smaller size than
fsx wrote. I traced generic/127, and the cause is in the Linux client.
Its fsx run passes over NFSv4.1 and fails over NFSv4.2. I have not
traced 075 and 112. Over NFSv4.2 two client issues show up in 127, one
after the other:

- Size error: with delegated mtime, nfs_getattr() starts writeback
  but does not wait for it. fstat() sends a LAYOUTCOMMIT for the block
  write that has completed, and another block write completes while
  that LAYOUTCOMMIT is in flight. On the reply,
  nfs4_layoutcommit_release() calls
  nfs_post_op_update_inode_force_wcc(), and i_size drops to the
  server's size. With Lucheng Bao's "NFSv4/pNFS: prevent i_size
  regression while layoutcommit is outstanding", the Size error goes
  away.

- Zeros read back: fsx then reads zeros later on. It uses
  RWF_DONTCACHE, so the read goes to the device, and a NONE_DATA
  extent from a READ layout taken before the LAYOUTCOMMIT hides the
  block the client just wrote. That is the case of my
  "pnfs/blocklayout: don't let a READ layout hide written extents".

With both patches on nfsd-testing without this series, the fsx run of
generic/127 passes twice over NFSv4.2.

[...]
> >  static __be32
> > -nfsd4_block_map_extent(struct inode *inode, const struct svc_fh *fhp,
> > -		u64 offset, u64 length, u32 iomode, u64 minlength,
> > -		struct pnfs_block_extent *bex)
> > +nfsd4_block_iomap_to_extent(const struct iomap *iomap, u32 iomode,
> > +		u64 minlength, struct pnfs_block_extent *bex)
>
> Can you split the refactoring of this helper into a prep patch?  That'll
> make the real change much easier to read.

Will do. v3 adds a prep patch that moves the conversion of the iomap
into nfsd4_block_iomap_to_extent() and changes nothing else.

> Also maybe break up the nfsd/exportfs change for the new interface
> into one patch, and then another one for filling in more than a
> single extent in xfs, as that might be useful if we have to bisect
> bugs later.

Will do. In the interface patch, xfs still fills one mapping, and
nfsd calls ->map_blocks again until the range is covered, as it does
today, so the layouts stay the same. The next patch lets xfs fill the
array.

Best regards,
Daejun
