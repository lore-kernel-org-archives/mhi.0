Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646590;
	b=XfYDbh6s3VP6buROsQBLfPzPTo61aB01TR1zNXyWBcpfDk+savxDCW+u/iTTDwAVoON6
	 bIYY/Q41pbdziaT6nLV3hrBBuUwdpJ6wswZf/iHdxry6ak0/zz+qoFiqwmIPkWakHOhMe
	 rfLReUMv0rekQC0t3HH5UrCoOYFLM+5aTcGFwqg8285is19LLVnAaE3sZ07dYKiQCz1Dg
	 ixOiocTC6mwSFiBLUWv/p34KIw3xAqrMreDSiVjPUQCX306RlpfTz+6M/QVWNBnvEqxA9
	 Eg/UwrjnOgYhYp8XYa2mCKpWlDt5CnjGrgn9+l9N7/9U9dY+ocwu13KEPwMRF6RnoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
	b=ehmDuR4sXHmfaIeZqIaRK3zvFDmBUCvYiP0mj+2dY7dwFbcmUm4nzOrMefV9fBBy9kCz
	 K6ALQ59B2MUNElamZ0FvHzFzASht3IlC5ys7vyMUOH2HQgI7mHdl/Cp0DhR+Lc6ANkCoB
	 Udgu0pOZgyzyAPj9xwFCfdcUims0x6EJ16/GBM4yM68bTVG04XjK6e4yU0PP2htoJTdZW
	 BlniiDvOPCAW6pwC+DgmMQRz0BL3Bs6qquDwM07lj61A18xNoUQ3o/xoRZ03Nks3DPMY6
	 itGQyEqgdlJgTsJJcaasnGAuptRP51rbl6QTSjFBxab+C5d7CyLeYvFVP725eQVVlEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U80mkVAF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49174606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49174606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U80mkVAF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2Bow1217335
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=oiJmfIQcirN/7/Qv
	PRcf38wQp0EfTEZA2r+Z5AT27aU9Ez46rauBTGJI9eMZ2MkRkfoFRqrtqvIaECD2
	+r5GcFbs1LgKBhaU+Pw1/FPSK4RNwRxwmpKoAuISdwbvkguTm5ANQx0bvfPliPVo
	L7jGdxYq3Qk0lCemOSdUKFEwcZQQB1AWbbQNqrEGx157j2uVK6tHf+YHwzG1hxlE
	hc4wX59v/IyznoeBcvTnntiAxZVUXUkmYxN7FBm+RsIZB5BO9IEyKqGeA5K5XWt3
	nKm1WVanby3PhEcqDMOskPZIFRyHr1kwOBXWnWOUK4TP87p+xaebwsi03LnU7mNK
	+Rkxag==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g08g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso24841275ad.3
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646587; x=1798251387; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=U80mkVAF9Vd4IV6TrycHjZhj2cr/9zl0PnuS0THeqiqmdLZhC1Np2aBPRBcOwndWre
         TW3y8QleAVmZk81rkl7A6IrA/VCTPtVY/onNKuEQKahC7z2E4vp5BrOdo1aD7KLx3uy+
         8a2jBlfdsQ5O2T5E0a7Ptak1WnWziEma8oq95mq6Hhs9Xyvvx5I2i0nC+ma1vpyWG1lu
         GDy2quxecbU2ZPALB3FR/7bjj0v7/WHDPQeqbwsyKxawDfFOiMz7ekoug8xq/93lSBCm
         4r31iD9FKPVPz3/72KtwB9dSE0ptmlFmWnXJcSIZC2OB4tB2uOCYnXZqy0AVMNjl+Nl6
         ayMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646587; x=1798251387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=xNSTfrUkmZNekqTTDlxTKLF+4C5KDjDJzesi2yaQoz/fPFJxKqe65JRx9nCZ/h9vhS
         1JZ5qYKaZLUN//vt+8k3rgf6frKHGcTzkLYwUAc4Vb5nbuyfyZbkFg2s8axvrZcKLUZV
         sXjqEf3W9Yz0RtBbaAGUXx6g22UqFrPw6XS/IJELi+VOZfOuOG5XgFQHgdi00m9eZA5r
         D2G9YoIx5pxpAg7s+ex8lxAQlyaS2EHzylFOc444ywh/iXkc/gTyHLU/JmHj10c4QDuR
         0P9oto+H29tTWZ0VAcDseFwU4WKK/mW7xQhdBbzbiYAgbAdIYtUu8XDSsv+9EKaI536u
         KxiQ==
