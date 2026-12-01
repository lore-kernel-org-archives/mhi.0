Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124475;
	b=N602bHHCMMVSTr0jMScRlp+PREhjHfCuaXxTvecx4pcKk4atVsQHM9D/ui6gVSyjv+ga
	 FdA+yWvbBIeH8kBeKp5ACCLy5FM2SzJ1AshczJFFCIJ49gV5NWz0s+AYWdWAQJP0wyY1c
	 80BaR9sNOXGxD12R7cFwBfX1UnXAAr1Veo34HK141fJX2WfHk/50x9iIXi9CyXCBh1YHT
	 OfV2w1JGvmhHeiTNp4BeVtDWYhA9awyuAjeYXaXpBR/WEEQc5Edwr+bok4Y0EENRhJtH3
	 0tiLuScEpPWDhpnaYlpCPFlN4Hea11xwL1yOZckyYZAACQSYGJA6JtWrR3Qf1ZokDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
	b=l9WugKPuVzArQ1CKwwalrea8DOzdeKcIU41IZKJriqRO3bd11YS73nkKGzkHMe9VXUto
	 dAabhqePUKyVo6f5DCdbmrWO9hSJ/YO9B2wlH6GZWky+2k3qybe+qwCqIfNl9I77DCMSq
	 s6CZejJ7aZPPvQZNdH0yYp+qnGYOfuJZs1ucq3yrj9cIHMR1fDWcJ9TGjz2sl1CXLrOfY
	 pf61bX1azvwTydo9EVuQ8gUuRnUVej3WNfWVKg0RFlNJ+bOjFkyeGKGN+JC+c57uGem3t
	 smds+tyjdPW12OlubMunjD3L6YUIfEGqp3986jr9gCHfgXlC3ORAdOG4lequWNHpq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNy+t1Vw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+SFrAzL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3E8606A325
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNy+t1Vw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+SFrAzL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQG9o827437
	for <mhi@lists.linux.dev>; Tue, 1 Dec 2026 11:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fwP+8t9m6ic9b/h7pqF/A/
	2JAfRtw9KF5BKGMzZsMk0=; b=hNy+t1VwtcFoeMXJojsSFXwe2Js/19cpfsAC4v
	kJzNo9hL+VKOWXQ5oPeM0yGTBDgOreRjHJuNJmCjIGv++dmBYYuKknif6y7UBMO4
	0HFA94e+pluuM4CgtM8X/bNWa1hmiAfj8DbXU7iuZvmPqmEDimHk6w87Nvi6e57/
	sWG75QnIf1s4aWlwc/oAAfPJcEb+XAAEzExmW6Q/7TkWZPwR4pIagg/lRoJ9U/KY
	q4KElaZZkNT+aO8jflX2PSdxYQRFaJ7eiZOikia5Z+mzfgO7BbJTqQJJgijoeoV2
	0Svh5zysPDMFz++yJD25KpKsJHlYlcAmPsrpbBPG217CelYw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1s0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 11:27:54 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b59be340dbso2940200c88.1
        for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 03:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124473; x=1796729273; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
        b=d+SFrAzLOIA/WMcESjrKcIXYdnsch54nWVFCB8RGUM2PtbIuBkbBPxC2ihbCsHV2Ed
         mpDSNxWSteVGhboBdHv+paZ+5cugaZajoFOTDEBOaIFlJdmGbq8+GiKdnlWQs9fRYSbB
         f3KRQUxz6AM/6wKrnBZmcyGT5GMb6umQkD8rtweMSn/oQ3o8tA8KUlhaKBWFs4G3gjHZ
         Vu/6RlHnfFV9Q4QBGilGmnI5oS2Vs6AxufNpKw6a/nD/2VLbWoMDpQJJ/IYw+A2Nct5X
         PdpTZlKWnOv7OgJf8MWTcfnVv5h3+DYotex35QBhqZJaFtL1A58HVpdUGI9UmEwrkS9e
         UOAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124473; x=1796729273;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fwP+8t9m6ic9b/h7pqF/A/2JAfRtw9KF5BKGMzZsMk0=;
        b=ZXTBtOFMxpBm6Y9e37MFxfUVpFpK1URaIZnEvLgaE6y06CwuYJbE4iDCq9sMLraubJ
         y+EQtb8UYHGlOBGLQxAGEWUg/najcFwpwEZYO0s7FMpPbI+0qDQSMk64R/FnD83cU+a2
         gH6uwL9c4es1C07jw1nXujJPnHQVG0MfRRoE3IC0beNGT5SXLwoJ6Ofv6d9cLDWXormG
         E0n0KM46eXKdbQOvwcDqW+suZ2LFmzcPmdL0H26Ywphkm7g/WepczcniVCu6ehp+/DRq
         7uS80Y5LeUFL/O5LuVCMv+i8u52wLqpaCEV0BJBwv+Auj1zz80NeTDyHxLcE3EFgfJ73
         aNtg==
X-Gm-Message-State: APuU4Z98xxlDmbJKT52fY/WQ5hNzt029zl3mXNOgMFMeDSdMQQiH+Tqt
	jQ+1Is0+yO/21rU9omxeM19gnsgZoCbvYoMSBT8Taq3q6+w2mM70fbr1/sdh/8/YmdDIXILkMiQ
	VBZhdFjUF+0EwORs9vP6uu0VFHTVfP4eTVm7CDjR2CjmG91uovjPx8Wqwrxn68AE=
