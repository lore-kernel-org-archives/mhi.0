Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285653;
	b=h065b+FS6JKgwPr5iJISwvr8NqVqxNvCPaGBiZQfo1BiAwku/z8P4mvRqka5m5cMxRHT
	 4KCP4+QBchgyBqCi8rvRb4+Gm1kXTkaJSGeJ8ss8021o3PSpVCKAzIi+KGmpEd2iONIci
	 wFaqvq6mpTSTYHmWSW5tIAWuef7QMKSjJe7ddCCPigsQ71yzsyjr1h20esBSdBJC0LRaJ
	 yjIN+aducbahNNeIR6t6UYljxAbtfHLv+857AZ6B16UamCv9/sPCFA2Hxlu10oSbbNi+n
	 9XFAmIsR0Ow6BnVUEYmKjJZNg3zW+ni6GZUNLdGaCSO4j/log6U0+cTSqzRLH1U7eUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285653;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/s0t40xkNNFH1v3z/ehUTukI/WzshFSL54lZLo2WiCI=;
	b=KLvr5Lepu5GfzC1Uj5dKFOZoUjPJJL+DyYWsQ0abo6qb/T+7WzKbSZfBvB8hCD3AnxDM
	 eDiw7ck1FqCaRE6OUx6LD87orgM+2iCPTcVOLPuWSWStyEdTDf92E+NFh2C+65yrJ7fD4
	 RyywOEMKUjVLC6dReTRu9PoXSQVLWSz9rxz8zZBbHOglH5WjynOoFqppRVN9jDCu10W2a
	 cFquEM61RJXiFA6gPuoSqLHMl8hCP4yWX1+649wLbPDLv3JMdA+rUM9MGZNSW3ZlCbWzX
	 aEnECajT46N8Dd6A6IKW+mcai88X5DwQaBCnN7mzIdXkMm1DnxkXmm9nsjf1Wmitzow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF+g9vD2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681E5606A322;
	Sat, 26 Dec 2026 11:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF+g9vD2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285653;
	b=lbLlQRf5qWOSzzLYf6jd35u5cE2sDt/TR4W0VJ2BSiIgP+6VNe2yn1TjsAkk/ZeJXHR6
	 5zImXzGtZszcDhYQY0iwcrNsiEsaHFZCN5hUqfxk+ftejoE0Oj73G+8V7XEp9N9iLD8n9
	 AxgPMq5my7lWXPqMi7HkDRn/3059bZtadw3acT6ZezUHpZBIXQtmMBi7KSRgYyiIv8F7U
	 La24SlZQiFMd1RnQeD/cCHyp4f0o0IrAmqoAPGFoCKPmVzTOZWCUdfzvbgEF24Hbe9JPF
	 bNXOn/5qqIeX71o8v4cVVKRibUcM6Aa534ytiruOIGsD30QD3WRM6WGyUODZPfw+f8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285653;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/s0t40xkNNFH1v3z/ehUTukI/WzshFSL54lZLo2WiCI=;
	b=NnK7SZGlYo39+hOF5OipNddGqu7vGati9XFLHo2Ts/BoF3vcD9rtL48fgbmfjgkpHQeP
	 s5PnEl+hMHVzYk8VhNecCELZ1qQp71F9bCK4dgq4DiaScmyT0Lb3B7pISzLShdOy9PBar
	 CI8HV3cWvmsgeUg1uh/3NFSEaijwnVJJ3GENjDLcxUwQ+hQMc+n52IeyuOXLFIKgHcaLK
	 ML17T4PTs1aZh7piX+c5EAOhJ1FpxttV9yZkIDdv2RPUT7zMm2Pe6qvIbeBmUCIB19m1u
	 Oae8hyNhfKkK6QsiInQRBKijgNvUwknVw/PeOR5A22NPBTSsePEMAaxuTGvZdVgp06A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F9DB1F008B4;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285653;
	bh=/s0t40xkNNFH1v3z/ehUTukI/WzshFSL54lZLo2WiCI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oF+g9vD2UuFCtuqp5l5n5A7FYn15/C1+2iKF6FKFPmrizP+ovJ8xV4vxVMFAmyKvm
	 D2CJpPRyZHrvWGS9oZCSs+Q1/sV8XaPKlFcmYTrDSyJjQUtzmiVy4nkWk/6lZcNPZx
	 dWpZHdteBa+1SXSMmeuQkewoVDStNZeYwEtKNNencDBu6WgH3sNOvPxAq6n+mLYEHw
	 cwKzoDV+Jh1l23Crx7leeHSo47CT/F6S8OfEOxo0G9TYyn6Ay7PgtcCoRVfutFVQ4L
	 8FblEUWB9oO87pgvbxINH70yj1VroM+DYCSqJdr1NDeIUtw2P6qX20R9akYCU+Y/pX
	 lpfvQBEpaZaMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2681457C11;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:33 +0000
