Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646623;
	b=4YKwyx1VtA084LOOsvFrCpTcLoYs5i3/nU8QPyyoChACdzgX0ARZ6+37UpOLUKY+WPg6
	 qU0mT30A3NQI0bR/EPhSjKMpW+FnTMOB1th7Gz1kv1ST/FT7bHigQh68BKleiiOcrrokF
	 3TDiSSxx6KJxAG0DP1p6czWKEmMT1LfecxIHZNVT/YQ30i7e5tMfc4xcnnIUQGLos9vUZ
	 TZ7qOKUC06adZjFAvFOBCNlUO/mWOrIuJgODZnzeASbc7vid4qOpCSPpVjT5x/Wwo35YA
	 U7CUPhrc7hOrRIchVhhHTaHRMPuIYYOMwKc25vCfDcmdV+Pa7Jcrgo21xxes3LE9BXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
	b=FO+4BxKuiqIUWDxm+PDtA9X9xws9rlYqRHiqmM5wOseN+jpAKUpoWQgHh3GA8agIdnD1
	 XbdDaDyoRbs7zj5rEVFzpO+iZMwX987ffzPxKfDbHMBMz+s24ecAqoWg3ai5GkiNzrHW5
	 fXDrDnZR1kopHtGH95RlmkodEViEHKDjsemyNLgl2lZAowut3c4Y/e6F9yReBP3fP2Cg5
	 702QizPmqnOjZ/NlG0yOPJwOb6xF4in57dusZmVm4g5OSi3pOwChYVOVWwTq3duT3gIbw
	 0FviF7uKtJFnGFc0jPvvDag/LxUn1I8d4e/xWlFE0IvvVlxHwyozFJYZS3jKvxYnhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzIN0iwQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81308606A334
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81308606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anRF+0rU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzIN0iwQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2Bmbw217314
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=; b=anRF+0rUKGRzlUge
	gtKGoGecJe6CY7b5uN4OTiZ2NNVcvL5MB3/4evmh9nWtnG87F+9Iw/l97AtYekcs
	vJaZIFSBbRTsOJHEM/yJ+xR9hkbD1P7ZGYYlMFESxU0cLGBAyX5bLWjTjlkQm8xn
	JComuEXxriDsd57/HAY1lwWppylqc3k9mcO0eIbaLQaPPrDo19r6qfQ1Xigg54ls
	Bn3pSSvkE9hYe5+LBN+xMLYBk0ryCJU3c6Yl4cYUnER96gKQnfSFO3RVwPR9BaRo
	fcE0SL6HWEqgCluXisk4r/wZtAdfHMfAU6XO49/iU8HMq0GCe6Mv70EzmJetdayD
	IGMdTw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g0af-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f5574bcc63so22214075ad.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646620; x=1798251420; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=MzIN0iwQtFrNvX9w92uLkEUT17ISlMBAWW3uanaA4oEcizYHcEqxOVez4GW1vglKSY
         cnm2THSr7h8xznbE4jkrWy/Fv9vJqX9FWYu6tF7jfbICYMGxpRikOmmtyXwgJwaCYVGK
         +OaIB5aohE9TFO0cGatT348n4EWfYFIP1a7DZYod7UOaECjjTtmbv5rVYnaI7rPSGXGP
         Hf8CKVQHx84vDfKomcTWlRS5yk3owA0ABC+DExEw7taekYSm3Ozda+3AyiGENy4y/FSj
         +PK7pkos3vxx/GFObQjKEtJ///mMzBu7/rj+nAXtflT4Rsdc0CXAbm0oBobt4y03PHYE
         7HMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646620; x=1798251420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYTjNuCInASEB6Lz8kHz2CJ01DpWO+fOmi6HLNNHX9g=;
        b=Bt0RT2hr7zZ8STn0FC46+ibJ/r4PYybNkk82xDnonLzTWOt/UfVTIYc4bwV2M9OmpT
         YcbnBsKL/7XvcocfdGzvJT/kPkA8Kr6/8e2i+9IN3BIfKcDqrzHusNl/Y8cqzjL5pmFS
         PJw6ic0v+ANBr0M53GsvsFVqjSPOdB7xBjy2URFnqamR9oS2jIyr445ucJA2hG4ngMIi
         mzfBsPIkU96UBnIVJthcU6C2ADwDuXnI+5iVEZHq43N3+J3zgYvvlSlmV7VNpSyXtyYM
         NnPuL55OCUf3JUFRdOLtr4U2PubcOG/rqpYkZXCWfAK43GCLTHwv7c4jfYnHEbWgX2j9
         sPPg==
X-Forwarded-Encrypted: i=1; AL+hErHrwt/crfDzQ5gReLDH0GoXqxqwTdDX7yagPS+1zfJf5UUW9A3hrqHejdA2uM8l9i9Kz04=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqDYBercqE9EeXNfGwWwcU2cRWDSyzYD65htZpXkxtFemU0yVi
	RL7XOxZYUe66f3kJzSk+r+gl2lnJHm96slvCkypFXTZMcOlUz8FZZGHj8HtIGRiTZdKJ2cYouVV
	0Y+7NO0+3Tk6vQnKXn9bZkTFWiK8uvLHG2wCWelbkp0AJUQ0VSdazwk51oGaGfxE=
