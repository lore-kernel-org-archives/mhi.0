Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809731;
	b=2m4AFcf0JWRxQym5ZLn/YRGD0yh8Hh/OhXjcOLoO+WNSRkQB3ssu8qvVAo+lwnTf17c7
	 6iFI+mgnGYcCJTGPyZ5AQDGbLHGW34K3dWYFE51cghD34jxrSxG8T29XU3xguQpoczzK6
	 Gj0GM2oFCfnCmKNTNdsOGIBAA96K3ihFvR4RArPIHXng5f7pfE+NIskbxTk6rgGjyf5XH
	 PnNIDzvGGqFk7ibVpbvqOSgb/NqsTidzeWMKY5J0gHb7rym/RdNhgjTIS54NPfEgLct8m
	 WLxGvUEwDGL5vHzxl5AIthYuu89NBDqVniIHhBJANdupjiqI49QflmWb33spxFrv2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
	b=fkwcGPr+TgSLPbrBAB+/XViBlNbtkJ2YCokavGXiOSr5py6JUganjHCQMK89l8YEE1e3
	 4H/YZwMJ8XpfvEsdOMTaCMTK1YhlLPBinAdp99ju7mbhLYs8X7M9uLS9tV2urNgZy4Xrb
	 TkwEjT9qrGHSzHr8REb2Hq4jhZ6tFNgs+wTYqJsO4XzdB41H2y64JZo8+u03AEnuu45fZ
	 AeuWCgfpVeLjtI2XBYbXC2FuHCZAqFFmIZrYjIAI/M0czx8ReZZGqr/gOnMMyzx0Np0rj
	 lOxez+CD0tGu57+kL9W1xfF3ZtKa81UxKJhWBTVf9oPeCkpat2InRDnfcit6TKm1+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DV5724Rr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927CD606A31D
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 09:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DV5724Rr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso1663955e9.1
        for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 01:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809729; x=1797414529; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
        b=DV5724RrZqDiG4ou2BlUOEg1bXp/3pewJPjqu6EUdWJPzLczQqd2Vpm/86PuRy9wGE
         b3WcIFxnzljcC330yz6EEgQra/gS6farvwv9zOFtWX57irOnrRgFRzez2LcBvc5QORZp
         cdnAuYJMLeukVIy3Ls99hem32BK65ZWZtzmyUXlQMfOVuzG6qfL+afFo98cWRJWraPwq
         g66iKvN8p4UlnCC+AzN1HcXpOewvnoX1RVPU8DIzy1NmkqKOq9LhRYRbJZ9NNTVBePts
         LC41HFaRnp3zix2C69vzyvgIumL4UaMR3ThyPyrTSIdvaCKPf/B8q3Z+UGlNDtgE+YMa
         lbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809729; x=1797414529;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
        b=HOYIo6pFMXTAlxR9o7Dk6n2kmlaV+ahlllRDNH5bgoAc3gpD9fMu/hZXpq06rUGHJs
         av2fSL2/mWiVi5NJ+NWIYDYKMy6Xi6gq+fpzpZU3W7ddV+eEHW7TUZGH2ZHBVx3UcYES
         BvCWfWx8qODI2T+pUlSzS1hwa/e91K/O1EbVbVQIkrQDWx+ScJ1lbE8VFBakMoDYdbVN
         el5hffMDspAwLFgw7tGX2m2DFRFcMNkJ1qkxHUvpSMdgY94Vo1z0RwXfNddffDL0P1AM
         79X4eaY+jaovmv6ui4zshG/RuwPB9IpaNc0nFPdHJYFE1/PvqAlpqaG5QkIG2kHuj8ea
         IgkA==
X-Forwarded-Encrypted: i=1; AL+hErF3ogxvu4G+ienb3X+6JWNNFJIcJ99Zk95JaJktzyjzSjxCrXzDfFlD8hvWt2UNnvflx3k=@lists.linux.dev
X-Gm-Message-State: APuU4Z8zmgDDej1REjU9oFZbUGdH9W2p4wuYK/sQIm9x6EoO/Su+abvv
	gq3esD3qFWJgbPCkJxQO3wth/TzL5VsulRaVDGAtdvcmW7O9u54SE6LX
X-Gm-Gg: AZFdTZckUKT1FPJgDdNo3Qm/MtS8AcllC0ef34wuX4aMkYqvB1JUbNO/7+l/q3ir7ld
	MG7Fny2RoukGlF1sODPabrheSsjntfcsZ8prFY19pjztW6eXpfKrzwv3nLDLPVzPS1aLRvOqUL9
	MFdTK20VvAXksKK/Z/6itmbv/yjXD17e6LL0e7iNetDaHxkL4mnfUs/kvAvjJUD97m+ji16NmDW
	yk4u0hnLi/QhFhm8dpapyxbJa6uqZV1292hS/SZAWoo96jwaHAs/kPoMwwcABsnfOxlDA/4OZJk
	3DqUsr/FxiXCVOpAqRaUyaJiIRrXNZ9aMyW9X5ggt8N/b1fyxCLLo3zhY3GjY0mfLdFtXVFbupZ
	HIffMQwcUk+b2UfOYAlFiskw89G5vstEkgwsvc+ldlIqdbU2eTk5my/HpXLQCfkI6W0Iqv4JGdu
	5xp/J6wvzJTTS12QOBRsBF7zKeScuhypmCpeBy8xc+6eAuI1GZr3QSDbR/QQlqr37grVosUDNrE
	mSoVNdR3HYrYWPTO3omH5lzJDb3dUF0vcCFjmjIw+NBp//FafmHazK6FbBO27UikbZ/++ufEa5V
	qqyE4NokHcdIUb9NISYr6oZuoIjp6xYmS5VJALz3
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr12707865e9.0.1796809728740;
        Wed, 09 Dec 2026 01:48:48 -0800 (PST)
Received: from dkdwn.home ([2a01:e0a:1084:71f0:11d4:e079:1531:50f5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm23115675e9.3.2026.12.09.01.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:48 -0800 (PST)
From: Lucas Poupeau <dankdown10256.dev@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] bus: mhi: ep: clients: loopback: fix double free on multi-TRE DL buffers
Date: Wed,  9 Dec 2026 10:48:27 +0100
Message-ID: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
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
Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
---
Changes in v2:
- Drop duplicated Signed-off-by
- Link to v1: https://lore.kernel.org/r/20261209093116.39035-1-dankdown10256.dev@gmail.com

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

