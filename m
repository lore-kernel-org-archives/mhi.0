Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411400;
	b=NYSzDffV0cIYxzdCazmFFl+nrWyZcEXfti+BzWPStIyQyGhnbZz8nXqMQgBI66RsJqN1
	 aV89ON9TPZ3bxyB9F1BvJgTPXCDRa/kSqjbqUcApZGbPe6R0oKwXkgWhwT2dmsQqrUgQ2
	 pIQ/7+GOV49k1P+5k/3Ob6+CXU9LBNCL7Fqjth0zvbui2q6nWrtx8gDcYQBtTtcgVbuRu
	 3Z5/hjlkq3eD7ZcarEJ6jEdCz5lMwcqdURoTCDPoFPoCboEMx7hHb/wMtYLBrHS/vpw44
	 1iJ2OVarTxADlRDhbFZG0XWmq4twaoM2pvKxCW388OnBUBlxoh3FeSMJCMuYvAAWwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hCluc/C2Epaq0qm+3TN+5qNmwT7W8/a8Ga1q9e+OsaQ=;
	b=gMhELwHTA6JUaN5P5ynSVBlaEyRbRactOPJpvAoZXIMr2vtWgiLfVeZ9FV1MdHkMHTc1
	 fsK3RDPRr3lKp/z654IFIVnuzlip52UFowrlK4+LiyHiMnX0UdYYMMEgfdtva/1031f1a
	 0zh09XAzWo13lgZYB+aYeljtE4HeJPtoDYzyZaFKPuy89zTmQWh2s65kkbVbStLAgGrwn
	 zY2a2SKj4nxqxNoVNOvmpjduxXKfFVYVahqmHxVyG2ZvMY67BzzCIF8UZ8s8cKTFLeECE
	 HjLJIThxl08YgctZ1b0uvbLlfFT23HRHPGSmCpJL83Jf5I2VT6BL8q5jVdUaUH18VMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yqy3gwIv;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B85606A321
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B85606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yqy3gwIv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hC
	luc/C2Epaq0qm+3TN+5qNmwT7W8/a8Ga1q9e+OsaQ=; b=Yqy3gwIvq1Kbs4wuSk
	SxImMnzm2YN5WsdhwETqF9yMmLVr1srStIDNaEge3gy3AA5iS81FhnEvyLyDBVi3
	yx6VeA8xfX1oydmzp6o7v/7tPCnHwCKIrcOSZvt/j5GDQMudZSlZtXN2fQzH1Sb7
	FScdYFDD3gyO3JBzFuFWktaK0=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P9MsUiJr1CNnOw--.57435S2;
	Wed, 16 Dec 2026 16:56:16 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v10 0/2] add Rolling Wireless RW135R-GL and RW151 MHI support
Date: Wed, 16 Dec 2026 16:56:03 +0800
Message-ID: <cover.1797411130.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3P9MsUiJr1CNnOw--.57435S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4xCFWUWr43KFykJr4Dtwb_yoWkCFcE9F
	97W3y3GrsrJF18CFWIqF47ZFWFkay8Xr1kXFn5trsYkr1UArWjgwn5Xr4kAFykKa4fCrnr
	KayDuwsYvr17AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRRApnDUUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8xIEW2siUjJRagAA3s

Follow-up to v9. Deduplicate RW135R/RW151 controller config, use
PCI_VENDOR_ID_ROLLING_WIRELESS in the ID table, keep SP channel/event
tables separate. Rolling MBIM SKUs use PCI_ANY_ID sub-device where layout
matches (1502 QMI listed first); HP OEM IDs remain explicit. See v9 1/2
thread for rationale. Patch 2/2 unchanged from v7 (Loic Reviewed-by).

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>

---
Changes in v10:
- One modem_rolling_generic_config; PCI_VENDOR_ID_ROLLING_WIRELESS in table
- Rolling MBIM: PCI_ANY_ID on 0x011a/0x0309; 1502 explicit before wildcard
- HP: 0x103c:8fb8/8fb4 explicit (as in v9)

Changes in v9:
- HP explicit; shared generic channel/event tables

v9: https://lore.kernel.org/mhi/cover.1796868087.git.zwq2226404116@163.com/

Wanquan Zhong (2):
  bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151
    support
  net: wwan: mhi_wwan_ctrl: add ADB channel support

 drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
 drivers/net/wwan/mhi_wwan_ctrl.c   |   1 +
 include/linux/pci_ids.h            |   2 +
 3 files changed, 123 insertions(+)

-- 
2.53.0

