Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552325;
	b=u4WyuNK2X8iCNveLNQg5bLKBCHrLwcPXXnnA72Vp5XcXNCvApckHxdbgV04LX/Iebwca
	 jJH47eBPhnMux9AvbX9SC+gucbeDiWYfBsn/YIqOCNFvMuHFo0u3+tjLwPwHEvcdPmtDD
	 msH3D0JFgEwUIm2Y8HQ9XAS0pu79MXF8BLLS3qY0pexDLINXQ4OIGJzxnwb1PKP8D5N8R
	 xqKLEehc4WevUTR8QW8/ZFmuC6A84QHc7YbdjaVWghji7irfmHxlC7Z4zPl5csO39EKF4
	 0EHtsoxVfQAmCDaLVYcklhlz+Fyd764dIskiXDXc4VGGoyow9Q/7tdCfOh2m7QqRi5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552325;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6H6hue+2OOeL+wePcB9eFopdTCLl3O5cQMIecVpCSjY=;
	b=Q13EbGUMmLia/rqLWCFoBwY28rr0GVqO8lxPR9fLGtvr/qvS7+OHaW1XpwdMoggQAvls
	 4KUgptOahvNB5vtJ3bCPeuSjk9txwgWwLyQPGzRybz4WhIWnvuGnsPcnoNx4olIq5j0Ka
	 m+aEOlk8TYWsLaZsvS/l3ysmBz7vg/gHLyfLhlPNcak2Q1F8PtcXz5HYUWRjyO/R/Clkc
	 i65jPC76qYRkGjT5gMfzOftvokcjtF5TdykT5TAliWdU0Q3exWjZ2SqZrPfm7RFAIADi6
	 WaFjtNasOdqimcjhPy/6z9m67+nqiz1aT9okoDnSCUukmgXELio33prU/lFzQhlt2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XB2JQPcC;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA4A606A335
	for <mhi@lists.linux.dev>; Tue, 29 Dec 2026 13:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA4A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XB2JQPcC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6H
	6hue+2OOeL+wePcB9eFopdTCLl3O5cQMIecVpCSjY=; b=XB2JQPcCZpGRyFDITA
	DZV11mwMcruX5SN/s2uVYcregD8a42KZouRbjg9COkCzd/8lgPOf5apL3q9sIlL+
	vL0bwWeV2FrmBrknvfDm0ZFiIqKU04TRXIitT9dOMLogSHJiTXaBAgPhcNcuSeHb
	G9ZToeuPGGviJ5urQ8q7an2To=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f+bwujNrre9FRg--.51453S2;
	Tue, 29 Dec 2026 21:51:49 +0800 (CST)
From: Hongxing Xu <xing1989093@163.com>
To: loic.poulain@oss.qualcomm.com
Cc: mhi@lists.linux.dev,
	jeff.hugo@oss.qualcomm.com,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
Date: Tue, 29 Dec 2026 21:49:53 +0800
Message-Id: <20261229134953.1162-1-xing1989093@163.com>
X-Mailer: git-send-email 2.40.0.windows.1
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
X-CM-TRANSID:_____wD3f+bwujNrre9FRg--.51453S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF18Gr17Ary7Wr43JF4xJFb_yoWrKr4kpF
	s09F43JrZ5Gr17CFsxAw10yr1rZrsYvryUKFZ7Cw1UKwsIgryqqFWqkrn0qF48urZ7Way5
	AF4UJryDWF4qyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jw5rcUUUUU=
X-CM-SenderInfo: 50lqwiqzyzimqt6rljoofrz/xtbC4BWTUGszuvX3tQAA3j

Add a reset method for the device that goes through ACPI: where the
firmware describes a platform level device reset (PLDR) as an ACPI
method, that method can be used to reset the module.

The method name is board specific: some firmware exposes a PowerResource
_RST below the PCI device as "MRST._RST", while other boards may only
have the device scope "_RST". Rather than making the name a per-board
property, walk a list ordered from the most platform specific method to
the most generic one and take the first name that resolves in the ACPI
namespace. Both are relative paths from the device handle, so
acpi_evaluate_object() resolves them and nothing has to be unwrapped.

