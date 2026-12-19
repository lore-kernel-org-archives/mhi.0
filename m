Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644118;
	b=inkjCZ5g61lNs4QrPIsVG2WDozdJLPbCD9XjSvEJwO+bKVgwb+9dmB+kRZV0z8bbET22
	 KY1aMKgSlFbCVVys6xkyhmNCKRAhcuOUUSgfs7HSJRX4t4eBwsw9qKDcrgvXIaTuGeCun
	 /QJx1bCMBfWQ/bw2JCzCfzotIiEa8aFcKce3iO/GzR6w1vFnH5Hv8Jkrqyg8h2IyMIKrC
	 oN7pn+fwhHW4bOW7hfYq2GM9Cq1MvXxsuOnodbEJA7+aPbWolgEnhSqH7HHsB/tSUb04L
	 MI2DoZWCEWSrfNNePhKWkDsM4aM13wjeG4uYBg10pLIJNR2bTrOW33Wn/vHWfzzWChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
	b=M4M7TrVDHP3wvV/Zs4QPYdwhR2Q3uazUxU2Vt4Y9b1a8CgXzKorrrwAGATr/8pRp5+PP
	 W4O4e7kGupgfzNRUzQLd2ISdCV64+A9Vf7eIk0ys7w9DMTDO6Rf54Bi+LE7CN67ZFfeG6
	 AGRVqJOJ6VDTBapBClisCi/uGOL/vkUpMD/uaWjSbbAxPkkfY+mQ3JBeaotsQvOTZKflA
	 vGYBIL751JPnTx6hjcPPATD1zRbXiboPJoU0347qlEjeRYwOmzA85ZC1a7BdmX4VZNtuG
	 QsCTyGTazas8GN94ArX2XvP1kcQOgQqLwzzXvW/+m/u75S6fLa1Ycmq3t4LCuRBXmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUw7lYqO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636D1606A332
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636D1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUw7lYqO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtGT862934
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=; b=Jsvy3D8p8EvR+Lts
	UOxSEIfySkM2hYRfiincu39eXjCjgVw5x5HNFfDHb6uYHaBXoNzLnZPcdvmM7sSh
	rhI8STo+RnXyKa92PKcmf8lwxN4FQNjBsP5JYLYG87wz8BvmvqcOC3ZdPb+fAZTE
	2rxDwhfA9bvNcm935fVxjrj2sQBg7nJeAj9C2vAu/9q4uCAIGQCdV4A67MBLuchN
	ZVb+ax7JfE7YqrDAF8e6nJZW1TxNjLcCqxPZ2rclIZGVQg0RZe7oW2hEOXBNLzqy
	G3GPD2azsPR3QN1/N572SqMfzTjG55vSFTr0qo+o/snpJAE2CIfaY2DE9aTI7U37
	ChyKcA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc45h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:17 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1911867a12.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644116; x=1798248916; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=JUw7lYqO+VmTVssWRHVVOM3uX0fUHaU50cVE354sP3BBirXMECH6jp3pGJIJavlTqS
         j81Suwb495skKUiIljeF0HOpTJM1+HIom2qbG/Y50pPludFU6EAlQlrdNo+GZB1a2rn1
         Jg6xJHHsjrzmWDhjSiEjTv5nK1+1pWu5lL6hnb2fqAL/F2cCHi+miHZmFMln3SwULkky
         jyKr0OGIOl33y5jMRnya+lMGzfiaBqqlekV5yUvsJMkQ+goFH0FWZ9G3kbqnCWVD9okZ
         692ZTE3ChELrs80R4jt1Q0IOjuGlJjX67btUodMYkjM30k336jX57X4QU/dxLPagr5WR
         E9fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644116; x=1798248916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=locuytiKcp4a1VL3jCbLWOmeHRnY6UESEA5wP0Hmmj0RUGp+XmLizsI12igN9Ralgs
         ndVr6T9xUqMdfcEX9pKHhSjFn0Q1EwPDyHaLauOvc5pRWBocvJtTLyFjcCIL+47DDMrQ
         b77mXfvpK/fbHeO4lCrn2+XxO+CFc+bgpl+Pf1dhVa94g/MPuBBTSauqbr6rsQcyfXxm
         UKbZoFgO/A2YBTzczG/EUYmbA01YBk4r9Z2Yi1ePy4VOk1COS1VCMGRlc09pISgviVWm
         OGcsdBxhjTovdPpTdjAn7nwcJQsniTspxj0HDnFH1QWo116OQX6dHHP0PTxxOFXgo/s6
         S9RA==
