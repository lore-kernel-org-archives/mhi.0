Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808766;
	b=fDJNUw9Ndzq848DX4++a/+4DMdh2iqkkcKZegpXBbKM8GqdmrMKYYlSrRqy4nexLyQu6
	 tdaLmW7/HZNSHRytyndKQGxGPjdWq6rfbgJ/wc1ARcTDMxZC4kC6q24fkDK6QNq5ZoUH+
	 e93y2RbC7A2QAmURlqfTALdrp8qYTOYCBOaYUT+UFkBY5MU26NUqVFdOR3vh5ih1v37aH
	 FTCM/hul0EpyqHh8L5LI3Hk6BaHF5MP5Z54yn2AD54L5ecmgHBEvKgvberQFlfZXp0x7S
	 XMewqrhIVdGAouELEsEUhiGVleqJPASIXgzwUthe10u92wWi83HoLtUh0Dqa86fuVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
	b=hBQ7hGjsI+GnmVTu61l8ugc7IZkjqHsKNTOVyHLUrnWy0I4UNM4n3N/+MQqzvVsxKrQM
	 roru5zSXy9WO0kiXJKF03Pv3Evlz4OnuzypjjXnHFmyzJ8xNNzysQVP87czQDOiZIL/Iy
	 Ryl/VtbLpPuchPNzksPYkpLOExyiYeC7b4JslnjGk8UtAafPye+ODWDwzWLgydjoA8qJH
	 sQO/NYqxZ6cylOlxIAFsBmtYx9uTiXzWGOgVEivaiqxwiejyBVZeB2hzQWyQJWckSVlSw
	 PaZiDtzFoP6cJN+XMl4DI6Mcr61iTSnXDPqvJOqhpG/Sx6t5AlMkOc+Pf+v3FQ2Qbrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoZdPiFs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED28606A31D
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 09:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoZdPiFs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4af52002471so346575e9.1
        for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 01:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808764; x=1797413564; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
        b=hoZdPiFsjzAIRtbL63/c7b7RyIr9sZxw7zcNdVGnH3y5SUjlbUZKWmIkiU79YjVQog
         dihwp6MP3myc8D92LFLtuXcVWt97KPL5iMu+xOuciR+M8S4Ax3NFSYgTmdhuXWVE1CFo
         AZ97sdfE8lMS2za4ov1NurPl5DP4IsZ1ynYc/4cTmkPaxIVYwVnLIpAELaPfrPxgF0Dm
         ru0fdKntWL8fIEPoCY8py4tLYiom2cKp/5DosQkFJ2mBlKxxU6908lIMGzKxNkOD6bjd
         uMDsTeJRlqFbCEXLEMcgrY09xTYfjAM3+9diFxwaOX78OHILiKLj/O9F3F77bvunFUnO
         l4Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808764; x=1797413564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
        b=iH5DlFN3RwxXzvl3oxQAMrXvVo/msHQNpgb3IaLghHztH0uv345qX/y2yxE7gjz/Te
         fQJgPbin8B0xHYFKKh8LGF5gSTM5QrK3DL8+/Km6XGutjkpVgBTXbp/znct8Rxf/9Sm9
         OQe7QLdQ82tBiT7jq8J3g4y4rNIw7e8OcUvJjc+8oFrE17ACrcfGRtb7CLyJPahxeH5R
         RYJOOF5H0sF0bzVuaeEZMPmmm5U5UCnGRO+86qDUAYOFp8SxogBepdQoenii0AMuhW+o
         jGsb6FxnGQnZKfi1M8ajbIlt3CZnMQJzssMTld5i7gXKanSqSPfNKIrHW+dzTzVFcUch
         gtcw==
X-Forwarded-Encrypted: i=1; AL+hErHcWjucgkyiNs5TZaR8NnL4aGIvQIq+be5NaJZe0h93UrjSRZ5dcslEUYM9sNQL/npx8z0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF6Fok/KCRw6gxqSMNg0oJ0r9v527E4Q4ZJWSFntrUobWWSoqVf
	5ACyBJat4jBq5IFTb810Xhjk5XpsXlJMw4eqUoEuE1rbYGqV50MYqw6v
