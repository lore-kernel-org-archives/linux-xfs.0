Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199619;
	b=bQ/s12cP3NkoKyD+xbY2bJr/P2/1yZDZ2nlwp+dqYZOoGp19ScM34pc3MG+0tVLoewPl
	 1CoVsA2aD0Mwj6cEgrVquo2niKcKmWmtxpJuzaw8ZXVJ8n0dHydRMDi+4szRe4SQuaLWi
	 X18MBfN6H6/Kw+cpr2UtdOes7ZvbICmFW5btHgGyTO5ZIuouCM93/PJRuTVKg//aash/L
	 ir3K5kAENxl7QqEEpD/oC+IoxWB5eZsoclm4eOJ37Xg8hLLfhA9ud8NyFWzIPEhv1T++H
	 LCWwzuyUKxfFLvniQz9qYcdDiAFWA+af6R5DWzFCg2RPkrXo4H6b2SCFyGg0FARDU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199619;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BVF2hUuNZ7XsnjUbGGJTIhqsLlyjqy2NPILoEpI0Ep4=;
	b=MqVszYokq3D5B8w5FzmEn+VoIYrXnxOCa7UbjBjm3/hbCOz1zDkgNhcxliQggeG/dW0H
	 THoMivAjZA8D6QjM7m5DRlDkTTiowmDS+zole9V2B0T6TYotSf8bmksXQCekMz3DXBMIp
	 6JYAxMPxnygfIWuV6Wd8jgm3E0qB6Bpea60xkNUIgp4mY2lKB/4F4DtSAEY6Fw8EBfp3o
	 Ruc9tGha266iuhJ/m00I69vTfcDkx1Fg/XUBPUXAX0HswkLWD03GYw+SZGb+gbqktj/fh
	 O5W4j3xMLrsmj4xz14Ig4gvO9CUkK5dpWr7IpMmrAFuXCKKKwSwUpsQFrtnrcdY6z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78330606A322;
	Wed,  2 Dec 2026 08:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78330606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B5BEB68BFE; Wed,  2 Dec 2026 09:20:08 +0100 (CET)
Date: Wed, 2 Dec 2026 09:20:08 +0100
From: Christoph Hellwig <hch@lst.de>
To: Fengnan <changfengnan@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
	"Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	tom.leiming@gmail.com, John Garry <john.garry@linux.dev>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
Message-ID: <20261202082008.GA5166@lst.de>
References: <20261201034922.203226-1-changfengnan@bytedance.com> <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner> <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com> <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 02, 2026 at 03:53:14PM +0800, Fengnan wrote:
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -68,8 +68,14 @@ static void iomap_dio_submit_bio(const struct iomap_iter *iter,
>  
>  	atomic_inc(&dio->ref);
>  
> -	/* Sync dio can't be polled reliably */
> -	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
> +	/*
> +	 * Only poll a bio that starts at the beginning of the request and
> +	 * carries all of it, and only if the dio does not wait for completion.
> +	 * Once that bio is submitted the iteration is done, so a short I/O
> +	 * can't make __iomap_dio_rw() wait for it later.
> +	 */
> +	if ((iocb->ki_flags & IOCB_HIPRI) && !dio->wait_for_completion &&
> +	    pos == iocb->ki_pos && bio->bi_iter.bi_size == iter->len) {

iomap_dio_bio_iter_one already has some of this just before the call
to iomap_dio_submit_bio, and iomap_dio_bio_iter_one already has a
slightly different check for a bio that covers the whole range for
atomics a little bit above, which seems to miss pos check.

Maybe consolidate the entire logic there, something like this (untested):

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index d7105b5dba7d..750c2a445282 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -64,16 +64,8 @@ static struct bio *iomap_dio_alloc_bio(const struct iomap_iter *iter,
 static void iomap_dio_submit_bio(const struct iomap_iter *iter,
 		struct iomap_dio *dio, struct bio *bio, loff_t pos)
 {
-	struct kiocb *iocb = dio->iocb;
-
 	atomic_inc(&dio->ref);
 
-	/* Sync dio can't be polled reliably */
-	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
-		bio->bi_opf |= REQ_POLLED;
-		WRITE_ONCE(iocb->private, bio);
-	}
-
 	if (dio->dops && dio->dops->submit_io) {
 		dio->dops->submit_io(iter, bio, pos);
 		return;
@@ -342,6 +334,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		struct iomap_dio *dio, loff_t pos, unsigned int alignment,
 		blk_opf_t op)
 {
+	struct kiocb *iocb = dio->iocb;
 	unsigned int maxsize = iomap_max_bio_size(&iter->iomap);
 	unsigned int nr_vecs;
 	struct bio *bio;
@@ -356,7 +349,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 	fscrypt_set_bio_crypt_ctx(bio, iter->inode, pos, GFP_KERNEL);
 	bio->bi_iter.bi_sector = iomap_sector(&iter->iomap, pos);
 	bio->bi_write_hint = iter->inode->i_write_hint;
-	bio->bi_ioprio = dio->iocb->ki_ioprio;
+	bio->bi_ioprio = iocb->ki_ioprio;
 	bio->bi_private = dio;
 	bio->bi_end_io = iomap_dio_bio_end_io;
 
@@ -368,15 +361,26 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 				bdev_dma_alignment(bio->bi_bdev), alignment - 1);
 	if (unlikely(ret))
 		goto out_put_bio;
-	ret = bio->bi_iter.bi_size;
 
-	/*
-	 * An atomic write bio must cover the complete length.  If it doesn't,
-	 * error out.
-	 */
-	if ((op & REQ_ATOMIC) && WARN_ON_ONCE(ret != iomap_length(iter))) {
-		ret = -EINVAL;
-		goto out_bio_release_pages;
+	if (pos == iocb->ki_pos && bio->bi_iter.bi_size == iomap_length(iter)) {
+		/*
+		 * Only async bios can be polled, and polling is only supported
+		 * for single bio per kiocb.
+		 */
+		if ((iocb->ki_flags & IOCB_HIPRI) &&
+		    !dio->wait_for_completion) {
+			bio->bi_opf |= REQ_POLLED;
+			WRITE_ONCE(iocb->private, bio);
+		}
+	} else {
+		/*
+		 * An atomic write bio must cover the complete length.  If it
+		 * doesn't, error out.
+		 */
+		if (WARN_ON_ONCE(op & REQ_ATOMIC)) {
+			ret = -EINVAL;
+			goto out_bio_release_pages;
+		}
 	}
 
 	if (dio->flags & IOMAP_DIO_WRITE)
@@ -385,11 +389,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		 !(dio->flags & IOMAP_DIO_BOUNCE))
 		bio_set_pages_dirty(bio);
 
-	/*
-	 * We can only poll for single bio I/Os.
-	 */
-	if (iov_iter_count(dio->submit.iter))
-		dio->iocb->ki_flags &= ~IOCB_HIPRI;
+	ret = bio->bi_iter.bi_size;
 	iomap_dio_submit_bio(iter, dio, bio, pos);
 	return ret;
 
