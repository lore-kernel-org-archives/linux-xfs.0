Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388143;
	b=0eUvl3T/WvYjYgLcvE47NwDngRnYSZxW+owGLMsBDSyEvuTnbZxObYq63GQBRSQ3riCt
	 8T5wzJf3TCHFgsmBL9XHWh1t4W7gHFQ5aE0ps5Qnmsw8OeTkF+lBSus9AndW4nCQMJ96l
	 OwkYx3C22t30mQ99VtFWvJaEVCG5gQsIKBEPsRFBZilvVjEDQMmxcUXYRDFxDkW1IpiXR
	 APxKeupkRmXZNctGvzhq//OYWwvi1V0K0P7LcK14YzHYbmSDyAvGm5KTocVmOtgYMN3mc
	 Q6zC5E676cD9Pa7M+12yKP+GiG1tG9EbDwak/VMfeT8z5xh9CbV6vr5zmuB3sln9qow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388143;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=wWRUd/A3wlX+8Zjddpd3PBa2muOZZP90aRYE5anC+ns=;
	b=iqFEg9It7O6Ei3yxRtTAxFAmgWChoisifAJOeJPRmxiYffx3ajJPU7HPu1QnC7nbIpjA
	 IU/goPjNEzHpKm/gu4xHZ0qGGaPtEpPn5XXjV5Ppv9RpBuDjhF8+L7OF8NXPYTOB3r9Ct
	 l5e/H7jW/wrsoQQywJFcRgi9MeLn2VJRFdo5q2fbK5VgNA+QBtT0sSL15w+O7JtJA99ID
	 qUJr94yB5+672nZlgcl2X+xui8QwdQ4YrQ1BvgxI3sOR12TKf47TV9oJLt2qCG3sTSVs/
	 3att9ksqpvrONEZM1J9ugU+VZ4Cs61a9r0Uuq9/S0aU5jGzqZ67LWiclzmMgEvsUlyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=KBwNl5BK;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0119C606A32F
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0119C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=KBwNl5BK
DKIM2-Signature:  i=1; m=1; t=1797388140;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.com;
 s=s31663417:rsa-sha256:GzsKpLIbcV/QmsByx2gQD9htbmGf
   /ligGIOtTUm5h6gTL51xS7R4cgMNcK6VNKCuNSOpt/g9/dwe64NhlkpyIA86DhrpLV2aACJ19kF
   iEwR3yndCQk64LjLKXnERlAZ6+NkMz3fpXIFXPF5tkP/VF88KVilJhpwG1Bj/Wqydj3M7xvU6ph
   OYI4U+tZlt2ZnL0NaPJfTLL6hxB5Hw0/Xz6cTCKoqjKYOTzzl2p9glgJoDEAmOIpvoDRcUEBRsK
   04uNBkYEIWdnPVVje1CLGkgfZHUjUfWSVjL3Qzye406WqLyAaCRWsW4U8gD2/C7J4u4Ge7RoL+J
   eC8cyWgdqvPiVQ==;
Message-Instance:  m=1;
 h=sha256:
   0bkKTpy8ja6/dNDU6M9x5BAXYRAt1UGz9QPuNSpV2CU=:
   wWRUd/A3wlX+8Zjddpd3PBa2muOZZP90aRYE5anC+ns=,
  sha512:
   s0vzXJMxinfmkf2q9WYqQzgGk1xIENEJIlBUt+AUVxmWtUTdf+uDwhsyNgXqLr/7VIqFP9BJp1newcq3ph4Dcg==:
   uN+ZH7mK5a9SrlJETSeCmKmhdOvpfTIa277RMsNSuIDXjtHNb1ysRbLHF19j3+p2PgLRhd5+d8ic7qaUr+zvFw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797388134; x=1797992934; i=quwenruo.btrfs@gmx.com;
	bh=wWRUd/A3wlX+8Zjddpd3PBa2muOZZP90aRYE5anC+ns=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KBwNl5BK2CnzX0BKU3o6ACH2HQQrkg+WwjlvUrrp8mnH6MLeoH1nd9E2sUXPUcg9
	 D8agwcZE+OBqPqWT07KLijZr8c4jOGHJCBGmyeQ3DID/0S24+gmmdH5wDpVENfST7
	 vXle7FqVkC/KwGAez6np/J+QDsP25dVIECicFrqvr+lzGsSUEveZeVSdRXGN6BaXL
	 +Y6xvcM8auh+PJv5r1+tgb5s8103Mgl2hu3FmT6/Jj2qakRHdNjFrKZChojFXDzkX
	 FBi4jnsnb3R7SK6yevEx4+c4FzhYuUm/Hklzr08IKO1uX4V5clAkAq8VEsP7HE3Ib
	 WCkC2iEOLUHTSma4qA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MnJhU-1y4ykj2By0-00aGfb; Wed, 16
 Dec 2026 03:28:54 +0100
Message-ID: <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Date: Wed, 16 Dec 2026 12:58:49 +1030
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: "Saverio M." <saverio.pub2@gmail.com>, Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
 <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:blS+ds0VzehhGnWXH5VOL8/cTTHqGSF2GIXeqkaE63xo3/eWEGP
 3omBa3hA7LuQaoBwy8HEW7TIlU4fuiItn3WbLV1idRcwv2FLS1eV7nOL9PM8hL9agCp7V6i
 yM24k4ybc+xIQka0ONtTLZMO2a5IyjIeyNzy0rDxXaGec2fWjjVLbCQBCx4QM/YJJGlrLMk
 AJ/jPmo3Bxxl6URyyKBiw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:mnv6yfdJpi4=;duxN7N+L+k0XFXYigo2t5BmYY8u
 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
 eCqSDjeHzSL/DnL8rITfiGqJ



=E5=9C=A8 2026/12/16 12:51, Saverio M. =E5=86=99=E9=81=93:
> On Fri, 11 Dec 2026 19:45:08 +1030, Qu Wenruo wrote:
>> A false csum mismatch does not only output warnings, but also increases
>> the device read error counter, which is persistent thus should be=20
>> avoided.
>=20
> Hi, thanks for pointing me to this patch :)
>=20
> On Btrfs RAID1, I found that the same race can cause read repair to
> write bad data back to a previously good mirror.

Indeed, this part is a new problem not mentioned in my original commit=20
message.

I can update the commit message during merge.

>=20
> On a 7.3.9 build, I ran 20,000 pairs of O_DIRECT reads into separate
> buffers without a single checksum failure. I then ran concurrent reads
> that shared a destination page. When I repeated the original test with
> separate buffers, Btrfs detected and repaired bad copies. Every block
> still had at least one good copy.

In that case, you may want to add your tested-by tags to show your=20
contribution, which also help the patch to be merged.

Thanks,
Qu

>=20
> I included the reproducer and console log in my report [1].
>=20
> Regards,
> Saverio M.
>=20
> [1] https://lore.kernel.org/linux-btrfs/e8c6bb47-b218-4f8e-a7c3-=20
> ab0df4df5e99@gmail.com/

