Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644172;
	b=Oaf8HblPrNQTBagYPtslHa1TYswGfAJzs5G9d02G9k7/U5mZkvHqup36Y4XlhxNBBKnM
	 xCSQUvhPH9AFR2aeN6EYY9sr27jK6JFPGZ7erKbJKkogcKZqUEWemioAxYEJof09R2d7b
	 WDIGPcjHglPz8gFv9kECsGWKQwWOuub/Tqiq9yBq03CfwYyt/sI5QpO86NHXRz4TuytDF
	 X5Doz29MYaiatGk7Y3jn7ZOUrl6okDO04dZ6T8jVIRuTZnPbJ37J8jtEyftTPhmlpBNlp
	 GD7YYUkWv3vXMJklSegIhbjd267ey8uckx4TFQsfVscMILtq0aV8++9AnzxImdsCVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
	b=r3ewnwRdPUv4waeXu+4buxz2WnoWb+GDKobJsyyKeo3ohSpDfNkdbzQHs59/fL46IJ78
	 aK6Sl2lBpyjoTvNI2LzTOQ5cte8t5ffUAefEFN9b1VsUjxmghZuxsT+78u1daqzLaKOdm
	 sP3unkXq0TiKDr7IoS8GVGiohNsyCWrzj3/2wLs1ogVwcFb8ITVUVUx3+xlv7Cky2xrVu
	 tRXPEf20LP+zyi/A+wh0iycFvKZ4mMPhaE/DGzm+mYeDYhMphE74SyJ/2GXJupJv3/VIF
	 4dLU6e77TgejRTCkncmPTw1VH4Egk9ikxL9xBT8gdyJIAaI0PnUtNO3kTiTNOyFtARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZymaHX4B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E2E606A32F
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZymaHX4B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQmMc862788
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=; b=gwSK+GfeW1JGU82I
	tYYZZd9fuSFMJkI3jMaFq0Y0i08Cu4Iuk1VKRC2wqj77noB7DufTkDZtr43iOLPD
	LnjHFns6TAf5F1hCJYxfvHNUpBi274YbyWqgKNh98qfuPs3M37qPvKnwNnmNU0NX
	26jn0YmoeDomHPz4658wyC5jOxDdOWqAqwRfQJBo8a6s0vPPfHi9zjgwZhoGYXwu
	qxxpd5R3uhk6zto0pmtx46759p4GXLAZa5Z6pHkaP/PVduuXPYGQJlKOiVMEK+E0
	Qa3SgTwd6yIb7HdG9CWHCqFFCvm2QvTAR+dosRUhsGLa64KJ/Y6T1Y+PvExrTy3E
	MhzkDA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc48g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:36:11 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1897057a12.3
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644170; x=1798248970; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=ZymaHX4BCIehB4p/0O4N1ZGMeyVkesCOK55TDH2FOVI4rm1QO0i8+13tBTcpM+00ro
         /LpvoEV1eqdzyi8sUK4gp1ysVzyoJatx9/hAzBq+dYl+pJn3sZh9bvbrVsU+OdxdTo8P
         FnBcWvO/DPhnGXUtUTpgVOyRGGHxWemLlB1IxMF/8+vUL858JSCcZI9A2IxQkIG5a7fx
         EMShO+ELh8B9zOYrjAFTK7TkbONqF2RTdIRR4v6nBlrCCOroqeWPUj2hhdq0xGDNaTPL
         NwDaHPP3GXdHp7j8NOOZKXVvSfO1VLVxnUw1rnbPOMNxn6IhtrVYsm8mdDIY1FBCX+9i
         QN3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644170; x=1798248970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=PEGKOacEZq9dsLO9qs9rHQyKYV9Tg7ZwprKkSyw57MSyvtm+2meIoewj7W8kDrk/iV
         C1jZW3jGIkgLlHrxbKy/yjy/RQMg5X+Ks41S/dVuaXJACGGVVhAyXm5u5H5oSrx6eSiq
         ZXJiDPBVaHttUSaBrnVrqGhUzcf6kv9JhBg6iQtqVjUYRT0v7dDFCkMP7ApxyFSa/9s8
         mIlLFkm9LmyrJxBGv9WRR6o+iD2fsp6N5nqb//EnPUAabrQOHoqAhS9LavcSTe1nSFmf
         myjd17UErCTLxmnl+KBsRtn99/d83NmfAzns0r4h87zvAk+AGrLPYNjAq3edw7eOh2dd
         SShA==
X-Gm-Message-State: AB4q+uFCZQS5F1J4bHyBLc7W362HMMQrR732Ck47bBjSMHFFId8+YiMv
	0fFmZs7epuaVT5VXWI2RrX+0vSO6SX0Mf4xiVMF/ApCJGj32y8UvmqH35L72M56qUA2v0v+iim0
	VVU7O1PETZ4Irwl2KkfLi6A9s96UpZpj1KLfJlyVhIOEgh2Q9vLXE2lU=
