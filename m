Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644160;
	b=lnTc56Y0bIxHDnhYCIIqNgA8ZYoVaAcOdwrkK1dj8T7UhsWpaKUDY8vlW/WBkoU5tyT4
	 +7UfaWRxD3o5lfvin0c4WkiQEXIvVkf6TVh2NyW9X6p65MXbkqUiHbLSTMX8M1Ov0/u+o
	 kFRHz1YJOnF1r7UzSGw8Whx3FV+el8ftX9dtXecE7nsngPrkWX6F76vuso8KWAsV/yh5H
	 Bi0+yVlFUWRKOwcS+9HetYxvdAqMJ66ZK0JbtmnTMYwbrRfX/EnjsYZCoaVr9ol6NL84f
	 ib+KdV5bmzRySqD1ofwKqdSEBj0nl5YO9XEzd5UHESJ8DXEcH+zPJFv6K3kEntTicUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
	b=ux9DhPh/AhLwZocSGLJCFMtvOKBOsj2g0RTNHj7SqvhDaujA/57uC3qAajZX9wm8xkWT
	 N5xWFL/+DelDP2gsN889UBT7+Kx+NMOxOz+0pDAsnZbdsZxV0IJTL28+MIcl/CihTjLw+
	 PucLkOmcj4eHAyYWTJwTUlvxIVaiAmNjuRgNaJB8+pdp4iOxf72mRhSKXbQ8RDl2uviOZ
	 479sd6dD0GBKc8CYELIJ2+H0G8/XBYnLZgdlh3sQ+AXM9gG/Bg5c5f0fBa+90FKtKcOmB
	 VgniRI5fnCgR9fzOIwf7eEkL/LfFCTOmIwF/KiwXh2oZx9VFr2XUs0Yum8USH6Lk7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdnSM2pb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B78606A332
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdnSM2pb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR8p7013783
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=; b=ZbjoDmq85C/Tofzd
	04++1h4fT5mNkiksA49e9+/2exrpJB3EBDGdmNT2kxLKRwTIufsi8REbqWpumWnJ
	JGMeaeGBv8LOse0bJToPmDpIYBAXtdIVTufguzLIxgPzGPghJKzvJEKY+JZ11h6m
	GFiNnw/r8K6cqqS1F/nqYAHipYUC9UkYbkPVIzDSLUgCLOkXOKUU/qbnSZe0qsN9
	fEwJzLXpBVsloHSgytj2IaC+WxI9kLTVw05B9e+HgJqwO1Md3M9J56e7eedau6X+
	fqN4JhXdU3no2ZvvF5ltqtiNThpu/DZrjGQsWOFTFpJK6Bkq/Y3k8xjYDoYbmCSX
	4g678g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1kke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso2645015a12.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644157; x=1798248957; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=HdnSM2pb20lgnm3TBUp36rwDFAvoskYevAUJaS6wRtKeKWKUJQVXL181e9qxp03Mm5
         V22FGvZVWPvoMyu3HEjfvZ/QWpAeVBB4ZMzXsj3EZwRX1tq3TgmaG8UfdcEJfuz61KBB
         /ALjvW4KPaodzZNKEoCQBQ8Y97jAjnZkBj8YaUTJiy+nmwReZrh2GGqs7g73NzL5qQZu
         a9sZMNwT9sGv1xIgQTLJYJVSdY9QKXHLRFSnQu1ZJY9/hjs8cqvAX60IC/QEuRBtNcvv
         VEgTv0amFHwDD6Cy3u8N7BQjjE8nXqUMNL3iU/xt7K4x0El8pSaSaVQgEq51oLZRq+8H
         QjXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644157; x=1798248957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=GSlkR7y3GIQkkSLUokopf6zz8M/ruoZ1KuySKu5RIfN6iyg3qFkYyxaNJe3+tb8jGf
         McentlWXZHUFEJ94ZUTV1he4DuzCIITQb6MAak8lqtTCp0E/U72UL8kwK/72kxVx0iFW
         LKCOvSF4GvTHr/cN7nPAdnY7S8Cgki1HBE6QYAqPBKrN1XrNvgBMJHCs82LaxSJcSH/i
         6FDovuOJGQ5l7jienah3NgldKrx309SCWl2A8xIXLuTbUe0oV3NeqmVQJQD6WWrZvFA5
         nlDWiKnb7ZzLeKyApCOUtzWF/nVDR/qQbMBtreJLVszZlZqxziHL8VfgsMm/mhmyAxbS
         W0WA==
X-Gm-Message-State: AB4q+uFzzjPPM0JETwNqmYo4a77FVW10nBa0WstrFAPWmta1A66VPcXr
	nU6te9D8J5/IypHnUD10BXIWlH1JB2ezT85i2eM3n8A25z4zBrxVF/WGsbAUQgwzpklZWqLNnkE
	n1ibHKa+oG6/3TRnKAk068QGc8YSGRayQ2STQ+dWmHv10La6WQLZ441o=