X-Gm-Message-State: AB4q+uE7RGxfBON1IseEQL1d7dykdwbVkoJM/CDYskio9+3WYgjjANNo
	WDzLBFIzH0iBO/j+d8nVEyLDc/xRGJIJHkxl/o9ceBq6/wLTqhLgRBZUa6kL3HbYORpYBBnuMpQ
	vY/hdwCtWofjIs5T5mg4V0+j/Su7UautS7abLv/zoylpgJ2KFAY7S2kk=
X-Gm-Gg: AZFdTZcdlBq629F9ICMxmAt7eo9YqkW0DmvW562Gkj6C7cd9NJNz35dSHDX1Q9SRX/q
	/aWZjn6+Kv/EeIhzpdCRsyKNrLF4Oe7Ymfzdc5B+Mc0k3YEMKfZ80fjjJ593/gBeKRCtKyVFXqG
	rqhWgRoNClbXnECDO0BeL8vGqozdVrtqoAM4A383JYr4hsan3V8Ri87scYfK7Yy0F9MYfPvtoPc
	Nff8DCzNKWaCrK31UhCdjDznD5zXhQk8ZhTX5fNldgZ+zc7OLcfMcMRf0RTn6wsWdsxdNMwqwNy
	E0f7dFr0IlDGZ02AlEgZlVYWaT1mVugk6kCbEUem3w7p8WdVD56m7ajs/kYUsmOw7hcMEB1NAyX
	YZ419xXKhlR4YTr3o7TMKn5zeQ3CIunQS6MI64t/djtF6nLvdeEpXtZAuaRbkTtxidh+BnwCIRT
	kXrChg4rq0UbY02OuO/MU=
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166379637.74.1797644116180;
        Fri, 18 Dec 2026 17:35:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166350637.74.1797644115692;
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:40 +0530
Subject: [PATCH v2 04/13] PCI: qcom-ep: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-4-1e2287dffd23@oss.qualcomm.com>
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
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3573;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=95XHMGw8CzqUOL1m6mkjmo49ozisyg+bJjctZF+8KLQ=;
 b=qg65rB1wMg+lveN55T8bntIkbB5UNbgNhnzGMuDS1K0nm07/V5ixYYbd51csU5RpZEeXav6ED
 JhA3IuGNLG/Biv0FCO+CDZvS/JQ/DOEVBNtn3sTyWQLrrkc1ngN+qyE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: w_6fRffTyy2oY8qTvONP9RSK1AeYuF41
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXyMevT8olNnKN
 +xu6KSkcipb/RivxhVMenqNbAo1QKRZPYrwENsj8nQHK+facggyCN4hMkPUaCyZGfELY9pFwdoN
 qaOxrUC/ioBBkD9WDu0XJy0OBOklPgY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX45iumK9AYZEE
 uNi8Nfp4a53563SXVjtlirsCSZvnUI4uh4czPlzrgBPt6Tsbtq7C3O7ahNt5IzEawXhDndeUHs9
 k0bjvl2nm5XweIchgxepbr0LnjzYTJ2/DO6dUZEUZA6Tw44nhhncGSaEvRQlTprSRAxM9hUFm/8
 gGVoC9Il3L9os4C5SYOhs8oFNNwvTOytaJ4E0U20Y3njj0ktBlNKV1WaFP+mVhLndggyxQFj7hq
 vzelcCII03ursb1TM6ke5raG5MLg3MauwqVyaql1ysfWYIVi3dvPd6zwnpJYqOL3AqjUwmrGmGI
 7YaqjJQEpVtjx9GuvrAk2MAgAg51N+OMZ7zQ9oabEMb4hPdOu82qIo5WmL5KC7epmIF34L8sdBs
 0F8WXNQS+2CoIwDzS9WB1Ts27o8+IP9KP9G5ZJeXFTu6QBSF534uQtU6fPj01VEQFefX+lbEiOS
 d9/WEKQAehO16iJcq9w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df55 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VkfZPzEoNDJlzTjSGh4A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: w_6fRffTyy2oY8qTvONP9RSK1AeYuF41
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

