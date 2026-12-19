Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644166;
	b=tbM7Ld5snquIcNHPPvODBUdwourlSjAgdDsSfm+BlSj5r5XRWniuIZE7r3PtuwXnDcht
	 gJfTh2QEYumCmVx3fF6j0xILOI75qdoO0YRvD+q8OEz9OtEzV7Fp/HkBfyH2bE1yNQUrB
	 WFfAx0KnvgO8dr1LiwN7UgaeiJ5zPYw1llbODM91Js7AyymD+HBLBmMxQ080IPmPrRwOi
	 a5eWGKDFzDsV09XA6U73eQeZvLr9plj+bIU/FnxKbJXwNe2sUpfN9nGo0PYw3fD6yU2Z7
	 fjXekdeZzdfCw9Zs3hYOmJzIvb4+CWh3nP4AzTq440R5YjiRXXJgvcC9idax9biqOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
	b=q1eYTwC0iJ4xeIE7//cqROWitSrAkqpmCXPMq6aHamVeFePZtcfsUJsKVV1+BDGG1nsx
	 Zq/PaAUou2lewhXEJjnYcMoGSMoFuxDsZl80HtK3y5H87U8Y2VzPYbHBtZ3290sCSrhJt
	 Cpp5zqMh6+nVe979bnPD2UpKCoJk3zI4myNHMZBc9UMjOY0CbfDABUx1bdV10BwepfVsK
	 bTThVw3NzfxXsr+K4OsWUbznBUoOtXETxZu/gnjOu5WusgYSr3qaGXMY4faeJlPuPu6nb
	 L9HFh4FyBsTwXbeu6nPAg+rgk3ckuD2K219bk3hngNCWT8XsZXB1JAv2w/WS+LABnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="faaK/l8O";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E4A606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E4A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faaK/l8O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JcQ91308978
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=; b=LEZQGBvfhYnvWder
	sjFcZm1Jtrz3bXMog9mJgY6FXi8xHQfIzb/XXy72RpGjzRK+AcdPO9VpvwxChis9
	eh3OZzLNU0N8REoS0riyhffvvuuiHQLvjzXY0e1Ixr/D1CsTAi5XcTI8CGapPmrJ
	dNL2hVpQgxP7t6UPpFR7NPoEif4TOYHPNhta7DqX2ee0fU9TSZXIxuFtirdsW9vP
	jSHwhDEiuJ2pqUCg5lJTMyCwU6IC+74pXx+iIxT+rjPR43dEpZKPbOO40LmsnfU4
	0Y3S1Lnq6SM3eylZ4DH9FzM6PVxqqvihf2nYTF1fhL7gB3qwUwRPXHifnKtT5XLC
	3p/6nw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr5bn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso921891a12.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644164; x=1798248964; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=faaK/l8OSrdfS6dBdF9fbluWLcx3txbGcRRbOoGHsLB4d7AxZvEYpPc9Th7xm/2JPW
         UIxUiHeHQVWC0MuzgScjjUSmx87TXUauD9HD4o4O/TDd1IbUA/aYcY2w9RStW8zH2uzx
         ssPYJ26a7NR6mmojKQThYnanC9zQojRmIclwwBkgJCcjumhrJ1QcOAVTJSsSGHwwIJfr
         43B9mRGQ3XriqFaD/yZVp1/V7QP0quBPvdKazW27RnSIWe+VdoCJOyMXy4x3d4uTY3oG
         z6aPBIYz1oemiVUixMyP6QhTRSZ4guQbLe1bJko9z85qNv+FIzZ3igUfnWAWvpgUm6oO
         sRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644164; x=1798248964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=gJymq1subDKloTWqxGiv3VAcr5U5w4mA9Z4BUtI5HDb/A8ZEk7x0nyMedHN7qxzBd1
         2wvi27Jg0G+cSc+ZhEtkwZZoXnTiZ3zOif+Bi9b1cDkguo9RBPRvdMpYcZpXItCq77tb
         qPWTLuVhJzjEv5mT1f5Tn5fwIsRQcGBNkN9zqhU+/QSq7TvK8wiUwLiysP3pvwHzZp9P
         o5DELL8Ap4pqwjJl5fSBUsANUzVyokQJ0N6wgtaIioi1ONtKfjzt5uOht3hNsgHVRBnD
         Qr1cBoPYLdygmWNfe/xNkTyuV/Fy8axlcANgow1H9/rHDwxti5RXyffNcS+rl9IC7Wv8
         LWbQ==
X-Gm-Message-State: AB4q+uGvgqrmt+svEkFMj2n0+Ht3dS2Bvoljba1Z26ToSmzePujU2noJ
	OF/Ks9vbrTNbMQVOZU4cSIqL/I3S9XiWXIT5ybI7ZfOhKyxTXeAWosGk2zRWW6jGtLq7a7yePra
	yuiBds3nzO/5BZaCtd8DUzE40LQrpckhrng37bD2tuliJSBu1ILYQqIM=
