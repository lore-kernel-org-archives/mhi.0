Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644124;
	b=wD50806KyVApASudgwK+yB3954SWe2OYed0GEUJVUyjqoe0BYDJyjwuIzoZ8La5vuZF/
	 aHOR+FkSzqi7Iju6G9fGD8cacAuYVteABS76b/dH8p0W00GFbfuKYzGVYMoQqgTAO5M6I
	 puOvAU1tOGhhSAop4satgLNmfJHmiNg2/VeT8XpzsD3WsVfWRFUZ32WOxB+IjI9fSVGay
	 9OCfx1IRIppLosVOXBSrA7/XqfeuLJlM1D3qUDMXo+Z98Wr6Z2udsg9UoWtjMOQ5UT3Vb
	 2RF93gRaSuY8ib1AODM8Wu4IyAeKTWF0CPWlUSXmdUyqVmESAHuKQe6b6RYkb1edDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
	b=rn3okwp4LSSvlwtdzrlWwJBubRpXKRNAZjuEB/wp/acNUkAVJl9wS2bmPioDIyIJH/gA
	 BqDO4k2OaQY4fyPCXO5hQ84xCwOZAj5Sfn4CAZQ1JtJmyjXJYMu8BIkgSWmDp6ELVuYBc
	 IOHXat1Y3IxvpuqFLSlveGkzdGKY/RQ/ILjqoDQUujV7/ofFMf76shCv4Gktnl7hyGI9G
	 b6C+4g1aT4pdALNnlacoAaEBa7jvgRNkTKQBT6OcpF+AJ6uwUWzOuQQfjbla0peSVRPxR
	 nQ1lrDbpkjlPc5tSps1FOfr9rfxGL/iqGzBtM23p7v2MY8/FWg0LYYVPbr2VSJfVPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEyudFs2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4D5606A32F
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEyudFs2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRccr3119755
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=; b=e2TlyQsUbzpOZsc3
	HfdILuL4wmQkqhL+7/2nATrwncQFjl8OGpx8ifeA4si5QhlTBd2eTZpszrIXKahl
	t/TTWLxHAyzQUtX0ji/V+iDGsZiOA/ZK2pGSmYoITgHRcbt/fY54FPOXwihrA+vR
	x7EZzv+YoNC2YPAMBOSO9DCTY73lJv8QGL1P9jghVcw94nU2SPn+0c3O6LFY2ddH
	eUhS+UhHqggQ4WuXWKv/znLaPN//ynFvnZTcJ3Srme7LuptKNzY/ijlgy9G7GB62
	UO3PCH6+p17IR019SqhAQ8AeVDXpoKMLuW32V8G03bHPmoh/zKw+PSBB+wkah2eC
	EGqDUw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmh2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:23 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so2276376a12.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644123; x=1798248923; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=CEyudFs2czcJh8n1ZVurycXt0BN9ccUYbUqDjqArBEwmie6HgA4/CZdgTG0Xj53Vr+
         mpZi69zMTbz742tYv/CYWPgI4yKaYYIgrkJF1kBpLNvAeOm/bSbs5z8X6IgE+TfimDaK
         0QtmooBI2iqpmL133lGuCHH0qCDRm3ygY/MqV9JvALUOQZcXIOXLFS2BuwHg4x3QrK0i
         keDc7iiTSakWkiwPAOaJtrCKl9DkanZa8Lp0k9DD9rQ2cBWwr6v2YARVKhIn12tzs1Ag
         e2q2m7xVXGnqwu2Y4cN4pKjnIzZBqu1Yvjn+garnTphY+q7RAZ5kP8eL2yONj9FUImUQ
         jlcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644123; x=1798248923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=Nqab1E4LIJSlfhI2NyCficUr2viUdySCdSmrAbISy8pMAfSBjXpGk3VbfiF7aaSWjR
         bwbyWEAwHkT2Y4EzuQmUVd6KKUIO1QW3q+PovSulSitA18Ig2Ido4lohI2IkWv3nRztX
         nbDwiFXQxfHHWr8Bj6jzsVmST3PrGljrD/zKiFxJhtElj4Ws7XuLHhDWNxZ8HvtuFOON
         rvxdhKJOFxJme5Qcp42aLdXvSu5KXW2+Mm9vG1tDu7vzdyTwHAZOCaMxwFyYOD0YgVzo
         I4bnPerWv6HdamcrY9Z6aWj+cEu6VP1EL2lDx9jtoc46Ici4Il1IcBlPl2RG/j2/OI1n
         UaXQ==
