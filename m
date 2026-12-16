Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411400;
	b=QGSTW6TI7+Y+lxbmBKU9CUWGERtYQD274xCOw9mHAqSvGEt/yIoevWbL+p2/22rsDtxE
	 x2AKxU9qkTVXvC7pjnBLJ+5TEQzQP2becLQPRDEiJgdUyRLjEv46awXtIe0jm5rqGTWrE
	 xV5xjdKy6jr01hxK95uTF8B1sEHpNfT/hczuvBJz+L5SQUZIM+srE4bFNbenH/C4Lys9E
	 8GnQodccn2O9kWx/SxYQ+oQE7pNS/Xqai+ldPWFvjmFwd7K7RdxqaBiQWtLmCsm1wO080
	 sVEyW8nZ+qvgEy72rX9MdhORILy1KL72hV5XXdP184Cx7enmgq7mR2zqglWNuKNVY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8zMEyIMCQYOhsdEQZY+Y3QDUgHuatpJUFgjuegq3PUw=;
	b=3MULNvpxQDfRNzbUmUHU0zIb/TNbR71LLs+yVMhmR0n07Z9tA2+XzESkG1rbB3WSucvK
	 9gDr3iKUjs3dQGSswU7duEOAvpPu3W4XrJsJUABAXZTZolztSNsGzaz0fTRf+R2GsBB1J
	 6UZtFvohs+4KGuEW9KFrdTr/f1X1JHXCxbSela/CT0qVdJ9RuP/To/7M5uPQSomfTvWIY
	 0gbBCvLZM/xFObccNr8dgv4ROjsqPaMqFhMi6+3yybBg6w6RJ56iYK2C9Bq3VqHwbBymp
	 ISwSAnNSUOz7d+l6j9iqsqCG+UNbQ6PnNHV8kT5L+kw8leIsTTLztPSEe8AlZe7n4Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Ah/ACPmU";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50045606A320
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50045606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ah/ACPmU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8z
	MEyIMCQYOhsdEQZY+Y3QDUgHuatpJUFgjuegq3PUw=; b=Ah/ACPmUDwk4idsCIp
	qKBjZU1lVylXNiH8ogsmtlRHogKVyBXE8TG6ei/X3YQGLC20O5sVUGimT3awa3SU
	uVaWtMrzZEiEjCyXeTleXvX9TnL1c8Ygdh15rn9vhcvsrDSRE5yTfuNOBguTqaNA
	yEqprjnPHRmcH2aCPfanZNW+8=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P9MsUiJr1CNnOw--.57435S3;
	Wed, 16 Dec 2026 16:56:21 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v10 1/2] bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support
Date: Wed, 16 Dec 2026 16:56:04 +0800
Message-ID: <485f1c4ac4569826d3e27042e8947e7549cd1355.1797411130.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797411130.git.zwq2226404116@163.com>
References: <cover.1797411130.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3P9MsUiJr1CNnOw--.57435S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr45ZF4kuw4UtF1fCr1rWFg_yoW3tw48pF
	WfArZ5tr4kJw15WFW8A34kGF9Yvan8GryUKrsrK34Ig3WFya18XrWkK342yFyYvw4vgr1F
	qFn3Cry8uanrJrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRq9aPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8xUFXGsiUjVR4QAA3h

Add MHI PCIe device configuration for Rolling Wireless modules:

- RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
  NMEA and IP_HW0
- RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
- RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM

Share one channel, event and controller config for RW135R-GL and RW151
MBIM SKUs. Keep separate channel and event tables for the SP variant so
SP-only tuning does not affect other Rolling modules.

Register PCI_DEVICE_SUB on QCOM 0x011a and 0x0309 using
PCI_VENDOR_ID_ROLLING_WIRELESS: PCI_ANY_ID sub-device where the MHI layout
matches the MBIM config (same approach as Foxconn T99W696 in this file);
explicit 1502 before the wildcard for the QMI SP SKU. HP OEM sub-vendor
0x103c sub-devices 0x8fb8 and 0x8fb4 use the RW151 MBIM config.

Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h and use it in the ID
table.

Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
qcom/sdx75/rolling/.

Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
suspend-to-RAM)
Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
suspend-to-RAM)

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
 include/linux/pci_ids.h            |   2 +
 2 files changed, 122 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index b636e2c23b4d..36e2b5ef8c18 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -948,6 +948,112 @@ static const struct mhi_pci_dev_info mhi_netprisma_fcun69_info = {
 	.sideband_wake = true,
 };
 
