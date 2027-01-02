Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868978;
	b=Vu3RmUgRgv8C8kS/7xe3PSjlcurfqDyIoTjn52t6e7u60+4uFLWiU4A8iaSnG1oIyoZ5
	 3AtvcSbGfa46b1KUzORc9qPHW/jwyP/CK0vaHpnvO28fd+xh8gxtVwOO0G9dxrveIzHda
	 Xm6VnvsoSiKwy6u0zve99gKw7dDKHT/tm3rqQrQ8fLWo6InPnxFxIECeKZE1ZolgOHEPd
	 ukcPIURxukKGp5XYmangV9x4Y7ZXsRNkWsx2K3rUaHQPfYbzKwt3xDyznGIzyz8U+1Li4
	 +JE5UVUOfCjR6F7Pyzm5So9wYguCHvPmhIjK0m7ELSlB341K2ziDlTqbw0+vq2ajFPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=65myQ6QFCbZWiU3voEnQcFeNis4nRA8yX1G6N0tuq8g=;
	b=jkO+mE6bp9hV7Zlz8O2urgcE8nU/D9trlhyZ6UJuolr1TFd9e96nb1nzCF/S8MWJpFCd
	 ou4WhmcdtEcafo71NonGHBrE3w0Xsv8WKcAA/9OXVL8oVU8VoW4TNYXlV3N3LIqw40QAC
	 OSgldR5aSN0RMGj+0p6wyL0R2zDNkYjtXqZswR3biV9wi5Kw2G1NfV74qgyzHbY8d/vw2
	 AYSLfqNKjzpEIx27nL6ih0EIR+NwJ10Vw/PyO4BE2p4PBh/r3bA8Hp6J9llyCzMdcZruW
	 qg2+LPaZXligB51gTwVXN+cdU6EScihZmn2xmcBFs8ceeAm980MEjI7J1uSRvPlBDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrZhUuP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E64606A684
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrZhUuP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF101F000CA;
	Sat,  2 Jan 2027 05:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798868978;
	bh=65myQ6QFCbZWiU3voEnQcFeNis4nRA8yX1G6N0tuq8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VrZhUuP0uVYoYMsqgUe1iLrf83yGUmrsHFXi2oiYHsq1hLVVaZEKXyXB3YBs89/vE
	 /yZOCmu1ODxNimvD3iBqsEo7i6hT0DUys24z4iAXLIXZQGLl3FNLngVtri2oOzpRwC
	 tF9FW6iLbKbLJIxh6GPxwf4xRmXRI00lLVpiL0LPsmLqh5ZHINs9ZB9KOdTK9Cd5+T
	 wphO+LmLl4IVPfri7XjpjyNK/nczfzPbv2XhggjCPHJPupJqTSoLHswoadHpbGS80v
	 YoMi4nM5yAv+pwOeIFjSYZt4ZSfFD9xr/IvsZJTVmybrixZf+0SL2gRSYzJzaNgjJG
	 vWFfLsqGiKnmQ==
Message-ID: <sashiko-outbox-295203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] xfs: protect direct-I/O mappings during CoW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eddie Susalla" <ejsusalla@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 05:49:38 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("iomap: let filesystems protect the mappings used by..."): 7
  potential issues (2 High, 3 Medium, 2 Low)
- Patch 3 ("xfs: keep direct I/O mappings alive until data I/O c..."): 7
  potential issues (1 Critical, 4 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102052739.3437=
55-1-ejsusalla@gmail.com
