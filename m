Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.87.16.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634872;
	b=p3P2gX/Z1YUjRUhs6EYkD0lEWui+V6Fx+cwBrFk89aUiv67B5v9LJ1cLjxew0wJGcpwd
	 hZjXmiRbNyiha+zYIrPnFJhWdCizx61A3ywcGSnl8giaRY8AOuipbU1J9MdMfjCTY1YO0
	 QKgRC7QkmXJleApKvpmeEdvxGC9eoRJlmmByF1Su91aEOu0A40x0iY1h6rrAK9whTFyQv
	 sKgWctBpeCTZ8F47MHM9aqmADkgaZz4cm3D6+2Cui5ehT2pgE06oQ+rHf9arN2gOW6J4p
	 1jtmhS6cF6D6enxyMNXB+G0E3cLrQEG3XLYj0AVwNLOaPmRJOO2GUK4pr6yzC00UBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634872;
	h=DMARC-Filter:Received:X-Loop:Subject:Reply-To:Resent-From:Resent-To:
	 Resent-CC:X-Loop:Resent-Date:Resent-Message-ID:X-Debian-PR-Message:
	 X-Debian-PR-Package:X-Debian-PR-Keywords:References:
	 X-Debian-PR-Source:Received:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:X-Spam-Bayes:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Type:X-BlackCat-Spam-Score;
	bh=YHXES6vlej7z0w81ZPwEKhp6tVdliWzoLuzIKeCLh1Q=;
	b=K/RzcwNZxrOd9F8vy6Fw10jQBd/dYfKllNrzwFC06gDuDQIyG3Qr6Ung6sz2zq4x+Z+D
	 Nx/A+Roq2T1X5bBOpnqkMSjYEaC/eQbJjbogqLETYgqyJZ0edAvdh6et9/eRun1GEI06v
	 kN/T9Fq5nunqp97o1Yo0PG8au34Y7rdMr35c+ZcIv0ifN0Sg/qLfp7+mMxpdjd71598yK
	 XBV0tyZHgpeYEYLsm/jHmrBRklaNjFiVwaIgmhLBzwDh1BI9IUmUAUZJQjbpE9PjNpSNN
	 NlWy0tzvcMrFdKELpicv+ql04/WtyzSte08EvRrEc7pK9Nf4VQ+ne2R2JHT0rBLag8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=free-vortex.org;
	spf=pass smtp.mailfrom=buxtehude.debian.org;
	dkim=fail reason="signature verification failed" header.d=free-vortex.org header.i=@free-vortex.org header.a=rsa-sha256 header.s=mythic-beasts-k1 header.b=BZxBl3bJ;
	arc=none smtp.remote-ip=209.87.16.39
Received: from buxtehude.debian.org (buxtehude.debian.org [209.87.16.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78461606A32E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 23:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78461606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=free-vortex.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buxtehude.debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=free-vortex.org header.i=@free-vortex.org header.a=rsa-sha256 header.s=mythic-beasts-k1 header.b=BZxBl3bJ
Received: from debbugs by buxtehude.debian.org with local (Exim 4.96)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1xegwj-003gek-0f;
	Fri, 18 Dec 2026 23:01:05 +0000
X-Loop: owner@bugs.debian.org
Subject: Bug#1149571: [ANNOUNCE] xfsprogs: v7.2.1 released
Reply-To: Francesco Poli <frx@free-vortex.org>, 1149571@bugs.debian.org
Resent-From: Francesco Poli <frx@free-vortex.org>
Resent-To: debian-bugs-dist@lists.debian.org
Resent-CC: linux-xfs@vger.kernel.org
X-Loop: owner@bugs.debian.org
Resent-Date: Fri, 18 Dec 2026 23:01:05 +0000
Resent-Message-ID: <handler.1149571.B1149571.1797634746877678@bugs.debian.org>
X-Debian-PR-Message: followup 1149571
X-Debian-PR-Package: xfsprogs
X-Debian-PR-Keywords: 
References: <179080491253.7201.8697529754428195540.reportbug@mars>
X-Debian-PR-Source: xfsprogs
Received: via spool by 1149571-submit@bugs.debian.org id=B1149571.1797634746877678
          (code B ref 1149571); Fri, 18 Dec 2026 23:01:05 +0000
Received: (at 1149571) by bugs.debian.org; 18 Dec 2026 22:59:06 +0000
X-Spam-Level: 
X-Spam-Bayes: score:0.0000 Tokens: new, 14; hammy, 150; neutral, 148; spammy,
	0. spammytokens: hammytokens:0.000-+--H*UA:sk:x86_64-,
	0.000-+--H*x:sk:x86_64-, 0.000-+--H*ct:application,
	0.000-+--H*ct:protocol, 0.000-+--H*ct:micalg
Received: from mx2.mythic-beasts.com ([2a00:1098:0:82:1000:0:2:1]:58985)
	by buxtehude.debian.org with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <frx@free-vortex.org>)
	id 1xeguo-003gIn-12
	for 1149571@bugs.debian.org;
	Fri, 18 Dec 2026 22:59:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=free-vortex.org; s=mythic-beasts-k1; h=Subject:To:From:Date;
	bh=YHXES6vlej7z0w81ZPwEKhp6tVdliWzoLuzIKeCLh1Q=; b=BZxBl3bJWJdIhD6TYq7MssXZhk
	NqSeh5sQ+nUDe9m92ZISsszG6p+n71DYaQml9OIFrxsLZnhgsKZAbPBDWmSzuQ6KAUDmXaiIwHwoM
	9J3D7Ue8wCKLj27Z/gnC7Gf2DJH9UPS5Gxxo9z1+d58baVhtOVMUtH9IDK8VSm6i7q0V2Xz1K9n9o
	DrpjvpWSydiQiPcZCrmXqorskQ+Bqg+ve9Uk8bH3HtCB2mFX2OOIOggJU+gYs6k5P3wm61piGuUc0
	yfA/JqIfq0byvr8/nb80zFkYbVmatCl7oObIcmnoiSHK/AdqKSwRO/ius/1A8jelmEWWkG0un9pG/
	CB3ANXkw==;
Received: by mailhub-hex-d.mythic-beasts.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <frx@free-vortex.org>)
	id 1xegum-00A9Ln-0s;
	Fri, 18 Dec 2026 22:59:04 +0000