The order matters. "_RST" is the device scope function level reset,
which must leave the device visible on the bus, so it only works while
the device still answers. "MRST._RST" is the PowerResource reset, which
power cycles the module regardless of device state. Try the former first
and fall back to the latter.

The chosen name is not cached in the driver state: struct mhi_pci_device
is left untouched and the list is walked again when the reset runs. A
NULL result keeps the generic MHI SoC reset, the same way fw and edl
express "not supported".

pci_save_state()/pci_restore_state() are not used around the ACPI call
because they clobber dev->saved_config_space, which mhi_pci_reset_done()
needs; pci_reset_function() recurses back through reset_prepare();
pci_dev_acpi_reset() is not exported to modules. The call is skipped when
oops_in_progress is set, since acpi_evaluate_object() allocates memory
and takes ACPICA locks.

CONFIG_MHI_PCI_GENERIC does not depend on CONFIG_ACPI, so the path is
compiled out on such builds.

Signed-off-by: Hongxing Xu <xing1989093@163.com>
---
 drivers/bus/mhi/host/pci_generic.c | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4a..d87700e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -8,12 +8,15 @@
  * Copyright (C) 2020 Linaro Ltd <loic.poulain@linaro.org>
  */
 
+#include <linux/acpi.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/mhi.h>
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/pm_runtime.h>
+#include <linux/printk.h>
+#include <linux/slab.h>
 #include <linux/timer.h>
 #include <linux/workqueue.h>
 
@@ -1180,6 +1183,60 @@ static bool mhi_pci_is_alive(struct mhi_controller *mhi_cntrl)
 	return true;
 }
 
+#ifdef CONFIG_ACPI
+/*
+ * Platform level reset first, function level reset as fallback: "MRST._RST"
+ * power cycles the module whether or not the device still answers, while
+ * "_RST" only works on a live device. Both are relative to the device handle.
+ */
+static const char * const mhi_pci_acpi_reset_methods[] = {
+	"MRST._RST",
+	"_RST",
+};
+
+static const char *mhi_pci_probe_acpi_reset_method(struct pci_dev *pdev)
+{
+	acpi_handle handle = ACPI_HANDLE(&pdev->dev);
+	unsigned int i;
+
+	if (!handle)
+		return NULL;
+
+	for (i = 0; i < ARRAY_SIZE(mhi_pci_acpi_reset_methods); i++) {
+		const char *method = mhi_pci_acpi_reset_methods[i];
+
+		if (!acpi_has_method(handle, (char *)method))
+			continue;
+
+		return method;
+	}
+
+	return NULL;
+}
+
+static void mhi_pci_acpi_reset(struct mhi_controller *mhi_cntrl)
+{
+	struct pci_dev *pdev = to_pci_dev(mhi_cntrl->cntrl_dev);
+	struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
+	const char *method = mhi_pci_probe_acpi_reset_method(pdev);
+	acpi_handle handle = ACPI_HANDLE(&pdev->dev);
+	acpi_status status;
+
+	/* acpi_evaluate_object() allocates and takes ACPICA locks: unsafe here */
+	if (oops_in_progress || !method)
+		return;
+
+	status = acpi_evaluate_object(handle, method, NULL, &buffer);
+	if (ACPI_FAILURE(status)) {
+		dev_err(&pdev->dev, "failed to execute ACPI %s: %s\n", method,
+			acpi_format_exception(status));
+		return;
+	}
+
+	kfree(buffer.pointer);
+}
+#endif /* CONFIG_ACPI */
+
 static int mhi_pci_claim(struct mhi_controller *mhi_cntrl,
 			 unsigned int bar_num, u64 dma_mask)
 {
@@ -1435,6 +1492,11 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (info->edl_trigger)
 		mhi_cntrl->edl_trigger = mhi_pci_generic_edl_trigger;
 
+#ifdef CONFIG_ACPI
+	if (mhi_pci_probe_acpi_reset_method(pdev))
+		mhi_cntrl->reset = mhi_pci_acpi_reset;
+#endif
+
 	if (info->sideband_wake) {
 		mhi_cntrl->wake_get = mhi_pci_wake_get_nop;
 		mhi_cntrl->wake_put = mhi_pci_wake_put_nop;
-- 
2.55.0.windows.3

