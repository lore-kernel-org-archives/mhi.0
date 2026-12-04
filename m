Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364154;
	b=3pZzY5No8pwyh/xo4pl4WXEp9MxaOzH/hux6ay/qXnJ2Ep3c6zvu7KY2nvW+5OKdOaN+
	 fnyG81+m1D1sumzL3J3fKhZ0itXk02dml1ishryGlbU4KMNv6PEJfMsXWWgNelIsZm7PG
	 pccwbzgvZ2zTYGjIJRBDJTmr7zb7JXweA3k44hcz9grbW2F9ziJvdQONLYioDyUy/ZUrk
	 RK5sSmXjgXd1dW1CD9C0PcOP07QCWLPnya1WSaLHH4T7rd9O+ZsS0Gak6Xuj0c2DRIepg
	 8j6/DYpMzotFJlkGArP87w/mzwvgtbFWIu4+ou0R96lO8tAHrGSuuAT4rY6Z9vf20cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zfWT3j60nthMzXuwR9Wxs06CpYaIjUmsOMjVPcCVWxY=;
	b=xs3oj7qpa/pMvBfwXpUQh/Z3MRt1sD0P6Z2SFXrbJc7K7kt7vang2gnWsED+gTS5LenA
	 2QuKQj7hbRYlejiIdyNttCEg2GLdDIZh1IrUYvGYe2e3irD8Ad45JgZB8pQgFbLaWUR49
	 OlEbe7TqYH4xSmPIy+tEQBZYyM67XsEVf0+jNRAQZsmkBRG4MFDINFkX731xP7LVM5qUs
	 Tda4FjKQ8q2BUsgpv1pCtMCewYgrMBwkGIwl+zCWv/LmYmPXkyM9OtW8AfCMEfpkf6GyR
	 yDeFunF9P8wUhypsxQa0dIfPFHCFh1x2bWUMEbZvl38V5AcNvTK1UFLjlWNQmCwSJ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsHmAsT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41939606A322;
	Fri,  4 Dec 2026 06:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsHmAsT0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364153;
	b=Vcl3E3V9x3yIS9UDRkIMcNl6xqSYj97mIsjX1xKm7WTuEdtZFgPukilWT1oPL9AKT/+j
	 IvFkb7z3tf3LnjdwJSJifow1/BLGFFDxx4bziAlLiegmh8ZTFYY0mT7isEOrkTBq0GBTq
	 UdKJVxWruKSRE2bsq3Kk8MUSTPRCYkBrIL12dJ3YifEFbCpNs/iivn7w0wM0ikrommY/+
	 RRtUQ2fQq7qvI8mOBvpefSlbXux/CMNz/MmIqwC4C0N113njq5IwppIsQIAGtY4a9yw7W
	 aiVajn3vclLywWhxI1FKNedwWcOhvp9IvvpqTlvViFB6Z9XpjcsVE9M9szI8KTlBTVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zfWT3j60nthMzXuwR9Wxs06CpYaIjUmsOMjVPcCVWxY=;
	b=w4IGP90OUhNAP/pOwoVb+PWyiA3XMAg0kMXF4Pweoy/guiQt7ALO26ecnQCVJqn9oZMP
	 2XyLsySOBrqfkDfAzmyxOOJjS7o2hu1X7fOWz9J6+y1Cy+x63R5izgtH9k4UFFRlxt7/H
	 vwDm2i2cBgff/3Wf8dSKhaEb01PJfqjUY6SUK2KVYBcMhDJvKs3cJYmieTP11oX3LHu9A
	 eoxHQd2yNaaS5weagJtuJ2Rt8IK5S/796Jx3QqY4dGL6JunVMo4Wl+Y4xxsmHXB/ypy7Y
	 bi8qzPeORbD+JHjGFJADYydf9+p0KQJ3qZX9H+VsEJ6O66FwPVYnjapf5yU962gr85w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BD531F000C2;
	Fri,  4 Dec 2026 06:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364153;
	bh=zfWT3j60nthMzXuwR9Wxs06CpYaIjUmsOMjVPcCVWxY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EsHmAsT0rZj9P9d87onUT8vpuTcYe6TiGQsUrJKHn9Kb/UulX4OoDmyyjrGsAWgS5
	 F7AUVjs1JdcJACGin9zaPthBvFwDc7pGOzRizATIc6xZJtZ6FjsWdkb/T02qwUG8h0
	 hs8kIstwH+zxF6KME0wGhBQIO8mTAH/tQdRYxIyrAoV3NUFKfWYgQ1rIv9lkSYCaca
	 +PWmXBD0aFe00S2jkunmSm86RV6Zbb/E+ed1no6PZlhAYfopqBXTIHvq9pCiIMULfS
	 vLOew4pEjg5ZmdN5fu5KFTYOR+obZLjpmGp6ls7wCdHRwbrlQsih+526kwuVpx3gW0
	 41Kh+y9GmQu5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72D584D923;
	Fri,  4 Dec 2026 06:02:32 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:25 -0500
