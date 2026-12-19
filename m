Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646635;
	b=Jk5zny0RQfLMz453ZZ2r3oNLg6bb3G7juYUGLuXUeU5T5igixMrdNOe64hHfJxQJHZSS
	 xmB6SYBHt8WD6dwdr0oc9oUXjmZ5bI/OhFO+vqU4f4UEIbemkcr56C45Xvq1Fo084RaV8
	 smf0D/8ANmMVLGlNZf8OwvER/uVD1TLaN9XLoNN6Cf4FIf2vU5jRMJHfQ1suZ8Y3QiJ6a
	 0PMGqSQXUwYAbzdT2CFFvaZ9a6lkIjuyMIxB3Gj2Agoq6FUw8qMXdp/lLCKRZQ3J65D7r
	 ugRWDT7MZIaMJZlscOWizmx84NAtzSC6OVktCFfQQIW34HNqLJ+5VAG1vZX/pZ1kS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
	b=UEFO5BZzIfneOq/ssPEcDh/BkKAbONzLz3vGrj7JAPbtT8/642Z0AvtNpyMgacqJB2dL
	 rZesONrlt0GiwLU2lePdyz6yj9qGBQ57XTuG+eehkMKMKL+++Qp4WZfKrIPAnsXifJxhy
	 aTrhyO89Mt1gPO9aCH+BwOfP1BImLYFst5QWHfcRtzQSRziV+/Sqz2oR4TqJVfj4qqpcN
	 gRsyCA+SLBXwpSWwGYahtimFmr0gx7kAX7yjHYAMWzC6LdLu37UL3sNdrHFzHfpFmoG1j
	 BW8SNh686vFzsZ+Vzr5vcJfPECXIjYqz5GRdOnRM/1oi26niQp7JHICNmTLJx2IH+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8Wk2uwj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A83606A32D
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A83606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8Wk2uwj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ28rMR4025633
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrr0tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2132453b3a.3
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=I8Wk2uwjoLPMn3hfHWmaHYWmMC5+6B70/cH1P0DQCBnK47mmxzQQUP2y+Mx/DY28Kj
         zRQgpwq13AGQltHHEr80FSAgkm2xEAp9HB5IDepsXaGiMNQ0zSWEgW5eoC645qDM+oH1
         85TUwpAFY/kETnytfRpb9VeBzpdYeKNMqgiyhtNNjyrpXiGRCOL02MpnNTypdeVGIqxL
         6U5TxwKztZR7D19RsoJQYOe+r+fd6wkdavW/0aG4MpwOBUn10S95BPh2it0T/G3vLW0Y
         KV2TrMs5bzVMi4ewOXNTRd+qfO5Ics1QDtTomnvUzn1nnYXRMXXANt7AuqZjCFYh7Nuq
         sDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=KCkIogVb1m0Fh1Ya5ZGca2FioA+r3Tkx1kxnZIhty6kwEs/4+BauBREEHXHvDF07Ad
         hGLfKVwAQ6NckS+xZkszt/WK+eDoMj0f4ep8hr89dmpDdy3iLt1ZoVwOEFPInBxYVrCS
         MsnOb7gaGCzZ52SG5g8di7UgpbXBlijmpOAkNuxIBJ5Ev0LCbdiuM9YHIrOETro7qt5P
         TUvc24Ta8sf8pZhKAbIC+xzjfXY6v8iSuYCN0cZm9I2g+F/pw02yv2Au/yoVeYtuIHJ6
         bko9Uyr+jtibtFqHMPc8Db0r9FfqvNa3Nw7OpRXlfzjzV/MuJdA6eqdK2CZttGt1hv3B
         91ig==
X-Forwarded-Encrypted: i=1; AL+hErHVlMHWfZhgBgPaZzXhKUxP3yKqGuZxpLVEx92vhgENCkQK51/iCTcJ6Iy3Cyj61qyxRx4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwMlavkCD+vBtJmeit/NbGmA+RJHwTIyMrWHb+JTHL+ZOLJxcD
	FtHHuFo6IWu9ZTcwsuxCVQggppPikHtOWg3cKcIMOGnEWFEVJIXCQEjQ7+cQjYvikQ1Nw3NG8IM
	bj/T3gzdIj4mNNsJxa9LBJ1vtw4ciILdYSeonfk4FvKGv5589WKfY0HE=
X-Gm-Gg: AZFdTZeKt+2bMmFqznU4sWL0BdzWBc0U/+bAyyWSRIAnvEDDQePdHBWJBhqha3y9isb
	huOO8ENs/PojS/hV3fuvJOU2UzgsUswL/2aZZE/CcbCISy3u2MdWPKcG9B2H1/QMDJvWMbL8fgb
	GipFfQeFb8wNsfGuEVLzGp974v0IHa3ipOEhV2n6jcgA0o8onHaoHMR8sA8q/YhI+Pivfr554Q1
	uUQRXeehLpZPLryn0EebZma6SMInjP21pX6klX2xy7ML5lr4njN0RHXU146BB0eTwlj+3hdOuzr
	qMGONWEyO+zfHhqmzQM8cvUR3ToNa1dsuiOnDj0hO/g6Xrj1ZP3MgKeXZgdAFt9xUu2uTcdvqM+
	zg+aX05sTd+HMu5Cb1kNxRylP/Nc2CF6IDgXDX4RPP3FJ1YeV0Lb0iP4Hhkz2j9keC3SCttvYXb
	rCY8afGHj+B0PVcPBXuuw=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677235ad.41.1797646632612;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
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
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX20TBLydKrTy7
 Fh7IbmNxCbfz950fX5gdnZtuUCcXX/W+IFPjRfIZE/xPOkPZz7zB8Voly3gtqh6yiZkv/VYlyXP
 g1LqGvgs6ad1XX3oyNXZ+S9FqABr8+EcN+4103OK4BAaOksicjzyBH/4HHhPC3YpDVcSR6gNOe4
 pv4o6A8zNGq8+TRByDvYBCMUFwekYGvbmyeGVZvSpW/eNS2pc92BKfvkayH1tdwsnRDK+9HDufS
 bJGhfJ2NvzoC2UX7N9yfTgIvuiz1+767NJyuM+GDsoFrqHKSy7RA6FNP5QddQW8C+MYNJFX2w3c
 tA9tslesRf++3Yf7WpHgwR9zZIBzqd2Jp4iHLikMXTiZA9UYDQnYWvbjXD40kXQ/GAcWtyunm1A
 YbsS97Bfi+dlYpamx0RHx2rxw7AiuEPWwNO+9H4SlZ+ZEbzb4XL9S55hhUWQv1aO8N+nBtYcsvH
 7uEaWPNLsBBZH/dFstg==
X-Proofpoint-GUID: 9m4N3cvbLFTI_haqBQA0UtSI3hiPYN2v
X-Proofpoint-ORIG-GUID: 9m4N3cvbLFTI_haqBQA0UtSI3hiPYN2v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+DExOQElRLbC
 beOZZGm19LNNTmT+NXTWAo8eZ46hxVScCYiYordzahZHM3CuuncWpg6xQtJsY5mbnRFdvXdnHvS
 QtKEY5oJrkjDLNajNjoU+5tlmClE8xo=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1

