Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893561;
	b=A7WTNy4aKhBv1yjdylMB4RfWvrNgCYyyTYWRwhtwBFTpCHiHzR/YJoJfhL/t62iN8vwN
	 RbzwVrspuCMzdlRddBctXX7Z6zpDSM15iArPBeJK2itzHKzlq/Ni0EuxRTp2eSpDHVdTf
	 1IJnNd5iADQTgjjdT+ebF+OkexQStTqRobzTKaiAUC/1GZeSLfWDEwcVmuz1sDgPNIDd9
	 mKBpMf2gmeeWvZPj7Y3k4E+BXyh8ntg89S4ms1/7/ePgcRUdeFBnJqwnDQepLZ79Nw3x1
	 XrsAwRoetRWUtvPlVkXL7BIcktYCnR7fMTEXEX+PkXuvrzKbNBO/m+1+pZqmLKckgdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893561;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=795mbDl2p5Wg8kbZkBgL5uX4i21EoNSuQ8Bo9yQvLQ4=;
	b=fyzWqQYfNILL/DJK+Lf8UHKICMTKcmqv97o3MKtgScmJECh3Yn8G9De638TK7v6jGHOp
	 oQnjQkLzNVmDyjpd2ydWRaHF95R2tFfHncGHd+UJ8DtE262ZKlBCM5DWBx9ODRP6T39yP
	 FVwe+NMi5wNC3dIrOt0RhnE+5YaEwdk64Z7fmY5NyPqD/X1EDc0i+MOby0whLkooo8csO
	 JUiLJkLpj0v2cnwo82EWyEVlbbRFKFM7vF4LVqCXruBS7jeBeMaB9OXi229C+4V53dLb8
	 6XEp199ElJ1/OBIei+i8RDbfw5EMd1AxSIg2rpXgXoQVCap/HJBEPpKOAEsSpkuo1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9zdct0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FB2606A323;
	Thu, 10 Dec 2026 09:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9zdct0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF051F00A04;
	Thu, 10 Dec 2026 09:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893561;
	bh=795mbDl2p5Wg8kbZkBgL5uX4i21EoNSuQ8Bo9yQvLQ4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=U9zdct0BtnHmA3I1p7oqsx5CgvJ0cZqvDpYIZLz38eibjqVSKbtFLWIXlIMfv5wIV
	 ZQSNohc0aXQsF1a2GjmZWbXO/rjG+VGvAcPL+sWR1hmfQpaBjmmzQp21m4hKnphdzv
	 FwU9BrCkbKu5PYqh1bo0u0hX+ot02g5d4rcCJhzKtdDCnmwgNckky7ghP9Dx5+m5S5
	 /RRysxlOaiiS8xd66bWyu344BKAUer2CHZ+FhWIOVYaWawzaFKE/5DiFEUdCY52eKu
	 DlR1tMQAnu5GZkoeaPyCtizEXbBg/WevMt1lXniLM3EPGC8zT2r1Db3EQWX8jLquiE
	 R2wd0lCcKQtKg==
From: Christian Brauner <brauner@kernel.org>
To: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Ramon Nogueira <ramon@echophase.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Shiyang Ruan <ruansy.fnst@fujitsu.com>, 
 "Darrick J . Wong" <djwong@kernel.org>, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
References: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
Subject: Re: [PATCH] fs/dax: do not replace existing shared DAX entry on
 read faults
Message-Id: <20261210-ankam-skeptiker-barzahlung-da28dbd23b49@brauner>
Date: Thu, 10 Dec 2026 10:05:56 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Fri, 27 Nov 2026 08:32:51 -0800, Ramon Nogueira wrote:
> Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
> shared") replaced the write-only cow check in dax_insert_entry() with
> shared = iter->iomap.flags & IOMAP_F_SHARED so that
> dax_associate_entry() receives shared=true on read faults of shared
> extents as well as CoW write faults.
> 
> However, unmap_mapping_pages() and XArray entry replacement were also
> switched from cow to shared. As a result, whenever a filesystem sets
> IOMAP_F_SHARED on DAX read faults (such as XFS on reflinked extents via
> xfs_read_iomap_begin()), every read fault on an already-populated entry
> zaps all mappings of this file for that range and replaces the XArray
> entry with an identical one.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] fs/dax: do not replace existing shared DAX entry on read faults
      https://git.kernel.org/vfs/vfs/c/fb34f7b1013b

