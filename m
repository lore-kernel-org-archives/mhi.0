Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646629;
	b=rMb2HqBIL6tRWBPBAfeqlyopM8/lTTP00d01wVMoOYg67teSTOrktq5v7koo7i7IMhXt
	 fvl2pGNhSXCGtlmzZZCHMwLNkLF6fjbCeAg4ap9JHbSPiOHeV1dTqlzfUeuDgRBOm8UmN
	 CvJc2/rzq707TqI5Hqf7t93LAE5NKuX1yEDcP113elckmGdfGC/LM9gaJU1sF4y2jCSuA
	 tQfyHoAyXLfveZjRpo+ptEMUMZOvLjfaDUHQHCExtRtbZz/Xx1ND5xmB2v2DeaMI4+55X
	 R0wsXzytMRDX+OuSXCGod5X11Li5MvDEWSTwyTNtZeYAbXhxYH0yZRkeT8u8NqS5T1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=;
	b=BYy+VopO53fm/EjpEr2GobrswW+WoIZT5vIoI5SPS9mgSPyfArKdZuJ42l3DzjCBVOYN
	 z1a5sjkZO+fY5D9DWOkNugxFmFAan14zvblfOse8YhgZIrKcOS+0ou8hnJoV96ol0kIO8
	 2/tipHPNRLxta/j8DCkSEqOR5zHW7z8rMedZDMuhSzamHvicNGBy/RY8doOpBSUYNbbQy
	 i3icfQJKKiAEwvwnoXSBL0ij28PbGzO6g8YYStrpBu+lI/hPy5bKmLynVogBusuFEG7pm
	 y8akAgXkwbzNLXFZvS7uV9ivFXL0Io0JwNDgMsGe5GbGo9dx46xAWd40wFSGeCo1j4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nx6cE/nu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K3HKLu/B";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FE9606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FE9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx6cE/nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3HKLu/B
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQvqs012859
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=; b=nx6cE/nuCfeaeAKT
	qFNyTgu263Cb2DUKXmasfwc41NbCm+ONTQ8I1rt+2wFP72GvSn8WT8y2PgwqpDul
	rPtUZ+xE4cknCIIcJjwO2YQESPzBu/bFKLmWN542rXXc8ozkpoLsBjlz9SHClPdR
	ekLJvTnkGAXJtlXiux/JKNLvu05/UtNgUZkbHeZVS25sqXgHLlrCadglnvy6eDe1
	wQixRZ4HPSLaSp4oGUOhnTctm6blE+gd4rWvDqVBhg/1NR3BSF2Dlna/wbnkgORY
	np26SvmdR6TQ1X8CxFuib0Lyjhj+ocfRybxvzuQdR3AHmCY+e+PXlXGexRH0abU5
	wpEhZA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1pb4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so44538145ad.2
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646627; x=1798251427; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=;
        b=K3HKLu/BpKacbXvsLvmTNLDUnh49I0j2DE7AxubeRo2ThUn3/aCLy4kRWj1tOpsgQl
         /3XseMIQSfUR/1P4uChhb8CcrfWtYc9EqgozR5VOcv0/OUUphDX1Gx5rSsMKbQqMohou
         ZzGTLVCvTAq/r76nBtv5yyCZoZvm4Mobg823jOy0SSK8/GkCQlRO/FsCUVMj4KU9SJg2
         FiZcl35sKAi+3cWZypX42qkgipeTAu71htLYA+XjjIZSv8/F5knmK3X/OeWtlmHMaf5P
         bkFP0/TV9ZS9fsB3iNNIdYMLaZJEs43TwwQb9VLORg/txe9yUxiK316Tt8o+2KsJBWfS
         x8dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646627; x=1798251427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=;
        b=NWuCVlLI30WVU8tZ4QCGmF3erFa27h2GCfWTmftFyZZORq/FMkCuVuwqKDV1zoDgFw
         QUfDyN9SkKa3AXsKfmlF/b4sVjbtTed9ytBnBf2kDa+7Tr04idZuOkpYVceNBzvAQLXj
         pndPTJM9AG397DobsT5ZUsNR+Ob2ISngkw6ykYjbizDiBU7bTF+52E7XnvYKzDKlg69p
         zcBYDCqiqHit4RTgt0Z8pd7gql3CHD7nEYeOuupRv6J1OQyd863HWyHFVtBwH1VvbN5g
         3T4DkxOe1AJlBJZw/UMeScpIlcDoUnGcsP6ZLMsgBOrYgWlLYFv5q9E5yjPI1XfaoqZD
         gcZg==
X-Forwarded-Encrypted: i=1; AL+hErGBDwE58kdTnIJFE3Iwj86YDFFLAnqYCNdDH0qsEUlevUzeAMsi1TtWlllcC4eO/i5vHnI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmab2GrDmNOXSDS6zu8oS2AvXNAM7M5ldEh4mR2aM4pTxEl5gN
	bXCnYqP+vx3gIzyc/oxvh9RVmWbTlQyJD3VZ05tSM1lC96Xt5hAMSr9KFKxf1Y4mjh7mA/AyRym
	M5GYNW3B/jORcBn+SKUOOYxxVg0ZriD3HF8r+r+Ndw0z5tXH5/O1QzGw=