Subject: [PATCH v5] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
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
Message-Id: <20261204-mhi-sdx65-mbim-rfc-v5-1-d98d85fa2d7d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33PTW7CMBAF4Ksgr3E14x9iuuIeqIuxxyGWMKlsF
 IFQ7l6HDaiNunwjzff0HqLGkmIVn5uHKHFKNY2XFux2I8JAl1OUiVsWCtQOAVHmIcnKt52V2ac
 sSx+ko+A8AXedI9Eev0vs0+2JHr9aHlK9juX+7Jhwuf7LTShROnB7b1hrtv5wypTOH2HMYuEm9
 SIQYZVQjeiROyRLYU9/CP1GqHVCN0JBZ5CVYYLwmzAvQsH6ELMMYd8bitaA0+/EPM8/w4ztaX0
 BAAA=
X-Change-ID: 20261011-mhi-sdx65-mbim-rfc-8ac8ba0d778a
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com, 
 Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364152; l=7949;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=sE5AFCY5GqoUNcLwCbT474+p41LBCcOeBtQNSDM67+A=;
 b=0rlzyI4N+irSH5UFQ7uWQZHtyhsUKE5PYPCd6vxRGDb732HwJizG+gdLVg3F37Lk4C4/q7XSo
 AO9vc9qonKOCs8t7dp0cziAFgwJqYKSLOhPbj5nkAmd2QmZ+sTqdmjO
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
firmware it ships with for Windows.

Control is MBIM only (the QMI channel never answers), and data on
channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
format of raw IP with MBIM aggregation, up to 32 KiB downlink.

The generic qcom-sdx65m entry names channels 100/101 "IP_HW0", which
binds mhi_net. mhi_net expects raw IP, so no data session can work.
The MBIM-mode modules in this driver name them "IP_HW0_MBIM" instead
which binds mhi_wwan_mbim.

Boards with a Qualcomm-ID modem in MBIM mode have so far been told
apart by subsystem ID, like the SC8280XP CRD's SDX55 (17cb:010c).
This modem carries the generic subsystem ID, so add a DMI match table
that overrides the configuration the PCI IDs selected, and list the
Snapdragon-based Surface Pro 11 5G machines there. DMI identity comes
from SMBIOS, which UEFI provides on this machine even when booted with
devicetree, so the same table serves DT and ACPI hosts.

There is no known way to query the modem for MBIM mode before the
channels are set up. As a limitation, a separate SDX65 using generic
IDs on a matching machine (e.g., via USB4 PCIe tunneling) would also
get the MBIM config.

Like the SC8280XP CRD entry, reuse the Foxconn SDX55 channel config
which works with this firmware. The MRU is 32 KiB to match the
modem's downlink aggregation size.

Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
modem firmware 260519-DE-2268f6b-00197) on a v7.3.4-based kernel:
ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
wwan0at0 for AT commands, and connects over LTE and 5G NR.

Suggested-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
Hi Mani and Jeff,

v5 addresses Mani's review comments on v4 by renaming the override                           
struct to mhi_pci_dev_override and matching PCI IDs directly via                             
pci_match_id().

LLM was used to draft the MBIM configuration patch and assisted with
testing on device.

Thanks,
---
Changes in v5:
- Rename struct mhi_pci_dmi_override to mhi_pci_dev_override and update                      
  corresponding comment so it is not tied to DMI.
- Match PCI IDs (including subsystem 17cb:0308) with pci_match_id()
  instead of comparing the generic info pointer, per Mani.
- Retest on device.
- Link to v4: https://lore.kernel.org/r/20261201-mhi-sdx65-mbim-rfc-v4-1-8dbf4ae54083@gmail.com

Changes in v4:
- Match the machine by DMI instead of the devicetree root compatible,
  per Mani's suggestion, so ACPI hosts can use the same table.
  https://lore.kernel.org/mhi/179614425365.121678.10359650275079684909.b4-reply@b4/
- Match all four Snapdragon-based Surface Pro 11 5G SKUs by DMI SKU.
- Rebase onto mhi-next (v7.4-rc1 base).
- Retest on device with current modem firmware 260519-DE-2268f6b-00197.
- Link to v3: https://lore.kernel.org/r/20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com

Changes in v3:
- Drop RFC prefix
- No code changes
- Commit message updated to note limitation for SDX65 dongles on
  matching machines as raised by Jeff Hugo.
