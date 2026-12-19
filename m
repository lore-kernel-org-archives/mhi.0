Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644145;
	b=Ka4halTzXu3jx9QzxBTaV6fehzHSLnhZnq06J7tmw0/74smJnTuP44mFjU26AmUzoeC3
	 UlOZPcAyvbWKJjQ68d2h+yhpylENptdAhG0wUOppUFT9Q05PoUaqkRCrHyfQSiOziwNpC
	 vR4SWwJk1e9g698hsb1J/KWsJ7NQOq4OANPViUGtdZRGdUV+RsxQ1/VfDhPHiXw006gfa
	 gp5jRIyNyZ3m0v9Xhh/usNGDqtI5a/DO/2qV7o2Wd5+M+OgQ2H5RFKeaPrHW9I/Dg+ycM
	 kWz7nnEFs4Xt9GX0ECr3hzWidT0SyZz9xyGj7WQ1b40ilCAmQYoUva163vd+UkxA8Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MMEaN6JFQBNyV0wAFzVuN6b42vvxeE1l3jdO+ojZBoU=;
	b=KE91gUJRI26bvI/f4a3YYNzh1cFq0RgukkpN71NBfkFpwriQx0IhaMBgv7gLIdxgaeM7
	 LmMaXke55rpHtBaZQq+PTAGhgtxDsIn0ErsYU7QvkceAVPXu7Z3eUPiTqm+PNMPYw33Pd
	 cDmuxv0RAqNsIwAnv3qkXZy1coBKDpsIE4PIH5qT0NGCfu37vUsW0CvjKVgIvyrtSmUNu
	 pyXVWtUud/3DDfXsK7QCmwLfbZp1YDjiuIN4DPMquoWm09CYYK1bFAY5HozZFts3NypCZ
	 Y0MFsVCxQQZOPfGL78BnMKrf0qW+UsYKEnxHMvwoyTOqIoxXir3H1UMPkq7xixI5NWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k993j6OR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwyGR3bH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A75606A32E
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A75606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k993j6OR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CwyGR3bH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtFS3118738
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MMEaN6JFQBNyV0wAFzVuN6b42vvxeE1l3jdO+ojZBoU=; b=k993j6ORMAUfdIHh
	B3P9nrVYnTOblEouzDKPBZSvMU6bueSUfuxp/VVcqsLt8pTjp1q2wCJO+vtZ5keD
	2OKHEa0rlYxYUtTyrlNCFS+jTSxdskXZ9DRg2Q6FdO7ie/LUMaDclq7IV7Sv/jI9
	mCRjbzU3ogOzReEh/89VWQEzM9nzXxEXImtHGsuv9LI+92u4WzmZfhpTy4au/d9Q
	o16+HYd/q7lbvNukgOAZk8VgYBL5iaPoy/qz7MI+6zYFKxbnlMPhzsfcB2pUQQTH
	kVrRWMGRtx6r+pxsqU3d/hkaoESHmqI38JS5FcAhxGLQfJesBnnQkyLrWBTdAtDd
	y3dDaQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmkc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:44 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd66551e02cso3349831a12.2
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644143; x=1798248943; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMEaN6JFQBNyV0wAFzVuN6b42vvxeE1l3jdO+ojZBoU=;
        b=CwyGR3bHqaNU2OPC5QagYakGSX27mW8alaOAfy9fiV2INMMhMqOJ4g2U79fFYNPB1y
         0k9iKHoDvjYTjwbpy4mpDqk+r1+UDif4G3FsQU2nGXxDWylORU+TFlfBODIguaVrY76W
         HX+gU6b5oK5i5x4eDBg0iLAaD26viwmd1S+UsuNf4zwHBt7JDID0ozhsXwFVEGab1w9n
         iJeW4t6Pho0NVZPyGjgKQATCTQikVpS21MEVGUvcnqqL7I4S3MhSYbu/g9olHiKabX7g
         SU91tl8V0cxNwwt1gKrnC727Ra/gzPYoDLigJ1ar1ggD5PholSlXI81OfsR8ew3Jo7Xz
         /rhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644143; x=1798248943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MMEaN6JFQBNyV0wAFzVuN6b42vvxeE1l3jdO+ojZBoU=;
        b=Aup5mFRNaDeRJQ80GPgiHPaQYPTp+twrBCk4GUMSaujXkfP6EX66Q/huww69WT2aOL
         qsCxNwFeuyjVkpD5Z5NOVYN6rfDauMTEJzX2KPtPHf4CGgYiY4GQKGR39Ms0zT5trkMn
         RxMRolb6xkZpoOiMza8df4Cj2BapEq+Hj5NELoS52V13P9xkFGj0klU1BC2W4uNunxhE
         3CnuSu16GoRT2uCxp5cPlG65Hyi5QK8Y56EZA26s465LLW6PbfpNrY/4vA3OaeHQjRF0
         fHeTIV1P+riW7W6pm41W/kxIsA3QMB54a+j/Azt1Fgg7mBZGKDZMjXzYWUAaMdLShpbA
         NwDg==