The controller can signal interrupts using MSI-X in addition to MSI.
Add an MSI-X-capable pci_epc_features variant and let a SoC config select
it through a new ->epc_features pointer returned from ->get_features().
Route PCI_IRQ_MSIX requests in ->raise_irq() to
dw_pcie_ep_raise_msix_irq_doorbell().

When the controller's device tree provides a "msix" region, record it in
struct dw_pcie_ep so it is advertised to the endpoint function through the
EPC auxiliary-resource API, rather than the function reaching into this
controller's platform device.

No functional change for existing SoCs, which leave ->epc_features unset.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index 2d7ddf8d173f..a95b86d08be7 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -170,12 +170,14 @@ enum qcom_pcie_ep_link_status {
  * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache snooping
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
+ * @epc_features: EPC features to advertise; NULL selects the default set
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
 	bool override_no_snoop;
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
+	const struct pci_epc_features *epc_features;
 };
 
 /**
@@ -611,6 +613,17 @@ static int qcom_pcie_ep_get_io_resources(struct platform_device *pdev,
 	if (IS_ERR(pcie_ep->mmio))
 		return PTR_ERR(pcie_ep->mmio);
 
+	/*
+	 * Optional MSI-X table region. When present, expose it to the endpoint
+	 * function via the EPC auxiliary-resource API instead of having the
+	 * function reach into this controller's platform device.
+	 */
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "msix");
+	if (res) {
+		pci->ep.msix_phys = res->start;
+		pci->ep.msix_size = resource_size(res);
+	}
+
 	syscon = of_parse_phandle(dev->of_node, "qcom,perst-regs", 0);
 	if (!syscon) {
 		dev_dbg(dev, "PERST separation not available\n");
@@ -806,6 +819,8 @@ static int qcom_pcie_ep_raise_irq(struct dw_pcie_ep *ep, u8 func_no,
 		return dw_pcie_ep_raise_intx_irq(ep, func_no);
 	case PCI_IRQ_MSI:
 		return dw_pcie_ep_raise_msi_irq(ep, func_no, interrupt_num);
+	case PCI_IRQ_MSIX:
+		return dw_pcie_ep_raise_msix_irq_doorbell(ep, func_no, interrupt_num);
 	default:
 		dev_err(pci->dev, "Unknown IRQ type\n");
 		return -EINVAL;
@@ -852,9 +867,25 @@ static const struct pci_epc_features qcom_pcie_epc_features = {
 	.bar[BAR_2] = { .only_64bit = true, },
 };
 
+static const struct pci_epc_features qcom_pcie_epc_features_msix = {
+	DWC_EPC_COMMON_FEATURES,
+	.linkup_notifier = true,
+	.msi_capable = true,
+	.msix_capable = true,
+	.align = SZ_4K,
+	.bar[BAR_0] = { .only_64bit = true, },
+	.bar[BAR_2] = { .only_64bit = true, },
+};
+
 static const struct pci_epc_features *
 qcom_pcie_epc_get_features(struct dw_pcie_ep *pci_ep)
 {
+	struct dw_pcie *pci = to_dw_pcie_from_ep(pci_ep);
+	struct qcom_pcie_ep *pcie_ep = to_pcie_ep(pci);
+
+	if (pcie_ep->cfg && pcie_ep->cfg->epc_features)
+		return pcie_ep->cfg->epc_features;
+
 	return &qcom_pcie_epc_features;
 }
 

-- 
2.34.1