X-Gm-Gg: AZFdTZd3Cnzy9rfmRASX9nqdz/VNZHqaWPF5PN9S5NjJSL1p+9eYTiw0+7OuWtM+inz
	KREut2a7RFg2SftMivF9kuwoMSBA9Yj50ZqvCXy96NLghrZnlJovMrheXIHQUfM0PSoZPpp9efy
	MbzBBONbNCtxlbYiwT30cx4gC3Q3LiTZd50MxS2tWM2KdnlGeEgrgDcSS667li9XYmCa4rI8L3I
	vwf1/jX69iRMZksntt58iuQsnORxFZFg9Pf2+f54f6uZzWIIDmNGtNowsyYxyt4TBoZZ/QHTwxw
	YqgypoHtNrBWkqx2r+gwUiRymhMG/wfzNIaISOq6nvH+7HpzGau9frC6S53aGFWqdcuvDLPFGoY
	hDz/8HZSBrzrrskxMVbobJxCgOPRx84z2b4tCJNfT1b1mVtBF2IMW8jMcFlmy0mIltVAANsFXJ3
	3aFHZ8TMb7MGXu5Ek1k1M=
X-Received: by 2002:a17:902:cec8:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f590b334bfmr2111085ad.21.1797646626676;
        Fri, 18 Dec 2026 18:17:06 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f590b334bfmr2110655ad.21.1797646626128;
        Fri, 18 Dec 2026 18:17:06 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:05 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:03 +0530
Subject: [PATCH v7 7/8] wifi: ath12k: Add support for MHI bandwidth scaling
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
Message-Id: <20261219-bwscale-v7-7-060f9fa00d66@oss.qualcomm.com>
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
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=6572;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=HPklanjGM+/P65w4fs/BwTBrfoqpZNF9+sCU9IkxdLM=;
 b=2EF5rnpBmtDYW1zHXq47FYBzY0JmuVAeFtIpRrJSP8uxGCFcAhpudZ2dC6uEGIiyIgy9FjZU/
 DsYSM3RpitdCxq7vhVWsZWK6Y+KQRrDAWWSofBn5AkHHfVUmj3n6enP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e923 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=da0l1OyhfkgnnV86IXkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5bIT0IzveNmb
 hPJYJJAAFuH0lB4jemQxLNQezlLbWo2+8Qec4CcuSufAPExKFLpFCydn6IfSZyeIZIhMd5w7E2h
 6oshlepNzXgp6oRs1HKiurMJf6ZQ0AY=
X-Proofpoint-ORIG-GUID: AwuMI38unBftIK7mo5cW4zijDeF32HhS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXzqNN1hm38bt3
 5So3DPvFYUFj1mqg9Tsdv6v12uYsv6sHUQ7Apxz9MECK4rkyASs125YOvmxdHfXv/OVvK+FozXR
 U9upr9z4gODaRvKD0QBsdHTtyWPc+bzNaAcrFCKhCGr3H7Bq6RFQ6DYbaDFa9W3urGDjKrbuTw8
 ZDIjI71p3XhBCnYGzuKXwldbngM+7SD0xiYbyRoYgstalZ3x8hPnGS0DjBEjPWLC3tixrJaw/a9
 qj422oePfs9H+1EAXCiZF3Y+TV2zGXvuiNbZlmyuqEgz+kfG6ivEb68Ukauaa1LjwLQNbDQvtwb
 tQ3BOBOnGQkFBuWTkOO8EXpyuobC7PrQ3bjCo+M0LBmRnyfLZj6W3/xI/P/1nSavIqr5K5Gbqf+
 I7V3HB2u3SZp0YnihverG0j2aPkrduLE4guiO6/EOQQo9dMMXOLFfa5cmfmkcxWDyu3yphqnlax
 elNgtiz4/J5uRBYewUA==
X-Proofpoint-GUID: AwuMI38unBftIK7mo5cW4zijDeF32HhS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>

Add support for MHI bandwidth scaling, which reduces power consumption
if WLAN operates with lower bandwidth. This is only enabled for WCN7850.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements: with high bandwidth data the endpoint requests
higher data rates, and with less bandwidth it requests lower data rates
to reduce power. The endpoint initiates this through the MHI protocol.

WCN7850 firmware also requires the PCIe generation switching capability
in WMI_INIT resource configuration flag1 before it can select the link
generation according to the connection. Without this capability, the
device stays at Gen2 even for an EHT320 connection with two spatial
streams on a host that supports MHI bandwidth scaling.

