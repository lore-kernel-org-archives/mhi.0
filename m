Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285653;
	b=K+YvuBeMaB3cyvuXIUSIbAkLovDKMOTjKPQZdpwdZy2FwNDrbHTYEEjQEoLxFT2KjOhj
	 lBI9lph0Q+to4SGcT9jui6Mu/BU+HflUCSgBGfsce/19jy9L5fz1IbOtjKE8bE3bbfDng
	 JCRZ90UZWu1A19l5MASHzLxkcnps8spVMJlulvEiwONxC5t0Q/nb+mTLOl7tsl/wnf2R3
	 sX2BI+r+DHNHVHYA8p+ZNtq4eomrwFQU0db+7ub82Du2RShxuOUCGGejuDXH1ohzuLK/1
	 YLvhsnx/XFk1uHIMO7MLlKg/Ljjx0j/5YiaFQM4FmgiUX/ertXgE4JDF7NYkVJnq0Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VMskd0DsWScwmkmJMbC4T4z42en8qO6TIOjgRJa36ic=;
	b=M76YPZtCPlaPvn7vQ72Vo4WZcM9pPnP2Fp/S1I43vgfX3wdyOJ8lQhaHZoYyshsNXLMl
	 W80JYukPC/GeFMeRQIhHCnJEoC7Inhu4Nfd7kDchHGkltIgUmruHXAJgJErggtsTeKSYK
	 V7NIoWfVxVQ1OGVclqVuCJOik547J9ywogf4/kmQ+2q4C+pxm2+Zqj98SRO0X4DhtG1go
	 sLIda3XEH8CAGB5/EiwDdag+mweR5Bj3KlBTUUqMKmDIC59Y6RKo7MxJWqKNJkS81fmcF
	 EH3i9C5Evu2japUckXrOvdLtjzo9M8MN14NjPH/7Bee5L6k0RHh+S6VP5yS8lQtsjXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0YLcdks;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55230606A33C;
	Sat, 26 Dec 2026 11:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0YLcdks
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285653;
	b=ntF0zbBvCMy3YZFaKE9DLmHc6rJKqdM8TLx1eZdn/M4EecEvyfVFt9xHEq0t9QtKAzmQ
	 iwEqBe5NJllWNtkEqndN2J415/aj+2sV2Gjrjb1vJmJwWeQgkINJscD/usaXvVvwYaq0h
	 R09IBJBW7Xp+Z7BUib/ei3a5oyl+CxRLvDIx9rVvigKcGql/u/FlByAjMDtybwAHcRbX4
	 g71QhYrJIOpCqIYr7FfW2z7q7u+jgZa/eDbBzUJb9iyzbhxyWQ7vYQJsdAp2c2Er4zLAs
	 S7lFcJ1hMh0Q6WfHvL3EL2nyMJ/pEY/MrbnDyIhMPHj0r9z/l1w5I5wpKRJh5/vnzWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VMskd0DsWScwmkmJMbC4T4z42en8qO6TIOjgRJa36ic=;
	b=h14n+CXy8MJK3yv2EQxI2BDolaV7g1e2arWoBylfVCDJXI4kSgPfDIV/eE6KRlgyiw6m
	 ztRy236rd8ZHh+duv59cqEE3UO5ckMRz1Lw7eqgdFW957gOCIZ5zAdREhtx96sfiBIajP
	 YKVB33hBm4/h4Ai52PfufOVcX/e8bsow2mmwtQbiDANi7p/Bw5ugqEHGqDHzWtesWK7Ov
	 Z3rrJtfXur2UoetJLfVXp71VfXB0Kk4Rs3XNhLXw5e6TqVYYYn55w+x8X2lQ9QW2o4nr6
	 g3Fs5Ix0veHj6perpq27H7DZ0aJfMAqFu/Asyc/9PQZH037OHNcspWRueTlLx4VNs1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B15D1F000D9;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285653;
	bh=VMskd0DsWScwmkmJMbC4T4z42en8qO6TIOjgRJa36ic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P0YLcdksGg+FcVT5osziIuLyFdADJiX/g792NDM5U7MT1LfA5Y4E6hN+/3uUxeAMe
	 8qUamMdH1WxREaRy6R5f6uGbY0LxCGY+9IBfYFhe7Wjy5uRg3brKMY5cvM4kYUdp3Q
	 2NPT8edTqCQNYm7FQ5YttgNdOK7TyiKt+R78UrQhGvRcRkIJV5TXD3wK9wZGNO88Sp
	 fOPSwUGl9X2l1aEc/WlVXxg90ZJ2fGUkfHicjn2mScyatS1Giz8gGKT1li8SyP5+0i
	 kEYtk9GhY/cNfjxTqI6G4liUn8mqH4hh5StIi5CJ/B+Ux06TgIjwOj5+Rm+iN27vDD
	 s+ZcOt4+x5zTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA34F57C0D;
	Sat, 26 Dec 2026 11:47:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:32 +0000
Subject: [PATCH 2/3] bus: mhi: host: Fix doorbell offset bounds checks in
 mhi_init_mmio()
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-bus-mhi-host-bounds-v1-2-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
To: mani@kernel.org
Cc: linux-kernel@vger.kernel.org, jeff.hugo@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285650; l=4503;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=f/0ZlGtpsqqR16DL3oXMqrMup4+q6xOyGFxNC2PnQ60=;
 b=7wglFWNHQ++khY51rnMmH2vfjR2Zyx+z6ZZHJdkRfA3Gr3qQbKjh9zUVnRM6dDc/sg3BiY74G
 oGWIQB+yXubCvmxQLv0B75dP74Go3eN2cQFw7Kv3J9BUr68vyX/yYS3
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The CHDBOFF and ERDBOFF range checks in mhi_init_mmio() have several
issues:

