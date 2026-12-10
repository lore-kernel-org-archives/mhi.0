Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868241;
	b=qTSRi60x5Kc3Pd5JnKOnu4yiX6ki99tCRkZ59ptvo4R6AQa6h9SJMo2PlB2Cmr5cOG2G
	 lDVdZscHpcWNKaW++Urg/GFvrE0gR8FNY+VNY5V+bWMnvBED/eoEwFVZBt8fDa6BfuEPC
	 2xBQft3iQNmj77I2WPajtclEunCAfs3fJsAKhs6m9VF4YPsRJ7O5AXUcwgjlba0xEUR4t
	 ky5KVbln+6eY9tbvp2D1qFyxMgOgebXDLH+T/izLoXgVDEPGq94rgDaDxGutJNQqJPfGs
	 XC2psOt31qN5TzcFszgS8MsOyjifFvv92kfQDCl058cAG2MnEKEo0ojArQRFw2B3d8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868241;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VpIIiYIk2wj7CaTMq02FnJahkxUuZpSY5+ZFA7MYihU=;
	b=Wkph39bgBhXhbO/AAMqjpkB0FEwVNPZR0gS3cP/8CcssoEFfZlZ5JtMctsswHxFDMFhd
	 9zcbTErqBzlJGyAGN10PWt6zeYPFEDgkHT5H1K1+qgmL+b4P+xkNu//i5hLuul5v2urb1
	 WInK0BRUXn8G4f9kjGcHlkcsxShj7Os5BCr6gvdzVFvDFQrV8I+ZPT37PvENbbBPNQNP0
	 17pN8T+HIFK3KDBaaPvcDIpfJrRFTZkcFkN/DqbLJTkCpWSFf2gPYdq3UJ5QO+TOAZPLx
	 kWXsTC0lYsSjKQHvlVcdR+pch3vHiv9IdLF/oUX3BtSNYwjcG3Y9gAbIV/wAIq0/Krg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o+eAZTH+;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD9606A31A
	for <mhi@lists.linux.dev>; Thu, 10 Dec 2026 02:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o+eAZTH+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Vp
	IIiYIk2wj7CaTMq02FnJahkxUuZpSY5+ZFA7MYihU=; b=o+eAZTH+tFsMRsvYc5
	4mqNPn6VuQbAq0Bq5gRijJ9bug3FziKWKfS2IXUdJ/BUEzVQ2ST8ggDeGFFgK2rz
	oJlTDreZnHIdSqMAJsLDzHvIpW4fuJPkBfx7ZSbf1/9yCSP3D5WlsJgDOnM+bLeE
	Sp03FNUmfiWBd9aLk944377ZQ=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+53CBprjvK+Og--.49129S2;
	Thu, 10 Dec 2026 10:03:37 +0800 (CST)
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
Subject: [PATCH v9 0/2] add Rolling Wireless RW135R-GL and RW151 MHI support
Date: Thu, 10 Dec 2026 10:03:32 +0800
Message-ID: <cover.1796868087.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3H+53CBprjvK+Og--.49129S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtFWUur1Utw4DuFW5Gry7GFg_yoW8Jr47pF
	y2k395Zr4vvry7JFs3Cw17AFWrXan3GFyqqryagw1IgFZ8Jw1UArWj9r1Ygr12gF4IvF1U
	tanayFZFga4UZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pREoGPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8xqB2GsaCHpI+gAA3B

Follow-up to v8. Same as v8 except HP OEM PCI IDs: list only tested
sub-vendor 0x103c sub-devices 0x8fb8 and 0x8fb4 (not PCI_ANY_ID).

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>

---
Changes in v9:
- HP RW151: explicit 0x103c:8fb8/8fb4 instead of HP + PCI_ANY_ID (v8)

Changes in v8:
- Share mhi_rolling_generic_{channels,events} for RW135R-GL and RW151 MBIM
- PCI: 0x2099 + PCI_ANY_ID; 1502 before wildcard; HP + PCI_ANY_ID (reverted in v9)
- SP (1502): separate channel/event tables for future SKU-specific tuning
- pci_ids.h: PCI_VENDOR_ID_ROLLING_WIRELESS (0x2099); pci_generic uses 0x2099

Changes in v7:
- RW151 SP 2099:1502 QMI 14/15; standalone 2-patch series

v8: https://lore.kernel.org/mhi/cover.1796814618.git.zwq2226404116@163.com/
v7: https://lore.kernel.org/mhi/cover.1794905977.git.zwq2226404116@163.com/

Wanquan Zhong (2):
  bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151
    support
  net: wwan: mhi_wwan_ctrl: add ADB channel support

 drivers/bus/mhi/host/pci_generic.c | 129 +++++++++++++++++++++++++++++
 drivers/net/wwan/mhi_wwan_ctrl.c   |   1 +
 include/linux/pci_ids.h            |   2 +
 3 files changed, 132 insertions(+)

-- 
2.53.0