X-Gm-Gg: AZFdTZfftW+QudCxHu/C+8NEstJB0AYRF1fYfX0ej1d6p3NNuGp9odcUexEMuRPnqNi
	ARfFMdqt1jcxL4pPYzfRMuhJJgy7mhe8fPnZZ2kpHG25koCJDRuY32wl715sQSdhpHfUXV1UsmQ
	JwwcGFEBNgKcnGdyhTwrUKYt9W14hSFRu++V7Jp9R7ELUJQ0AtLyIXuy9KJtR2p4EOjRrAHi8rd
	Mk/QxNRmwp9hCsEi3B91jQF1NSFCn7clrUZA9kXCpufvI/f83R20Vj0rV/yYZtCdPG6kpKCSW9o
	VudUn+xfIJsABWYYjBtvYuF+ZQHWBb2gRbvqTOgLhdA1xVQn+uqCpEm5n1eTJfXDQ3P3iD4lk2i
	rBVuVCsWz6DvEBqvLlyxuhYGH41/yxCcH35PFXBoiEGv5I3mW/1NtAms8SjOrB3PDBTWzx6tsdc
	+rQgVA6tdVnbveeviBVp8zjna6Q/UZZaoxjmi0BZ8NkMhgxPlQXgde4L4N9YjuXGiIiS3OM0CNX
	bJm4epE1qsAyonAEw/6yy+o9mQK2Y/jTY/vy7Bn6q8VRVszn/TtDnKmQd1IHcB8wvINLISLwYZn
	ZWMT1gi5aQ/AG4Tu6NudTv2YwXBxjaijIsBMHkYL
X-Received: by 2002:a05:6000:2c07:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4e0422f642dmr4593759f8f.1.1796808763993;
        Wed, 09 Dec 2026 01:32:43 -0800 (PST)