X-Gm-Gg: AZFdTZcc88vdf63PqUAISCdJUeyid6UbQR76rH0nf06aeKxnJJXoqEtxC0ml6tJpnr0
	AaimhcZpIXis5iZ1KrvPOtSFEe+aZLZqP10OJHmFw1nMmyEXSZ4Ty0ISiglEJqsE7KlDibQq8XM
	2LnQWeJ1pKgyaOseK9sShRyBhba+5DI3ltZOhwHuw6lwAzK5oKEDwDj2mp5n4j+e/EzinXecjSY
	M9AQU5Ki+y2fRcMyks91yMTReoSLG4TqLmj/9+HHEH6Wei0fPyHExBrxaqIH/dLWmXT4KLTOD00
	uarQbinzKBScCuvgOak+d2ckLvC77dVH0vjPTcYhVUR0FGj8WZrx4sO/KCA/1ASn0shBp1Q0lPe
	vt/E5d2FRa8amZCaTSI0ne5xNO+2Jkq57GM2jAgrKdHYbKnqmZLX0VWUhp2WjMZCrk2bn4nXe0t
	fpfD1WGiHbEB2v+IRVwGI=
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355553637.0.1797644163571;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355540637.0.1797644163079;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:47 +0530
Subject: [PATCH v2 11/13] PCI: epf-mhi: Add Nord endpoint support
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
Message-Id: <20261219-nord_ep-v2-11-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Ci7R0f2QMi+3pLashsiEDyLrGds6Vsiq95aYnTndp2A=;
 b=WvmWyFSdADCWQP+A5C0NT1MYOa2s1BKHkO1lhxjZymTYcl2gwlDhv4rjsSQHvDsrfmSys9uwH
 W3MDkqd1QSlDaqaglHMh5o40g+r9z7b0QWYF+KJfxqneeIplBuA44Ur
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df84 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: Fo0O3UiwksUyj5vekgkd48Rx_1qn8yPF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXzJ9Dms5Hh7jB
 RPnGGkEi/5ZGrCCLYDHLJisEWKms4LHDCBuWTkrbQDt/F+oQhdaXB7KNB5infzSpI7IpGinJoXk
 XP+XrbxMT/tvSivzEBDmNlW1aPw8birJaU8JR7FUZz5dVwiS9uYSF/dOkUD/CIrbXV+WDFF+T8N
 Uhr7bvqLfH1lUvdgdlY5b7kwZCuYGYZdwq8ARopNHTQGI3Ib9Z2gqj/H1Zq4JIEzDcd2otKKMzg
 i9R6NrQUBYT8SdmrYTqcmX/bieH7I76t+fxUziuFo+PKhsqHN/McuqpXvyaawliNReHfQtKHLxV
 aAFxOxbIUjImxRHMQm7p4LGzd4yrNmgUWt2qb/u2JL9bLspg/DUTHwsPwBWsiueL6XVD/Il0ZQL
 YyDRX5uIRkkHs0kzzQOPd211qHWuF6lM+P0G2bDcAaPMsmBStxDIhphyn0BuF/odi+cseJQDOwa
 oKOvlvtgn4Eo4I/FE3g==
X-Proofpoint-ORIG-GUID: Fo0O3UiwksUyj5vekgkd48Rx_1qn8yPF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX4XLdzD1K3cDC
 TX7aYhSaPGPzY5NlPd+8o84sC23DpwXUDzBaZl3qN3gtrzEtpO11YUit6tsPqQj9LtVyQcLhuUv
 Bm5qgTUlhNmGG7wfV8dryRncNzTgkAA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the pci_epf_mhi_nord endpoint function info for the Nord platform. It
uses the v1 MHI config with the MHI MMIO on BAR_1 and the MSI-X table on
BAR_0, 32 MSI vectors, eDMA, and a Qualcomm vendor/device ID.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 351b7b5315fe..e8491ddf3823 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -141,6 +141,24 @@ static const struct pci_epf_mhi_ep_info sa8775p_info = {
 	.flags = MHI_EPF_USE_DMA,
 };
 
+static struct pci_epf_header nord_header = {
+	.vendorid = PCI_VENDOR_ID_QCOM,
+	.deviceid = 0x0142,
+	.baseclass_code = PCI_CLASS_OTHERS,
+	.interrupt_pin = PCI_INTERRUPT_INTA,
+};
+
+static const struct pci_epf_mhi_ep_info nord_info = {
+	.config = &mhi_v1_config,
+	.epf_header = &nord_header,
+	.bar_num = BAR_1,
+	.msix_bar = BAR_0,
+	.epf_flags = PCI_BASE_ADDRESS_MEM_TYPE_32,
+	.msi_count = 32,
+	.mru = 0x8000,
+	.flags = MHI_EPF_USE_DMA,
+};
+
 struct pci_epf_mhi {
 	const struct pci_epc_features *epc_features;
 	const struct pci_epf_mhi_ep_info *info;
@@ -1009,6 +1027,7 @@ static int pci_epf_mhi_probe(struct pci_epf *epf,
 }
 
 static const struct pci_epf_device_id pci_epf_mhi_ids[] = {
+	{ .name = "pci_epf_mhi_nord", .driver_data = (kernel_ulong_t)&nord_info },
 	{ .name = "pci_epf_mhi_sa8775p", .driver_data = (kernel_ulong_t)&sa8775p_info },
 	{ .name = "pci_epf_mhi_sdx55", .driver_data = (kernel_ulong_t)&sdx55_info },
 	{ .name = "pci_epf_mhi_sm8450", .driver_data = (kernel_ulong_t)&sm8450_info },

-- 
2.34.1

