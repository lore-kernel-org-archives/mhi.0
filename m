Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644105;
	b=kuNHuU6jKOar71Wr53IEToFyHrVIUyQCmGcF9FeSSQNKp/mlGFJCByiQcALFfNtAepXU
	 E9nZRHQmRIcDrMef2ouSSJ/ZZo13kBlKmFTLkYPm5NpszPyo40YxJ8AE0M9bAf8xwTao/
	 0+R2SYBXQFTCHilojnTaOWjPIMfI6f7DZQK6Smhzvoh2Yo06h0/5wG6Z8YlTfB+8SWi74
	 G0bGgMa1mzrc2u5SQSFzSJhT/r6aFEbE2qExK4M/tbxME0nuCVkzElQx3s9jUCbE9jRMG
	 fYUPVUicvzOJCGhOhHTb7K4nK5TkahW4TDZMUkJNiDL8MfUglAQT4nogpnX2ssQsHYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
	b=Yw1rA5V7KFTu0m963VCCFHFcI8swlN8jSKEpHBEJoLgJS92a6Z/wwzk5s+wzTRtvxq/G
	 ZMSQw2QDiSTi3eBvXBqiWaI64fzW6if6cBX4svpBdjYl9KyYEj9HI5zVUeUCXR7oY4WXj
	 7r4b72vFpJZiYuZPsBJHMs1OHaKpwIAS/G7RMnSFmqYP+RBtKUX61smMpFaeummGltB4y
	 hrf3FKJdbN7O3BRy+dmmCRNPcdPQb/GPfPEBcyJvLD8ICyGYkSX9eMTHCQgMVluxH9y71
	 FzBXy/GNgav6R1mjnpGk62zWM5/GPXIedmmFlhAyJ0J1+TgWdZBnXpkTkMMZghldrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFonx6F3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfHX63Mw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBA1606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBA1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFonx6F3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfHX63Mw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRREG2673410
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=; b=eFonx6F3RTKcvhrg
	5ehKgA/kdrUcMl1BySMjWziaggNi2n2bgTIG6q+JN0s+6MslnIam0BJC8q0KL0Kw
	Lw0sElWZH5eAjL+DtwPywXdmlKl0sICPtA1LLrBz77fznBN0J8QHPQRWXJnL22ps
	wtzr612cpGD4rDKqsQPRSYE13QEEhE4AhwopH1hK2fbylrVnYPrE/AnnYZMMLzQN
	B/LqzrcIjM3EAR56kcBOsJg2tfEXvaruSteSRerQ29vXwIUdD1AnGhSv8g1QjwCf
	vKxJS+wFD/skIWYlIl5VT+Nq9H5C6Q9nW3yoNN1VaBHTCg/Up7+eG78PEPe7Nhdr
	ccCmEQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1t6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:03 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136ba7so477125a12.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644103; x=1798248903; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=YfHX63MwJ/LqR9N9CtUWpcMSORvI4DKjEAMXrERIHDVMhS9bNxfyeM2+10ddWRuJlW
         7YjW1NdrkEcJYXF6RV+1wIyn6EOzyp2LQM18VsvE7Ik/2F03nSK2mkaBe4C5c71fBm+U
         Fp8I4ZQ6nVlokCE36ilwuPNfmC1Hlpk0zs5jnlU06yjNn+TKQjznsdwTJ19houyr8nuP
         Z4lcd97rmEhKpxaoOng8BB87jyIEuWfGk5St0rKDo7DpkhBVc61Gu21ZGOLUYD9JHn3/
         6Cet7VVOM0IHcV0liJKHKbjwfshSfidzKII5Yx1KhCMIvkYeBAd+I4+yIKBWqDrFs7Yd
         Hhgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644103; x=1798248903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=I8ahPP+LjOdj+608ypCSBfuvEEIWgCDa1haMzoPe1ffayvXx+Kc0oX85hzAQx87enU
         OsAb+nNzKY+QRexUJK5UOiKbWu95J/mCN7OzvaxWfFG8Rn4Q7z2rCNgJ5eO5xWwk8bog
         OFilv68fLpxCdceBoXwVHRRP+Ct8WPGHvxsHJ1kcpL/n1/e6uMpBCyl/UY02Yfid3zMM
         +wFz+zYov+2KEIVDhBfShmJWRCtRGhiEesIv4zUI0mx6cFeZ/0igVFUGNzED822R3wXf
         XFWn1ROiufYftevXq0Xn4DweB/UqkHwQvg9RWIRKwuH7r8DLrE2ovAvyePC5iK9gN+q6
         Dzxg==
X-Gm-Message-State: AB4q+uHmvk29h8Mu0Y9LD6kib6NY72M2gnkcg1NB2rQe6sCuUUtkA29w
	e05y27+FD/aaIvwDwL27MnGhE/qLcpzGaiK52QXHFmWqXyPsoNPI/vElRbTrB1hnrgM4HdVDR5p
	z+VTZ/fHUlw6HowXhgZCy51ptj4/LtQEykD1439mKBgUzRxuBQp70ZEU=