X-Gm-Message-State: AB4q+uFeJ1knT78aBkL0OO1MahAyKCWcbpVE5rHio7/KlL0XrN09Wulx
	dxR2tdQuKeu2d/srFbFYgwsf/N0VlRob5rGXa31Jd8PBuAe61B+/EkPSIu7FirN4fWU/V3QtDNf
	al5Bmba65AJBI2YoZVbqbVOdxr74oOfJvoN3d/T2t3WZK0O11YbE9rgo=
X-Gm-Gg: AZFdTZcymPQUl7pTZiMY/jS0xQqXVzNlh1BrNdRalVLmhJntHnJT6g51etKSq3PNOVq
	XyIpbQgd2XWNeh8tL0wMofWI385IpyWRf/viheUE6oZeIYLMEdr9gy3ipUBdS18UCLC8oHRE8p7
	crYjn67PMB5EtDQN2akkaT3XEqvorQ7ba5BQ8eeH+o9HZnJPtrp2dorF51X+Y2q3k3qiQ9ssQUv
	MsxCYLZvq8ox4SH3stJxO8jV7+qmsdpwphDJhHTx6MT8d+O+g7JA9Q8iLjFPFiiQOAgLpLqPcZb
	U1Xkyd4VGAKzqBnd48eENsnnjeoAN6ItS9wk58r5rk0WXohjulB4K+mUo0Mlg2nV5OUGU32wcpH
	d7CYwJ2At1PeDE8RiktrPMCqqtvn2/AyUpWXyrIc4+Nmm7X3YPqanbmAMsuvnEwJMHalj7h8L1u
	SCfTaQZga1lZoikzGZmRA=
X-Received: by 2002:a05:6a20:10f5:b0:424:4926:a14b with SMTP id adf61e73a8af0-42ccd5de420mr225756637.1.1797644143311;
        Fri, 18 Dec 2026 17:35:43 -0800 (PST)
X-Received: by 2002:a05:6a20:10f5:b0:424:4926:a14b with SMTP id adf61e73a8af0-42ccd5de420mr225719637.1.1797644142782;
        Fri, 18 Dec 2026 17:35:42 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:42 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:44 +0530
Subject: [PATCH v2 08/13] phy: qcom: qmp-pcie: Add Nord endpoint mode init
 sequences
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
Message-Id: <20261219-nord_ep-v2-8-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=9945;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=2HP3sm7QHLT7qaj0CJcIf3PPCOzpzRUSmNXI6eafK44=;
 b=RPs4pPlkcQcpKWPd/mzZIoHcmcyi+SWrs6wDb0RoEV47LzOo9fLLW/MSkAx8Jjb1BDpoWBZnX
 aln6q30yMn6AO9Up21+N1UZbmmx11r73XyNMidTkVthh2MSox9mMrGi
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: gacl5-hGU4YwSACluctcYoLoJqVr887h
X-Proofpoint-GUID: gacl5-hGU4YwSACluctcYoLoJqVr887h
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df70 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=M0-FShWpiT1w59nLMbgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX4GSwVB9CZXQ7
 1rzoWTj60aOdlxPgCXFUY25dyk9dOE4R0NoCzQVd6eUUqdrcquo0AmKfFLupg57rhnVVCmqqzrb
 llFQ5n3DWKMe2a3U5KyIO7qAB9hMiyrol/xkAwsnGjU8mtn9BujDeW2H7J7wKmGMZW1oQQuSeOL
 KcnEek/qdRve2ZPpVKASJHcRC6vtO0e9lr4H9WPjMr4yDv96pLC5xU9Pc/0h8L041QFgg2d2l9i
 1W2Bbk1LaV6Hp8+daE02WDtjKTUlSy7Vf65VZiYLcQn5kgrO4aoWOZotDX0ggs/3HSsGQx54WHu
 KoTUkPhKWW65rPBEC9SYCKVm9G8Pli/MnVstHlJMjaleJQTnJkLQ61ZfETTXMNIExR01WhSLqKl
 94/YYxZ141kjrU/qFbMskwI9xETLsp3JaFqDJoNc9ORZs7gqH+bukqchuS+5A4EtwI9uG+pcDdk
 xdLlNMExWsgruYTOZkQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0v5v+3FsG/Bo
 +p21OwHz/0Kt8uzmLCqlpWRKsRH2Z724h6I2y5ki0PPw/Dq9+U45VGfpSnBVYnjV5Ux++z/jEac
 Pmvp3Fa3kejwrZHZMdi+vhQFdgc0Xx0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Provide the endpoint-mode PLL, TXRXZ and PCS init table deltas for the