X-Forwarded-Encrypted: i=1; AL+hErEkhWwDLNjuWF4hzlR1fQm9hWBgtya6mZaYqjzLeijoL8qESDJ7p6v4StPDTeX6ECVS9H4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHhNf5GlIvXYZxnddBLHVItXLpxl/1/7mXreciV/sZe4efl5q5F
	/RggxrcN5e4zTgluB3rIJz/doVvV3kbrxAyvGeVfjU69uFt1QkuLYnYlRElqL0uFS6yhD/ulh2/
	lgDbp4fRZL5Qy/ab6yJZmb8RcHFI86tuvxYANoLSdUnBkFpSP12rPOpc=
X-Gm-Gg: AZFdTZcFWpMLuhxn8Q3Eqvx9AmTgKYA+2ngCxbwO8GsudVcUjyAeK98wl3YrclGeEWS
	zkL9bpP8YaiiYy45x7l7O8tXf7yivdaWQzmQjo59uODSy8Ol/vGSHoJ3aIAQSPA1icVxaaKxhTA
	0DAihzs0GDTgshJPtb2ueBE3dnLXXdEyjwmN5e+ea/+OV0BwqS11YZn5Mj2rTQwI5lG2ccR88yz
	/89c9SAd2tpw+TD6IHU6tLBLkizALr1jt2+vataB3vvs3dCOG/C8EmW0y0m63vz0jcRmvsFuJ0k
	6TwIpJ6FjD7hDOsSGda4lv0QQW3FIlz3IbLEsw3vY2P8l7EhiOC3pgD7ao5//8aKMCDSLNvpx6D
	qFFsDneoljKfqtF2Gsgqvmz8SYvtdBFM2/64TWhLYqXDivdJ/nLdZINftOGbLWwZ3wAgHu0nqBz
	0fFcZCumFN9ieQ0gObbGk=
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746775ad.34.1797646586721;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746445ad.34.1797646586177;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:57 +0530
Subject: [PATCH v7 1/8] PCI/bwctrl: Set host bridge OPP around link
 retraining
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-1-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=4115;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n/co0BdSPMyk04HJHcrcEygQbaWj9Bss+uLstRUZ7h0=;
 b=Y4GueaumNvDmKZeEZWUM9d91HHnzH8mvuLUuLxsAJsCta7rDWtpKgm89wVCbVjnEFMxsD0oNP
 GSufIAleOfWCLZpEDe9D8NSll9HHDWIKDZ0majrb6Bblh9MP48sX9k0
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3dxIrBEzJ77s
 3xtYPcEgy9ZWRIC/QBXHk6D4XkNjiWDREcYSNc5DRg7Bk8pgAWVXamU/pL3UbBF3+3ZTS2LxDco
 zPueDjTG5No6xYXBDTYw+p67YmDLUHnISCKMYXV1qwUN5WOZFz3w0Cu/rgk/OqvKTHaf3Tjyz4D
 jieJU3+i9oD2MC5jD4OiF83aM/aQcbRH3vihTkTrKaAgE9+l+mkM85L4ZUH9aU0Nc2y3j4QnEXf
 DC2Ow319Ypm69mgdUc+vucScFzfm/tEkz9JeR+6eVgzaYKD8QoC69u9Rz6zZ1y/ShlxzuzDer/7
 mrql39/aYljNeZ4954Rz8+L80c5jOWmaCJgdif6W5Nzb5CrPxLqM2wjna1GoxBf7grKbF93KCYc
 8n5tttn9r0zv/1z5FEDZvgEKG0q+wa5XmFM7v3IEs4l08zY6gve2Bzn/TyN1lVhfDR6xRJblXHT
 pzwRYn1pKltLSZ5dv3A==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e8fb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hUa5GYndBBsDDOPyP6wA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: h4IdjJYsdH5DMS3qq40zaJApM-rcsOSD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0kbzHTaFcIrL
 UTrK/ynjBtD593Wtq6z850mytO5IOY1As7rE+G6SM4DrTlaWbe9yTL4cRNJVhl0XkwgXvVy5rC+
 sbD2H1E4Kv7H6G55SH6c8dnac88zFrA=