X-Gm-Gg: AZFdTZetHiX2uiz65ecCKOCrrkPyK3bz0+7uskLQGONWz/qniaGlQdDkvJYRGrIqI2r
	5Z582guzJ7U/Yk3IJHtCqvsH9+TxKVCduA7ZfNKqV7/fPgWcaPOHF9d945nw6HKsrUIzojnC4mI
	MsIyIaWKtEIs77IzK0w/rCxQbrVSF+taOLIIMhpeUadWcimaZT5V6bUY64j6RLkUGtBolrs9gDe
	WiSQbqVcVQbUiarQKtgezWUVv95JuK0eP/d6ftbPafCag33GXT4iGFsjCHPWnjF8HAPvpkjNwSp
	ZDqDu7Amu/NejmiZ8pdPk+l3FC34IHmyz8dpkeXVHY2T6AYzIq8zr7PPkW6tx7uLXRY2YU5PrKx
	KXLOtD4owxEfwL6cWagOibAJD3K7QQo1zIR7rY5cYR5dR2433KD259YjsYlZsbfMe6UywL1EHbe
	nR0oq+PfylnmKAvAZWkbk=
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410516637.3.1797644102861;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410479637.3.1797644102288;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:38 +0530
Subject: [PATCH v2 02/13] PCI: endpoint: Add MSI-X table auxiliary resource
 type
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
Message-Id: <20261219-nord_ep-v2-2-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5670;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=u+/qwCqVMhvMxqUq5lQZ+ZmqmEH64Gg58OD1VjhvR/M=;
 b=neBaQJXtas/bl4B1cJRz7fhT20LMf3ImVpXrkhWgUvu/NMALspchNNI71g9Rzgf3iM45ZMt5r
 e0qJuYWTgKCBZFeR3J1zZ36In5zfFdb5Eh5mwQtpIvtMC0g8sahOZP4
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25df47 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=HZ-n1za_h4iqRz3Hb-YA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: oDKnJiY7L1Wuv6O4oSuKIZwcY5AnW3oQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX3c8ZRdyrarKf
 HXAD0LWmPLN8eAlaB49Y5v2rUJQgDQCzwnOJh8ykHGT0QXkMQQUYN2sMYSaEzBdkz8D0BYfSrUX
 299zCUhKgPQlPDZ/vcA2KqCwjZCSAaPDHvrtjJ18ALdnXNknRZRJ++7lut+7uJ4jxdwCVXQz4jD
 ybDPUmYEo+gFkab00U8AMfaAmnccaFL4J2f/Ws6hSsacF2fasNF54fM0Mngf6+QlnlUMdlS0TDG
 gYAcBbGVgF7TUJlFLCY4paTGAW2qpwOwSbYomVdl/9dQtGUlsnDhsRBm2FGxWIQGuoA7p2w6Uc4
 hczrdPtaQHvPJdPANXtj0HD2u+scDKVxhdeD71oVnVYI1uiH86eSBn41qC+9wzE/PtY9yXA0JLx
 Lz05z+51ji/ZQJzqsHzTwj1xT+8r8/moptTa5Emvcwg1wMaZ0zVOlTRrUCYjqQ4V3n52V7T8NKA
 NXviMRlIla8BpjUr1Cg==
X-Proofpoint-ORIG-GUID: oDKnJiY7L1Wuv6O4oSuKIZwcY5AnW3oQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX0NRQvAbFun+L
 A7Bj06OesXpNPu8fv4jORo71nw9rX8cshxYS+fHA36NIbeefVzTyUWzHBby63/lo6V5akd5hLFB
 7Zyc1DQaJVyXftKsrZIyU+yM95eUobI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1011 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

Add a PCI_EPC_AUX_MSIX_TABLE auxiliary resource type so an endpoint
controller can expose the memory region backing the MSI-X table and PBA
and report it to function drivers through pci_epc_get_aux_resources().

The DesignWare endpoint core reports such a region when a glue driver
populates the new dw_pcie_ep::msix_{phys,size} fields, letting a function
driver obtain the region via the EPC auxiliary-resource API instead of
reaching into the controller's platform device.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 76 ++++++++++++++-----------
 drivers/pci/controller/dwc/pcie-designware.h    |  4 ++
 include/linux/pci-epc.h                         |  3 +
 3 files changed, 51 insertions(+), 32 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..cf7082b6a32e 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -864,14 +864,15 @@ dw_pcie_ep_get_aux_resources_count(struct pci_epc *epc, u8 func_no,
 	struct dw_pcie_ep *ep = epc_get_drvdata(epc);
 	struct dw_pcie *pci = to_dw_pcie_from_ep(ep);
 	struct dw_edma_chip *edma = &pci->edma;
+	int count = 0;
 
-	if (!pci->edma_reg_size)
-		return 0;
+	if (pci->edma_reg_size && edma->db_offset != ~0)
+		count++;
 
-	if (edma->db_offset == ~0)
-		return 0;
+	if (ep->msix_size)
+		count++;
 
-	return 1;
+	return count;
 }
 
 static int
