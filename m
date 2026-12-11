Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006550;
	b=jrfU+ajbMVYRi9XZdRSYTWvtcGZ0ZDkTNwFg5AvFTARCF92F/L5dfZJuoxV071G7DptS
	 JtWDPpV6gdBbWgQb9y4ia5vcsOEebFJetAK6Cw4vggBz42kfYXWdVojWs/BsmCb7dy16W
	 y5IRjVBfFi43j1AJ5T05Pf24O81fJuYKq9K9OTAkd7r4Iv6FYDxEZVChPj0LNi6ICMQr9
	 NDinriAwPIRCOKUi2T2vnKV7argBUVedPq4ioULnr/NbmB+9PgXUdKL4t4ZOhhlsYQD//
	 7jo4DHMLQ5UgkPqYQOFeEncZdNkwA4jDm1/5LmHmJ3NxJON1u3UrnCkBaguUMyGLybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ZgGVrF4C4ANNhlc6MxNK4muFGvxQmQniFrJTh3PpGds=;
	b=zLTYMMj5q9ySvFG6scKQZ9Cxdb6tDn3NjIuL+b7juw4Di1nVZCmEb2huYMEeG5J+v38L
	 ldiKChz5kU3imGpFDVremHIaW1VHQNcR90jNBBKKGC8h85xIt6uQp9ahPrfW4L64W6gfI
	 DCF8eNtJ7zz6dv1HhvffSkCRn4BXYfgHLpdMQ7sW3bP75mJC8kvjlCOzdsGTh33ScTY1B
	 jvJBjEt5K4l9FVd8Ll+SNsbQijICpZjHBIfm7G3+kQE05hayOCIEplWjcDV/9SoeSOy9M
	 zKnk45X4pwaKD0tn4CQLedGQMbTPX33xHbbDbb7uRoMeWqfXUf+t2hVYhdRT+S4/dzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+AFE37M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77043606A691;
	Fri, 11 Dec 2026 16:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+AFE37M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A961F01562;
	Fri, 11 Dec 2026 16:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006550;
	bh=ZgGVrF4C4ANNhlc6MxNK4muFGvxQmQniFrJTh3PpGds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+AFE37M9qiWGoJj3xxxeLQJeOFdKQF/HZ8GHNgHiIoxENDnDgs3CMT8QkFNrRp4g
	 MQFFeDIXnOBHdE+qGGNiLoK5s0Vnlsz8NFulJZtVNocjDgMOZr3KkDtPrvr6jTXFXU
	 0I1ex7a/Dxi6LcpLxlXi5qaNFQHo2Wtg8H5q5jZTRdrMY7/gUQBmnZAPV3dgMiVMCg
	 N5efk5vm74FkOM72VFC41ckSqwoTPA4MpjVzKCNOPgeXyDwnSfQyKKZ9TBOoBGC+4+
	 pp/Kq5Vf76TIn6U37B3gAyV7SFQOQo2RK1/lTdaX99CrtjsTzwPAmTxPhp5ZAiBWde
	 WyGONKljUfsWw==
From: Christian Brauner <brauner@kernel.org>
To: hch@lst.de,
	djwong@kernel.org,
	dgc@kernel.org,
	cem@kernel.org,
	jack@suse.cz,
	hans.holmberg@wdc.com,
	Kanchan Joshi <joshi.k@samsung.com>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	anuj20.g@samsung.com,
	gost.dev@samsung.com
Subject: Re: [PATCH v8 0/9] write streams and xfs support
Date: Fri, 11 Dec 2026 17:29:01 +0100
Message-ID: <20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125083313.106334-1-joshi.k@samsung.com>
References: <20261125083313.106334-1-joshi.k@samsung.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2194; i=brauner@kernel.org; h=from:subject:message-id; bh=7St3IZJ8tKVvQjZf06muL45IDSj3Ud/TDEgD6S4S4/E=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHCTOXQGIBhQX9T4w0tBTSywAkrkT+sO9CQwBe u4FCkjSaWmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwkzgAKCRCOsFbVPuyx Lfw6D/oDX4bKcMRVMS8uiIOc5xPt5J6Qg852wDyEpkXklrmHbaW9SymoJh5u6qB5i4gsf5NO9WF 3xfo5A+wUvLy0F6enYrbaB6a68umaRcDbJ7QkF+yDLfBj7Bs+ZWTtHuc1CLLG5JR0dK2ja+rXzZ 92YkU6ppqp7Hg92oNNzQngpLQ7E88xbkrhrAbnmF7sNLLjLWES0iV/K2FihR/r1NpdwLF28onCi jxa68Gh9So9UcZtD1xj4DEEE3xc16m4RRcIigTZceEKItGMMPjy6ewv1kXhuH6kBo0UMvB07MIH 9yv264QZtr5QF3xjZ6OpR8iIhGuA8lYIBKoNTD+2YIpzlgtp4HQCvqDwyMuJwC+dAcEuBEONB7a PhTQqvKU0dgdsdMxEjFQqTpcpLvsbsa2CbNHiPB7UK941FrSjuH2uW2daPMGw8E7+rxGsgDjQjn NONSWt2wc1pyqTZqjDTVyOr0juwspIR0XoEBJB6omryCEskqRozXfZpryPAqlQ5cqveqjDJgVpy PK+/lC8G6ZdVfbTN+6F8jkYJoZ2Rq7rqgEOjWJPp3pppuXPAaYpS52UBhcjkcv+NokHf4nlvXrk u5O5vzoLECfH+cTjfft0SdflUadnFlQ+sQL/lOA1nHmA8ZQHyMf+N/NE6Mq1w7gbrR6I7UjKwXm 9sJD+bLIis
 ntzsg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Wed, 25 Nov 2026 14:03:04 +0530, Kanchan Joshi wrote:
> This series introduces a generic interface [2,3] for write stream management on
> files.
> It enables spatial isolation (at sw and hw level) and concurrency improvments [1]
> in xfs by
> (a) steering each write stream to its own set of allocation groups (patch #6)
>     and realtime groups (patch #7).
> (b) connecting xfs write streams to block write streams (FDP capable NVMe).
> 
> [...]

I've taken this now but I looked through it and the xfs bits are missing Acks?
Christoph?

---

Applied to the vfs-7.5.write_stream branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.write_stream branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.write_stream

[1/9] fs: add write-stream management ioctls
      https://git.kernel.org/vfs/vfs/c/8ecf6824c234
[2/9] fs: add generic write-stream management
      https://git.kernel.org/vfs/vfs/c/9454f65ce29c
[3/9] fs: add i_write_stream, exclusive with the write life time hint
      https://git.kernel.org/vfs/vfs/c/7d42682cc200
[4/9] fs: handle the write-stream ioctls in common code
      https://git.kernel.org/vfs/vfs/c/14e2f0ef38a6
[5/9] xfs: implement software write-stream management
      https://git.kernel.org/vfs/vfs/c/b5b2a3d2c9f4
[6/9] xfs: write stream based AG placement
      https://git.kernel.org/vfs/vfs/c/80ea016f4678
[7/9] xfs: support write streams on realtime volumes
      https://git.kernel.org/vfs/vfs/c/88d82ced5bd4
[8/9] iomap: introduce and propagate write_stream
      https://git.kernel.org/vfs/vfs/c/c429194dd6a1
[9/9] xfs: support hardware write streams
      https://git.kernel.org/vfs/vfs/c/650c832daed3