Add a hardware parameter and enable it for WCN7850 hw2.0. Use it to set
WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY, bit 31 of flag1, when
copying the resource configuration. Other hardware leaves this
capability clear.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Yu Zhang(Yuriy) <yu.zhang@oss.qualcomm.com>
Co-developed-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hw.h        |  1 +
 drivers/net/wireless/ath/ath12k/mhi.c       | 16 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/mhi.h       |  2 ++
 drivers/net/wireless/ath/ath12k/wifi7/hw.c  |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/mhi.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.c       |  3 +++
 drivers/net/wireless/ath/ath12k/wmi.h       |  1 +
 7 files changed, 36 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index 52558dd126a0..cd42845dad1d 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -195,6 +195,7 @@ struct ath12k_hw_params {
 	bool reoq_lut_support:1;
 	bool supports_shadow_regs:1;
 	bool supports_aspm:1;
+	bool supports_pcie_gen_switch:1;
 	bool current_cc_support:1;
 	bool supports_cong_ctrl_max_msdus:1;
 
diff --git a/drivers/net/wireless/ath/ath12k/mhi.c b/drivers/net/wireless/ath/ath12k/mhi.c
index ee87f00bc5de..16d3f299c47b 100644
--- a/drivers/net/wireless/ath/ath12k/mhi.c
+++ b/drivers/net/wireless/ath/ath12k/mhi.c
@@ -184,6 +184,21 @@ static void ath12k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath12k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath12k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
+	struct pci_dev *pci_dev = to_pci_dev(ab->dev);
+	struct pci_dev *pdev;
+
+	pdev = pci_upstream_bridge(pci_dev);
+	if (!pdev)
+		return -ENODEV;
+
+	return pcie_set_target_speed(pdev, speed, true);
+}
+
 int ath12k_mhi_register(struct ath12k_pci *ab_pci)
 {
 	struct ath12k_base *ab = ab_pci->ab;
@@ -261,6 +276,7 @@ int ath12k_mhi_register(struct ath12k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath12k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath12k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath12k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath12k_mhi_op_bw_scale;
 
 	ret = mhi_register_controller(mhi_ctrl, ab->hw_params->mhi_config);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/mhi.h b/drivers/net/wireless/ath/ath12k/mhi.h
index 367432676385..7187394458c1 100644
--- a/drivers/net/wireless/ath/ath12k/mhi.h
+++ b/drivers/net/wireless/ath/ath12k/mhi.h
@@ -17,6 +17,8 @@
 #define MHICTRL					0x38
 #define MHICTRL_RESET_MASK			0x2
 
+#define MHI_BW_SCALE_CHAN_DB			126
+
 enum ath12k_mhi_state {
 	ATH12K_MHI_INIT,
 	ATH12K_MHI_DEINIT,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index b1c17cc197df..4bcf3447f470 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -528,6 +528,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.iova_mask = ATH12K_PCIE_MAX_PAYLOAD_SIZE - 1,
 
 		.supports_aspm = true,
+		.supports_pcie_gen_switch = true,
 
 		.ce_ie_addr = NULL,
 		.ce_remap = NULL,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/mhi.c b/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
index 988affafcfd1..c482f0e04742 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
@@ -120,6 +120,18 @@ static struct mhi_event_config ath12k_wifi7_mhi_events_wcn7850[] = {
 		.client_managed = false,
 		.offload_channel = false,
 	},
+	{
+		.num_elements = 8,
+		.irq_moderation_ms = 0,
+		.irq = 1,
+		.mode = MHI_DB_BRST_DISABLE,
+		.data_type = MHI_ER_BW_SCALE,
+		.doorbell = MHI_BW_SCALE_CHAN_DB,
+		.priority = 2,
+		.hardware_event = false,
+		.client_managed = false,
+		.offload_channel = false,
+	},
 };
 
 const struct mhi_controller_config ath12k_wifi7_mhi_config_wcn7850 = {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 75b259990c79..d585c624b5ca 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -4202,6 +4202,9 @@ ath12k_wmi_copy_resource_config(struct ath12k_base *ab,
 	wmi_cfg->flag1 = cpu_to_le32(tg_cfg->atf_config |
 				     WMI_RSRC_CFG_FLAG1_BSS_CHANNEL_INFO_64 |
 				     WMI_RSRC_CFG_FLAG1_ACK_RSSI);
+	if (ab->hw_params->supports_pcie_gen_switch)
+		wmi_cfg->flag1 |=
+			cpu_to_le32(WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY);
 	wmi_cfg->peer_map_unmap_version = cpu_to_le32(tg_cfg->peer_map_unmap_version);
 	wmi_cfg->sched_params = cpu_to_le32(tg_cfg->sched_params);
 	wmi_cfg->twt_ap_pdev_count = cpu_to_le32(tg_cfg->twt_ap_pdev_count);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index b508aa759bd8..fbf09fe61161 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2580,6 +2580,7 @@ struct wmi_init_cmd {
 #define WMI_RSRC_CFG_FLAGS2_FW_AST_INDICATION_DISABLE	BIT(18)
 #define WMI_RSRC_CFG_FLAGS2_WDS_NULL_FRAME_SUPPORT		BIT(22)
 #define WMI_RSRC_CFG_FLAG1_ACK_RSSI	BIT(18)
+#define WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY	BIT(31)
 
 struct ath12k_wmi_resource_config_params {
 	__le32 tlv_header;

-- 
2.34.1

