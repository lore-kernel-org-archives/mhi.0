Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646609;
	b=R0KLWBYRR5zSUeQwUt+hUy7fzXg5R252ZdnVfVD/BuHSS3J3S9YeKMwtuGM7CZw1vZUj
	 bZpkA6urcSy3tvQANBrfgkSCUMtCK3VrBjIy1FMkt+epQ+bqFYOQUey/+DmK18KBAWozC
	 yj/n5EH3luKwdMbPzJROj+hCIJ+aLvg+SHBeGS33QQBHQh9wtkD/XFoHJqBwInVB845CP
	 BV8SRPorVnHXCO5DQ1sU7g3xqUD0F+J+M6eBKPWK8lFuU6abqtsHcIWNkwTRKLyCkYuB3
	 7IKBWTtDFl1DgfmpOcjLIgq5lyOHsBXK2j6X+wJ9inlWPy/ZdWA/3lPBEPNzPf2ZApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
	b=fREwa0XRt2veeLIqUt/wJVBOymyqQLXKmGyL/hml58Pwnd5Z1Y91JOTDY9H0WRIW5bQt
	 7AGr4WpPye/w1fcycsu16I+ObdQE8ZNkGxqjUcOoSVfQked47sW+HjIWDq/XxdpmvLSfC
	 GONoiyxLlRIJ7EuOEvABMt/L3mmWB8wav5GtuuVB81vFzp9j5D/MrnQXRn+PWYOHEeCRu
	 EvfQo+xOic6JTR/67TkICe04QsTE36VsoolRpMCHQc0mVFeEXX33q+03KLUw8lxYR0APe
	 2Q5zXwKwCUBsXRW6u34kpPMvTnpFNUsGLScVjn9t2QtNBQ1wwVIV6taSjuxRgzdk9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0ILxgvi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EF8606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EF8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0ILxgvi
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtKF862934
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=; b=oFw2BKVaA4xkh6ik
	kBc/+n8IcMZyUah2+tRuJyZfN8CCYRXRqJF2yL6syaJuacbuuKnZYFVZBIPN5pDU
	7wYUIdqMKPg8pE09xDT1G5pPkXGjcke68UQ8iK30Tfvm4VCvEkiN2wOxMslSf/ty
	w9ppsUKpofFS6eSBvgbkHi5WV3BMLBLB5sqxFdqQ8p8BnkJ4+Ey1h5ZcxDqLcONW
	diB3rKSTnhqn0ciYKJnFVWRbzm6RYiilunKswA87fIteN5oqiOf8rPLJMVWbfAIU
	zbVHXnMZ3LS5Z+pXaSQKtpaLpR/A0RxCR40VACsonq/oAql9E9bC7gV4s9FpwfbV
	sUGkzw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6x1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:47 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so40340625ad.3
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646607; x=1798251407; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=I0ILxgvi/LqCd+XnnyViHmuDch303CaMdmMBEtUuiqMZhXIHtoPCs7hEZE3BxurkMa
         ACp0FfThw1wpsB2jTlbLHYDwNfB9Db/lIwRUlW4s/my17e3m6o2aztBgPyeNDF7N3t20
         INiLJOlFxbWUDkJkGc45bcP711l87s46KaGkj+6imrZ3SUIwiRdK1Dk+TVdtu70Hhe9M
         CepGA+7RxHZT+dm4ABAFzXCcn8Sy9x2QZik4xCpqDXuDBTnkApNJfaIe9ixQArC6csuA
         g6d5KitpKUrJBfU+rJ6A4OLwkkUiXOOeTXjy4n7jbRP2FDOlpHnSjjPZApDfS+hzOZB0
         pqRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646607; x=1798251407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=PVkGj8wUN77K8kk4N+eXrRtCDNaHN9UDzz/3e2DKsWfBwnp9N3982T0cLIY9i/QV37
         W7nCpl//rpHW0B3HhHOr8BEhRwFfbydzsLU6i0aKVIf+e7Em37V+vQoyw5X6Bm3eOqvs
         3Tt0DFV89jriUwVRRuvH2XnWVCRukZKMPlHjukBUb400TeuoM8x/7skzycFE3yYsQEWL
         zlqBjnH0gq5ixc7X31iWQummVKBDo626YNjpb9q6QMgK7g5ZQOWJvjgKSeYSkJ/TAaAr
         ehS9j5GpPQzRHlomNHS3GuGwW3nHCOqcw6ZbkU9QvJtyB7uZgz++cr0Q4VVes0f7oOPs
         BIWg==
X-Forwarded-Encrypted: i=1; AL+hErGOt4hkSFN5hzdehpZfFDmVnlLcU6PoXyFvH6U96ildLQFxv3cn84KgitXGiL7bahrYwnc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbrrMVeP9JNnDpYRE2AA2LzO6HfVb0vf6F1/AoLovdbuBBq6+g
	KoekVyUHHLYW3UTvQKZjDuyY+YCpBT6CdBA09XdFI2LTHcLipJEqv04em5Qxooawd5xUc9nDf1A
	bB5tedql81rmuN0d3DF22OFl47y2BXq/ht4+th2/hBxXZ089EnwvknSg=