X-Gm-Message-State: AB4q+uHl2SqWOfr5ZIRJ33827oTHw7h5MVX2+U+FFHlNxVTL8qh4NM1W
	Pp7hWLXmJ3Xshy6rKnbcJU596iHqQfrp2sBaWS9vNMZExjF6r1WZpyDJ7V9N8Oz7BOsmyUjN1Xb
	EPTgKeU+4e+sVxmV+cFjeASwuhQNNVU9g+YO5xFCsfc6UZi1yExMjpdGiE/fiyng=
X-Gm-Gg: AZFdTZe7Y+ic/pXn1dzeDEwsqO8iRU6Vj+Oq4VCCLLx7cxTbtWrvHpSlQKvUQPwYXJY
	o5e23+QoMa26Quyn8R111X1ImLNvzFvU3hWNyVCMBPArWHGfrI7u2/vslvSmgXR38LuPH3YFcOi
	Dg3NX+q6IIBLOOPyiapmp+HTvyUUa/t8TCzZRX+v3gRdsnLe7lAEGTPIN/px6nbC+hOCKBhmOio
	2VHuXIbyyRDaUBjyhlwS+lzROkB2K5JyuJR5/exZiBOaLJnrZYJq3vq41Pbli21+onABaDKFDwv
	5Xw6TpxkGyY8/Vkitu2LsPMi3Z+Z+2AaioB83VK/1sxK+Ct/xC8/Z8O91euUHHAQOOnT/AF1s18
	3/SrD7yIuAEE2xiirj1dAQ2lxIyGGSfYHcdDNbX19oU2CR8btfjjPC+R/iJUZEL/toctd1Ip4qo
	zDhzVwxzi6nR/cpUPMOr4=
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162418637.37.1797644123006;
        Fri, 18 Dec 2026 17:35:23 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162381637.37.1797644122484;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:41 +0530
Subject: [PATCH v2 05/13] PCI: epf-mhi: Add MSI-X support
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
Message-Id: <20261219-nord_ep-v2-5-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5831;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6EANcJ3VZ+1O22MzceNHwL1IgzNwTZFTf/2LqZv7q9M=;
 b=+ciHekBAGjqdrZovZ9GHALh3BvHwZOI6VhlmG04juZNIh1kUA8xnjfgSLRhBNFmAcPj2uvB8P
 Wof/Rybd0AXCpBE4zJDxYFHU1Q5dTnyM7L8bMzfFEBzC5hnRkO4BWq8
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: gvGGI3bDmVdf58hRXz8WemZ3GwCA4IV8
X-Proofpoint-GUID: gvGGI3bDmVdf58hRXz8WemZ3GwCA4IV8
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df5b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=HmmMj9HcjZtNFE-1y1IA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX+zpgujKz60pC
 2htd04l5tzT7NhHdyXUEQc0wgArCiFXDCPxdwOqccoSM++dbM7GWzSQZ0wqkiOfxIWHiJo0w3ER
 a32lyTrZ3wGnLdKLayZwrhwrGpQI1nZAgdWQvBuU71DIdawEDHrkwx6iVy94Rpyq9LGjGmIC1gS
 Mu5JeOKRuip6uRxse1841vt2VTsncqWPLeCDHYaqAU0LZb2qQynGtBjnUny5Mve/wLr9YY4JeFA
 dFHUBUuiqCU2qBApSCYK1xb/pR+qBInTlAowGUxVHjAvz6OsrEc3tt2FuCoOpVMDFBYRnZ2ABjM
 n8O2JLczE0QL3yJyaG5FXqlWo8qTr4YA63ZRzCWueZhmoxmTl6E/BoEtvdYSCMzzSb2iAQGfNPJ
 KfAoKeYaefFuCXVoODc0pK7zLRmFh2FyhjqMzQ93UKIJrQkPT48oRz2pDjYZKSIAo+Yz8CqsMzV
 MnlXTMTfyCkAgcoKtCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8qTOvgFLUIhz
 74WjpuLH1Y1RuOhRmTPTiGCAX0hEeBsKnFE1v7KvrJqXO340mwZFW9hS1U/FC+d5tqOkcpPj7RG
 Qm2zDWHqhbEg+qjfQ4i592teHIMxjWM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

From: Anvita T <anvita.t@oss.qualcomm.com>

