Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663509;
	b=ENKG+s48WPc9VXLLUT13hulBBVVaJjlG7TjXhlku/MgXmMNlChbp/hIjdKVG5fJLgorZ
	 PMf4quXGV3TlV4PDBi41sazkzcvLwu0cfYTD1i+Pqi2eeQ7aMCo8hlEofFUPHmQ58CwDx
	 9kiPeXWCU0g2WjDIm5abP5Fr8x7vi/spCzUogIgd6DTx5EYHZFSx75ofS7K/XNHaiJjhj
	 CCK84uLbyl1lYKs0hRbztLKM60lFQQZ8r6r3d001cR6W2VXHk16cBmx0H1RgzIrq44FcY
	 Nig+wwunBCnzXj0ouV689XPWQ5xahG2I3hcuekyVLTI3j9KTgzhI37PjTzQKs2uiOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0mOyTALZjEorxi4VaXemVLc20HLypp+eIin/6ofvMrw=;
	b=Mlf6fQUEUPbFMUsBTsjLCftP21dTgvQU3fuMTU6iE6UFMd0V4jOGq3qlWxeie52Wa5Mp
	 pEdPjmojiB+1rHx/j1+fW5s36SoNlsHe7knOhTz7gzVj4G5BWs9TtRlMq6ggnyWiQUput
	 9duSm+rTe1Xv237Ekf8anLdBjkuecC1BN3vigaIL+i2siXdY01A/saJ+F+vPWAgIKf5jH
	 Bh/1WVQSObynRfJN8F7cFqp98/+KOPdbv9lHWxW7+Rg1pdE3oaIQx5RM18j9H1sG+kak4
	 2ieuibvjY2BsM79sPLJh59TpGXlf/P7cY5ZQQEM9AyRR2sjmQbLEccz0oqg4gp7QYTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX04D8p7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFD2606A684;
	Wed, 30 Dec 2026 20:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX04D8p7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC6B1F000DD;
	Wed, 30 Dec 2026 20:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663509;
	bh=0mOyTALZjEorxi4VaXemVLc20HLypp+eIin/6ofvMrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bX04D8p7pmYn5RkknMW1RQn3J69fLs1K06hajSzkMNiGEcgyOb3l9MKFwK+J10aux
	 t6yQWX2TtiqKhO+clPTQMQV7yre7g55PBLDuuqpjAUV6KxjvG6pF+uHTNkaugNwkQA
	 tlntsw+sr0yZ8pgY6hI6vbW4hmcwjipcMsMjFmPug4asYD442lxtmggSb9NcvRgk1q
	 c/gM8vT4RC8swc/6G5xMf4o8svL4/mZfX8LwSZbbD5U+Ffc6iXtpVPZzwbl7/0wcZr
	 M6AVZ9nVKWQXI8q3dYl0eo+9lHMq9RdkazSD1nrwiTVo91yBLh2hNUDO+/OcAXFBHi
	 RArRLXmghxx4Q==
From: Sasha Levin <sashal@kernel.org>
To: Valerio Ruggeri <valerio.ruggeri@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	wozizhi@huawei.com,
	hch@lst.de,
	brauner@kernel.org,
	cem@kernel.org,
	djwong@kernel.org
Subject: Re: Please backport 7e51399bf330 ("iomap: cap DIO reads at the last block of the file"): it also fixes a false -EIO on XFS
Date: Wed, 30 Dec 2026 15:44:37 -0500
Message-ID: <2026-12-30-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAEhxtxZ21C6Jdaf0xioFUkvZtjXiVAH_54K8c2hxCPFF4u-HCA@mail.gmail.com>
References: <CAEhxtxZ21C6Jdaf0xioFUkvZtjXiVAH_54K8c2hxCPFF4u-HCA@mail.gmail.com>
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

On Sun, Dec 27, 2026 at 02:38:20PM +0100, Valerio Ruggeri wrote:
> Please backport this mainline commit to 7.4.y, 7.3.y, 6.18.y, 6.12.y,
> 6.6.y and 6.1.y:
>
>   7e51399bf330 ("iomap: cap DIO reads at the last block of the file")

Queued for 7.4, 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