Date: Fri, 18 Dec 2026 23:58:24 +0100
From: Francesco Poli <frx@free-vortex.org>
To: 1149571@bugs.debian.org
Cc: XFS Development Team <linux-xfs@vger.kernel.org>, Michael Biebl
 <biebl@debian.org>
Message-ID: <20261218235824.771b4822@crunch>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
In-Reply-To: <atXAJ7URtviMiU4g@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/f+S=+N_l1yovRuiTh.P2jBV";
 protocol="application/pgp-signature"; micalg=pgp-sha512
X-BlackCat-Spam-Score: -16
Message-ID: <20261218225824._coO2vdI6i14NIe_8WAVcQ880i9JRPengMXmUd9ukuo@z>

--Sig_/f+S=+N_l1yovRuiTh.P2jBV
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 19 Oct 2026 09:01:45 +0200 Andrey Albershteyn <aalbersh@kernel.org>=
 wrote:

[...]
> Andrey Albershteyn (1):
>       [5b1b80646faa] xfsprogs: Release v7.2.1
[...]
> Darrick J. Wong (7):
>       [d28edf8b3722] xfs_healer: correct xfd_ API usage
>       [fde1eeed253a] xfs_healer: fail earlier on non-xfs filesystems
[...]

Hello,
could you please clarify the status of Debian bug [#1149571]?

[#1149571]: <https://bugs.debian.org/1149571>

Do I understand correctly that it is fixed by an upstream release?
What is still missing to see it fixed in Debian, as well?
Is it "just" a matter of packaging the latest upstream version?


On one of my Debian boxes, I have package `xfsprogs` installed, but /
(the root partition) does not use the XFS filesystem.

I still see the bug (as the original bug report submitter Michael):

```
$ systemctl --failed
  UNIT                 LOAD   ACTIVE SUB    DESCRIPTION                    =
  =20
=E2=97=8F xfs_healer@-.service loaded failed failed Self Healing of XFS Met=
adata for /

Legend: LOAD   =E2=86=92 Reflects whether the unit definition was properly =
loaded.
        ACTIVE =E2=86=92 The high-level unit activation state, i.e. general=
ization of S>
        SUB    =E2=86=92 The low-level unit activation state, values depend=
 on unit typ>

1 loaded units listed.
$ dpkg -S xfs_healer@.service
xfsprogs: /usr/lib/systemd/system/xfs_healer@.service
$ apt policy xfsprogs | cat -
xfsprogs:
  Installed: 7.2.0-1
  Candidate: 7.2.0-1
  Version table:
 *** 7.2.0-1 800
        800 http://deb.debian.org/debian testing/main amd64 Packages
        500 http://deb.debian.org/debian unstable/main amd64 Packages
        100 /var/lib/dpkg/status
```


Please let me know, thank you so much for your time and dedication!



--=20
 https://www.free-vortex.org/
 There's not a second to spare! To the laboratory!
..................................................... Francesco Poli .
 GnuPG key fpr =3D=3D CA01 1147 9CD2 EFDF FB82  3925 3E1C 27E1 1F69 BFFE

--Sig_/f+S=+N_l1yovRuiTh.P2jBV
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEygERR5zS79/7gjklPhwn4R9pv/4FAmslupAACgkQPhwn4R9p
v/47Gg/9GoRF1CNIwJmcxzZmjRKVqrT5w2fG4iRYxBCFspiz/Mic0z0QNpnCQ2KN
WirpyiAGTjZ9zyCMT3YtDIc1nJMSnNqTc/vq657ARR9DK2LEgReui7F5So2dQ/6L
mfbpr0HuVfOsYWMkN+ZBPBw1m3cweykFdL574YSrT9Ncs9rsKppTTYZYNJMCVZ6K
R1hGZ9DliQrUPRThEGs3Ao93X/PNlmkn3ITGxWwNtM8pW7FMpSykqJA2R7Tte/2k
XvxbcMpFwYsIhtfPY+2k9kip9AeYUF1jx2jz01VLtGSAFe/3OjUXqqV02fUoR5MU
Z0ILJH9UB9bP+2Z82abNAtmoH2w37vDA8l8VFq36GgIznILJ/vjCeTuaxdwYS4Pv
ieOEpQbd+vkp5Bq3ts6r6eYPyyf76xzBGDSLHImCLn8f1kcww5p0yqLVzfejJo34
01RzH0UqxNlGanuX2Hm80Vc34apgS18msP8o5L8DbQ8Hjiwky75Y1l60nf8ZAI4v
+CcZw9D+VKcWfd8HXOqEVdRyNFter5SRmFqEZgnjf/1AWK+QFjvhI6jfFKF6kvDe
I1KDMNhsByNNnQoy1s+X3uCtbwITCkqW++TzeW/RiKmcC5Mahqbwo459rh/cnyr1
Jp0pauv5s6o0MPCHjqknxBTY6GYa1ArhEGtbROxjVP60qg6X6fk=
=J7n+
-----END PGP SIGNATURE-----

--Sig_/f+S=+N_l1yovRuiTh.P2jBV--