1. Both subtract the required table size from mhi_cntrl->reg_len without
   checking that reg_len is large enough, causing unsigned underflow
   (and bogus limit values in dev_err()) when reg_len is smaller than
   the doorbell region.
2. CHDBOFF reserves only 8 * MHI_DEV_WAKE_DB bytes, missing the 8 bytes
   written to mhi_cntrl->wake_db itself (at index MHI_DEV_WAKE_DB = 127)
   by mhi_write_db(), which accesses offsets +0 and +4. A value such as
   reg_len - 8 * 127 - 4 passes the check and writes past reg_len. It
   also does not cover channel doorbells beyond index 127 if max_chan
   exceeds MHI_DEV_WAKE_DB + 1.
3. Both checks use >= instead of >, rejecting a valid exact-fit offset
   where val == reg_len - db_size.
4. 8 * mhi_cntrl->total_ev_rings performs 32-bit unsigned multiplication
   before widening to size_t.
5. Both doorbell setup loops increment the 32-bit u32 val directly by 8.
   When reg_len exceeds 4 GiB and val is close to U32_MAX, val += 8 wraps
   around instead of advancing past base + val.

Compute db_size in u64 using 8ULL, cover max(max_chan,
MHI_DEV_WAKE_DB + 1) slots for CHDBOFF, verify db_size <= reg_len
before subtracting, allow the exact-fit boundary with >, and walk the
channel and event ring doorbell registers with a void __iomem *db_addr
cursor instead of mutating u32 val.

All four in-tree MHI host drivers (pci_generic, ath11k, ath12k/wifi7,
and qaic) use max_channels <= 128, so the stricter CHDBOFF size does
not affect existing hardware configurations.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/bus/mhi/host/init.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/bus/mhi/host/init.c b/drivers/bus/mhi/host/init.c
index 9e04362..2224f33 100644
--- a/drivers/bus/mhi/host/init.c
+++ b/drivers/bus/mhi/host/init.c
@@ -468,10 +468,12 @@ error_alloc_chan_ctxt:
 int mhi_init_mmio(struct mhi_controller *mhi_cntrl)
 {
 	u32 val;
+	u64 db_size;
 	int i, ret;
 	struct mhi_chan *mhi_chan;
 	struct mhi_event *mhi_event;
 	void __iomem *base = mhi_cntrl->regs;
+	void __iomem *db_addr;
 	struct device *dev = &mhi_cntrl->mhi_dev->dev;
 	struct {
 		u32 offset;
@@ -543,9 +545,12 @@ int mhi_init_mmio(struct mhi_controller *mhi_cntrl)
 	if (ret)
 		return ret;
 
-	if (val >= mhi_cntrl->reg_len - (8 * MHI_DEV_WAKE_DB)) {
-		dev_err(dev, "CHDB offset: 0x%x is out of range: 0x%zx\n",
-			val, mhi_cntrl->reg_len - (8 * MHI_DEV_WAKE_DB));
+	db_size = 8ULL * max_t(u32, mhi_cntrl->max_chan, MHI_DEV_WAKE_DB + 1);
+	if (db_size > mhi_cntrl->reg_len ||
+	    val > mhi_cntrl->reg_len - db_size) {
+		dev_err(dev,
+			"CHDB offset: 0x%x out of range (size: 0x%llx, reg_len: 0x%zx)\n",
+			val, db_size, mhi_cntrl->reg_len);
 		return -ERANGE;
 	}
 
@@ -555,8 +560,9 @@ int mhi_init_mmio(struct mhi_controller *mhi_cntrl)
 
 	/* Setup channel db address for each channel in tre_ring */
 	mhi_chan = mhi_cntrl->mhi_chan;
-	for (i = 0; i < mhi_cntrl->max_chan; i++, val += 8, mhi_chan++)
-		mhi_chan->tre_ring.db_addr = base + val;
+	db_addr = base + val;
+	for (i = 0; i < mhi_cntrl->max_chan; i++, db_addr += 8, mhi_chan++)
+		mhi_chan->tre_ring.db_addr = db_addr;
 
 	/* Read event ring db offset */
 	ret = mhi_read_reg(mhi_cntrl, base, ERDBOFF, &val);
@@ -565,19 +571,23 @@ int mhi_init_mmio(struct mhi_controller *mhi_cntrl)
 		return -EIO;
 	}
 
-	if (val >= mhi_cntrl->reg_len - (8 * mhi_cntrl->total_ev_rings)) {
-		dev_err(dev, "ERDB offset: 0x%x is out of range: 0x%zx\n",
-			val, mhi_cntrl->reg_len - (8 * mhi_cntrl->total_ev_rings));
+	db_size = 8ULL * mhi_cntrl->total_ev_rings;
+	if (db_size > mhi_cntrl->reg_len ||
+	    val > mhi_cntrl->reg_len - db_size) {
+		dev_err(dev,
+			"ERDB offset: 0x%x out of range (size: 0x%llx, reg_len: 0x%zx)\n",
+			val, db_size, mhi_cntrl->reg_len);
 		return -ERANGE;
 	}
 
 	/* Setup event db address for each ev_ring */
 	mhi_event = mhi_cntrl->mhi_event;
-	for (i = 0; i < mhi_cntrl->total_ev_rings; i++, val += 8, mhi_event++) {
+	db_addr = base + val;
+	for (i = 0; i < mhi_cntrl->total_ev_rings; i++, db_addr += 8, mhi_event++) {
 		if (mhi_event->offload_ev)
 			continue;
 
-		mhi_event->ring.db_addr = base + val;
+		mhi_event->ring.db_addr = db_addr;
 	}
 
 	/* Setup DB register for primary CMD rings */

-- 
2.98.0


