Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379236;
	b=Stc/eXgwN/U1JMP9qWH9LHKA/qQkYSmxjnisTNwmicW4nVaTaPAjk4iBZ2a7MCaC6K7B
	 FguYc6Jw95JCZSFw1zmxNsMtfvWt/DhPcUGRoQAVyDVwsxaHGWrmFgEnkpMUO2owQ1kn0
	 q0IoFDQdlmBhd9MDFITQLUoo2dykjGg6sIxkQB77HY0NHWNRZdrXF7NpkAkODEJyxBaYX
	 jZkUPQotBEt3nAKzEgxbcuzYiFsgFBmTmFr/bhdAGU9t9H4LUc01buCVa1ovQhDV4oBne
	 4IqjSBLNs6Ka+f5ETo9j0tRDqdzKpZlHXsdEoSiOZNT9HG24ArUudmiHZXzPuy7HtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379236;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Gg6VSNLgy7XxoHR0hYQ+UHNUZSl8SDxprnt+88xjq14=;
	b=1r77Ju3RQOhbc2CKfPWzbkniFEuzA82cD4Vo1eY0i71RWBLc0ijEKTRRmWv2AZasjbis
	 leftzpKANfLa0eNK58DVv/W5hCJTT9rsh7rSjfuVRBuY+RL4NB31fthQi/zRpILQ40mi5
	 T9HRAsJfsPZCz6y4uv5Toz+ix/fN+wv9XI2ZL03stQjcN6NJlYXsaq9V5Ph4p6PTHaFRb
	 6By2qx/Mxg2q6B0kP6sOYcC277Lvlu4Ayb5vw9F8IIFLj4oZg00Gu7nFcoSxU4wpsE9ha
	 eexTu9pJtFc5HA9YkfeCSN9lI5YKgBFlYYGCdEqd9Ls/3vD8c7r0qYmAL6K4BHQI7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3sJASVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8835606A322;
	Fri,  4 Dec 2026 10:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3sJASVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394C71F000CE;
	Fri,  4 Dec 2026 10:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379235;
	bh=Gg6VSNLgy7XxoHR0hYQ+UHNUZSl8SDxprnt+88xjq14=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Q3sJASVSHQ/8yvSvk5j8Y3AdlRe18NRRJa7XC3TPO0XNN+itWkvXv/lw/oHTcr5CO
	 O5wvG7+DVdrCItCdcJyonPmwpeAMILa+efQxyT1L7PHnQg/yg4EL0hsCF7aFIzFJIy
	 B/ICaGlaZh0rsHmTbILyktV2lrVAW9A1zHgElbay3t2jeYOCG4TUlsSTg7szsCcWWk
	 sBtlK0KgWEwqikRP8IZfahgrb31yWxhGDS5xrGI4ipLY/Q3lzjWRp/wJGuXcGWDrCL
	 0pvAj4tdyHm9bp0gYK05TFzDH/bDO+sWmr9saS8ixetW4cZzyeYaY9O8S9t4UYPQ8F
	 yC5AcZ6ooaUEg==
From: Carlos Maiolino <cem@kernel.org>
To: Stian Halseth <stian@itx.no>
Cc: linux-xfs@vger.kernel.org, djwong@kernel.org, dgc@kernel.org, 
 sparclinux@vger.kernel.org, Jan Engelhardt <jengelh@inai.de>, 
 Christoph Hellwig <hch@infradead.org>, stable@vger.kernel.org
In-Reply-To: <20261202190211.1241960-1-stian@itx.no>
References: <20261202190211.1241960-1-stian@itx.no>
Subject: Re: [PATCH v4] xfs: mark union xfs_btree_key 4-byte aligned
Message-Id: <179637923181.161209.17008637290736359657.b4-ty@kernel.org>
Date: Fri, 04 Dec 2026 11:13:51 +0100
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
X-Mailer: b4 0.14.3

On Wed, 02 Dec 2026 20:02:11 +0100, Stian Halseth wrote:
> The high keys in a rmapbt node block are only 4-byte aligned, but
> union xfs_btree_key is 8-byte aligned because of its 64-bit fields.
> 
> xchk_rmapbt_check_unwritten_in_keyflags() reads rm_offset through the
> union. The compiler may use an 8-byte load, and on sparc64 each high
> key takes an unaligned access trap:
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: mark union xfs_btree_key 4-byte aligned
      commit: e51ca8b8ad513297a5abae549c8dc3c45791c7c2

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