Subject: [PATCH 3/3] bus: mhi: pci_generic: Validate CHDBOFF before writing
 EDL doorbell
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
Message-Id: <20261226-bus-mhi-host-bounds-v1-3-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
To: mani@kernel.org
Cc: linux-kernel@vger.kernel.org, jeff.hugo@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285650; l=1977;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=HW44sfBiZZ1QvhPF9r/3gdX/JlbETzFh6DaFVuH//H8=;
 b=vkLSmnm/9jkO+djubTu6KfOS2ZqfWnPTsMsMQCHRsgN5nOaeFNudP3PMQVSsPWVoQD+FX7VrR
 oADjPqkssaqDnLL1sEpFxQVKqXbDN6hNXBVyWjEZFfZhtFcJnGCvNdm
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

mhi_pci_generic_edl_trigger() is reachable from userspace via the
trigger_edl sysfs attribute on devices setting .edl_trigger = true. It
reads CHDBOFF via mhi_get_channel_doorbell_offset() (which performs no
bounds checking; mhi_pci_read_reg() unconditionally returns 0) and then
writes two 32-bit values at base + val + (8 * MHI_EDL_DB) (+4 and +0).

If the device is inaccessible (e.g. link-down, D3cold, Unsupported
Request returning 0xffffffff) or reports a bogus CHDBOFF, edl_db points
outside the mapped MMIO region and the writes fault or corrupt adjacent
mappings.

Validate that 8 * (MHI_EDL_DB + 1) bytes starting at val fit within
mhi_cntrl->reg_len using an overflow/underflow-safe check, returning
-ERANGE via the existing err_get_chdb cleanup path otherwise.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/bus/mhi/host/pci_generic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4a..3f09315 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -1348,6 +1348,7 @@ static void health_check(struct timer_list *t)
 
 static int mhi_pci_generic_edl_trigger(struct mhi_controller *mhi_cntrl)
 {
+	const size_t db_size = 8UL * (MHI_EDL_DB + 1);
 	void __iomem *base = mhi_cntrl->regs;
 	void __iomem *edl_db;
 	int ret;
@@ -1366,6 +1367,15 @@ static int mhi_pci_generic_edl_trigger(struct mhi_controller *mhi_cntrl)
 	if (ret)
 		goto err_get_chdb;
 
+	if (db_size > mhi_cntrl->reg_len ||
+	    val > mhi_cntrl->reg_len - db_size) {
+		dev_err(mhi_cntrl->cntrl_dev,
+			"CHDB offset: 0x%x out of range (size: 0x%zx, reg_len: 0x%zx)\n",
+			val, db_size, mhi_cntrl->reg_len);
+		ret = -ERANGE;
+		goto err_get_chdb;
+	}
+
 	edl_db = base + val + (8 * MHI_EDL_DB);
 
 	mhi_cntrl->write_reg(mhi_cntrl, edl_db + 4, upper_32_bits(MHI_EDL_COOKIE));

-- 
2.98.0


