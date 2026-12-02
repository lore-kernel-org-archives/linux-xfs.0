Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210968;
	b=Jkkp7RzOJoHi4Kt5zqu/X3Fy0ZS8KGR+0RtSi0i4j+tbxJI0CDiV9Z10ClclkWDFmYjE
	 8y70urNP+ustN4FsjYBitj98ShlpK6ZPTY+2tQqCxJ8aAt8wM03RYaeV9yHzj3Yuti14g
	 ycwOn2pSwG4sMPfWmuvJ61DmKfHZhT5oHBHLhhAXkMDb+r+oombojFv/ShE3hJ28CFTyb
	 KRULF3YyVAfToPL+JqT9iwaOQET0N46S0hrDNDFtBFRKuRYXoN1kSinIExNhBZalfAzy3
	 dGVwNR4wrhYVj/C0Wh/a2L/enaB0icgUnazGfNjmOgIpRmKcCKsFyaLNwRtq5XkbP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210968;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:MIME-Version;
	bh=990cIdOqUQpOHGrF3kQrymbeB4BaLzfoo24R2MWN7UY=;
	b=tgpKAgfe7E/rGxnPZor9uSxo6QI3W1HQE/5JqstKFHnlADAAoXnJqkcHJGNRy5fbt4rm
	 BCFEo2ZB39EuM74G+CKVlLiLqmhUrvz6zG3bzB1N0t9+Y0/qrGq9HHLGlcKhi9XET3Hvr
	 vTM8fxTObFEOMFZT4d71iNJGvAvVgakIbHZxGhXaWMEpaqR+/HlNGDPGSFJn8hzOS3HFP
	 mEJefbS0xC0zP4otD3qVnDrST76RUzpmj3tZ7T23TdBkD5pPSgu9HSVBUrPhcPqeMWzcO
	 fIMbrpKybFUZObUxaWASA6NODvd+mvtCofqKNnkCccyuTDSV7JMeErzFntPA2UmS4wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=knOn0S2U;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24450606A33A;
	Wed,  2 Dec 2026 11:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24450606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=knOn0S2U
Message-ID: <e3cee0f380b0c102aa41d2bc78c3435c7ae14a13.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1796210966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=990cIdOqUQpOHGrF3kQrymbeB4BaLzfoo24R2MWN7UY=;
	b=knOn0S2UWuA+aQgQTEtKLxbLZMby6AP2cxlDONcEdmhcjVh9esV6DPLxgVFpV2IdJAGCHF
	6na4r0zHZIdzX3RzdM4nB/Xdh6pq16ac7Kor42ast4ZCgD1w7SAmE1uvCtIuJRkngySrkZ
	Pfm3iFoM3U7GtrTe6TuOVJrSkwzwnXM=
Subject: Re: [PATCH v3] xfs: fix unaligned access to rmapbt high keys in
 scrub
From: Stian Halseth <stian@itx.no>
To: Christoph Hellwig <hch@infradead.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, "Darrick J
 . Wong" <djwong@kernel.org>, sparclinux@vger.kernel.org, Jan Engelhardt
 <jengelh@inai.de>, Dave Chinner <dgc@kernel.org>, stable@vger.kernel.org
Date: Wed, 02 Dec 2026 12:29:24 +0100
In-Reply-To: <aw_Ist5fucVFQeje@infradead.org>
References: <20261111103047.604541-1-stian@itx.no>
	 <avSHkadYwEjnKF87@infradead.org>
	 <637ac952837ebabd9fdd1c28bbff09cc5ebb83cb.camel@itx.no>
	 <aw_Ist5fucVFQeje@infradead.org>
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-OkerOa4okqZZje2Mveui"
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


--=-OkerOa4okqZZje2Mveui
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Christoph,

On Tue, 2026-12-01 at 23:28 -0800, Christoph Hellwig wrote:
> On Wed, Nov 11, 2026 at 08:01:42PM +0100, Stian Halseth wrote:
> > In fact struct xfs_rmap_key is already packed in xfs_format.h. The trap
> > comes from reading it through union xfs_btree_key. The union itself is
> > 8-byte aligned which is why gcc uses an 8-byte load for rm_offset.
> >=20
> > I guess we could mark the union __packed. The consequence of that
> > is that every key access through the union would be turned into byte
> > loads on strict-alignment arches. If you would like, I could test and
> > measure exactly what that means on sparc64.
>=20
> Did you try this?
>=20

I have now tested it on a SPARC T4-1. As I expected, a plain __packed
fixed the trap, but introduced some overhead. About 17% slower when
writing a file with 20000 extents.

Since every btree key on disk is at least 4-byte aligned, I also tried
__packed __aligned(4). With this, the performance is within noise of v3.

Numbers from a 2 GB image with a 3-level rmapbt, mean of 3 runs:

                      stock    v3       packed   packed+aligned(4)
  20000-extent file   3.16 s   3.15 s   3.71 s   3.17 s
  200x scrub rmapbt   85.6 s   52.1 s   52.3 s   51.4 s
  unaligned traps     23.7M    0        0        0

I suggest a v4 with the packed+aligned(4) variant instead of the scrub
change. Do you agree?

/Stian



--=-OkerOa4okqZZje2Mveui
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCaxABFAAKCRDoeAEuJe36
VkzZAP9FZCaAb5qjT76T6rMzNN89oNDYaVn+NBnvxl2J0e+lQQD/Z55wOUItg6V0
oeJcKEgGmf/E9p9CFHREAtXppjWz5gk=
=jPiA
-----END PGP SIGNATURE-----

--=-OkerOa4okqZZje2Mveui--
