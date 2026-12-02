Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179259;
	b=ELODySCf2SbCtjuH2NRMPBKoE1vnf4c6lXUU+hnD7G3g8ZedmqgWgyduU7Lnhc2uvB0s
	 enQY+GnqmAMQOAGOeVh9CfQFtV8rPtx4gbkF5oq49vJduwpjXlgtQgQEQXQUHrzRjzVv6
	 rH507fVhCjJ+sLMD90FO0HTjfSeCi/DtVxWUCRu5FUDEHFQuLduCcrzSWh53wbH8h1r4b
	 rCEXzmUXsDEKJ4jEW73y3e2j2Hrws6ngqA7uYMdyb0RWmkEJgQIZPsLR7L0jTwb4mV/+9
	 WcTgNEISE8y5ekBlD0RXY4eL9YDMNmzewHNfYJ0+IzBAq+BJdaaJ0IKJQhD5kzUyC2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179259;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QjNUI258+hBI97BbiFyEPUTi5XV3JbMi67TE7ck8cs=;
	b=XxizT7HJMOiUU9F2LX2PBIlbYlJqzKzThWrxdQYzDAULxnbZEJeSDaIYt2ZXTD4oZqK/
	 fyxCfVZShv387sV1dkrJunQvmlsUFUvTJTNz2FNFuksYeQreG7XVu6Mt/SZz9DrifwYdh
	 MDlqyZaiXM729QnWqk1w+IjgWevluweR2Y0Xol+7uNg6WY//gQAJJdtiFl6V4XUq3CKHf
	 azfojLmtHrlEh3ld4AjjNvkMHxykmt8ceyja+DmFNyUsA1L4qQK65j9V3ngFugDqdnb9F
	 IWlA/vpz1JcVPmFwer4qujPr+V5f9zExcdNoukhJUsKjIwv8f1CHQsc0RWFtdI8048A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSCRYUCO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150A6606A31A;
	Wed,  2 Dec 2026 02:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSCRYUCO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796179258;
	b=JEh4yia7LX/ZV7OE48nx0IEB0FzNydbiCqFkLj5Bwzh1UZPtpZ585fAugRs2FQafyjJ9
	 KvmRPyusqcLwUOsSqcyotFyhWIj/zy2w8CxYYGHBfRxMFHQTB6pcWcOfGmZreDxCDyWy/
	 VRKrLUJTSAfWJYt1HqnkLYUzqMb4I4f6iazSFVHTY1ynh4Moy4Lr9GzeZl9RijngcWZcC
	 GisjUcAthgFz3u03ExPVidoSO1zYtnTOGBEdbz+I2VebqNbk9PRaZyOAFKG8pY7iJLyS2
	 DCj9SXaFeWDT1q5Q00ZzrqhB0OKoGUSPEn8yMN15GuEK7ttogOv1zVZa+HXU78jYbXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796179258;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1QjNUI258+hBI97BbiFyEPUTi5XV3JbMi67TE7ck8cs=;
	b=CtNNYdYdBMkmb3SfSXfNHNm4ZuW3S6LDWEVQkqRiLrBQuZo/pqUqwD86v19NreyYsl8g
	 TWAUIR8bz3xin95sktEd20z0vSdKjgrcJ365uYb0f6xat1VLxEl6BeA7MNFXmPJQgt4n3
	 D7jozlQ+LWDLwcC6ekSqwP42B3RFALjLITqp1wpJunSMMEM5m5A0lxKvab4P5uZIuwHRk
	 0usPjCShiHmYAYF+KLlxQpEiFqTdwy9Pd/gsVpWQZK+OvjRgFDdBR8eEO6fieFh3z1lkh
	 AOjWwfEznqoubKeOAikXZFXWualXA5BmxCeVYTH7MKf/s/Qb2SJeMna2vAjjp6x+ABw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12BD21F00923;
	Wed,  2 Dec 2026 02:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179258;
	bh=1QjNUI258+hBI97BbiFyEPUTi5XV3JbMi67TE7ck8cs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eSCRYUCOKTeCN+FHMTPBeQka5yAdgWHsM26Mc3hWLIB41lQsmPlsGT2LiTEz9StEu
	 Sha3PNBJB4sAT6ekcaCJUWANS1FUpLRYeB/wm26mNFFJ45dJQBkpGhQv3p7JsdoS95
	 f1FbiBmg7QHxDreWY8R8c/oPU20lLfY0/sxdCP81p7vnfF8/wQWfwCwcnlWEW2xSiq
	 UREjCI33HFzzCuRKcoiZYV9UZzB1do/Br/z32eRoOaDQVJNBOoT4vn3C+6yvPnS1jP
	 WLJGUpd3HABKTnMpNzVQIH+c82KRtwFKEBc7AzUYLEbC0adkCYRN7XgptkKxiZKF0U
	 JxhdOIdEZZa4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 533C94F1BE;
	Wed,  2 Dec 2026 02:39:40 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 21:39:15 -0500