X-Proofpoint-ORIG-GUID: h4IdjJYsdH5DMS3qq40zaJApM-rcsOSD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

PCIe host bridge devices may need their operating point raised before
retraining to a higher link speed so that hardware resources (e.g., RPMh
votes on Qualcomm platforms) are available at the requested data rate.
After retraining, the operating point must be updated to reflect the
actual negotiated speed.

Add pcie_set_opp() to look up an OPP on the host bridge parent device
using a key of (total link rate in kHz, LNKCTL2 Target Link Speed
level). The total link rate is the per-lane rate multiplied by the
link width, so that OPP tables can carry separate entries per generation
and width, e.g. Gen 3 x1 and Gen 3 x2.

In pcie_set_target_speed(), call pcie_set_opp() before retraining only
when upscaling (speed_req > cur_bus_speed), since only raising the
operating point requires pre-staging hardware.  After retraining, call
pcie_set_opp() unconditionally with the actual cur_bus_speed to settle
the votes.  Both calls are skipped for downstream ports of PCIe switches,
as those are outside the host controller's scope.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..1c52559244dd 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -28,9 +28,11 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-bwctrl.h>
+#include <linux/pm_opp.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include "../pci.h"
 #include "portdrv.h"
@@ -98,6 +100,37 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 	return pcie_retrain_link(port, use_lt);
 }
 
+static int pcie_set_opp(struct pci_dev *pdev, struct pci_host_bridge *host,
+			enum pci_bus_speed speed)
+{
+	struct device *dev = host->dev.parent;
+	struct dev_pm_opp_key key = {};
+	int ret, freq_mbps, width;
+	unsigned long freq_kbps;
+	struct dev_pm_opp *opp;
+	u16 lnksta;
+
+	pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+	width = FIELD_GET(PCI_EXP_LNKSTA_NLW, lnksta);
+
+	freq_mbps = pcie_dev_speed_mbps(speed);
+	if (freq_mbps < 0)
+		return -EINVAL;
+
+	freq_kbps = freq_mbps * KILO * width;
+	key.freq = freq_kbps;
+	key.level = pci_bus_speed2lnkctl2(speed);
+	opp = dev_pm_opp_find_key_exact(dev, &key, true);
+	if (!IS_ERR(opp)) {
+		ret = dev_pm_opp_set_opp(dev, opp);
+		if (ret)
+			dev_err(dev, "Failed to set OPP for freq (%lu): %d\n",
+				freq_kbps, ret);
+		dev_pm_opp_put(opp);
+	}
+	return 0;
+}
+
 /**
  * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
@@ -118,6 +151,8 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt)
 {
+	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
+	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
 	int ret;
@@ -130,6 +165,13 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	target_speed = pcie_bwctrl_select_speed(port, speed_req);
 
+	/*
+	 * Host Bridge resources may need to be scaled for targeted speed
+	 * otherwise link might not come up at requested speed.
+	 */
+	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
+		pcie_set_opp(port, host, speed_req);
+
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
 
@@ -154,6 +196,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
+	if (bus && is_rootbus && host)
+		pcie_set_opp(port, host, bus->cur_bus_speed);
+
 	return ret;
 }
 

-- 
2.34.1