@@ -887,7 +888,7 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	resource_size_t db_offset = edma->db_offset;
 	resource_size_t dma_ctrl_bar_offset = 0;
 	resource_size_t dma_reg_size;
-	int count;
+	int count, n = 0;
 
 	count = dw_pcie_ep_get_aux_resources_count(epc, func_no, vfunc_no);
 	if (count < 0)
@@ -899,35 +900,46 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	if (!count)
 		return 0;
 
-	dma_reg_size = pci->edma_reg_size;
+	if (pci->edma_reg_size && edma->db_offset != ~0) {
+		dma_reg_size = pci->edma_reg_size;
 
-	rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
-					       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
-					       &dma_ctrl_bar,
-					       &dma_ctrl_bar_offset);
-	if (rsvd && rsvd->size < dma_reg_size)
-		dma_reg_size = rsvd->size;
+		rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
+						       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
+						       &dma_ctrl_bar,
+						       &dma_ctrl_bar_offset);
+		if (rsvd && rsvd->size < dma_reg_size)
+			dma_reg_size = rsvd->size;
 
-	/*
-	 * For interrupt-emulation doorbells, report a standalone resource
-	 * instead of bundling it into the DMA controller MMIO resource.
-	 */
-	if (range_end_overflows_t(resource_size_t, db_offset,
-				  sizeof(u32), dma_reg_size))
-		return -EINVAL;
+		/*
+		 * For interrupt-emulation doorbells, report a standalone resource
+		 * instead of bundling it into the DMA controller MMIO resource.
+		 */
+		if (range_end_overflows_t(resource_size_t, db_offset,
+					  sizeof(u32), dma_reg_size))
+			return -EINVAL;
 
-	resources[0] = (struct pci_epc_aux_resource) {
-		.type = PCI_EPC_AUX_DOORBELL_MMIO,
-		.phys_addr = pci->edma_reg_phys + db_offset,
-		.size = sizeof(u32),
-		.bar = dma_ctrl_bar,
-		.bar_offset = dma_ctrl_bar != NO_BAR ?
-				dma_ctrl_bar_offset + db_offset : 0,
-		.u.db_mmio = {
-			.irq = edma->db_irq,
-			.data = 0, /* write 0 to assert */
-		},
-	};
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_DOORBELL_MMIO,
+			.phys_addr = pci->edma_reg_phys + db_offset,
+			.size = sizeof(u32),
+			.bar = dma_ctrl_bar,
+			.bar_offset = dma_ctrl_bar != NO_BAR ?
+					dma_ctrl_bar_offset + db_offset : 0,
+			.u.db_mmio = {
+				.irq = edma->db_irq,
+				.data = 0, /* write 0 to assert */
+			},
+		};
+	}
+
+	if (ep->msix_size) {
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_MSIX_TABLE,
+			.phys_addr = ep->msix_phys,
+			.size = ep->msix_size,
+			.bar = NO_BAR,
+		};
+	}
 
 	return 0;
 }
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 6d788aa00011..1d31e522f7d0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -518,6 +518,10 @@ struct dw_pcie_ep {
 	void __iomem		*msi_mem;
 	phys_addr_t		msi_mem_phys;
 
+	/* Optional MSI-X table region a glue driver wants exposed in a BAR */
+	phys_addr_t		msix_phys;
+	resource_size_t		msix_size;
+
 	/* MSI outbound iATU state */
 	bool			msi_iatu_mapped;
 	size_t			msi_iatu_mapped_offset;
diff --git a/include/linux/pci-epc.h b/include/linux/pci-epc.h
index f247cf9bcf1a..afe18d677a19 100644
--- a/include/linux/pci-epc.h
+++ b/include/linux/pci-epc.h
@@ -65,6 +65,8 @@ struct pci_epc_map {
  * enum pci_epc_aux_resource_type - auxiliary resource type identifiers
  * @PCI_EPC_AUX_DOORBELL_MMIO: Doorbell MMIO, that might be outside the DMA
  *                             controller register window
+ * @PCI_EPC_AUX_MSIX_TABLE: Memory region backing the MSI-X table and PBA,
+ *                          which a function driver can expose in a BAR
  *
  * EPC backends may expose auxiliary blocks (e.g. DMA engines) by mapping their
  * register windows and descriptor memories into BAR space. This enum
@@ -72,6 +74,7 @@ struct pci_epc_map {
  */
 enum pci_epc_aux_resource_type {
 	PCI_EPC_AUX_DOORBELL_MMIO,
+	PCI_EPC_AUX_MSIX_TABLE,
 };
 
 /**

-- 
2.34.1