- OEM PK hash method ruled out in discussion: https://lore.kernel.org/all/088d0be9-5d45-4454-b160-efff83e7a647@oss.qualcomm.com
- Dropped Assisted-by trailer and clarified in cover letter per 7.4 guidance.
- Link to v2: https://lore.kernel.org/r/20261110-mhi-sdx65-mbim-rfc-v2-1-f1d71a5ac9ab@gmail.com

Changes in v2:
- Reuse modem_foxconn_sdx55_config instead of adding a channel table.
  This adds the DUN channel (tested: answers AT commands) and drops
  IPCR which is unused by the Surface Pro 11.
- Link to v1: https://lore.kernel.org/r/20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com
---
 drivers/bus/mhi/host/pci_generic.c | 79 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index a7c0af7c82b2..ba88d0e643ee 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -10,6 +10,7 @@
 
 #include <linux/delay.h>
 #include <linux/device.h>
+#include <linux/dmi.h>
 #include <linux/mhi.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -692,6 +693,19 @@ static const struct mhi_pci_dev_info mhi_foxconn_t99w760_info = {
 	.sideband_wake = false,
 };
 
+/* Generic SDX65 (17cb:0308) running MBIM mode firmware */
+static const struct mhi_pci_dev_info mhi_qcom_sdx65_mbim_info = {
+	.name = "qcom-sdx65m-mbim",
+	.fw = "qcom/sdx65m/xbl.elf",
+	.edl = "qcom/sdx65m/edl.mbn",
+	.edl_trigger = true,
+	.config = &modem_foxconn_sdx55_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_channel_config mhi_mv3x_channels[] = {
 	MHI_CHANNEL_CONFIG_UL(0, "LOOPBACK", 64, 0),
 	MHI_CHANNEL_CONFIG_DL(1, "LOOPBACK", 64, 0),
@@ -1103,6 +1117,62 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 };
 MODULE_DEVICE_TABLE(pci, mhi_pci_id_table);
 
+/*
+ * Platform-specific config overrides for modems advertising
+ * generic PCI IDs that require a different configuration
+ * than the generic fallback.
+ */
+struct mhi_pci_dev_override {
+	const struct pci_device_id *ids;
+	const struct mhi_pci_dev_info *info;
+};
+
+static const struct pci_device_id mhi_qcom_sdx65_mbim_override_ids[] = {
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0308, PCI_VENDOR_ID_QCOM, 0x0308) },
+	{}
+};
+
+static const struct mhi_pci_dev_override mhi_qcom_sdx65_mbim_override = {
+	.ids = mhi_qcom_sdx65_mbim_override_ids,
+	.info = &mhi_qcom_sdx65_mbim_info,
+};
+
+static const struct dmi_system_id mhi_pci_dmi_overrides[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU,
+					"Surface_Pro_with_5G_11th_Edition_2077"),
+		},
+		.driver_data = (void *)&mhi_qcom_sdx65_mbim_override,
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU,
+					"Surface_Pro_with_5G_11th_Edition_2078"),
+		},
+		.driver_data = (void *)&mhi_qcom_sdx65_mbim_override,
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU,
+					"Surface_Pro_with_5G_11th_Edition_For_Business_2077"),
+		},
+		.driver_data = (void *)&mhi_qcom_sdx65_mbim_override,
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU,
+					"Surface_Pro_with_5G_11th_Edition_For_Business_2078"),
+		},
+		.driver_data = (void *)&mhi_qcom_sdx65_mbim_override,
+	},
+	{}
+};
+
 enum mhi_pci_device_status {
 	MHI_PCI_DEV_STARTED,
 	MHI_PCI_DEV_SUSPENDED,
@@ -1384,11 +1454,20 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	const struct mhi_pci_dev_info *info = (struct mhi_pci_dev_info *) id->driver_data;
 	const struct mhi_controller_config *mhi_cntrl_config;
+	const struct dmi_system_id *dmi_id;
 	struct mhi_pci_device *mhi_pdev;
 	struct mhi_controller *mhi_cntrl;
 	unsigned int dma_data_width;
 	int err;
 
+	dmi_id = dmi_first_match(mhi_pci_dmi_overrides);
+	if (dmi_id) {
+		const struct mhi_pci_dev_override *override = dmi_id->driver_data;
+
+		if (pci_match_id(override->ids, pdev))
+			info = override->info;
+	}
+
 	dev_info(&pdev->dev, "MHI PCI device found: %s\n", info->name);
 
 	/* mhi_pdev.mhi_cntrl must be zero-initialized */

---
base-commit: f0c000d7f9d4cf4e8e3b7aaf878605ec25023dae
change-id: 20261011-mhi-sdx65-mbim-rfc-8ac8ba0d778a

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