Allow the MHI endpoint function to signal interrupts using MSI-X when the
endpoint controller supports it. On controllers whose epc_features
advertise msix_capable, obtain the MSI-X table region from the controller
via pci_epc_get_aux_resources() and program it into a dedicated BAR,
selectable per personality via info->msix_bar.

Fetch epc_features earlier in epc_init() so the MSI-X capability can be
checked before setting up the BARs. At interrupt time, select
PCI_IRQ_MSIX over PCI_IRQ_MSI based on whether MSI-X has been enabled by
the host.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 70 ++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 52cfffcfd5ca..351b7b5315fe 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -34,6 +34,7 @@ struct pci_epf_mhi_ep_info {
 	const struct mhi_ep_cntrl_config *config;
 	struct pci_epf_header *epf_header;
 	enum pci_barno bar_num;
+	enum pci_barno msix_bar;
 	u32 epf_flags;
 	u32 msi_count;
 	u32 mru;
@@ -230,12 +231,17 @@ static void pci_epf_mhi_raise_irq(struct mhi_ep_cntrl *mhi_cntrl, u32 vector)
 	struct pci_epf_mhi *epf_mhi = to_epf_mhi(mhi_cntrl);
 	struct pci_epf *epf = epf_mhi->epf;
 	struct pci_epc *epc = epf->epc;
+	unsigned int type = PCI_IRQ_MSI;
+
+	if (epf_mhi->epc_features->msix_capable &&
+	    pci_epc_get_msix(epc, epf->func_no, epf->vfunc_no) > 0)
+		type = PCI_IRQ_MSIX;
 
 	/*
 	 * MHI supplies 0 based MSI vectors but the API expects the vector
 	 * number to start from 1, so we need to increment the vector by 1.
 	 */
-	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, PCI_IRQ_MSI,
+	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, type,
 			  vector + 1);
 }
 
@@ -714,11 +720,63 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 {
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
 	struct pci_epc *epc = epf->epc;
 	struct device *dev = &epf->dev;
 	int ret;
 
+	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
+	if (!epf_mhi->epc_features)
+		return -ENODATA;
+
+	if (epf_mhi->epc_features->msix_capable) {
+		struct pci_epc_aux_resource *aux;
+		phys_addr_t msix_phys = 0;
+		resource_size_t msix_size = 0;
+		int naux, i;
+
+		naux = pci_epc_get_aux_resources_count(epc, epf->func_no,
+						       epf->vfunc_no);
+		if (naux > 0) {
+			aux = kcalloc(naux, sizeof(*aux), GFP_KERNEL);
+			if (!aux)
+				return -ENOMEM;
+
+			ret = pci_epc_get_aux_resources(epc, epf->func_no,
+							epf->vfunc_no, aux, naux);
+			for (i = 0; !ret && i < naux; i++) {
+				if (aux[i].type == PCI_EPC_AUX_MSIX_TABLE) {
+					msix_phys = aux[i].phys_addr;
+					msix_size = aux[i].size;
+				}
+			}
+			kfree(aux);
+		}
+
+		if (!msix_phys) {
+			dev_err(dev, "No MSI-X table region provided by the controller\n");
+			return -EINVAL;
+		}
+
+		msix_bar->phys_addr = msix_phys;
+		msix_bar->size = msix_size;
+		msix_bar->barno = info->msix_bar;
+		msix_bar->flags = info->epf_flags;
+		ret = pci_epc_set_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X BAR: %d\n", ret);
+			return ret;
+		}
+
+		ret = pci_epc_set_msix(epc, epf->func_no, epf->vfunc_no,
+				       info->msi_count, info->msix_bar, 0);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X configuration: %d\n", ret);
+			return ret;
+		}
+	}
+
 	epf_bar->phys_addr = epf_mhi->mmio_phys;
 	epf_bar->size = epf_mhi->mmio_size;
 	epf_bar->barno = info->bar_num;
@@ -743,10 +801,6 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 		return ret;
 	}
 
-	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
-	if (!epf_mhi->epc_features)
-		return -ENODATA;
-
 	if (info->flags & MHI_EPF_USE_DMA) {
 		ret = pci_epf_mhi_dma_init(epf_mhi);
 		if (ret) {
@@ -763,6 +817,7 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -773,6 +828,8 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 		mhi_ep_unregister_controller(mhi_cntrl);
 	}
 
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 
@@ -896,6 +953,7 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -912,6 +970,8 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	}
 
 	iounmap(epf_mhi->mmio);
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 

-- 
2.34.1