Subject: [PATCH v4] bus: mhi: host: pci_generic: Add MBIM-mode config for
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
Message-Id: <20261201-mhi-sdx65-mbim-rfc-v4-1-8dbf4ae54083@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NTQqDMBCG4atI1k3JxL/YVe9RuhiTqAONlqSIR
 bx7o5sKlS7fD+aZmQXryQZ2SWbm7UiBhj5GdkqY7rBvLScTm0khCxAA3HXEg5mKnLuaHPeN5gq
 1qlGYslTI4uHT24amDb3dY3cUXoN/bz9GWNe/3AgcuBKqqjOTpiavr61Depz14NjKjfJLAIhDQ
 kaiAVMC5qgr/CHSHSGPiTQSUpQZGJkZFHpPLMvyAc67v5Y6AQAA
X-Change-ID: 20261011-mhi-sdx65-mbim-rfc-8ac8ba0d778a
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com, 
 Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796179180; l=7747;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=81CAeLQ1Je3PUzBWiAOtnSpD4UIyae3m+FVdesp3oE8=;
 b=XBa1GTO2D15k6gkY0pMhycMMgTVJ5Q8aBjaCHeRjthCzG35ykBZXJSz1STjGNN75zQ18j46UY
 0TZonlDj9pbDAEwSQUFZf+cAN0sR1yV1K3RG5RkpT8HGaBE4Raj+X7g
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

As suggested in Mani's RFC reply this revision switches the machine
matching from the dt root compatible to a DMI match table. The Surface
Pro 11 exposes SMBIOS through UEFI even when booted with devicetree so
the same table serves DT and ACPI hosts.

I listed the four Snapdragon-based Surface Pro 11 5G SKUs. The Intel-
based SKUs are left out since I do not know whether they carry the same
module and have no way to test.

Jeff - due to significant changes in v4 I dropped your Reviewed-by from
v3. Please feel free to review v4's updated approach.

LLM was used to draft the MBIM configuration patch and assisted with
testing on device.

Thanks,
---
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
 drivers/bus/mhi/host/pci_generic.c | 73 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index a7c0af7c82b2..af9a0513ae6d 100644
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
@@ -1103,6 +1117,56 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 };
 MODULE_DEVICE_TABLE(pci, mhi_pci_id_table);
 
+/*
+ * DMI-based config overrides for modems advertising generic PCI IDs
+ * that require a different configuration than the generic fallback.
+ */
+struct mhi_pci_dmi_override {
+	const struct mhi_pci_dev_info *generic_info;
+	const struct mhi_pci_dev_info *override_info;
+};
+
+static const struct mhi_pci_dmi_override mhi_qcom_sdx65_mbim_override = {
+	.generic_info = &mhi_qcom_sdx65_info,
+	.override_info = &mhi_qcom_sdx65_mbim_info,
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
@@ -1384,11 +1448,20 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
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
+		const struct mhi_pci_dmi_override *override = dmi_id->driver_data;
+
+		if (info == override->generic_info)
+			info = override->override_info;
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