X-Gm-Gg: AZFdTZfrMM0VOn+zJjA5yaOhphNf0OtDJt1+m5kjBSX5key1qXg1DwiHtANrrw6+ljH
	f4USfwsIEe6lhjgP+5aH49YNeu1dA7um1FrcQywNVtD+059Tg+yppv3QHQju6FAnOL2gmg6M6hi
	DwikGe5y++lyJPbUaLC7lc/3iiiHOE6gDWSLBNpFBpYfYUM6ZMZaha9JBuSaMwHB9zTwxyweNo3
	GYh0e+i8TI9tblFXb/3vlrHgg+BIRKSgrPkLDeLousq3eN8/PiDaCMKnn9x93Rq98xt3mEFIjO5
	G827Xbe5jgLWfvAOXBWMpwofe3huf08fr7sfn0ytHXJgJ8BBY2WbZkYJ/35TxhfxepD7AnIeecQ
	HTN3cfFfW4R5cRTzCa7WFYvN79Dmiigid0f2yE/ypGmd+RSmXL97sNf+ayB94cZ1GHwJEywbb8o
	/CLZnB+HnCKLciPnW7law=
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395149637.63.1797644170485;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395119637.63.1797644170006;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:48 +0530
Subject: [PATCH v2 12/13] bus: mhi: host: pci_generic: Add support for
 Qualcomm Nord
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
Message-Id: <20261219-nord_ep-v2-12-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1763;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=eC9/2oEBPtJ9EcM9vEQlFBFtczSle3VZsxtEMKxaKz0=;
 b=8n2KBVtsSMV9oYdzuQc9Aa2RdSlGC+eDV0vBUsTC9NGeebmvb+Ga5yTDeiE5HS0tD6oA2xHs4
 d17dbJyo8emCQBWDJVqxmRdQNpgGIsDhULBDTQZxATDEMxfS/laEqbI
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: MAJdvxKYr1eEtMQWjkkjzDxKznihmmpF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX22QjyUNPH/eg
 stiEkyUKDHq9NRosuvALZ73ueh1Kz8NW4/4kaqpL6WRW2Kx3kauCPL0OHYMkWvPQfWgtlg7C4q2
 dGzpxWsmedxWlczA3oy2C4UkFtlM4aE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX2SJbRl2Mxgbc
 yoA6gdtT2ahi+4DbDPjxdebPN3uEawCyuEY2IJlyd10FN5dj6nQ/2wtNWcQ6weCWdXqjWC/qSb4
 xHe5aSXnfeFAW+gsLXoMufoW3WsCvELZcSZBb4so99iK4QbDYFdK35b1Y7/deeRx+QqdJWNj1Wl
 6slX90TTkksFMbmGCST68pyIckDP9qFAXIfy+o1ICqFVlfPmL1Ch3Osdnn3KNXUf+6R4ieMDHMU
 ka7zKIF2ve3+pHwe5yglhGP3Oa8FEBjlx2kfXuuJcbJtTmnAeCmATZMduVcB8migEzSbn8dRZxq
 Izs9HW6LOiJC4d9QaaTF55Yd5ajNfvxxipQvILabyjgPJ3kbxWikMQF/7eXEty3WhgzWMoejgq2
 o11lTm1/Fz05Cwvoc5Q/qZodWl/g96p8L+nBQxlcHlFYO/0wN3gOz5bD2/yZ6TZfAfbiXFYOVnp
 dWTgy28/DeBdDBhc1Tg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df8b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: MAJdvxKYr1eEtMQWjkkjzDxKznihmmpF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190006

Add an MHI PCI device entry for the Qualcomm Nord endpoint (device ID
0x0142), so a Linux host can enumerate and drive it over MHI. Nord
exposes the same software IP channel configuration as sa8775p, so reuse
its controller config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..e911f4b5a98e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -383,6 +383,17 @@ static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.sideband_wake = false,
 };
 
+static const struct mhi_pci_dev_info mhi_qcom_nord_info = {
+	.name = "qcom-nord",
+	.edl_trigger = false,
+	.config = &mhi_qcom_sa8775p_config,
+	/* The endpoint places the MHI registers in BAR 1 */
+	.bar_num = 1,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx75_info = {
 	.name = "qcom-sdx75m",
 	.fw = "qcom/sdx75m/xbl.elf",
@@ -977,6 +988,8 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0142),
+		.driver_data = (kernel_ulong_t) &mhi_qcom_nord_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx24_info },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c),

-- 
2.34.1