X-Gm-Gg: AZFdTZeCZiaRT5q6/ePzxN6h5oHqZqtU6sU27xFLgQncJqewpB+7szxOGEq1uK7FJhs
	bYqdz0F8en4fhP7IMPSFdfTFfe0CkE/Rb3jBRjpq/kOsU36AwiDfDB9p9ObK/uiJPaARcgmAOYC
	CKsnlPqqki+OCTSBA1zBSMQC4G+0MgWAnX+2NL3odCjmHa6b7fWq/yhT05l2PWyxOwxOjGp0haL
	XLHT1BtJVKgoaHut2DsL/Pf3hdPpjE3qqt5JbtZbgGmPIdsG3xCT/r/qgXs+gyZ6srmIArro1uy
	yeqy40IyIH8S3xncSdvYRDYqACo3oyooqI5AbsthljtH/RzPVcXiKNmOcKEpwHgB5Bu8jgCdJsH
	cE9ybSMwdYQCkqcWAXQTQyfJ5a4l32KkJ1Tu0qlJzen4R+zvyK8OEY6iHjmdFtSE13LNxJNGoXH
	bdvqIFnOvq
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr51385124c88.20.1796124473220;
        Tue, 01 Dec 2026 03:27:53 -0800 (PST)
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr51385082c88.20.1796124472706;
        Tue, 01 Dec 2026 03:27:52 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm79374533c88.0.2026.12.01.03.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:27:52 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:57:46 +0530
Subject: [PATCH] bus: mhi: host: pci_generic: Avoid graceful power down
 when device is disconnected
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
Message-Id: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADGvDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzMDYyMz3dyMzPii1Nz8stT4tMwKXctEc0ML86SkJCNzUyWgpoKiVKAw2MD
 o2NpaAMmSR4NgAAAA
X-Change-ID: 20260326-mhi_remove_fix-9a7187bbb275
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        ayiluri.rashmi@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796124470; l=1584;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=M6Tw2w8A1UElFnIN7I1jmeSAtHMndX3ekfc+IcubIbs=;
 b=XwlfiqTR0qZIdXPgdl1UZrsqVlwkQCnI7GAJDEYGz87p6gT3WZgAsu0gacBTetkYSMniltO5g
 unVWcllK5RxAzb9aBlQfS+SmJO+lvbNVjEVSEWzsFsgC/6Nqd9WYsHG
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX2BxOCs2I8XaB
 0iCD42YaQIZPPETLkIQX9d4x3HnFDrajpWSH6rRM+PwTAs41FgoCJq3GZ9LLFb+x/aH2eEkE3iy
 +Xqj3IkV5YhoHQYTw6J2IysAkAgjeOuhAPzC2T8Q+cBap5IyFtqrzpNfBQiyUJxyXI5ikp5ozfT
 3nKL3ApYJY0BFa6bBIjm5UYkhYjeIRzh6JNV/V8lbm/UQIiQmKTVupZExHM6QqIJYEACmGyvz8i
 xYuN6vD1ZTXWApGbbjM2/OVFmCYwQIucCzov9sJEWgh5c+5a2/FrIeJc0PiT+RqrMKkNBtFU/Nf
 U3xJGIz0O/ymXYqZBcS/Kd01LQAEAbqjsSExRep5ZjzG+K6P98vDcUiBQKgT/vbsDEwbnSIsVcM
 uq1YOI8zwVFnDiBIZdmH7Yx2GxQ76cDvZ88iPlDmE+NdEdzzxiuBn3zxxpZt8ZKVwocqhZrMdLy
 83GGV8O8iyWx8fB7YGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX8ZbzDwnxVWAZ
 MR3NUUS6MDyef1velLMNK0WCicGWCEeGzMXbSRWFC8lcz7MfehHwdOy87OJ9ua3eUAbPdbnqmDA
 pBxUY0kD1XxwmvSqOuyzeAeKlT/Sh34=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eaf3a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=MXGvhfJtNsboA4ndukAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: Oel3TXJe60zhFdiiG_I9fWYztqz9AqBb
X-Proofpoint-GUID: Oel3TXJe60zhFdiiG_I9fWYztqz9AqBb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

When PCIe hotplug is enabled and the link goes down or the device is
disconnected, the hotplug driver removes the MHI PCI device. During
remove, MHI currently performs a graceful power down, which involves
accessing MHI registers. If the PCIe link is already down, these MMIO
accesses trigger AER completion timeout errors and flood dmesg.

Avoid this by performing a non‑graceful MHI power down when the PCI
device is marked as disconnected. This prevents MHI BAR accesses after
link loss and avoids spurious AER errors during device removal, while
preserving the existing graceful shutdown path for normal remove
scenarios.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/bus/mhi/host/pci_generic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..6db7fd2bed7d 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -1512,7 +1512,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
 	cancel_work_sync(&mhi_pdev->recovery_work);
 
 	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
-		mhi_power_down(mhi_cntrl, true);
+		mhi_power_down(mhi_cntrl, pci_dev_is_disconnected(pdev) ? false : true);
 		mhi_unprepare_after_power_down(mhi_cntrl);
 	}
 

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20260326-mhi_remove_fix-9a7187bbb275

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