X-Gm-Gg: AZFdTZe3wkuMYhHKa3kx6tB2UjThEcQSxUTORWlEurlzZVsiqlAb7ZtGUpPAk8rm5k2
	mcdj3fMWqjScLF1AkUC0UM4sypqbUf8pigfX2iB/UW/czlK+DVgw+qs66RhhL5N3IfCbpD7jS8s
	+7HuFIT5Zh2QbHgvcMBYdZ8JJEV8n+OKl99/+GryPqpkB9ZaCRyJDuRCQpi+iMaVafEq99/nTuT
	HU6Q/PnF0wR4pjAFqiM3t+L4fgQYfV6HGDwRjbrZ+QFvDTzDVSVC7NVD2o+3Si/1FyiyG8svaEq
	vk6EIxmDElkkn1xFqan15g6wJVlZx9K+1wbLPJGt7jGoxEB2KP/uVIBimUo1zu+j8mXo3NMS4HW
	0dDfmSy/1/lPpjnp/wWIrCKA5MOX3pscI7JNYt986MFtMnNZ9TgwR+5ehpZg7af/PuW00nELwbW
	KayE8BymYP+VSEUodjGM0=
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063425ad.11.1797646620290;
        Fri, 18 Dec 2026 18:17:00 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f590d90ea2mr2063245ad.11.1797646619836;
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:59 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:02 +0530
Subject: [PATCH v7 6/8] wifi: ath11k: Add support for MHI bandwidth scaling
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
Message-Id: <20261219-bwscale-v7-6-060f9fa00d66@oss.qualcomm.com>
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
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=2825;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=00qFRlBmsgrZNkzmQzVjR73weDySzBF2Lznxsr3nfCw=;
 b=ajqTQWzDpvodKTdfXqy/ahgNbhYLVOjw4K5VNnflf+rbxD0bZZT+LeWvnwcGKdpzVB59HblNG
 SU6HJ5BK1RiCgHxScZx38hgmCYjDDxRHfu3eoLqHx/0UKvK5cP2n6RV
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX23KxhE706Cnf
 rcT1NvSXa18K2PeSMpx/MHPBcHY2nVa56JbXzj5bYUQcFz+j6GaR8DVzmdC9bZNZ2AyikutmFzA
 uFtMP10okbzh12EmlA8Fu610BEV+lm5wPajjvitFpmJkjTt4r8QXSgSBAlRimui8vPTWspMQRyI
 YnX7f/0ZWbtspbqB9Q9Qn+iLhJMSV9RYs+k376kpt9rSe4NmQ4t9I55OnoqOaLkuyFHfFqGJRR6
 WBXX9rr2d5PKISEjRx41yV3odFKMqR/c3xCU9e+mJGVmENWySmYDVBizr6pBYB06pc5ktYWn/wO
 /REj5OQTmS1pVFt4G/SbTz1gzWHBtsQNCWh1J02G18IMDQd3QLgGNmvwifrA+9tAEzw/rYNir0E
 h9iNpiqefsxYmlShIRjSyf/ORN5JdlpK/OcSS6UI3181wmp0tFdz3urTFlSKOwctWIwgPkEEwmK
 u/7l+lfbXw/QpyOnsZw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e91d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7uZxxMFRC7_hs3sx8zEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: _QFA1fbH3rIlKHdfQsuKMhK76Xy0X_Y3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3ESi2a4AH5Mn
 Y83YrJp+iYKaDgmoCXLFdO683iXy61uJcuWh5cU1yao4SYJQvMykqCljQxjHrPzoafnROXeg6e7
 R/Sw+WjclCjXdYFwcyM0hksnYNndC38=
X-Proofpoint-ORIG-GUID: _QFA1fbH3rIlKHdfQsuKMhK76Xy0X_Y3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

From: Miaoqing Pan <quic_miaoqing@quicinc.com>

Add support for MHI bandwidth scaling, which will reduce power consumption
if WLAN operates with lower bandwidth. This feature is only enabled for
QCA6390.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements, if there is high bandwidth data endpoint requests
for higher data rates or if there is less bandwidth they request for lower
data rates to reduce power. Endpoint initiates this through MHI protocol.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04546-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Miaoqing Pan <quic_miaoqing@quicinc.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mhi.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..65637fba92d1 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -20,6 +20,7 @@
 #define MHI_TIMEOUT_DEFAULT_MS	20000
 #define RDDM_DUMP_SIZE	0x420000
 #define MHI_CB_INVALID	0xff
+#define MHI_BW_SCALE_CHAN_DB 126
 
 static const struct mhi_channel_config ath11k_mhi_channels_qca6390[] = {
 	{
@@ -71,6 +72,18 @@ static struct mhi_event_config ath11k_mhi_events_qca6390[] = {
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
 
 static const struct mhi_controller_config ath11k_mhi_config_qca6390 = {
@@ -311,6 +324,21 @@ static void ath11k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath11k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath11k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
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
 static int ath11k_mhi_read_addr_from_dt(struct mhi_controller *mhi_ctrl)
 {
 	struct device_node *np;
@@ -387,6 +415,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath11k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath11k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath11k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath11k_mhi_op_bw_scale;
 
 	switch (ab->hw_rev) {
 	case ATH11K_HW_QCN9074_HW10:

-- 
2.34.1