Nord Gen5x16 PCIe multi-PHY and wire them up as tbls_ep so they are
applied on top of the shared root-complex tables when the controller is
operated in endpoint mode.

Add the QSERDES v6_40 COM register offsets (INTEGLOOP_GAIN0/1 for all
three modes and CLK_FWD_CONFIG_2) used by these sequences.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c  | 97 ++++++++++++++++++++++
 .../qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h |  7 ++
 2 files changed, 104 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index 72a4f1e5f10e..27608ff640e9 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -653,6 +653,102 @@ static const struct qmp_phy_cfg_tbls nord_qmp_pcie_tbls = {
 	.port_split_post_cfg_num	= ARRAY_SIZE(nord_qmp_pcie_port_split_post_cfg_tbl),
 };
 
+static const struct qmp_phy_init_tbl nord_qmp_pcie_pll_ep_tbl[] = {
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_CLK_FWD_CONFIG_2, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE2, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE2, 0x0d),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_CCTRL_MODE2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP1_MODE2, 0xff),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP2_MODE2, 0x09),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_DEC_START_MODE2, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE2, 0xfb),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE2, 0x03),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE1_MODE2, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE2_MODE2, 0x17),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE1, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE1, 0x0d),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_CCTRL_MODE1, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP1_MODE1, 0xff),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP2_MODE1, 0x04),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_DEC_START_MODE1, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE1, 0xfb),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE1, 0x03),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE1_MODE1, 0xc4),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE2_MODE1, 0x0b),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE0, 0x28),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE0, 0x0d),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_CCTRL_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP1_MODE0, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_LOCK_CMP2_MODE0, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_DEC_START_MODE0, 0x19),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE0, 0xfb),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE0, 0x03),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE1_MODE0, 0xab),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_BG_TIMER, 0x06),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_SYS_CLK_CTRL, 0x07),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PLL_IVCO, 0x0f),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_SYSCLK_EN_SEL, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_PSM_CAL_EN, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_COM_CMN_IETRIM, 0x1b),
+};
+
+static const struct qmp_phy_init_tbl nord_qmp_pcie_txrxz_ep_tbl[] = {
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE2_B1, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE2_B3, 0x60),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE2_B4, 0x2c),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE2_B7, 0x1d),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B0, 0xde),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B1, 0x35),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B2, 0x38),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B4, 0x2c),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B5, 0xdd),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE3_B7, 0x23),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B0, 0xed),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B1, 0x68),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B2, 0x6d),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B3, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B4, 0x8c),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE4_B7, 0x06),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE_0_1_B1, 0x42),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_MODE_RATE_0_1_B4, 0x1a),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_LANE_MODE_4, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_TOP_LDO_CODE_CTRL3, 0x83),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_CP_CUR_PLL_RATE3, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_CP_CUR_PLL_RATE4, 0x02),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_IQTUNE_CTRL, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_KP_CAL_LOWER_FREQ_DIFF_BND_RATE3, 0x15),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_KP_CAL_LOWER_FREQ_DIFF_BND_RATE4, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RX_IVCM_CAL_CTRL4, 0x03),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_LOOP_RCODE_FAST_RATE_0_1, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_LOOP_RCODE_FAST_RATE4, 0x02),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_VCO_CTUNE_MEAS_CNT1_RATE2, 0x09),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_CDR_VCO_CTUNE_MEAS_CNT1_RATE3, 0x09),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_VGA_CAL_MAN_VAL_RATE4, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_KVCO_IDEAL_FREQ_DIFF1_RATE3, 0x2f),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_KVCO_INIT_RATE_2_3, 0x11),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_KVCO_INIT_RATE_4, 0x03),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_RESTRIM_VREF_SEL, 0x12),
+	QMP_PHY_INIT_CFG(QSERDES_PCIE_V6_40_TXRXZ_VTHRESH_CAL_MAN_VAL_RATE4, 0x45),
+};
+
+static const struct qmp_phy_init_tbl nord_qmp_pcie_pcs_ep_tbl[] = {
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_POWER_STATE_CONFIG2, 0x34),
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_PCS_TX_RX_CONFIG5, 0x01),
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_PCS_TX_RX_CONFIG10, 0x00),
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_ALIGN_DETECT_CONFIG7, 0x30),
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_EQ_CONFIG2, 0xdc),
+	QMP_PHY_INIT_CFG(QPHY_PCIE_V6_40_PCS_COM_G345_EQ_CONFIG1, 0x07),
+};
+
+static const struct qmp_phy_cfg_tbls nord_qmp_pcie_ep_tbls = {
+	.pll_common	= nord_qmp_pcie_pll_ep_tbl,
+	.pll_common_num	= ARRAY_SIZE(nord_qmp_pcie_pll_ep_tbl),
+	.txrxz		= nord_qmp_pcie_txrxz_ep_tbl,
+	.txrxz_num	= ARRAY_SIZE(nord_qmp_pcie_txrxz_ep_tbl),
+	.pcs		= nord_qmp_pcie_pcs_ep_tbl,
+	.pcs_num	= ARRAY_SIZE(nord_qmp_pcie_pcs_ep_tbl),
+};
+
 static const struct qmp_phy_init_tbl * const nord_qmp_pcie_pll_a[] = {
 	nord_qmp_pcie_pll_a_ovl_tbl,
 };