X-Gm-Gg: AZFdTZdLsfVIOltiN0mDZvHFVtFeAiIFb+V9hvA0E9UYSFufd5RAzD5J6G3IiSYt6aa
	PJNwL478jhb52kjnhbox89Vy3Nu2iI1CZqkhJldaL08gUqqN+DJW1TnfnT7zpAR1XP6TsbPUlEU
	Z+wHR6NrKcn7J1kd2vaXNImZBfKZ1+gjcHb/3A3qub7poNiaOXgJP8z3H+ugdi1rO2a/tJIHyXK
	52GNdSx31Yp/hVPLBNs0IZza+aw9tsr5eaWa7Fz31aUsArzSqWKFv+5ZScAM2lx9/CMvgpYiKQR
	TuDE16sEeGg/o2b3bs6fjTmvfN+UgtpNkSV9x+wItMny6F9ONkCYYtcwRSneyyjv8Ybx6SNrBdj
	kPqTiNBSmW45EOlUcVFvpzQzY0GNAhN1ttDfb7H+V0FDg9ZX/Snjr3IDWendmxFHNcFyxz7fhfn
	HHbp90bOwIlqM71djI5es=
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159206637.45.1797644156845;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159190637.45.1797644156374;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:46 +0530
Subject: [PATCH v2 10/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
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
Message-Id: <20261219-nord_ep-v2-10-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2482;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FC1bd0RED6sswov+4YoWFYELCH3BOFrqCZueWQiENzY=;
 b=1qBousGr9OuaJaGl8f8Bv5QUsMVJekeFXJ67Q0hFc+n79j5psZWQiEQs3zUfqTbzF8nhGPoM2
 8wJQ331mmJEDGenl96OMoknwq7gsnAhzwi3Japa16377EcBOcJ05m+F
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25df7d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=v3XsYOnbjY9NYLbxQCcA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX5XttzauM7rMn
 IGCKOouRmIbpuSnCrT5m97vivw5fzpBuTo83r2Q53ptMJ7xMJFwQBAsZhRcHxREuXluTX2LjKwu
 bAvfIfn2hNt00/I8yG0muFsWVYhCdsQ=
X-Proofpoint-ORIG-GUID: tO_cW7I0Cv3rFntCfnDGNw1CHlVM73yD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX6vqnfYH89MEW
 e0KfHdCp6PyaoGikDEOcUs3kibMHrPA1DBSgUFNUtuUPRvHaoYJ3OwZW8W+nf1JvXbSJ1/EiPnF
 A68yf1aO4i6x85TtMhoOOtbghtfYbuVaSyK9v8kz7GmwjfCg7EptHWcW3B3FT54pH4qIgtBtR8R
 ymgDL//ZWQXugtyO6SJmN9q87eGCHLEndJc4iThTymYuLljLwkavggyFASMKNRJ55PFcCeXCPhm
 YFAV8mMAzMtHZeKcbIxkGpuuv1iT/z1DVzHzDBoAf4DpKRDfQXulqgInEHGWsn4115wcptkglgE
 eNQiZVyaOSg0Srn7VW2pDwaIt8CDuxIb/6xOiHgN5RpIPR9CYOqdXxlhvjxck8FQvwtFPaESTxD
 l2vr+3pXGd2WQrwiMRRgdLnvEm0RA9bbcXtn0Jf2H3KipnFpb4LjR672i9G4LePVQeN1QhRNrPe
 1oAcxbSgDmg5U2JcCIA==
X-Proofpoint-GUID: tO_cW7I0Cv3rFntCfnDGNw1CHlVM73yD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

Add support for the PCIe Endpoint controller found on the Nord platform
via the qcom,nord-pcie-ep compatible. It supports HDMA, overrides the
NO_SNOOP attribute and disables the MHI RAM parity check, and is MSI-X
capable.

The Nord HDMA block spaces its per-channel register blocks 4K apart
instead of the dw-edma 256-byte default, so program edma.ch_space_sz
from the SoC config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index a95b86d08be7..2072a959fd62 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -171,6 +171,8 @@ enum qcom_pcie_ep_link_status {
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
  * @epc_features: EPC features to advertise; NULL selects the default set
+ * @ch_space_sz: HDMA per-channel register space size in bytes. 0 selects the
+ *               dw-edma default (256).
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
@@ -178,6 +180,7 @@ struct qcom_pcie_ep_cfg {
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
 	const struct pci_epc_features *epc_features;
+	u32 ch_space_sz;
 };
 
 /**
@@ -914,6 +917,7 @@ static int qcom_pcie_ep_probe(struct platform_device *pdev)
 		pcie_ep->pci.edma.ll_wr_cnt = 8;
 		pcie_ep->pci.edma.ll_rd_cnt = 8;
 		pcie_ep->pci.edma.mf = EDMA_MF_HDMA_NATIVE;
+		pcie_ep->pci.edma.ch_space_sz = pcie_ep->cfg->ch_space_sz;
 	}
 
 	platform_set_drvdata(pdev, pcie_ep);
@@ -995,7 +999,16 @@ static const struct qcom_pcie_ep_cfg cfg_1_34_0_fw_managed = {
 	.firmware_managed = true,
 };
 
+static const struct qcom_pcie_ep_cfg cfg_nord = {
+	.hdma_support = true,
+	.override_no_snoop = true,
+	.disable_mhi_ram_parity_check = true,
+	.epc_features = &qcom_pcie_epc_features_msix,
+	.ch_space_sz = SZ_4K,
+};
+
 static const struct of_device_id qcom_pcie_ep_match[] = {
+	{ .compatible = "qcom,nord-pcie-ep", .data = &cfg_nord},
 	{ .compatible = "qcom,sa8255p-pcie-ep", .data = &cfg_1_34_0_fw_managed},
 	{ .compatible = "qcom,sa8775p-pcie-ep", .data = &cfg_1_34_0},
 	{ .compatible = "qcom,sdx55-pcie-ep", },

-- 
2.34.1