Received: from dkdwn.home ([2a01:e0a:1084:71f0:11d4:e079:1531:50f5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm5506220f8f.46.2026.12.09.01.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:32:43 -0800 (PST)
From: dankdown10256.dev@gmail.com
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lucas Poupeau <dankdown10256.dev@gmail.com>
Subject: [PATCH] bus: mhi: ep: clients: loopback: fix double free on multi-TRE DL buffers
Date: Wed,  9 Dec 2026 10:31:16 +0100
Message-ID: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lucas Poupeau <dankdown10256.dev@gmail.com>

mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
does not fit in one, and the DL transfer callback then fires once per
TRE, each time with the same buf_addr. This is documented in
include/linux/mhi_ep.h.

The loopback driver frees buf_addr in every DL callback. When the host
provides DL TREs smaller than the received UL data, the buffer is freed
after the first chunk, the next chunk is then copied from freed memory,
and the buffer is freed again. With the iATU path of pci-epf-mhi this
happens synchronously and deterministically.

The same double free happens when mhi_ep_queue_buf() fails after some
chunks were already sent: the completed chunks free the buffer from the
callback and the work handler frees it again on the error path.

Track the number of bytes not yet completed in a small header placed in
front of the data, and only free the buffer once all of them have been
reported by the DL callback. Also ignore the disconnect notification,
which carries no buffer.

This issue was found and the fix drafted by an AI assistant
(Claude Opus 5.5). I reviewed the analysis and the changes.

Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
Signed-off-by: Lucas <dankdown10256.dev@gmail.com>
Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
---
Not tested on hardware: no MHI endpoint setup was available.
Build-tested only.

A remaining issue is outside this driver: with the eDMA path, if
mhi_ep_queue() fails after queueing some chunks, completions still in
flight may run after the caller freed the buffer (see the "Handle
partially formed TDs" TODO in drivers/bus/mhi/ep/main.c).

 drivers/bus/mhi/ep/clients/loopback.c | 46 ++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/bus/mhi/ep/clients/loopback.c b/drivers/bus/mhi/ep/clients/loopback.c
index e45e498b7764..9bf5ece0c99e 100644
--- a/drivers/bus/mhi/ep/clients/loopback.c
+++ b/drivers/bus/mhi/ep/clients/loopback.c
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/atomic.h>
 #include <linux/mhi_ep.h>
 #include <linux/module.h>
 #include <linux/string.h>
@@ -12,24 +13,34 @@ struct mhi_ep_loopback {
 	struct mhi_ep_device *mdev;
 };
 
+/*
+ * The DL transfer callback fires once per host TRE used by a buffer, so a
+ * buffer larger than a host DL TRE completes in several steps. @pending
+ * counts the bytes not yet completed; the buffer is freed when it reaches 0.
+ */
+struct mhi_ep_loopback_buf {
+	atomic_t pending;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 struct mhi_ep_loopback_work {
 	struct mhi_ep_device *mdev;
 	struct work_struct work;
-	void *buf;
-	size_t len;
+	struct mhi_ep_loopback_buf *lb_buf;
 };
 
 static void mhi_ep_loopback_work_handler(struct work_struct *work)
 {
 	struct mhi_ep_loopback_work *mhi_ep_lb_work = container_of(work,
 								struct mhi_ep_loopback_work, work);
+	struct mhi_ep_loopback_buf *lb_buf = mhi_ep_lb_work->lb_buf;
 	int ret;
 
-	ret = mhi_ep_queue_buf(mhi_ep_lb_work->mdev, mhi_ep_lb_work->buf,
-			       mhi_ep_lb_work->len);
+	ret = mhi_ep_queue_buf(mhi_ep_lb_work->mdev, lb_buf->data, lb_buf->len);
 	if (ret) {
 		dev_err(&mhi_ep_lb_work->mdev->dev, "Failed to queue buffer: %d\n", ret);
-		kfree(mhi_ep_lb_work->buf);
+		kfree(lb_buf);
 	}
 
 	kfree(mhi_ep_lb_work);
@@ -40,7 +51,7 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 {
 	struct mhi_ep_loopback *mhi_ep_lb = dev_get_drvdata(&mhi_dev->dev);
 	struct mhi_ep_loopback_work *mhi_ep_lb_work;
-	void *buf;
+	struct mhi_ep_loopback_buf *lb_buf;
 
 	if (!mhi_ep_lb)
 		return;
@@ -49,20 +60,23 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 		if (!mhi_res->bytes_xferd)
 			return;
 
-		buf = kmemdup(mhi_res->buf_addr, mhi_res->bytes_xferd, GFP_KERNEL);
-		if (!buf)
+		lb_buf = kmalloc_flex(*lb_buf, data, mhi_res->bytes_xferd);
+		if (!lb_buf)
 			return;
 
+		lb_buf->len = mhi_res->bytes_xferd;
+		atomic_set(&lb_buf->pending, lb_buf->len);
+		memcpy(lb_buf->data, mhi_res->buf_addr, lb_buf->len);
+
 		mhi_ep_lb_work = kmalloc_obj(*mhi_ep_lb_work);
 		if (!mhi_ep_lb_work) {
-			kfree(buf);
+			kfree(lb_buf);
 			return;
 		}
 
 		INIT_WORK(&mhi_ep_lb_work->work, mhi_ep_loopback_work_handler);
 		mhi_ep_lb_work->mdev = mhi_dev;
-		mhi_ep_lb_work->buf = buf;
-		mhi_ep_lb_work->len = mhi_res->bytes_xferd;
+		mhi_ep_lb_work->lb_buf = lb_buf;
 
 		queue_work(mhi_ep_lb->wq, &mhi_ep_lb_work->work);
 	}
@@ -71,7 +85,15 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 static void mhi_ep_loopback_dl_callback(struct mhi_ep_device *mhi_dev,
 					struct mhi_result *mhi_res)
 {
-	kfree(mhi_res->buf_addr);
+	struct mhi_ep_loopback_buf *lb_buf;
+
+	/* Channel disconnect notification, no buffer attached */
+	if (!mhi_res->buf_addr)
+		return;
+
+	lb_buf = container_of(mhi_res->buf_addr, struct mhi_ep_loopback_buf, data);
+	if (atomic_sub_and_test(mhi_res->bytes_xferd, &lb_buf->pending))
+		kfree(lb_buf);
 }
 
 static int mhi_ep_loopback_probe(struct mhi_ep_device *mhi_dev, const struct mhi_device_id *id)

base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
-- 
2.56.1