@@ -839,6 +935,7 @@ static const char * const nord_pciephy_port_d_pipeclk_l[] = { "pipe_d" };
 static const struct qmp_phy_cfg nord_qmp_pcie_port_##_port##_cfg = {		\
 	.offsets		= &nord_pcie_offsets_v6_40,			\
 	.tbls			= nord_qmp_pcie_tbls,				\
+	.tbls_ep		= &nord_qmp_pcie_ep_tbls,			\
 	.pll_tbls		= nord_qmp_pcie_pll_##_port,			\
 	.pll_nums		= nord_qmp_pcie_pll_##_port##_nums,		\
 	.port_split		= _port_split,					\
diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h b/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h
index 0eeab0693e9b..3cc030625f25 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h
@@ -8,6 +8,8 @@
 
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE1_MODE1		0x000
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE2_MODE1		0x004
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE1		0x040
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE1		0x044
 #define QSERDES_PCIE_V6_40_COM_CLK_EP_DIV_MODE1			0x00c
 #define QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE1			0x010
 #define QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE1			0x014
@@ -26,6 +28,8 @@
 #define QSERDES_PCIE_V6_40_COM_BIN_VCOCAL_CMP_CODE2_MODE0	0x05c
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE1_MODE0		0x060
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE2_MODE0		0x064
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE0		0x0a0
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE0		0x0a4
 #define QSERDES_PCIE_V6_40_COM_CLK_EP_DIV_MODE0			0x06c
 #define QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE0			0x070
 #define QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE0			0x074
@@ -68,6 +72,8 @@
 #define QSERDES_PCIE_V6_40_COM_CMN_CONFIG_2			0x22c
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE1_MODE2		0x1cc
 #define QSERDES_PCIE_V6_40_COM_SSC_STEP_SIZE2_MODE2		0x1d0
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN0_MODE2		0x208
+#define QSERDES_PCIE_V6_40_COM_INTEGLOOP_GAIN1_MODE2		0x20c
 #define QSERDES_PCIE_V6_40_COM_CP_CTRL_MODE2			0x1dc
 #define QSERDES_PCIE_V6_40_COM_PLL_RCTRL_MODE2			0x1e0
 #define QSERDES_PCIE_V6_40_COM_PLL_CCTRL_MODE2			0x1e4
@@ -83,6 +89,7 @@
 #define QSERDES_PCIE_V6_40_COM_DCC_CAL_3			0x2e0
 #define QSERDES_PCIE_V6_40_COM_PSM_CAL_EN			0x2f0
 #define QSERDES_PCIE_V6_40_COM_CLK_FWD_CONFIG_1			0x2f4
+#define QSERDES_PCIE_V6_40_COM_CLK_FWD_CONFIG_2			0x2f8
 #define QSERDES_PCIE_V6_40_COM_IP_CTRL_AND_DP_SEL		0x2fc
 #define QSERDES_PCIE_V6_40_COM_PLL_SPARE_FOR_ECO		0x2b8
 #define QSERDES_PCIE_V6_40_COM_PLL_IVCO_MODE1			0x0f8

-- 
2.34.1