+static const struct mhi_channel_config mhi_rolling_generic_channels[] = {
+	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
+};
+
+static struct mhi_event_config mhi_rolling_generic_events[] = {
+	MHI_EVENT_CONFIG_CTRL(0, 128),
+	MHI_EVENT_CONFIG_DATA(1, 128),
+	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
+	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
+};
+
+static const struct mhi_controller_config modem_rolling_generic_config = {
+	.max_channels = 128,
+	.timeout_ms = 8000,
+	.num_channels = ARRAY_SIZE(mhi_rolling_generic_channels),
+	.ch_cfg = mhi_rolling_generic_channels,
+	.num_events = ARRAY_SIZE(mhi_rolling_generic_events),
+	.event_cfg = mhi_rolling_generic_events,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw135r_info = {
+	.name = "rolling-rw135r",
+	.edl = "qcom/sdx35/rolling/prog_firehose_ddr.elf",
+	.config = &modem_rolling_generic_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw151_info = {
+	.name = "rolling-rw151",
+	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
+	.config = &modem_rolling_generic_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
+static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] = {
+	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
+	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
+};
+
+/* SP (2099:1502): same as generic today; kept separate so SP-only tuning
+ * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
+ */
+static struct mhi_event_config mhi_rolling_rw151_sp_events[] = {
+	MHI_EVENT_CONFIG_CTRL(0, 128),
+	MHI_EVENT_CONFIG_DATA(1, 128),
+	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
+	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
+};
+
+static const struct mhi_controller_config modem_rolling_rw151_sp_config = {
+	.max_channels = 128,
+	.timeout_ms = 8000,
+	.num_channels = ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
+	.ch_cfg = mhi_rolling_rw151_sp_channels,
+	.num_events = ARRAY_SIZE(mhi_rolling_rw151_sp_events),
+	.event_cfg = mhi_rolling_rw151_sp_events,
+};
+
+static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info = {
+	.name = "rolling-rw151",
+	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
+	.config = &modem_rolling_rw151_sp_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+	.edl_trigger = true,
+};
+
 /* Keep the list sorted based on the PID. New VID should be added as the last entry */
 static const struct pci_device_id mhi_pci_id_table[] = {
 	{PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
@@ -961,6 +1067,9 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 	/* Telit FE912C04 (sdx35) */
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
+	/* Rolling RW135R-GL (sdx35), MBIM SKUs same MHI layout */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, PCI_VENDOR_ID_ROLLING_WIRELESS, PCI_ANY_ID),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw135r_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
@@ -995,6 +1104,17 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 	/* Telit FE990B40 (sdx72) */
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe990b40_info },
+	/* Rolling RW151 (sdx75), SP variant (QMI); before MBIM wildcard */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLING_WIRELESS, 0x1502),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_sp_info },
+	/* Rolling RW151 (sdx75), MBIM SKUs same MHI layout */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLING_WIRELESS, PCI_ANY_ID),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_info },
+	/* Rolling RW151 (sdx75), HP variant */
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb8),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_info },
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb4),
+		.driver_data = (kernel_ulong_t) &mhi_rolling_rw151_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx75_info },
 	/* QDU100, x100-DU */
diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
index 63774ae2bf71..e4c5eb9fa3a1 100644
--- a/include/linux/pci_ids.h
+++ b/include/linux/pci_ids.h
@@ -2644,6 +2644,8 @@
 #define PCI_DEVICE_ID_SPACEMIT_K1	0x0001
 #define PCI_DEVICE_ID_SPACEMIT_K3	0x0002
 
+#define PCI_VENDOR_ID_ROLLING_WIRELESS	0x2099
+
 #define PCI_VENDOR_ID_PICOHEART		0x20fa
 
 #define PCI_VENDOR_ID_HINT             0x3388
-- 
2.53.0

