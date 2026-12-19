Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646602;
	b=XWSw1Mzs0hBwdsI/PfYqKDkxpQSAxMowj1i/DeFqaOBCSSsXzEH1XVU1hXBYM2DIx7A0
	 gi1BSfhHZurdcEbNAa3oNI4zCMRuCojsE0dOQvOmhhzAwI+qG9zxXLGlsiHQFpbS++fn7
	 vLVDtw2JQs2smLKT+0fIgV7mh1bPBYStCcwkPF0XVCfGkX1R1VRH322y+33kC6FaxihGM
	 uCxtNAEkzMhskghicuSsquJTtIuy0Imhr6Ki7kqL2EcqVR3Uz0HykveXM4fxavlL9vRjl
	 DrOk3KYV+1TbigxO8/c19eDreA4E37a1kiXE6teDIU8faqdAOBk8x1JpsWt6Ms65y/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
	b=EFg6DKNuTM0nbgZVbku+awK2QP6fICaqhxPA9eh23lIcHdPZu1egmMQA5h7/bYx/2QH1
	 XOfuRR5JoxApnJlNoUDQt4/ntQXN27yB/teTOtYsaCFOCHZfIzK4mIpVIQV1X1VAoaNSX
	 GJwZIqjbZ4ngYGdiYyNul5HlKnCf4iTF6NnC7rGvivy2QZafZo/f9LHlsVAYvlUmTO8Ws
	 uhfrdLJUplYeHhdvTXgMDwnccoT3RgkzFauqD+pUTPnHLbLoNw+kRwDvIfZu4h/LKCT9o
	 ZmaJ1XFu+lic9rfJdYIgNpYaAptMoW/X9HbazpM7fTCYAFAqmsCS6k5Eo4DpSi7v4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jocOrSBC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3346F606A32F
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3346F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jocOrSBC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2BmMX217311
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g091-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso26770945ad.2
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=jocOrSBCIdHckyejy3sTBJyq0i5d4CTWeTso9Ms/erc9+TqXSmE2H3NfZAwulqstre
         u/z6QfikKIsqkNsVq8BmrxJlpudPhqtPe7QTcXYtBmIwG6xaadPx6SvJEeYU8AANpmo7
         Vzd+FYLZ+7U4OU32LGCiPQC0nogIL0sidf0OWif3rNeF/bg4M+Aamwc9+eYB8y6PjCxW
         zxGJOMe1eeDTNDh0zgeMXaQhnL7kW3zefAWMhUk9d/rQVLboszdfgVQtKAdRBDae0UQj
         TqwgtqKPz5egg4HjmnipcjVZZPQ/qr5Lw0vDP26y1Aj0NXZc9gxCKAnK51ixpPjvosYU
         iLAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=EED9YF+LHJYX7rxf6Q3ZbKe19JzVX4AOJIlscSofNMgEa1lEPBkvAY1c66oBRiGgy0
         eSrkp6uDGh+cB4RYHuLVrUeB6PtIGDHkieGQqn+FRXjeX5UCu5QlPM6YAEQSXIt6HNUh
         NHV14vF8Pny1PSznNsGwnnHwUZWxiJNKimSIsfKYpAoxZo6Fl9zxt2T830aPIv0gB3te
         IQ6aBY4yH2DEUD0bA3NEANu0sb0xPSq/cL6V0AfwSycAFuIx67D3A/TSnuRdZntmq4JM
         BJHZWxUq2K4dYZX+o9yIfhDorw7ghjNzjyfJeZrroyex9qzm4SKE/1flJFSJteBxm6c7
         qoYQ==
X-Forwarded-Encrypted: i=1; AL+hErHt2itiqJ/XgyfaMlcIuWPQMlcj3rc9UsX/NuEIZ6zCpzTaMI+Ca8uZSM8GNFJUhSdqsv0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGCSjzthM+7H7k4XfGYv8cVwGD2RDk0StCwteoPzzO39SCcV1xF
	69Q4JPTn9Mp5S4lhGKJjWjvt14VbhcZol/GfJmu+4HyDM71e69Sni36c2k6LfLpROjq8c8meyU1
	OmU+16cumrqkMoXRCUW0iP+wFrg/9EBpe/O5fOLooeNPTvCK1vnz9OJ0=
X-Gm-Gg: AZFdTZf1cAYm+nGucoMxNEMMVnTxN8O1lJwD6Yl7j8jbRv1iiho/42vb1Utd7arlJO7
	m7huHyoPmFNz72fYcyGfa/KVFoXwjoSeCLtzStv9ghHA/JXbPitENA7DiwW42K9eiPzkXA4+zkg
	wleNC9eaIAZKUdxVFND+kvT7wpHlioOTOF5kF/NhnauwM7vwTTDkl1WNcFRz3FSSqueqc715gOG
	T0a+r6OkZ2/X7UUBsfo0gHkif7mc+X4IyLGWGejoxqgwLtJKkdwkOrng30VHtJDQb7WQN+BPioi
	8HcDa+nuFkrRYgFwqMyOb6xR40ABISUmMDXZzjm6wUsyzYJ/BZ3YyO+sI+Pyeh4eaSEgmly8lVO
	FOGgPNKtk/MwUimQz1owYDHypNauIqCHhKZisQV5sVYNMEvtzR91Mu2mFIivn3xL28zHeNci4kk
	Na+ssgjLyYN2eOg7HK6J0=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685055ad.27.1797646600321;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3z9fnL1GpOC2
 jePV1jWnEajKb4fKgxckf2pQpnV79H9dqiwGCA2AC/kFkAu3pN6kxyKS9hVga4Yczp15WeyBnJW
 wseZcV+lm360xIoqqUR6itN1iatZFX6qsuOV6o4ccNyLCPQDYhCzbt1Tfl/+ZmaQWYemY+u1tdZ
 bYIcnWtBfDj9FjrLaMSLPYRJa4teIyEwipz1v4q3jY93DcIe8v7QdPYMF0LKlpsHVMdWyfwCADI
 SppINRma5SAq+i2ElzhiW31bzxEPhI8iqast30HtcBcnBnUMC7A88aW4swBtXjVyKz5+I6yZs5f
 u9yWI7Yfb9UP9W20a1ms2SUmhXyqFRcZ35KW4LMuvu1WU6b+PS6rTyDMUkRRUjB75mDVGzq/3TG
 RNfIPs378Z6kWbhpE3RZ5mT7SGYJBKB2tkbA9ctTxNnFrtrz47QE3tcHiPL0rWic3VZ6gD2PaF3
 IEBPthf/BN4IXA8d5hA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: dtBFLB3Xqf-b8hZg_jR9yVjskUqdsRba
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4rbTk3XqDeYH
 l0QByw0Q8d8icXE0stWaMHGG2AjJfxahTq7uPawZhK1WJZbUB/XHytmgZv/f5bL/1ITODWxm/qR
 r08mKGdW994Exik5NuCX1bIn1OnvND8=
X-Proofpoint-ORIG-GUID: dtBFLB3Xqf-b8hZg_jR9yVjskUqdsRba
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1

