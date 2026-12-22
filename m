Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939061;
	b=jiO+NXbc6SF9zrGpRZeb6gSOay6cGwfCukTxExDHUYIk4MTBuVAafbzElbX0tp8NvRs1
	 jZvoX684ZIcPbWKWAhfHMoLnWC/pTN93axjGu65wO2c6TVit6ao+lLwGlxRYJIMEWqiau
	 RyfykaBf9QMcUjgIiuwNuuH4rD0wVeBaGQGy+FlWJQvm6PF//aH9i4dwv9D9OFNbfx28c
	 Rf5f8jkq1Qu2QiNiGWDv77o5E+t0PTz3liK9tmEaP66BXiZl2ek5cO8cxwsgNHBKYpKSS
	 87Z1MlKzq/lKeX25b6Ak+kNLCPns/ZBahmxGa7KrUjNhSXw4zOs0rDRGiYyf803Z0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939061;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PugKxKXjoUIO7CIxKaeT29FmvBBcBxvK6BToWQkgkP0=;
	b=SGja78l8W26+uGay4ID18xaA61NNl9O0tLqy5TTPi8dkvR5nyor3lJz/g3GF9rLtWNLV
	 tsL6O6f+aJxpXhGjds2DtouJx/Ot/B902Srgd8KsENoNExxVT06qpcpOzvn8N5WYOeuQy
	 LQTYpFkCWQXJUXdJAwGSnlHBPRkoomUHvv/CdRHSK7TzBHctVKqOT++kgU5VxOvpEfz10
	 rQjD1DTuLQEoPkHU5m5WBTANT4glScSuQ83+9HWDFAkrx13V56bUqTjwQG3XPZ4shTjxv
	 +PFV/G8a1M6IXT9cEeEaD+Nrggd6dWkT5BSFbLg42c5y4qL+HSDXQhMD9ulWTMYAPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z9pDzvX5;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403A3606A31A
	for <mhi@lists.linux.dev>; Tue, 22 Dec 2026 11:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z9pDzvX5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Pu
	gKxKXjoUIO7CIxKaeT29FmvBBcBxvK6BToWQkgkP0=; b=Z9pDzvX5vOM4LGBf9s
	KtP9jJ+ell8+XKnufDE1Wbebtg4MvMhc+eH06JiHccZZd720e40qQk5N3lhJlUwC
	49nR949/Zk+278A8mfjwTQufwX5vaVdEsB31LMnLXJ0urd5/1L4Nh53Kgkk2Wful
	njqQvbcjcWnLzxBcmZmXhFIlY=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnD0FeXypraFUZQw--.42683S3;
	Tue, 22 Dec 2026 19:30:41 +0800 (CST)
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
Subject: [PATCH v11 1/2] bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support
Date: Tue, 22 Dec 2026 19:30:36 +0800
Message-ID: <918b462c50b30e6da968540cd0b076e6bcd0c594.1797938360.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797938360.git.zwq2226404116@163.com>
References: <cover.1797938360.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wDnD0FeXypraFUZQw--.42683S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr4rWw45Cry5uw1rtF4kXrb_yoWfWr45pF
	WSkrZ5tr4kJw15WFW8A34kGF9Yvan8GryUKrsrKw1Ig3WFya18XrWkK347tFyYvw4vgr1F
	qrn3Cry8uanrJrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRq9aPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC0gFVrGsqX2GQFwAA3S

Add MHI PCIe device configuration for Rolling Wireless modules:

- RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
  NMEA and IP_HW0_MBIM
- RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
- RW151 SP (2099:1502): QMI on channels 14/15 with IP_HW0 (QMAP)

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

Earlier revisions (v7 through v10) used IP_HW0 on MBIM SKUs; on Rolling
RW135R-GL and RW151 we validated MHI bring-up, MBIM, and dial-up/data on
that configuration (MBIM via mhi_wwan_ctrl, data via mhi_net on IP_HW0).
v11 uses IP_HW0_MBIM per review so mhi_wwan_mbim handles the data path;
both setups were tested successfully on the same hardware. I will follow
up to understand why both channel names work here.

Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, mhi_wwan_mbim,
DIAG, ADB, dial-up/data, suspend-to-RAM)
Tested-on: Rolling RW151 hardware (MHI probe, MBIM, mhi_wwan_mbim, DIAG,
ADB, dial-up/data, suspend-to-RAM)

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
 drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
 include/linux/pci_ids.h            |   2 +
 2 files changed, 122 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index b636e2c23b4d..728e7638dca7 100644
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
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0_MBIM", 128, 2),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0_MBIM", 128, 3),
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