X-Gm-Gg: AZFdTZeBGxyDm2H2C3wj1LzrmTK1TW50oHFn2+Xj9p9o9MxWEc8JhZTR/Y62bPvYw3D
	V8LbuBTBbJQve+yWeyLvXh74u1sBSLNpFxaxHe4K1D86oiUP3UdyHhryRUskkRSxPfGn32/jRF6
	8urXGd9IRO49ySI2171HgnTh0es/mOYhD+crCvo/OhHP3DZZy8P1PX9o949ZuccFotTaXM+k7hl
	A2WDxFf0Yl4JgT9y+ekqqkoKyzX+6Flx88wNRlaeMxNmxyvJjCOB0ia6KdOs+zR4Bw2WJd3iREA
	OAO9mzDFpWOGWnqd97EuuD7PLW5yc8/2yDwEQ+nBn/178VUz0xPiXkbjNLUUvQWcCSCmBZnP9WQ
	oTKvF3nhTxR9FZAgxrx/Fy+S0+JBicswbndRiRJRYamhVhq6U14IEyE7m5wBqa6Zn733/2xJGop
	cRMQ0dor452UFfUx/NIfs=
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867505ad.50.1797646606814;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867115ad.50.1797646606316;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:45 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:00 +0530
Subject: [PATCH v7 4/8] PCI: Add pci_lnkctl2_bus_speed() to convert
 lnkctl2speed to pci_bus_speed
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
Message-Id: <20261219-bwscale-v7-4-060f9fa00d66@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=25GbCplTz9tc2HAlbt/7mgNTKr8qY3rqT5e2xyJ33Bc=;
 b=+c0KgqDbYPLs1Dy8PjyQn0hmeJgYvxFIbwzu0tXUGZxJR1Na7qgAGHoC5gD35B2RtJTkykemk
 pVwPQijxGeeDusCucvhrYV8FpvTRtpcQHrYj/rF1pHubS8pjvR2Abq2
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: RJfpoNVjyOEuNyLMnn3xaxX6mX-S1uou
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5Pj/ryHBa0gR
 JBK9Fy7HeMKiQgzRdRgCkpCtMB9nZ8Lq6koVoKIyDmX1pUithCwgVtKtSqhCuaE+nfc4+x8guTH
 aDsICrpPKcOLPR7+fxFx9r8psqnOVRs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXyoRVb6iobYfk
 MMmROLDLvschhBYS5bncMdMo0/A7Gc/R168CuIv6FqtpZC4TV+RFc2Ss65LlxbUtj8/4x0RpUQX
 RIFfjMmvz70mbXom0J7ez9FcbDhWg5oCwv/XgLh9LZtXRlTPC4yFMULu/YcRqfgDY2yzkikEsmI
 85QdeJuu7EkmRVNS/WiyTaKK+ez+3lypkESE+MOHy1ztFiBLEJ+kbuw0nRA4NMsR2Ar9dzYkh9V
 XwCqyZ6TjxTWE+2NRbjHwQxKwc0lWK5OnSWdAWI1a/XMu7mxa76IFRBbO4oVojni+IU5b+2lcTN
 2RxXeD2iZQqt0it1E2tRAg4pbcHJdrtJNUZTqUiYKTYpJfo57TdcoXNbLrDg9Om++Hr8gELHYva
 xg4DWGXjOkTcskVqfodjkTE9WgBS9utBfm4ROaoJThDePVlLCqYJ0QgJcftVoW+oxerlRQmZvtb
 q45rC6RCZDvC+cjytRg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e90f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=SiO9x_8Vkc_sJv-tJvMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: RJfpoNVjyOEuNyLMnn3xaxX6mX-S1uou
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008

Add a exported function to convert lnkctl2speed to enum pci_bus_speed,
so that other kernel drivers can use it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pci.c   | 16 ++++++++++++++++
 include/linux/pci.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..06eb350b150c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -6056,6 +6056,22 @@ int pcie_link_bandwidth_mbps(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL(pcie_link_bandwidth_mbps);
 
+/**
+ * pci_lnkctl2_bus_speed - convert Link Control 2 TLS to pci_bus_speed
+ * @speed: Target Link Speed (TLS) value from the Link Control 2 register
+ *         (1 for 2.5 GT/s up to 6 for 64 GT/s)
+ *
+ * Convert the Target Link Speed (TLS) field value from the Link Control 2
+ * register to the corresponding enum pci_bus_speed.
+ *
+ * Return: pci_bus_speed corresponding to the TLS value
+ */
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed)
+{
+	return pcie_link_speed[speed];
+}
+EXPORT_SYMBOL(pci_lnkctl2_bus_speed);
+
 /**
  * pcie_bandwidth_available - determine minimum link settings of a PCIe
  *			      device and its bandwidth limitation
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 491f869ae581..07ea2ae07951 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1741,6 +1741,7 @@ int pci_cfg_space_size(struct pci_dev *dev);
 unsigned char pci_bus_max_busnr(struct pci_bus *bus);
 resource_size_t pcibios_window_alignment(struct pci_bus *bus,
 					 unsigned long type);
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed);
 
 #define PCI_VGA_STATE_CHANGE_BRIDGE (1 << 0)
 #define PCI_VGA_STATE_CHANGE_DECODES (1 << 1)

-- 
2.34.1

